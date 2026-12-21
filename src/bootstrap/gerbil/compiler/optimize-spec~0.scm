(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::generate-method-specializers::t
    (let ((__tmp347062 (list gxc#::identity::t))
          (__tmp347061 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-method-specializers::t
       '::generate-method-specializers
       __tmp347062
       '()
       __tmp347061
       '#f)))
  (define gxc#::generate-method-specializers?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#::generate-method-specializers::t)))
  (define gxc#make-::generate-method-specializers
    (lambda _%$args345801%_
      (##apply make-instance
               gxc#::generate-method-specializers::t
               _%$args345801%_)))
  (define gxc#::generate-method-specializers-bind-methods!
    (let ((__tmp347063
           (lambda ()
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#define-values
                gxc#generate-method-specializers-define-values%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::generate-method-specializers::t)))))
      (##fast-call make-atomic-promise __tmp347063)))
  (define gxc#apply-generate-method-specializers
    (lambda (_%stx345791%_)
      (force gxc#::generate-method-specializers-bind-methods!)
      (let* ((_%self345794%_
              (let ((__obj347041
                     (##structure gxc#::generate-method-specializers::t)))
                __obj347041))
             (__tmp347064
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self345794%_
                   _%stx345791%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp347064
         gxc#current-compile-method
         _%self345794%_))))
  (define gxc#::extract-receiver::t
    (let ((__tmp347066 (list gxc#::false::t))
          (__tmp347065 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::extract-receiver::t
       '::extract-receiver
       __tmp347066
       '()
       __tmp347065
       '#f)))
  (define gxc#::extract-receiver?
    (let () (##fast-call __make-class-predicate gxc#::extract-receiver::t)))
  (define gxc#make-::extract-receiver
    (lambda _%$args345788%_
      (##apply make-instance gxc#::extract-receiver::t _%$args345788%_)))
  (define gxc#::extract-receiver-bind-methods!
    (let ((__tmp347067
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin-annotation
                gxc#extract-receiver-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#if
                gxc#extract-receiver-if%))
             (let () (##fast-call __seal-class! gxc#::extract-receiver::t)))))
      (##fast-call make-atomic-promise __tmp347067)))
  (define gxc#apply-extract-receiver
    (lambda (_%stx345778%_)
      (force gxc#::extract-receiver-bind-methods!)
      (let* ((_%self345781%_
              (let ((__obj347043 (##structure gxc#::extract-receiver::t)))
                __obj347043))
             (__tmp347068
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self345781%_
                   _%stx345778%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp347068
         gxc#current-compile-method
         _%self345781%_))))
  (define gxc#::collect-object-refs::t
    (let ((__tmp347070 (list gxc#::void::t))
          (__tmp347069 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-object-refs::t
       '::collect-object-refs
       __tmp347070
       '(receiver methods slots)
       __tmp347069
       '#f)))
  (define gxc#::collect-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::collect-object-refs::t)))
  (define gxc#::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#__make-::collect-object-refs__%
    (lambda (_%@@keywords345726%_
             _%$%receiver345721345727%_
             _%$%methods345722345729%_
             _%$%slots345723345731%_)
      (let* ((_%receiver345734%_
              (if (eq? _%$%receiver345721345727%_ absent-value)
                  '#f
                  _%$%receiver345721345727%_))
             (_%methods345736%_
              (if (eq? _%$%methods345722345729%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345722345729%_))
             (_%slots345738%_
              (if (eq? _%$%slots345723345731%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345723345731%_))
             (_%methods345750%_ _%methods345736%_)
             (_%slots345755%_ _%slots345738%_))
        (##structure
         gxc#::collect-object-refs::t
         _%receiver345734%_
         _%methods345750%_
         _%slots345755%_))))
  (define gxc#__make-::collect-object-refs__@
    (letrec ((_g347074_
              (lambda (_g347075_
                       #!optional
                       (_g347077_ '#!missing-argument)
                       #!rest
                       _g347076_)
                (if (##vector? _g347075_)
                    (let _g347078_ ((_g347080_ _g347077_) (_g347081_ #f))
                      (cond ((##not (##pair? _g347080_))
                             (##apply gxc#__make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347077_))
                            ((##keyword? (##car _g347080_))
                             (let _g347079_ ((_g347080_ _g347080_)
                                             (_g347071_ absent-value)
                                             (_g347072_ absent-value)
                                             (_g347073_ absent-value))
                               (if (##pair? _g347080_)
                                   (let ((_g347082_ (##car _g347080_))
                                         (_g347083_ (##cdr _g347080_)))
                                     (cond ((##not (##pair? _g347083_))
                                            (##apply keyword-dispatch
                                                     _g347075_
                                                     _g347074_
                                                     _g347077_))
                                           ((and (##eq? _g347082_ 'receiver:)
                                                 (##eq? _g347071_
                                                        absent-value))
                                            (_g347079_
                                             (##cdr _g347083_)
                                             (##car _g347083_)
                                             _g347072_
                                             _g347073_))
                                           ((and (##eq? _g347082_ 'methods:)
                                                 (##eq? _g347072_
                                                        absent-value))
                                            (_g347079_
                                             (##cdr _g347083_)
                                             _g347071_
                                             (##car _g347083_)
                                             _g347073_))
                                           ((and (##eq? _g347082_ 'slots:)
                                                 (##eq? _g347073_
                                                        absent-value))
                                            (_g347079_
                                             (##cdr _g347083_)
                                             _g347071_
                                             _g347072_
                                             (##car _g347083_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347075_
                                                     _g347074_
                                                     _g347077_))))
                                   (if _g347081_
                                       (begin
                                         (##set-cdr! _g347081_ '())
                                         (##apply gxc#__make-::collect-object-refs__%
                                                  #f
                                                  _g347071_
                                                  _g347072_
                                                  _g347073_
                                                  _g347077_))
                                       (gxc#__make-::collect-object-refs__%
                                        #f
                                        _g347071_
                                        _g347072_
                                        _g347073_)))))
                            ((or (##eq? (##car _g347080_) '#!key)
                                 (##eq? (##car _g347080_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347075_
                                      _g347074_
                                      _g347077_))
                            (else (_g347078_ (##cdr _g347080_) _g347080_))))
                    (##apply gxc#__make-::collect-object-refs__%
                             _g347075_
                             (symbolic-table-ref
                              _g347075_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347075_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347075_
                              'slots:
                              absent-value)
                             (if (##eq? _g347077_ '#!missing-argument)
                                 _g347076_
                                 (##cons _g347077_ _g347076_)))))))
      _g347074_))
  (define gxc#__make-::collect-object-refs
    (lambda _%$%args345724345775%_
      (gxc#__make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args345724345775%_)))
  (define gxc#make-::collect-object-refs__%
    (lambda (_%@@keywords345667%_
             _%$%receiver345662345668%_
             _%$%methods345663345670%_
             _%$%slots345664345672%_)
      (let* ((_%receiver345675%_
              (if (eq? _%$%receiver345662345668%_ absent-value)
                  '#f
                  _%$%receiver345662345668%_))
             (_%methods345678%_
              (if (eq? _%$%methods345663345670%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345663345670%_))
             (_%slots345680%_
              (if (eq? _%$%slots345664345672%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345664345672%_))
             (_%methods345692%_
              (let ((_g347045_ _%methods345678%_))
                (if (##structure-direct-instance-of? _g347045_ 'HashTable::t)
                    _g347045_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347045_)))))
             (_%slots345697%_
              (let ((_g347046_ _%slots345680%_))
                (if (##structure-direct-instance-of? _g347046_ 'HashTable::t)
                    _g347046_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347046_))))))
        (gxc#__make-::collect-object-refs__%
         '#f
         _%receiver345675%_
         _%methods345692%_
         _%slots345697%_))))
  (define gxc#make-::collect-object-refs__@
    (letrec ((_g347087_
              (lambda (_g347088_
                       #!optional
                       (_g347090_ '#!missing-argument)
                       #!rest
                       _g347089_)
                (if (##vector? _g347088_)
                    (let _g347091_ ((_g347093_ _g347090_) (_g347094_ #f))
                      (cond ((##not (##pair? _g347093_))
                             (##apply gxc#make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347090_))
                            ((##keyword? (##car _g347093_))
                             (let _g347092_ ((_g347093_ _g347093_)
                                             (_g347084_ absent-value)
                                             (_g347085_ absent-value)
                                             (_g347086_ absent-value))
                               (if (##pair? _g347093_)
                                   (let ((_g347095_ (##car _g347093_))
                                         (_g347096_ (##cdr _g347093_)))
                                     (cond ((##not (##pair? _g347096_))
                                            (##apply keyword-dispatch
                                                     _g347088_
                                                     _g347087_
                                                     _g347090_))
                                           ((and (##eq? _g347095_ 'receiver:)
                                                 (##eq? _g347084_
                                                        absent-value))
                                            (_g347092_
                                             (##cdr _g347096_)
                                             (##car _g347096_)
                                             _g347085_
                                             _g347086_))
                                           ((and (##eq? _g347095_ 'methods:)
                                                 (##eq? _g347085_
                                                        absent-value))
                                            (_g347092_
                                             (##cdr _g347096_)
                                             _g347084_
                                             (##car _g347096_)
                                             _g347086_))
                                           ((and (##eq? _g347095_ 'slots:)
                                                 (##eq? _g347086_
                                                        absent-value))
                                            (_g347092_
                                             (##cdr _g347096_)
                                             _g347084_
                                             _g347085_
                                             (##car _g347096_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347088_
                                                     _g347087_
                                                     _g347090_))))
                                   (if _g347094_
                                       (begin
                                         (##set-cdr! _g347094_ '())
                                         (##apply gxc#make-::collect-object-refs__%
                                                  #f
                                                  _g347084_
                                                  _g347085_
                                                  _g347086_
                                                  _g347090_))
                                       (gxc#make-::collect-object-refs__%
                                        #f
                                        _g347084_
                                        _g347085_
                                        _g347086_)))))
                            ((or (##eq? (##car _g347093_) '#!key)
                                 (##eq? (##car _g347093_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347088_
                                      _g347087_
                                      _g347090_))
                            (else (_g347091_ (##cdr _g347093_) _g347093_))))
                    (##apply gxc#make-::collect-object-refs__%
                             _g347088_
                             (symbolic-table-ref
                              _g347088_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347088_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347088_
                              'slots:
                              absent-value)
                             (if (##eq? _g347090_ '#!missing-argument)
                                 _g347089_
                                 (##cons _g347090_ _g347089_)))))))
      _g347087_))
  (define gxc#make-::collect-object-refs
    (lambda _%$%args345665345717%_
      (gxc#make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args345665345717%_)))
  (define gxc#__::collect-object-refs-methods-set!
    (lambda (_%$obj345636%_ _%methods345637%_)
      (let* ((_%$obj345646%_ _%$obj345636%_)
             (_%methods345651%_ _%methods345637%_))
        (##unchecked-structure-set!
         _%$obj345646%_
         _%methods345651%_
         '2
         '#f
         '#f))))
  (define gxc#::collect-object-refs-methods-set!
    (lambda (_%$obj345607%_ _%methods345608%_)
      (let* ((_%$obj345621%_
              (let ((_%val345618%_ _%$obj345607%_))
                (if (##structure-direct-instance-of?
                     _%val345618%_
                     'gxc#::collect-object-refs::t)
                    _%val345618%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::collect-object-refs? val)
                         'value:
                         _%val345618%_))
                      '#!void))))
             (_%methods345626%_
              (let ((_g347047_ _%methods345608%_))
                (if (##structure-direct-instance-of? _g347047_ 'HashTable::t)
                    _g347047_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347047_))))))
        (gxc#__::collect-object-refs-methods-set!
         _%$obj345621%_
         _%methods345626%_))))
  (define gxc#__::collect-object-refs-slots-set!
    (lambda (_%$obj345582%_ _%slots345583%_)
      (let* ((_%$obj345592%_ _%$obj345582%_) (_%slots345597%_ _%slots345583%_))
        (##unchecked-structure-set!
         _%$obj345592%_
         _%slots345597%_
         '3
         '#f
         '#f))))
  (define gxc#::collect-object-refs-slots-set!
    (lambda (_%$obj345552%_ _%slots345554%_)
      (let* ((_%$obj345567%_
              (let ((_%val345564%_ _%$obj345552%_))
                (if (##structure-direct-instance-of?
                     _%val345564%_
                     'gxc#::collect-object-refs::t)
                    _%val345564%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::collect-object-refs? val)
                         'value:
                         _%val345564%_))
                      '#!void))))
             (_%slots345572%_
              (let ((_g347048_ _%slots345554%_))
                (if (##structure-direct-instance-of? _g347048_ 'HashTable::t)
                    _g347048_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347048_))))))
        (gxc#__::collect-object-refs-slots-set!
         _%$obj345567%_
         _%slots345572%_))))
  (define gxc#::collect-object-refs-bind-methods!
    (let ((__tmp347097
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#call
                gxc#collect-object-refs-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let ()
               (##fast-call __seal-class! gxc#::collect-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp347097)))
  (define gxc#__apply-collect-object-refs__%
    (lambda (_%@@keywords345474%_
             _%$%receiver345469345475%_
             _%$%methods345470345476%_
             _%$%slots345471345477%_
             _%stx345478%_)
      (let* ((_%receiver345480%_
              (if (eq? _%$%receiver345469345475%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver345469345475%_))
             (_%methods345482%_
              (if (eq? _%$%methods345470345476%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345470345476%_))
             (_%slots345484%_
              (if (eq? _%$%slots345471345477%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345471345477%_))
             (_%methods345496%_ _%methods345482%_)
             (_%slots345501%_ _%slots345484%_))
        (force gxc#::collect-object-refs-bind-methods!)
        (let* ((_%self345533%_
                (let* ((_%receiver345511%_ _%receiver345480%_)
                       (_%methods345514%_ _%methods345496%_)
                       (_%slots345517%_ _%slots345501%_)
                       (_%methods345521%_ _%methods345514%_)
                       (_%slots345529%_ _%slots345517%_))
                  (gxc#__make-::collect-object-refs__%
                   '#f
                   _%receiver345511%_
                   _%methods345521%_
                   _%slots345529%_)))
               (__tmp347098
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self345533%_
                     _%stx345478%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp347098
           gxc#current-compile-method
           _%self345533%_)))))
  (define gxc#__apply-collect-object-refs__@
    (letrec ((_g347102_
              (lambda (_g347103_
                       #!optional
                       (_g347105_ '#!missing-argument)
                       #!rest
                       _g347104_)
                (if (##vector? _g347103_)
                    (let _g347106_ ((_g347108_ _g347105_) (_g347109_ #f))
                      (cond ((##not (##pair? _g347108_))
                             (##apply gxc#__apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347105_))
                            ((##keyword? (##car _g347108_))
                             (let _g347107_ ((_g347108_ _g347108_)
                                             (_g347099_ absent-value)
                                             (_g347100_ absent-value)
                                             (_g347101_ absent-value))
                               (if (##pair? _g347108_)
                                   (let ((_g347110_ (##car _g347108_))
                                         (_g347111_ (##cdr _g347108_)))
                                     (cond ((##not (##pair? _g347111_))
                                            (##apply keyword-dispatch
                                                     _g347103_
                                                     _g347102_
                                                     _g347105_))
                                           ((and (##eq? _g347110_ 'receiver:)
                                                 (##eq? _g347099_
                                                        absent-value))
                                            (_g347107_
                                             (##cdr _g347111_)
                                             (##car _g347111_)
                                             _g347100_
                                             _g347101_))
                                           ((and (##eq? _g347110_ 'methods:)
                                                 (##eq? _g347100_
                                                        absent-value))
                                            (_g347107_
                                             (##cdr _g347111_)
                                             _g347099_
                                             (##car _g347111_)
                                             _g347101_))
                                           ((and (##eq? _g347110_ 'slots:)
                                                 (##eq? _g347101_
                                                        absent-value))
                                            (_g347107_
                                             (##cdr _g347111_)
                                             _g347099_
                                             _g347100_
                                             (##car _g347111_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347103_
                                                     _g347102_
                                                     _g347105_))))
                                   (if _g347109_
                                       (begin
                                         (##set-cdr! _g347109_ '())
                                         (##apply gxc#__apply-collect-object-refs__%
                                                  #f
                                                  _g347099_
                                                  _g347100_
                                                  _g347101_
                                                  _g347105_))
                                       (gxc#__apply-collect-object-refs__%
                                        #f
                                        _g347099_
                                        _g347100_
                                        _g347101_)))))
                            ((or (##eq? (##car _g347108_) '#!key)
                                 (##eq? (##car _g347108_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347103_
                                      _g347102_
                                      _g347105_))
                            (else (_g347106_ (##cdr _g347108_) _g347108_))))
                    (##apply gxc#__apply-collect-object-refs__%
                             _g347103_
                             (symbolic-table-ref
                              _g347103_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347103_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347103_
                              'slots:
                              absent-value)
                             (if (##eq? _g347105_ '#!missing-argument)
                                 _g347104_
                                 (##cons _g347105_ _g347104_)))))))
      _g347102_))
  (define gxc#__apply-collect-object-refs
    (lambda _%$%args345472345548%_
      (gxc#__apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args345472345548%_)))
  (define gxc#apply-collect-object-refs__%
    (lambda (_%@@keywords345417%_
             _%$%receiver345412345418%_
             _%$%methods345413345419%_
             _%$%slots345414345420%_
             _%stx345421%_)
      (let* ((_%receiver345424%_
              (if (eq? _%$%receiver345412345418%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver345412345418%_))
             (_%methods345426%_
              (if (eq? _%$%methods345413345419%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345413345419%_))
             (_%slots345428%_
              (if (eq? _%$%slots345414345420%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345414345420%_))
             (_%methods345440%_
              (let ((_g347049_ _%methods345426%_))
                (if (##structure-direct-instance-of? _g347049_ 'HashTable::t)
                    _g347049_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347049_)))))
             (_%slots345445%_
              (let ((_g347050_ _%slots345428%_))
                (if (##structure-direct-instance-of? _g347050_ 'HashTable::t)
                    _g347050_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347050_))))))
        (gxc#__apply-collect-object-refs__%
         '#f
         _%receiver345424%_
         _%methods345440%_
         _%slots345445%_
         _%stx345421%_))))
  (define gxc#apply-collect-object-refs__@
    (letrec ((_g347115_
              (lambda (_g347116_
                       #!optional
                       (_g347118_ '#!missing-argument)
                       #!rest
                       _g347117_)
                (if (##vector? _g347116_)
                    (let _g347119_ ((_g347121_ _g347118_) (_g347122_ #f))
                      (cond ((##not (##pair? _g347121_))
                             (##apply gxc#apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347118_))
                            ((##keyword? (##car _g347121_))
                             (let _g347120_ ((_g347121_ _g347121_)
                                             (_g347112_ absent-value)
                                             (_g347113_ absent-value)
                                             (_g347114_ absent-value))
                               (if (##pair? _g347121_)
                                   (let ((_g347123_ (##car _g347121_))
                                         (_g347124_ (##cdr _g347121_)))
                                     (cond ((##not (##pair? _g347124_))
                                            (##apply keyword-dispatch
                                                     _g347116_
                                                     _g347115_
                                                     _g347118_))
                                           ((and (##eq? _g347123_ 'receiver:)
                                                 (##eq? _g347112_
                                                        absent-value))
                                            (_g347120_
                                             (##cdr _g347124_)
                                             (##car _g347124_)
                                             _g347113_
                                             _g347114_))
                                           ((and (##eq? _g347123_ 'methods:)
                                                 (##eq? _g347113_
                                                        absent-value))
                                            (_g347120_
                                             (##cdr _g347124_)
                                             _g347112_
                                             (##car _g347124_)
                                             _g347114_))
                                           ((and (##eq? _g347123_ 'slots:)
                                                 (##eq? _g347114_
                                                        absent-value))
                                            (_g347120_
                                             (##cdr _g347124_)
                                             _g347112_
                                             _g347113_
                                             (##car _g347124_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347116_
                                                     _g347115_
                                                     _g347118_))))
                                   (if _g347122_
                                       (begin
                                         (##set-cdr! _g347122_ '())
                                         (##apply gxc#apply-collect-object-refs__%
                                                  #f
                                                  _g347112_
                                                  _g347113_
                                                  _g347114_
                                                  _g347118_))
                                       (gxc#apply-collect-object-refs__%
                                        #f
                                        _g347112_
                                        _g347113_
                                        _g347114_)))))
                            ((or (##eq? (##car _g347121_) '#!key)
                                 (##eq? (##car _g347121_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347116_
                                      _g347115_
                                      _g347118_))
                            (else (_g347119_ (##cdr _g347121_) _g347121_))))
                    (##apply gxc#apply-collect-object-refs__%
                             _g347116_
                             (symbolic-table-ref
                              _g347116_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347116_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347116_
                              'slots:
                              absent-value)
                             (if (##eq? _g347118_ '#!missing-argument)
                                 _g347117_
                                 (##cons _g347118_ _g347117_)))))))
      _g347115_))
  (define gxc#apply-collect-object-refs
    (lambda _%$%args345415345465%_
      (gxc#apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args345415345465%_)))
  (define gxc#::subst-object-refs::t
    (let ((__tmp347126 (list gxc#::basic-xform-expression::t))
          (__tmp347125 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::subst-object-refs::t
       '::subst-object-refs
       __tmp347126
       '(receiver klass methods slots classes)
       __tmp347125
       '#f)))
  (define gxc#::subst-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::subst-object-refs::t)))
  (define gxc#::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#__make-::subst-object-refs__%
    (lambda (_%@@keywords345346%_
             _%$%receiver345339345347%_
             _%$%klass345340345349%_
             _%$%methods345341345351%_
             _%$%slots345342345353%_
             _%$%classes345343345355%_)
      (let* ((_%receiver345358%_
              (if (eq? _%$%receiver345339345347%_ absent-value)
                  '#f
                  _%$%receiver345339345347%_))
             (_%klass345360%_
              (if (eq? _%$%klass345340345349%_ absent-value)
                  '#f
                  _%$%klass345340345349%_))
             (_%methods345362%_
              (if (eq? _%$%methods345341345351%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345341345351%_))
             (_%slots345364%_
              (if (eq? _%$%slots345342345353%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345342345353%_))
             (_%classes345366%_
              (if (eq? _%$%classes345343345355%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes345343345355%_))
             (_%methods345380%_ _%methods345362%_)
             (_%slots345385%_ _%slots345364%_)
             (_%classes345388%_ _%classes345366%_))
        (##structure
         gxc#::subst-object-refs::t
         _%receiver345358%_
         _%klass345360%_
         _%methods345380%_
         _%slots345385%_
         _%classes345388%_))))
  (define gxc#__make-::subst-object-refs__@
    (letrec ((_g347132_
              (lambda (_g347133_
                       #!optional
                       (_g347135_ '#!missing-argument)
                       #!rest
                       _g347134_)
                (if (##vector? _g347133_)
                    (let _g347136_ ((_g347138_ _g347135_) (_g347139_ #f))
                      (cond ((##not (##pair? _g347138_))
                             (##apply gxc#__make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347135_))
                            ((##keyword? (##car _g347138_))
                             (let _g347137_ ((_g347138_ _g347138_)
                                             (_g347127_ absent-value)
                                             (_g347128_ absent-value)
                                             (_g347129_ absent-value)
                                             (_g347130_ absent-value)
                                             (_g347131_ absent-value))
                               (if (##pair? _g347138_)
                                   (let ((_g347140_ (##car _g347138_))
                                         (_g347141_ (##cdr _g347138_)))
                                     (cond ((##not (##pair? _g347141_))
                                            (##apply keyword-dispatch
                                                     _g347133_
                                                     _g347132_
                                                     _g347135_))
                                           ((and (##eq? _g347140_ 'receiver:)
                                                 (##eq? _g347127_
                                                        absent-value))
                                            (_g347137_
                                             (##cdr _g347141_)
                                             (##car _g347141_)
                                             _g347128_
                                             _g347129_
                                             _g347130_
                                             _g347131_))
                                           ((and (##eq? _g347140_ 'klass:)
                                                 (##eq? _g347128_
                                                        absent-value))
                                            (_g347137_
                                             (##cdr _g347141_)
                                             _g347127_
                                             (##car _g347141_)
                                             _g347129_
                                             _g347130_
                                             _g347131_))
                                           ((and (##eq? _g347140_ 'methods:)
                                                 (##eq? _g347129_
                                                        absent-value))
                                            (_g347137_
                                             (##cdr _g347141_)
                                             _g347127_
                                             _g347128_
                                             (##car _g347141_)
                                             _g347130_
                                             _g347131_))
                                           ((and (##eq? _g347140_ 'slots:)
                                                 (##eq? _g347130_
                                                        absent-value))
                                            (_g347137_
                                             (##cdr _g347141_)
                                             _g347127_
                                             _g347128_
                                             _g347129_
                                             (##car _g347141_)
                                             _g347131_))
                                           ((and (##eq? _g347140_ 'classes:)
                                                 (##eq? _g347131_
                                                        absent-value))
                                            (_g347137_
                                             (##cdr _g347141_)
                                             _g347127_
                                             _g347128_
                                             _g347129_
                                             _g347130_
                                             (##car _g347141_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347133_
                                                     _g347132_
                                                     _g347135_))))
                                   (if _g347139_
                                       (begin
                                         (##set-cdr! _g347139_ '())
                                         (##apply gxc#__make-::subst-object-refs__%
                                                  #f
                                                  _g347127_
                                                  _g347128_
                                                  _g347129_
                                                  _g347130_
                                                  _g347131_
                                                  _g347135_))
                                       (gxc#__make-::subst-object-refs__%
                                        #f
                                        _g347127_
                                        _g347128_
                                        _g347129_
                                        _g347130_
                                        _g347131_)))))
                            ((or (##eq? (##car _g347138_) '#!key)
                                 (##eq? (##car _g347138_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347133_
                                      _g347132_
                                      _g347135_))
                            (else (_g347136_ (##cdr _g347138_) _g347138_))))
                    (##apply gxc#__make-::subst-object-refs__%
                             _g347133_
                             (symbolic-table-ref
                              _g347133_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347133_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g347133_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347133_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g347133_
                              'classes:
                              absent-value)
                             (if (##eq? _g347135_ '#!missing-argument)
                                 _g347134_
                                 (##cons _g347135_ _g347134_)))))))
      _g347132_))
  (define gxc#__make-::subst-object-refs
    (lambda _%$%args345344345408%_
      (gxc#__make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args345344345408%_)))
  (define gxc#make-::subst-object-refs__%
    (lambda (_%@@keywords345271%_
             _%$%receiver345264345272%_
             _%$%klass345265345274%_
             _%$%methods345266345276%_
             _%$%slots345267345278%_
             _%$%classes345268345280%_)
      (let* ((_%receiver345283%_
              (if (eq? _%$%receiver345264345272%_ absent-value)
                  '#f
                  _%$%receiver345264345272%_))
             (_%klass345286%_
              (if (eq? _%$%klass345265345274%_ absent-value)
                  '#f
                  _%$%klass345265345274%_))
             (_%methods345289%_
              (if (eq? _%$%methods345266345276%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods345266345276%_))
             (_%slots345291%_
              (if (eq? _%$%slots345267345278%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots345267345278%_))
             (_%classes345293%_
              (if (eq? _%$%classes345268345280%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes345268345280%_))
             (_%methods345307%_
              (let ((_g347052_ _%methods345289%_))
                (if (##structure-direct-instance-of? _g347052_ 'HashTable::t)
                    _g347052_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347052_)))))
             (_%slots345312%_
              (let ((_g347053_ _%slots345291%_))
                (if (##structure-direct-instance-of? _g347053_ 'HashTable::t)
                    _g347053_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347053_)))))
             (_%classes345315%_
              (let ((_g347054_ _%classes345293%_))
                (if (##structure-direct-instance-of? _g347054_ 'HashTable::t)
                    _g347054_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347054_))))))
        (gxc#__make-::subst-object-refs__%
         '#f
         _%receiver345283%_
         _%klass345286%_
         _%methods345307%_
         _%slots345312%_
         _%classes345315%_))))
  (define gxc#make-::subst-object-refs__@
    (letrec ((_g347147_
              (lambda (_g347148_
                       #!optional
                       (_g347150_ '#!missing-argument)
                       #!rest
                       _g347149_)
                (if (##vector? _g347148_)
                    (let _g347151_ ((_g347153_ _g347150_) (_g347154_ #f))
                      (cond ((##not (##pair? _g347153_))
                             (##apply gxc#make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347150_))
                            ((##keyword? (##car _g347153_))
                             (let _g347152_ ((_g347153_ _g347153_)
                                             (_g347142_ absent-value)
                                             (_g347143_ absent-value)
                                             (_g347144_ absent-value)
                                             (_g347145_ absent-value)
                                             (_g347146_ absent-value))
                               (if (##pair? _g347153_)
                                   (let ((_g347155_ (##car _g347153_))
                                         (_g347156_ (##cdr _g347153_)))
                                     (cond ((##not (##pair? _g347156_))
                                            (##apply keyword-dispatch
                                                     _g347148_
                                                     _g347147_
                                                     _g347150_))
                                           ((and (##eq? _g347155_ 'receiver:)
                                                 (##eq? _g347142_
                                                        absent-value))
                                            (_g347152_
                                             (##cdr _g347156_)
                                             (##car _g347156_)
                                             _g347143_
                                             _g347144_
                                             _g347145_
                                             _g347146_))
                                           ((and (##eq? _g347155_ 'klass:)
                                                 (##eq? _g347143_
                                                        absent-value))
                                            (_g347152_
                                             (##cdr _g347156_)
                                             _g347142_
                                             (##car _g347156_)
                                             _g347144_
                                             _g347145_
                                             _g347146_))
                                           ((and (##eq? _g347155_ 'methods:)
                                                 (##eq? _g347144_
                                                        absent-value))
                                            (_g347152_
                                             (##cdr _g347156_)
                                             _g347142_
                                             _g347143_
                                             (##car _g347156_)
                                             _g347145_
                                             _g347146_))
                                           ((and (##eq? _g347155_ 'slots:)
                                                 (##eq? _g347145_
                                                        absent-value))
                                            (_g347152_
                                             (##cdr _g347156_)
                                             _g347142_
                                             _g347143_
                                             _g347144_
                                             (##car _g347156_)
                                             _g347146_))
                                           ((and (##eq? _g347155_ 'classes:)
                                                 (##eq? _g347146_
                                                        absent-value))
                                            (_g347152_
                                             (##cdr _g347156_)
                                             _g347142_
                                             _g347143_
                                             _g347144_
                                             _g347145_
                                             (##car _g347156_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347148_
                                                     _g347147_
                                                     _g347150_))))
                                   (if _g347154_
                                       (begin
                                         (##set-cdr! _g347154_ '())
                                         (##apply gxc#make-::subst-object-refs__%
                                                  #f
                                                  _g347142_
                                                  _g347143_
                                                  _g347144_
                                                  _g347145_
                                                  _g347146_
                                                  _g347150_))
                                       (gxc#make-::subst-object-refs__%
                                        #f
                                        _g347142_
                                        _g347143_
                                        _g347144_
                                        _g347145_
                                        _g347146_)))))
                            ((or (##eq? (##car _g347153_) '#!key)
                                 (##eq? (##car _g347153_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347148_
                                      _g347147_
                                      _g347150_))
                            (else (_g347151_ (##cdr _g347153_) _g347153_))))
                    (##apply gxc#make-::subst-object-refs__%
                             _g347148_
                             (symbolic-table-ref
                              _g347148_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347148_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g347148_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347148_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g347148_
                              'classes:
                              absent-value)
                             (if (##eq? _g347150_ '#!missing-argument)
                                 _g347149_
                                 (##cons _g347150_ _g347149_)))))))
      _g347147_))
  (define gxc#make-::subst-object-refs
    (lambda _%$%args345269345335%_
      (gxc#make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args345269345335%_)))
  (define gxc#__::subst-object-refs-methods-set!
    (lambda (_%$obj345238%_ _%methods345239%_)
      (let* ((_%$obj345248%_ _%$obj345238%_)
             (_%methods345253%_ _%methods345239%_))
        (##unchecked-structure-set!
         _%$obj345248%_
         _%methods345253%_
         '3
         '#f
         '#f))))
  (define gxc#::subst-object-refs-methods-set!
    (lambda (_%$obj345209%_ _%methods345210%_)
      (let* ((_%$obj345223%_
              (let ((_%val345220%_ _%$obj345209%_))
                (if (##structure-direct-instance-of?
                     _%val345220%_
                     'gxc#::subst-object-refs::t)
                    _%val345220%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val345220%_))
                      '#!void))))
             (_%methods345228%_
              (let ((_g347055_ _%methods345210%_))
                (if (##structure-direct-instance-of? _g347055_ 'HashTable::t)
                    _g347055_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347055_))))))
        (gxc#__::subst-object-refs-methods-set!
         _%$obj345223%_
         _%methods345228%_))))
  (define gxc#__::subst-object-refs-slots-set!
    (lambda (_%$obj345184%_ _%slots345185%_)
      (let* ((_%$obj345194%_ _%$obj345184%_) (_%slots345199%_ _%slots345185%_))
        (##unchecked-structure-set!
         _%$obj345194%_
         _%slots345199%_
         '4
         '#f
         '#f))))
  (define gxc#::subst-object-refs-slots-set!
    (lambda (_%$obj345155%_ _%slots345156%_)
      (let* ((_%$obj345169%_
              (let ((_%val345166%_ _%$obj345155%_))
                (if (##structure-direct-instance-of?
                     _%val345166%_
                     'gxc#::subst-object-refs::t)
                    _%val345166%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val345166%_))
                      '#!void))))
             (_%slots345174%_
              (let ((_g347056_ _%slots345156%_))
                (if (##structure-direct-instance-of? _g347056_ 'HashTable::t)
                    _g347056_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347056_))))))
        (gxc#__::subst-object-refs-slots-set!
         _%$obj345169%_
         _%slots345174%_))))
  (define gxc#__::subst-object-refs-classes-set!
    (lambda (_%$obj345130%_ _%classes345131%_)
      (let* ((_%$obj345140%_ _%$obj345130%_)
             (_%classes345145%_ _%classes345131%_))
        (##unchecked-structure-set!
         _%$obj345140%_
         _%classes345145%_
         '5
         '#f
         '#f))))
  (define gxc#::subst-object-refs-classes-set!
    (lambda (_%$obj345100%_ _%classes345102%_)
      (let* ((_%$obj345115%_
              (let ((_%val345112%_ _%$obj345100%_))
                (if (##structure-direct-instance-of?
                     _%val345112%_
                     'gxc#::subst-object-refs::t)
                    _%val345112%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val345112%_))
                      '#!void))))
             (_%classes345120%_
              (let ((_g347057_ _%classes345102%_))
                (if (##structure-direct-instance-of? _g347057_ 'HashTable::t)
                    _g347057_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347057_))))))
        (gxc#__::subst-object-refs-classes-set!
         _%$obj345115%_
         _%classes345120%_))))
  (define gxc#::subst-object-refs-bind-methods!
    (let ((__tmp347157
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#call
                gxc#subst-object-refs-call%))
             (let () (##fast-call __seal-class! gxc#::subst-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp347157)))
  (define gxc#__apply-subst-object-refs__%
    (lambda (_%@@keywords345000%_
             _%$%receiver344993345001%_
             _%$%klass344994345002%_
             _%$%methods344995345003%_
             _%$%slots344996345004%_
             _%$%classes344997345005%_
             _%stx345006%_)
      (let* ((_%receiver345008%_
              (if (eq? _%$%receiver344993345001%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344993345001%_))
             (_%klass345010%_
              (if (eq? _%$%klass344994345002%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass344994345002%_))
             (_%methods345012%_
              (if (eq? _%$%methods344995345003%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344995345003%_))
             (_%slots345014%_
              (if (eq? _%$%slots344996345004%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344996345004%_))
             (_%classes345016%_
              (if (eq? _%$%classes344997345005%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344997345005%_))
             (_%methods345030%_ _%methods345012%_)
             (_%slots345035%_ _%slots345014%_)
             (_%classes345038%_ _%classes345016%_))
        (force gxc#::subst-object-refs-bind-methods!)
        (let* ((_%self345081%_
                (let* ((_%receiver345048%_ _%receiver345008%_)
                       (_%klass345051%_ _%klass345010%_)
                       (_%methods345054%_ _%methods345030%_)
                       (_%slots345057%_ _%slots345035%_)
                       (_%classes345060%_ _%classes345038%_)
                       (_%methods345064%_ _%methods345054%_)
                       (_%slots345074%_ _%slots345057%_)
                       (_%classes345077%_ _%classes345060%_))
                  (gxc#__make-::subst-object-refs__%
                   '#f
                   _%receiver345048%_
                   _%klass345051%_
                   _%methods345064%_
                   _%slots345074%_
                   _%classes345077%_)))
               (__tmp347158
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self345081%_
                     _%stx345006%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp347158
           gxc#current-compile-method
           _%self345081%_)))))
  (define gxc#__apply-subst-object-refs__@
    (letrec ((_g347164_
              (lambda (_g347165_
                       #!optional
                       (_g347167_ '#!missing-argument)
                       #!rest
                       _g347166_)
                (if (##vector? _g347165_)
                    (let _g347168_ ((_g347170_ _g347167_) (_g347171_ #f))
                      (cond ((##not (##pair? _g347170_))
                             (##apply gxc#__apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347167_))
                            ((##keyword? (##car _g347170_))
                             (let _g347169_ ((_g347170_ _g347170_)
                                             (_g347159_ absent-value)
                                             (_g347160_ absent-value)
                                             (_g347161_ absent-value)
                                             (_g347162_ absent-value)
                                             (_g347163_ absent-value))
                               (if (##pair? _g347170_)
                                   (let ((_g347172_ (##car _g347170_))
                                         (_g347173_ (##cdr _g347170_)))
                                     (cond ((##not (##pair? _g347173_))
                                            (##apply keyword-dispatch
                                                     _g347165_
                                                     _g347164_
                                                     _g347167_))
                                           ((and (##eq? _g347172_ 'receiver:)
                                                 (##eq? _g347159_
                                                        absent-value))
                                            (_g347169_
                                             (##cdr _g347173_)
                                             (##car _g347173_)
                                             _g347160_
                                             _g347161_
                                             _g347162_
                                             _g347163_))
                                           ((and (##eq? _g347172_ 'klass:)
                                                 (##eq? _g347160_
                                                        absent-value))
                                            (_g347169_
                                             (##cdr _g347173_)
                                             _g347159_
                                             (##car _g347173_)
                                             _g347161_
                                             _g347162_
                                             _g347163_))
                                           ((and (##eq? _g347172_ 'methods:)
                                                 (##eq? _g347161_
                                                        absent-value))
                                            (_g347169_
                                             (##cdr _g347173_)
                                             _g347159_
                                             _g347160_
                                             (##car _g347173_)
                                             _g347162_
                                             _g347163_))
                                           ((and (##eq? _g347172_ 'slots:)
                                                 (##eq? _g347162_
                                                        absent-value))
                                            (_g347169_
                                             (##cdr _g347173_)
                                             _g347159_
                                             _g347160_
                                             _g347161_
                                             (##car _g347173_)
                                             _g347163_))
                                           ((and (##eq? _g347172_ 'classes:)
                                                 (##eq? _g347163_
                                                        absent-value))
                                            (_g347169_
                                             (##cdr _g347173_)
                                             _g347159_
                                             _g347160_
                                             _g347161_
                                             _g347162_
                                             (##car _g347173_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347165_
                                                     _g347164_
                                                     _g347167_))))
                                   (if _g347171_
                                       (begin
                                         (##set-cdr! _g347171_ '())
                                         (##apply gxc#__apply-subst-object-refs__%
                                                  #f
                                                  _g347159_
                                                  _g347160_
                                                  _g347161_
                                                  _g347162_
                                                  _g347163_
                                                  _g347167_))
                                       (gxc#__apply-subst-object-refs__%
                                        #f
                                        _g347159_
                                        _g347160_
                                        _g347161_
                                        _g347162_
                                        _g347163_)))))
                            ((or (##eq? (##car _g347170_) '#!key)
                                 (##eq? (##car _g347170_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347165_
                                      _g347164_
                                      _g347167_))
                            (else (_g347168_ (##cdr _g347170_) _g347170_))))
                    (##apply gxc#__apply-subst-object-refs__%
                             _g347165_
                             (symbolic-table-ref
                              _g347165_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347165_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g347165_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347165_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g347165_
                              'classes:
                              absent-value)
                             (if (##eq? _g347167_ '#!missing-argument)
                                 _g347166_
                                 (##cons _g347167_ _g347166_)))))))
      _g347164_))
  (define gxc#__apply-subst-object-refs
    (lambda _%$%args344998345096%_
      (gxc#__apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args344998345096%_)))
  (define gxc#apply-subst-object-refs__%
    (lambda (_%@@keywords344930%_
             _%$%receiver344923344931%_
             _%$%klass344924344932%_
             _%$%methods344925344933%_
             _%$%slots344926344934%_
             _%$%classes344927344935%_
             _%stx344936%_)
      (let* ((_%receiver344939%_
              (if (eq? _%$%receiver344923344931%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344923344931%_))
             (_%klass344941%_
              (if (eq? _%$%klass344924344932%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass344924344932%_))
             (_%methods344943%_
              (if (eq? _%$%methods344925344933%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344925344933%_))
             (_%slots344945%_
              (if (eq? _%$%slots344926344934%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344926344934%_))
             (_%classes344947%_
              (if (eq? _%$%classes344927344935%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344927344935%_))
             (_%methods344961%_
              (let ((_g347058_ _%methods344943%_))
                (if (##structure-direct-instance-of? _g347058_ 'HashTable::t)
                    _g347058_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347058_)))))
             (_%slots344966%_
              (let ((_g347059_ _%slots344945%_))
                (if (##structure-direct-instance-of? _g347059_ 'HashTable::t)
                    _g347059_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347059_)))))
             (_%classes344969%_
              (let ((_g347060_ _%classes344947%_))
                (if (##structure-direct-instance-of? _g347060_ 'HashTable::t)
                    _g347060_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g347060_))))))
        (gxc#__apply-subst-object-refs__%
         '#f
         _%receiver344939%_
         _%klass344941%_
         _%methods344961%_
         _%slots344966%_
         _%classes344969%_
         _%stx344936%_))))
  (define gxc#apply-subst-object-refs__@
    (letrec ((_g347179_
              (lambda (_g347180_
                       #!optional
                       (_g347182_ '#!missing-argument)
                       #!rest
                       _g347181_)
                (if (##vector? _g347180_)
                    (let _g347183_ ((_g347185_ _g347182_) (_g347186_ #f))
                      (cond ((##not (##pair? _g347185_))
                             (##apply gxc#apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g347182_))
                            ((##keyword? (##car _g347185_))
                             (let _g347184_ ((_g347185_ _g347185_)
                                             (_g347174_ absent-value)
                                             (_g347175_ absent-value)
                                             (_g347176_ absent-value)
                                             (_g347177_ absent-value)
                                             (_g347178_ absent-value))
                               (if (##pair? _g347185_)
                                   (let ((_g347187_ (##car _g347185_))
                                         (_g347188_ (##cdr _g347185_)))
                                     (cond ((##not (##pair? _g347188_))
                                            (##apply keyword-dispatch
                                                     _g347180_
                                                     _g347179_
                                                     _g347182_))
                                           ((and (##eq? _g347187_ 'receiver:)
                                                 (##eq? _g347174_
                                                        absent-value))
                                            (_g347184_
                                             (##cdr _g347188_)
                                             (##car _g347188_)
                                             _g347175_
                                             _g347176_
                                             _g347177_
                                             _g347178_))
                                           ((and (##eq? _g347187_ 'klass:)
                                                 (##eq? _g347175_
                                                        absent-value))
                                            (_g347184_
                                             (##cdr _g347188_)
                                             _g347174_
                                             (##car _g347188_)
                                             _g347176_
                                             _g347177_
                                             _g347178_))
                                           ((and (##eq? _g347187_ 'methods:)
                                                 (##eq? _g347176_
                                                        absent-value))
                                            (_g347184_
                                             (##cdr _g347188_)
                                             _g347174_
                                             _g347175_
                                             (##car _g347188_)
                                             _g347177_
                                             _g347178_))
                                           ((and (##eq? _g347187_ 'slots:)
                                                 (##eq? _g347177_
                                                        absent-value))
                                            (_g347184_
                                             (##cdr _g347188_)
                                             _g347174_
                                             _g347175_
                                             _g347176_
                                             (##car _g347188_)
                                             _g347178_))
                                           ((and (##eq? _g347187_ 'classes:)
                                                 (##eq? _g347178_
                                                        absent-value))
                                            (_g347184_
                                             (##cdr _g347188_)
                                             _g347174_
                                             _g347175_
                                             _g347176_
                                             _g347177_
                                             (##car _g347188_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g347180_
                                                     _g347179_
                                                     _g347182_))))
                                   (if _g347186_
                                       (begin
                                         (##set-cdr! _g347186_ '())
                                         (##apply gxc#apply-subst-object-refs__%
                                                  #f
                                                  _g347174_
                                                  _g347175_
                                                  _g347176_
                                                  _g347177_
                                                  _g347178_
                                                  _g347182_))
                                       (gxc#apply-subst-object-refs__%
                                        #f
                                        _g347174_
                                        _g347175_
                                        _g347176_
                                        _g347177_
                                        _g347178_)))))
                            ((or (##eq? (##car _g347185_) '#!key)
                                 (##eq? (##car _g347185_) '#!rest))
                             (##apply keyword-dispatch
                                      _g347180_
                                      _g347179_
                                      _g347182_))
                            (else (_g347183_ (##cdr _g347185_) _g347185_))))
                    (##apply gxc#apply-subst-object-refs__%
                             _g347180_
                             (symbolic-table-ref
                              _g347180_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g347180_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g347180_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g347180_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g347180_
                              'classes:
                              absent-value)
                             (if (##eq? _g347182_ '#!missing-argument)
                                 _g347181_
                                 (##cons _g347182_ _g347181_)))))))
      _g347179_))
  (define gxc#apply-subst-object-refs
    (lambda _%$%args344928344989%_
      (gxc#apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args344928344989%_)))
  (define gxc#generate-method-specializers-define-values%
    (lambda (_%self341044%_ _%stx341045%_)
      (letrec ((_%rich-lambda-body341047%_
                (lambda (_%expr344849%_)
                  (let* ((_%__stx345813345814%_ _%expr344849%_)
                         (_%$%g344852344868%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx345813345814%_)))))
                    (let ((_%__kont345815345816%_
                           (lambda (_%$%g344854344904%_) _%$%g344854344904%_))
                          (_%__kont345817345818%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx345813345814%_))
                          (let ((_%$%e344855344880%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx345813345814%_))))
                            (let ((_%$%tl344857344885%_
                                   (##cdr _%$%e344855344880%_))
                                  (_%$%hd344856344883%_
                                   (##car _%$%e344855344880%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd344856344883%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd344856344883%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl344857344885%_))
                                          (let ((_%$%e344858344888%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl344857344885%_))))
                                            (let ((_%$%tl344860344893%_
                                                   (##cdr _%$%e344858344888%_))
                                                  (_%$%hd344859344891%_
                                                   (##car _%$%e344858344888%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd344859344891%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '@rich-lambda
                                                         _%$%hd344859344891%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl344860344893%_))
                                                          (let ((_%$%e344861344896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl344860344893%_))))
                    (let ((_%$%tl344863344901%_ (##cdr _%$%e344861344896%_))
                          (_%$%hd344862344899%_ (##car _%$%e344861344896%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl344863344901%_))
                          (_%__kont345815345816%_ _%$%hd344862344899%_)
                          (_%__kont345817345818%_))))
                  (_%__kont345817345818%_))
              (_%__kont345817345818%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont345817345818%_))))
                                          (_%__kont345817345818%_))
                                      (_%__kont345817345818%_))
                                  (_%__kont345817345818%_))))
                          (_%__kont345817345818%_))))))
               (_%wrap-rich-lambda341048%_
                (lambda (_%expr344847%_)
                  (let ((__tmp347189
                         (cons '%#begin-annotation
                               (cons '@rich-lambda
                                     (cons _%expr344847%_ '())))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp347189
                     _%stx341045%_))))
               (_%generate-method-bind341049%_
                (lambda (_%$klass344840%_
                         _%$method-table344841%_
                         _%id344842%_
                         _%$id344843%_)
                  (let ((_%$tmp344845%_
                         (let ((__tmp347190 (##gensym '__method)))
                           (##fast-call make-symbol__0 __tmp347190))))
                    (cons (cons _%$id344843%_ '())
                          (cons (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons 'make-promise '()))
                                            (cons (cons '%#lambda
                                                        (cons '()
                                                              (cons (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons (cons (cons _%$tmp344845%_ '())
                                                    (cons (cons '%#call
                                                                (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons 'symbolic-table-ref '()))
                              (cons (cons '%#ref
                                          (cons _%$method-table344841%_ '()))
                                    (cons (cons '%#quote
                                                (cons _%id344842%_ '()))
                                          (cons (cons '%#quote (cons '#f '()))
                                                '())))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())
                                        (cons (cons '%#if
                                                    (cons (cons '%#ref
                                                                (cons _%$tmp344845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (cons (cons '%#ref (cons _%$tmp344845%_ '()))
                        (cons (cons '%#call
                                    (cons (cons '%#ref (cons 'error '()))
                                          (cons (cons '%#quote
                                                      (cons '"Missing method"
                                                            '()))
                                                (cons (cons '%#quote
                                                            (cons _%id344842%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-slot-bind341050%_
                (lambda (_%$klass344834%_ _%id344835%_ _%$id344836%_)
                  (let ((_%$tmp344838%_
                         (let ((__tmp347191 (##gensym '__slot)))
                           (##fast-call make-symbol__0 __tmp347191))))
                    (cons (cons _%$id344836%_ '())
                          (cons (cons '%#let-values
                                      (cons (cons (cons (cons _%$tmp344838%_
                                                              '())
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'class-slot-offset '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass344834%_ '()))
                                        (cons (cons '%#quote
                                                    (cons _%id344835%_ '()))
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())
                                            (cons (cons '%#if
                                                        (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tmp344838%_ '()))
                      (cons (cons '%#ref (cons _%$tmp344838%_ '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref (cons 'error '()))
                                              (cons (cons '%#quote
                                                          (cons '"Unknown slot"
                                                                '()))
                                                    (cons (cons '%#quote
                                                                (cons _%id344835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-specializer-def341051%_
                (lambda (_%id344830%_
                         _%specializer-id344831%_
                         _%specializer-impl344832%_)
                  (let ((__tmp347192
                         (cons '%#begin
                               (cons _%stx341045%_
                                     (cons (let ((__tmp347193
                                                  (cons '%#define-values
                                                        (cons (cons _%specializer-id344831%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons _%specializer-impl344832%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#xform-wrap-source
                                              __tmp347193
                                              _%stx341045%_))
                                           (cons (let ((__tmp347194
                                                        (cons '%#call
                                                              (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons 'bind-specializer! '()))
                            (cons (cons '%#ref (cons _%id344830%_ '()))
                                  (cons (cons '%#ref
                                              (cons _%specializer-id344831%_
                                                    '()))
                                        '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp347194
                                                    _%stx341045%_))
                                                 '()))))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp347192
                     _%stx341045%_)))))
        (let* ((_%__stx345935345936%_ _%stx341045%_)
               (_%$%g341054341074%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx345935345936%_)))))
          (let ((_%__kont345937345938%_
                 (lambda (_%$%g341056341118%_ _%$%g341057341119%_)
                   (let ((_%rich-body341138%_
                          (let ()
                            (declare (not safe))
                            (_%rich-lambda-body341047%_ _%$%g341056341118%_)))
                         (_%method-calls341139%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%slot-refs341140%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%required-classes341141%_
                          (let () (declare (not safe)) (make-hash-table-eq))))
                     (letrec ((_%specialize-body341143%_
                               (lambda (_%body344781%_
                                        _%receiver344782%_
                                        _%klass344783%_)
                                 (map (lambda (_%$%g344784344786%_)
                                        (let* ((_%stx344789%_
                                                _%$%g344784344786%_)
                                               (_%receiver344792%_
                                                _%receiver344782%_)
                                               (_%klass344795%_
                                                _%klass344783%_)
                                               (_%methods344798%_
                                                _%method-calls341139%_)
                                               (_%slots344801%_
                                                _%slot-refs341140%_)
                                               (_%classes344804%_
                                                _%required-classes341141%_)
                                               (_%methods344808%_
                                                _%methods344798%_)
                                               (_%slots344820%_
                                                _%slots344801%_)
                                               (_%classes344823%_
                                                _%classes344804%_))
                                          (gxc#__apply-subst-object-refs__%
                                           '#f
                                           _%receiver344792%_
                                           _%klass344795%_
                                           _%methods344808%_
                                           _%slots344820%_
                                           _%classes344823%_
                                           _%stx344789%_)))
                                      _%body344781%_)))
                              (_%generate-specializer-impl341144%_
                               (lambda (_%$klass344752%_
                                        _%$method-table344753%_
                                        _%methods-bind344754%_
                                        _%slots-bind344755%_
                                        _%impl344756%_)
                                 (let* ((_%body344779%_
                                         (let ((__tmp347197
                                                (lambda (_%owner344758%_
                                                         _%next344759%_)
                                                  (cons '%#if
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'subclass? '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass344752%_ '()))
                                        (cons (cons '%#ref
                                                    (cons _%owner344758%_ '()))
                                              '()))))
                      (cons _%next344759%_
                            (cons (cons '%#ref (cons _%$%g341057341119%_ '()))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp347196
                                                (cons '%#let-values
                                                      (cons (append _%methods-bind344754%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%slots-bind344755%_)
                    (cons _%impl344756%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp347195
                                                (let ((_%h344767%_
                                                       _%required-classes341141%_))
                                                  (##fast-call
                                                   __hash-keys
                                                   _%h344767%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp347197
                                            __tmp347196
                                            __tmp347195)))
                                        (__tmp347198
                                         (cons '%#lambda
                                               (cons (cons _%$klass344752%_
                                                           (cons _%$method-table344753%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body344779%_
                                                           '())))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp347198
                                    _%stx341045%_))))
                              (_%no-specializer?341145%_
                               (lambda ()
                                 (if (##fxzero?
                                      (let ((_%h344723%_
                                             _%method-calls341139%_))
                                        (##fast-call
                                         __hash-length
                                         _%h344723%_)))
                                     (##fxzero?
                                      (let ((_%h344740%_ _%slot-refs341140%_))
                                        (##fast-call
                                         __hash-length
                                         _%h344740%_)))
                                     '#f))))
                       (if (let ()
                             (##fast-call
                              gxc#lambda-expr?
                              _%$%g341056341118%_))
                           (let* ((_%__stx345849345850%_ _%$%g341056341118%_)
                                  (_%$%g341529341547%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx345849345850%_)))))
                             (let ((_%__kont345851345852%_
                                    (lambda (_%$%g341531341583%_
                                             _%$%g341532341584%_
                                             _%$%g341533341585%_)
                                      (let ((_%receiver341605%_
                                             (let ((_%$e341602%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%g341531341583%_))))
                                               (if _%$e341602%_
                                                   _%$e341602%_
                                                   _%$%g341533341585%_))))
                                        (for-each
                                         (lambda (_%$%g341606341608%_)
                                           (let* ((_%stx341611%_
                                                   _%$%g341606341608%_)
                                                  (_%receiver341614%_
                                                   _%receiver341605%_)
                                                  (_%methods341617%_
                                                   _%method-calls341139%_)
                                                  (_%slots341620%_
                                                   _%slot-refs341140%_)
                                                  (_%methods341624%_
                                                   _%methods341617%_)
                                                  (_%slots341635%_
                                                   _%slots341620%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver341614%_
                                              _%methods341624%_
                                              _%slots341635%_
                                              _%stx341611%_)))
                                         _%$%g341531341583%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (_%no-specializer?341145%_))
                                            _%stx341045%_
                                            (let* ((_%specializer-id341645%_
                                                    (let* ((_%id341639%_
                                                            (let ((__tmp347199
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%g341057341119%_))))
                      (declare (not safe))
                      (make-symbol__1 __tmp347199 '"::specialize")))
                   (_%specializer-id341642%_
                    (let ((__tmp347200
                           (let () (##fast-call gx#stx-source _%stx341045%_))))
                      (##fast-call
                       gx#core-quote-syntax__1
                       _%id341639%_
                       __tmp347200))))
              (let ()
                (##fast-call
                 gxc#compile-bind-runtime!
                 _%specializer-id341642%_))
              _%specializer-id341642%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$klass341647%_
                                                    (let ((__tmp347201
                                                           (##gensym
                                                            '__klass)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp347201)))
                                                   (_%$method-table341649%_
                                                    (let ((__tmp347202
                                                           (##gensym
                                                            '__method-table)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp347202)))
                                                   (_%methods341671%_
                                                    (let ((_%h341659%_
                                                           _%method-calls341139%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h341659%_)))
                                                   (_%$methods341675%_
                                                    (map (lambda (_%id341673%_)
                                                           (let ((__tmp347203
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id341673%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp347203)))
                 _%methods341671%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_341732%_
                                                    (for-each
                                                     (lambda (_%$%g341676341679%_
                                                              _%$%g341677341681%_)
                                                       (let* ((_%h341692%_
                                                               _%method-calls341139%_)
                                                              (_%key341695%_
                                                               _%$%g341676341679%_)
                                                              (_%value341698%_
                                                               _%$%g341677341681%_)
                                                              (_%key341720%_
                                                               (let ((_%owner341712%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h341692%_)
                             (_%candidate341714%_ _%key341695%_))
                         _%candidate341714%_))
                      (_%value341730%_
                       (let ((_%owner341722%_ _%h341692%_)
                             (_%candidate341724%_ _%value341698%_))
                         _%candidate341724%_)))
                 (##fast-call
                  __hash-put!
                  _%h341692%_
                  _%key341720%_
                  _%value341730%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%methods341671%_
                                                     _%$methods341675%_))
                                                   (_%methods-bind341743%_
                                                    (map (lambda (_%$%g341735341738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g341736341740%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-method-bind341049%_
                      _%$klass341647%_
                      _%$method-table341649%_
                      _%$%g341735341738%_
                      _%$%g341736341740%_)))
                 _%methods341671%_
                 _%$methods341675%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%slots341763%_
                                                    (let ((_%h341751%_
                                                           _%slot-refs341140%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h341751%_)))
                                                   (_%$slots341767%_
                                                    (map (lambda (_%id341765%_)
                                                           (let ((__tmp347204
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id341765%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp347204)))
                 _%slots341763%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_341824%_
                                                    (for-each
                                                     (lambda (_%$%g341768341771%_
                                                              _%$%g341769341773%_)
                                                       (let* ((_%h341784%_
                                                               _%slot-refs341140%_)
                                                              (_%key341787%_
                                                               _%$%g341768341771%_)
                                                              (_%value341790%_
                                                               _%$%g341769341773%_)
                                                              (_%key341812%_
                                                               (let ((_%owner341804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h341784%_)
                             (_%candidate341806%_ _%key341787%_))
                         _%candidate341806%_))
                      (_%value341822%_
                       (let ((_%owner341814%_ _%h341784%_)
                             (_%candidate341816%_ _%value341790%_))
                         _%candidate341816%_)))
                 (##fast-call
                  __hash-put!
                  _%h341784%_
                  _%key341812%_
                  _%value341822%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%slots341763%_
                                                     _%$slots341767%_))
                                                   (_%slots-bind341834%_
                                                    (map (lambda (_%$%g341826341829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g341827341831%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-slot-bind341050%_
                      _%$klass341647%_
                      _%$%g341826341829%_
                      _%$%g341827341831%_)))
                 _%slots341763%_
                 _%$slots341767%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-body341836%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%specialize-body341143%_
                                                       _%$%g341531341583%_
                                                       _%receiver341605%_
                                                       _%$klass341647%_)))
                                                   (_%specializer-impl341838%_
                                                    (let ((__tmp347205
                                                           (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons _%$%g341533341585%_ _%$%g341532341584%_)
                               _%specializer-body341836%_))))
              (##fast-call gxc#xform-wrap-source __tmp347205 _%stx341045%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-impl341840%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%generate-specializer-impl341144%_
                                                       _%$klass341647%_
                                                       _%$method-table341649%_
                                                       _%methods-bind341743%_
                                                       _%slots-bind341834%_
                                                       _%specializer-impl341838%_))))
                                              (let ((__tmp347207
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g341057341119%_)))
                                                    (__tmp347206
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%specializer-id341645%_))))
                                                (declare (not safe))
                                                (gxc#verbose
                                                 '"generate method specializer "
                                                 __tmp347207
                                                 '" => "
                                                 __tmp347206))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-specializer-def341051%_
                                                 _%$%g341057341119%_
                                                 _%specializer-id341645%_
                                                 _%specializer-impl341840%_)))))))
                                   (_%__kont345853345854%_
                                    (lambda () _%stx341045%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%__stx345849345850%_))
                                   (let ((_%$%e341534341559%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%__stx345849345850%_))))
                                     (let ((_%$%tl341536341564%_
                                            (##cdr _%$%e341534341559%_))
                                           (_%$%hd341535341562%_
                                            (##car _%$%e341534341559%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl341536341564%_))
                                           (let ((_%$%e341537341567%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl341536341564%_))))
                                             (let ((_%$%tl341539341572%_
                                                    (##cdr _%$%e341537341567%_))
                                                   (_%$%hd341538341570%_
                                                    (##car _%$%e341537341567%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd341538341570%_))
                                                   (let ((_%$%e341540341575%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd341538341570%_))))
                                                     (let ((_%$%tl341542341580%_
                                                            (##cdr _%$%e341540341575%_))
                                                           (_%$%hd341541341578%_
                                                            (##car _%$%e341540341575%_)))
                                                       (_%__kont345851345852%_
                                                        _%$%tl341539341572%_
                                                        _%$%tl341542341580%_
                                                        _%$%hd341541341578%_)))
                                                   (_%__kont345853345854%_))))
                                           (_%__kont345853345854%_))))
                                   (_%__kont345853345854%_))))
                           (if (let ()
                                 (##fast-call
                                  gxc#case-lambda-expr?
                                  _%$%g341056341118%_))
                               (let* ((_%$%g341847341866%_
                                       (lambda (_%$%g341848341863%_)
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g341848341863%_))))
                                      (_%$%g341846342312%_
                                       (lambda (_%$%g341848341869%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%g341848341869%_))
                                             (let ((_%$%e341850341871%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g341848341869%_))))
                                               (let ((_%$%hd341851341874%_
                                                      (##car _%$%e341850341871%_))
                                                     (_%$%tl341852341876%_
                                                      (##cdr _%$%e341850341871%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl341852341876%_))
                                                     (let ((_g347208_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice
                                                               _%$%tl341852341876%_
                                                               '0))))
                                                       (begin
                                                         #!void
                                                         (let ((_%$%target341853341879%_
                                                                (##values-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _g347208_
                         0))
                       (_%$%tl341855341881%_ (##values-ref _g347208_ 1)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl341855341881%_))
                       (letrec ((_%$%loop341856341884%_
                                 (lambda (_%$%hd341854341887%_
                                          _%$%clause341860341889%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd341854341887%_))
                                       (let ((_%$%e341857341891%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd341854341887%_))))
                                         (let ((_%$%lp-hd341858341894%_
                                                (##car _%$%e341857341891%_))
                                               (_%$%lp-tl341859341896%_
                                                (##cdr _%$%e341857341891%_)))
                                           (let ((__tmp347209
                                                  (cons _%$%lp-hd341858341894%_
                                                        _%$%clause341860341889%_)))
                                             (declare (not safe))
                                             (_%$%loop341856341884%_
                                              _%$%lp-tl341859341896%_
                                              __tmp347209))))
                                       (let ((_%$%clause341861341899%_
                                              (reverse _%$%clause341860341889%_)))
                                         (for-each
                                          (lambda (_%clause341915%_)
                                            (let* ((_%__stx345875345876%_
                                                    _%clause341915%_)
                                                   (_%$%g341918341933%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx345875345876%_)))))
                                              (let ((_%__kont345877345878%_
                                                     (lambda (_%$%g341920341961%_
                                                              _%$%g341921341962%_
                                                              _%$%g341922341963%_)
                                                       (let ((_%receiver341982%_
                                                              (let ((_%$e341979%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gxc#apply-extract-receiver
                              (cons (let ()
                                      (##fast-call
                                       gx#datum->syntax__0
                                       '#f
                                       '%#begin))
                                    _%$%g341920341961%_))))
                        (if _%$e341979%_ _%$e341979%_ _%$%g341922341963%_))))
                 (for-each
                  (lambda (_%$%g341983341985%_)
                    (let* ((_%stx341988%_ _%$%g341983341985%_)
                           (_%receiver341991%_ _%receiver341982%_)
                           (_%methods341994%_ _%method-calls341139%_)
                           (_%slots341997%_ _%slot-refs341140%_)
                           (_%methods342001%_ _%methods341994%_)
                           (_%slots342012%_ _%slots341997%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver341991%_
                       _%methods342001%_
                       _%slots342012%_
                       _%stx341988%_)))
                  _%$%g341920341961%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345879345880%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx345875345876%_))
                                                    (let ((_%$%e341923341945%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx345875345876%_))))
                                                      (let ((_%$%tl341925341950%_
                                                             (##cdr _%$%e341923341945%_))
                                                            (_%$%hd341924341948%_
                                                             (##car _%$%e341923341945%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd341924341948%_))
                                                            (let ((_%$%e341926341953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd341924341948%_))))
                      (let ((_%$%tl341928341958%_ (##cdr _%$%e341926341953%_))
                            (_%$%hd341927341956%_ (##car _%$%e341926341953%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont345877345878%_
                           _%$%tl341925341950%_
                           _%$%tl341928341958%_
                           _%$%hd341927341956%_))))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))))
                                          (let ((__tmp347210
                                                 (lambda (_%$%g342018342021%_
                                                          _%$%g342019342023%_)
                                                   (cons _%$%g342018342021%_
                                                         _%$%g342019342023%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp347210
                                             '()
                                             _%$%clause341861341899%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%no-specializer?341145%_))
                                             _%stx341045%_
                                             (let* ((_%specializer-id342032%_
                                                     (let* ((_%id342026%_
                                                             (let ((__tmp347211
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%g341057341119%_))))
                       (declare (not safe))
                       (make-symbol__1 __tmp347211 '"::specialize")))
                    (_%specializer-id342029%_
                     (let ((__tmp347212
                            (let ()
                              (##fast-call gx#stx-source _%stx341045%_))))
                       (##fast-call
                        gx#core-quote-syntax__1
                        _%id342026%_
                        __tmp347212))))
               (let ()
                 (##fast-call
                  gxc#compile-bind-runtime!
                  _%specializer-id342029%_))
               _%specializer-id342029%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$klass342034%_
                                                     (let ((__tmp347213
                                                            (##gensym
                                                             '__klass)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp347213)))
                                                    (_%$method-table342036%_
                                                     (let ((__tmp347214
                                                            (##gensym
                                                             '__method-table)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp347214)))
                                                    (_%methods342058%_
                                                     (let ((_%h342046%_
                                                            _%method-calls341139%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h342046%_)))
                                                    (_%$methods342062%_
                                                     (map (lambda (_%id342060%_)
                                                            (let ((__tmp347215
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id342060%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp347215)))
                  _%methods342058%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_342119%_
                                                     (for-each
                                                      (lambda (_%$%g342063342066%_
                                                               _%$%g342064342068%_)
                                                        (let* ((_%h342079%_
                                                                _%method-calls341139%_)
                                                               (_%key342082%_
                                                                _%$%g342063342066%_)
                                                               (_%value342085%_
                                                                _%$%g342064342068%_)
                                                               (_%key342107%_
                                                                (let ((_%owner342099%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h342079%_)
                              (_%candidate342101%_ _%key342082%_))
                          _%candidate342101%_))
                       (_%value342117%_
                        (let ((_%owner342109%_ _%h342079%_)
                              (_%candidate342111%_ _%value342085%_))
                          _%candidate342111%_)))
                  (##fast-call
                   __hash-put!
                   _%h342079%_
                   _%key342107%_
                   _%value342117%_)))
              _%methods342058%_
              _%$methods342062%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%methods-bind342130%_
                                                     (map (lambda (_%$%g342122342125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g342123342127%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-method-bind341049%_
                       _%$klass342034%_
                       _%$method-table342036%_
                       _%$%g342122342125%_
                       _%$%g342123342127%_)))
                  _%methods342058%_
                  _%$methods342062%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots342150%_
                                                     (let ((_%h342138%_
                                                            _%slot-refs341140%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h342138%_)))
                                                    (_%$slots342154%_
                                                     (map (lambda (_%id342152%_)
                                                            (let ((__tmp347216
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id342152%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp347216)))
                  _%slots342150%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_342211%_
                                                     (for-each
                                                      (lambda (_%$%g342155342158%_
                                                               _%$%g342156342160%_)
                                                        (let* ((_%h342171%_
                                                                _%slot-refs341140%_)
                                                               (_%key342174%_
                                                                _%$%g342155342158%_)
                                                               (_%value342177%_
                                                                _%$%g342156342160%_)
                                                               (_%key342199%_
                                                                (let ((_%owner342191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h342171%_)
                              (_%candidate342193%_ _%key342174%_))
                          _%candidate342193%_))
                       (_%value342209%_
                        (let ((_%owner342201%_ _%h342171%_)
                              (_%candidate342203%_ _%value342177%_))
                          _%candidate342203%_)))
                  (##fast-call
                   __hash-put!
                   _%h342171%_
                   _%key342199%_
                   _%value342209%_)))
              _%slots342150%_
              _%$slots342154%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots-bind342221%_
                                                     (map (lambda (_%$%g342213342216%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g342214342218%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-slot-bind341050%_
                       _%$klass342034%_
                       _%$%g342213342216%_
                       _%$%g342214342218%_)))
                  _%slots342150%_
                  _%$slots342154%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-clauses342305%_
                                                     (map (lambda (_%clause342223%_)
                                                            (let* ((_%__stx345895345896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%clause342223%_)
                           (_%$%g342226342241%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx345895345896%_)))))
                      (let ((_%__kont345897345898%_
                             (lambda (_%$%g342228342269%_
                                      _%$%g342229342270%_
                                      _%$%g342230342271%_)
                               (let* ((_%receiver342290%_
                                       (let ((_%$e342287%_
                                              (gxc#apply-extract-receiver
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#begin))
                                                     _%$%g342228342269%_))))
                                         (if _%$e342287%_
                                             _%$e342287%_
                                             _%$%g342230342271%_)))
                                      (_%body342292%_
                                       (let ()
                                         (declare (not safe))
                                         (_%specialize-body341143%_
                                          _%$%g342228342269%_
                                          _%receiver342290%_
                                          _%$klass342034%_))))
                                 (cons (cons _%$%g342230342271%_
                                             _%$%g342229342270%_)
                                       _%body342292%_))))
                            (_%__kont345899345900%_
                             (lambda () _%clause342223%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx345895345896%_))
                            (let ((_%$%e342231342253%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx345895345896%_))))
                              (let ((_%$%tl342233342258%_
                                     (##cdr _%$%e342231342253%_))
                                    (_%$%hd342232342256%_
                                     (##car _%$%e342231342253%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd342232342256%_))
                                    (let ((_%$%e342234342261%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd342232342256%_))))
                                      (let ((_%$%tl342236342266%_
                                             (##cdr _%$%e342234342261%_))
                                            (_%$%hd342235342264%_
                                             (##car _%$%e342234342261%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont345897345898%_
                                           _%$%tl342233342258%_
                                           _%$%tl342236342266%_
                                           _%$%hd342235342264%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont345899345900%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont345899345900%_))))))
                  (let ((__tmp347217
                         (lambda (_%$%g342297342300%_ _%$%g342298342302%_)
                           (cons _%$%g342297342300%_ _%$%g342298342302%_))))
                    (##fast-call
                     foldr__0
                     __tmp347217
                     '()
                     _%$%clause341861341899%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl342307%_
                                                     (let ((__tmp347218
                                                            (cons '%#case-lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%specializer-clauses342305%_)))
               (##fast-call gxc#xform-wrap-source __tmp347218 _%stx341045%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl342309%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%generate-specializer-impl341144%_
                                                        _%$klass342034%_
                                                        _%$method-table342036%_
                                                        _%methods-bind342130%_
                                                        _%slots-bind342221%_
                                                        _%specializer-impl342307%_))))
                                               (let ((__tmp347220
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g341057341119%_)))
                                                     (__tmp347219
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%specializer-id342032%_))))
                                                 (declare (not safe))
                                                 (gxc#verbose
                                                  '"generate method specializer "
                                                  __tmp347220
                                                  '" => "
                                                  __tmp347219))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%generate-specializer-def341051%_
                                                  _%$%g341057341119%_
                                                  _%specializer-id342032%_
                                                  _%specializer-impl342309%_)))))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop341856341884%_
                            _%$%target341853341879%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g341847341866%_ _%$%g341848341869%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341847341866%_
                                                        _%$%g341848341869%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g341847341866%_
                                                _%$%g341848341869%_))))))
                                 (declare (not safe))
                                 (_%$%g341846342312%_ _%$%g341056341118%_))
                               (if (and _%rich-body341138%_
                                        (let ()
                                          (##fast-call
                                           gxc#opt-lambda-expr?
                                           _%rich-body341138%_)))
                                   (let* ((_%$%g342316342346%_
                                           (lambda (_%$%g342317342343%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g342317342343%_))))
                                          (_%$%g342315343147%_
                                           (lambda (_%$%g342317342349%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g342317342349%_))
                                                 (let ((_%$%e342321342351%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g342317342349%_))))
                                                   (let ((_%$%hd342322342354%_
                                                          (##car _%$%e342321342351%_))
                                                         (_%$%tl342323342356%_
                                                          (##cdr _%$%e342321342351%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl342323342356%_))
                                                         (let ((_%$%e342324342359%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl342323342356%_))))
                   (let ((_%$%hd342325342362%_ (##car _%$%e342324342359%_))
                         (_%$%tl342326342364%_ (##cdr _%$%e342324342359%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd342325342362%_))
                         (let ((_%$%e342327342367%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd342325342362%_))))
                           (let ((_%$%hd342328342370%_
                                  (##car _%$%e342327342367%_))
                                 (_%$%tl342329342372%_
                                  (##cdr _%$%e342327342367%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd342328342370%_))
                                 (let ((_%$%e342330342375%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd342328342370%_))))
                                   (let ((_%$%hd342331342378%_
                                          (##car _%$%e342330342375%_))
                                         (_%$%tl342332342380%_
                                          (##cdr _%$%e342330342375%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd342331342378%_))
                                         (let ((_%$%e342333342383%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd342331342378%_))))
                                           (let ((_%$%hd342334342386%_
                                                  (##car _%$%e342333342383%_))
                                                 (_%$%tl342335342388%_
                                                  (##cdr _%$%e342333342383%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl342335342388%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl342332342380%_))
                                                     (let ((_%$%e342336342391%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl342332342380%_))))
                                                       (let ((_%$%hd342337342394%_
                                                              (##car _%$%e342336342391%_))
                                                             (_%$%tl342338342396%_
                                                              (##cdr _%$%e342336342391%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl342338342396%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl342329342372%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl342326342364%_))
                             (let ((_%$%e342339342399%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl342326342364%_))))
                               (let ((_%$%hd342340342402%_
                                      (##car _%$%e342339342399%_))
                                     (_%$%tl342341342404%_
                                      (##cdr _%$%e342339342399%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl342341342404%_))
                                     (let ()
                                       (let* ((_%$%g342433342451%_
                                               (lambda (_%$%g342434342448%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g342434342448%_))))
                                              (_%$%g342432342535%_
                                               (lambda (_%$%g342434342454%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g342434342454%_))
                                                     (let ((_%$%e342438342456%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g342434342454%_))))
                                                       (let ((_%$%hd342439342459%_
                                                              (##car _%$%e342438342456%_))
                                                             (_%$%tl342440342461%_
                                                              (##cdr _%$%e342438342456%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl342440342461%_))
                                                             (let ((_%$%e342441342464%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl342440342461%_))))
                       (let ((_%$%hd342442342467%_ (##car _%$%e342441342464%_))
                             (_%$%tl342443342469%_
                              (##cdr _%$%e342441342464%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd342442342467%_))
                             (let ((_%$%e342444342472%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd342442342467%_))))
                               (let ((_%$%hd342445342475%_
                                      (##car _%$%e342444342472%_))
                                     (_%$%tl342446342477%_
                                      (##cdr _%$%e342444342472%_)))
                                 (let ((_%receiver342501%_
                                        (let ((_%$e342498%_
                                               (gxc#apply-extract-receiver
                                                (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#begin))
                                                      _%$%tl342443342469%_))))
                                          (if _%$e342498%_
                                              _%$e342498%_
                                              _%$%hd342445342475%_))))
                                   (for-each
                                    (lambda (_%$%g342502342504%_)
                                      (let* ((_%stx342507%_
                                              _%$%g342502342504%_)
                                             (_%receiver342510%_
                                              _%receiver342501%_)
                                             (_%methods342513%_
                                              _%method-calls341139%_)
                                             (_%slots342516%_
                                              _%slot-refs341140%_)
                                             (_%methods342520%_
                                              _%methods342513%_)
                                             (_%slots342531%_ _%slots342516%_))
                                        (gxc#__apply-collect-object-refs__%
                                         '#f
                                         _%receiver342510%_
                                         _%methods342520%_
                                         _%slots342531%_
                                         _%stx342507%_)))
                                    _%$%tl342443342469%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g342433342451%_ _%$%g342434342454%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g342433342451%_ _%$%g342434342454%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342433342451%_
                                                        _%$%g342434342454%_))))))
                                         (declare (not safe))
                                         (_%$%g342432342535%_
                                          _%$%hd342337342394%_))
                                       (let* ((_%$%g342538342557%_
                                               (lambda (_%$%g342539342554%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g342539342554%_))))
                                              (_%$%g342537342707%_
                                               (lambda (_%$%g342539342560%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g342539342560%_))
                                                     (let ((_%$%e342541342562%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g342539342560%_))))
                                                       (let ((_%$%hd342542342565%_
                                                              (##car _%$%e342541342562%_))
                                                             (_%$%tl342543342567%_
                                                              (##cdr _%$%e342541342562%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl342543342567%_))
                                                             (let ((_g347221_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice
                               _%$%tl342543342567%_
                               '0))))
                       (begin
                         #!void
                         (let ((_%$%target342544342570%_
                                (##values-ref _g347221_ 0))
                               (_%$%tl342546342572%_
                                (##values-ref _g347221_ 1)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl342546342572%_))
                               (letrec ((_%$%loop342547342575%_
                                         (lambda (_%$%hd342545342578%_
                                                  _%$%clause342551342580%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd342545342578%_))
                                               (let ((_%$%e342548342582%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd342545342578%_))))
                                                 (let ((_%$%lp-hd342549342585%_
                                                        (##car _%$%e342548342582%_))
                                                       (_%$%lp-tl342550342587%_
                                                        (##cdr _%$%e342548342582%_)))
                                                   (let ((__tmp347222
                                                          (cons _%$%lp-hd342549342585%_
                                                                _%$%clause342551342580%_)))
                                                     (declare (not safe))
                                                     (_%$%loop342547342575%_
                                                      _%$%lp-tl342550342587%_
                                                      __tmp347222))))
                                               (let ((_%$%clause342552342590%_
                                                      (reverse _%$%clause342551342580%_)))
                                                 (for-each
                                                  (lambda (_%clause342605%_)
                                                    (let* ((_%$%g342607342622%_
                                                            (lambda (_%$%g342608342619%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g342608342619%_))))
                   (_%$%g342606342697%_
                    (lambda (_%$%g342608342625%_)
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%g342608342625%_))
                          (let ((_%$%e342612342627%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%g342608342625%_))))
                            (let ((_%$%hd342613342630%_
                                   (##car _%$%e342612342627%_))
                                  (_%$%tl342614342632%_
                                   (##cdr _%$%e342612342627%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd342613342630%_))
                                  (let ((_%$%e342615342635%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd342613342630%_))))
                                    (let ((_%$%hd342616342638%_
                                           (##car _%$%e342615342635%_))
                                          (_%$%tl342617342640%_
                                           (##cdr _%$%e342615342635%_)))
                                      (let ((_%receiver342663%_
                                             (let ((_%$e342660%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%tl342614342632%_))))
                                               (if _%$e342660%_
                                                   _%$e342660%_
                                                   _%$%hd342616342638%_))))
                                        (for-each
                                         (lambda (_%$%g342664342666%_)
                                           (let* ((_%stx342669%_
                                                   _%$%g342664342666%_)
                                                  (_%receiver342672%_
                                                   _%receiver342663%_)
                                                  (_%methods342675%_
                                                   _%method-calls341139%_)
                                                  (_%slots342678%_
                                                   _%slot-refs341140%_)
                                                  (_%methods342682%_
                                                   _%methods342675%_)
                                                  (_%slots342693%_
                                                   _%slots342678%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver342672%_
                                              _%methods342682%_
                                              _%slots342693%_
                                              _%stx342669%_)))
                                         _%$%tl342614342632%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g342607342622%_
                                     _%$%g342608342625%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g342607342622%_ _%$%g342608342625%_))))))
              (declare (not safe))
              (_%$%g342606342697%_ _%clause342605%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp347223
                                                         (lambda (_%$%g342699342702%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g342700342704%_)
                   (cons _%$%g342699342702%_ _%$%g342700342704%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp347223
                                                     '()
                                                     _%$%clause342552342590%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop342547342575%_
                                    _%$%target342544342570%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342538342557%_ _%$%g342539342560%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g342538342557%_ _%$%g342539342560%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342538342557%_
                                                        _%$%g342539342560%_))))))
                                         (declare (not safe))
                                         (_%$%g342537342707%_
                                          _%$%hd342340342402%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (_%no-specializer?341145%_))
                                           _%stx341045%_
                                           (let* ((_%specializer-id342716%_
                                                   (let* ((_%id342710%_
                                                           (let ((__tmp347224
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let () (##fast-call gx#stx-e _%$%g341057341119%_))))
                     (declare (not safe))
                     (make-symbol__1 __tmp347224 '"::specialize")))
                  (_%specializer-id342713%_
                   (let ((__tmp347225
                          (let () (##fast-call gx#stx-source _%stx341045%_))))
                     (##fast-call
                      gx#core-quote-syntax__1
                      _%id342710%_
                      __tmp347225))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-bind-runtime!
                                                        _%specializer-id342713%_))
                                                     _%specializer-id342713%_))
                                                  (_%$klass342718%_
                                                   (let ((__tmp347226
                                                          (##gensym '__klass)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp347226)))
                                                  (_%$method-table342720%_
                                                   (let ((__tmp347227
                                                          (##gensym
                                                           '__method-table)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp347227)))
                                                  (_%methods342742%_
                                                   (let ((_%h342730%_
                                                          _%method-calls341139%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h342730%_)))
                                                  (_%$methods342746%_
                                                   (map (lambda (_%id342744%_)
                                                          (let ((__tmp347228
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id342744%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp347228)))
                _%methods342742%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_342803%_
                                                   (for-each
                                                    (lambda (_%$%g342747342750%_
                                                             _%$%g342748342752%_)
                                                      (let* ((_%h342763%_
                                                              _%method-calls341139%_)
                                                             (_%key342766%_
                                                              _%$%g342747342750%_)
                                                             (_%value342769%_
                                                              _%$%g342748342752%_)
                                                             (_%key342791%_
                                                              (let ((_%owner342783%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h342763%_)
                            (_%candidate342785%_ _%key342766%_))
                        _%candidate342785%_))
                     (_%value342801%_
                      (let ((_%owner342793%_ _%h342763%_)
                            (_%candidate342795%_ _%value342769%_))
                        _%candidate342795%_)))
                (##fast-call
                 __hash-put!
                 _%h342763%_
                 _%key342791%_
                 _%value342801%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%methods342742%_
                                                    _%$methods342746%_))
                                                  (_%methods-bind342814%_
                                                   (map (lambda (_%$%g342806342809%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g342807342811%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-method-bind341049%_
                     _%$klass342718%_
                     _%$method-table342720%_
                     _%$%g342806342809%_
                     _%$%g342807342811%_)))
                _%methods342742%_
                _%$methods342746%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%slots342834%_
                                                   (let ((_%h342822%_
                                                          _%slot-refs341140%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h342822%_)))
                                                  (_%$slots342838%_
                                                   (map (lambda (_%id342836%_)
                                                          (let ((__tmp347229
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id342836%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp347229)))
                _%slots342834%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_342895%_
                                                   (for-each
                                                    (lambda (_%$%g342839342842%_
                                                             _%$%g342840342844%_)
                                                      (let* ((_%h342855%_
                                                              _%slot-refs341140%_)
                                                             (_%key342858%_
                                                              _%$%g342839342842%_)
                                                             (_%value342861%_
                                                              _%$%g342840342844%_)
                                                             (_%key342883%_
                                                              (let ((_%owner342875%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h342855%_)
                            (_%candidate342877%_ _%key342858%_))
                        _%candidate342877%_))
                     (_%value342893%_
                      (let ((_%owner342885%_ _%h342855%_)
                            (_%candidate342887%_ _%value342861%_))
                        _%candidate342887%_)))
                (##fast-call
                 __hash-put!
                 _%h342855%_
                 _%key342883%_
                 _%value342893%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%slots342834%_
                                                    _%$slots342838%_))
                                                  (_%slots-bind342905%_
                                                   (map (lambda (_%$%g342897342900%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g342898342902%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-slot-bind341050%_
                     _%$klass342718%_
                     _%$%g342897342900%_
                     _%$%g342898342902%_)))
                _%slots342834%_
                _%$slots342838%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%specializer-lambda-expr342983%_
                                                   (let* ((_%$%g342907342925%_
                                                           (lambda (_%$%g342908342922%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g342908342922%_))))
                  (_%$%g342906342980%_
                   (lambda (_%$%g342908342928%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g342908342928%_))
                         (let ((_%$%e342912342930%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g342908342928%_))))
                           (let ((_%$%hd342913342933%_
                                  (##car _%$%e342912342930%_))
                                 (_%$%tl342914342935%_
                                  (##cdr _%$%e342912342930%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl342914342935%_))
                                 (let ((_%$%e342915342938%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl342914342935%_))))
                                   (let ((_%$%hd342916342941%_
                                          (##car _%$%e342915342938%_))
                                         (_%$%tl342917342943%_
                                          (##cdr _%$%e342915342938%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd342916342941%_))
                                         (let ((_%$%e342918342946%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd342916342941%_))))
                                           (let ((_%$%hd342919342949%_
                                                  (##car _%$%e342918342946%_))
                                                 (_%$%tl342920342951%_
                                                  (##cdr _%$%e342918342946%_)))
                                             (let* ((_%receiver342975%_
                                                     (let ((_%$e342972%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%tl342917342943%_))))
               (if _%$e342972%_ _%$e342972%_ _%$%hd342919342949%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body342977%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body341143%_
                                                        _%$%tl342917342943%_
                                                        _%receiver342975%_
                                                        _%$klass342718%_)))
                                                    (__tmp347230
                                                     (cons '%#lambda
                                                           (cons (cons _%$%hd342919342949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tl342920342951%_)
                         _%body342977%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#xform-wrap-source
                                                __tmp347230
                                                _%$%hd342337342394%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342907342925%_
                                            _%$%g342908342928%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342907342925%_
                                    _%$%g342908342928%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342907342925%_ _%$%g342908342928%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g342906342980%_
                                                      _%$%hd342337342394%_)))
                                                  (_%specializer-case-lambda-expr343140%_
                                                   (let* ((_%$%g342985343004%_
                                                           (lambda (_%$%g342986343001%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g342986343001%_))))
                  (_%$%g342984343137%_
                   (lambda (_%$%g342986343007%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g342986343007%_))
                         (let ((_%$%e342988343009%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g342986343007%_))))
                           (let ((_%$%hd342989343012%_
                                  (##car _%$%e342988343009%_))
                                 (_%$%tl342990343014%_
                                  (##cdr _%$%e342988343009%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair/null?
                                    _%$%tl342990343014%_))
                                 (let ((_g347231_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-split-splice
                                           _%$%tl342990343014%_
                                           '0))))
                                   (begin
                                     #!void
                                     (let ((_%$%target342991343017%_
                                            (##values-ref _g347231_ 0))
                                           (_%$%tl342993343019%_
                                            (##values-ref _g347231_ 1)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl342993343019%_))
                                           (letrec ((_%$%loop342994343022%_
                                                     (lambda (_%$%hd342992343025%_
                                                              _%$%clause342998343027%_)
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd342992343025%_))
                                                           (let ((_%$%e342995343029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd342992343025%_))))
                     (let ((_%$%lp-hd342996343032%_
                            (##car _%$%e342995343029%_))
                           (_%$%lp-tl342997343034%_
                            (##cdr _%$%e342995343029%_)))
                       (let ((__tmp347232
                              (cons _%$%lp-hd342996343032%_
                                    _%$%clause342998343027%_)))
                         (declare (not safe))
                         (_%$%loop342994343022%_
                          _%$%lp-tl342997343034%_
                          __tmp347232))))
                   (let* ((_%$%clause342999343037%_
                           (reverse _%$%clause342998343027%_))
                          (_%clauses343135%_
                           (map (lambda (_%clause343053%_)
                                  (let* ((_%__stx345915345916%_
                                          _%clause343053%_)
                                         (_%$%g343056343071%_
                                          (lambda ()
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx345915345916%_)))))
                                    (let ((_%__kont345917345918%_
                                           (lambda (_%$%g343058343099%_
                                                    _%$%g343059343100%_
                                                    _%$%g343060343101%_)
                                             (let* ((_%receiver343120%_
                                                     (let ((_%$e343117%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%g343058343099%_))))
               (if _%$e343117%_ _%$e343117%_ _%$%g343060343101%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body343122%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body341143%_
                                                        _%$%g343058343099%_
                                                        _%receiver343120%_
                                                        _%$klass342718%_))))
                                               (cons (cons _%$%g343060343101%_
                                                           _%$%g343059343100%_)
                                                     _%body343122%_))))
                                          (_%__kont345919345920%_
                                           (lambda () _%clause343053%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%__stx345915345916%_))
                                          (let ((_%$%e343061343083%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%__stx345915345916%_))))
                                            (let ((_%$%tl343063343088%_
                                                   (##cdr _%$%e343061343083%_))
                                                  (_%$%hd343062343086%_
                                                   (##car _%$%e343061343083%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd343062343086%_))
                                                  (let ((_%$%e343064343091%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd343062343086%_))))
                                                    (let ((_%$%tl343066343096%_
                                                           (##cdr _%$%e343064343091%_))
                                                          (_%$%hd343065343094%_
                                                           (##car _%$%e343064343091%_)))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont345917345918%_
                                                         _%$%tl343063343088%_
                                                         _%$%tl343066343096%_
                                                         _%$%hd343065343094%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont345919345920%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont345919345920%_))))))
                                (let ((__tmp347233
                                       (lambda (_%$%g343127343130%_
                                                _%$%g343128343132%_)
                                         (cons _%$%g343127343130%_
                                               _%$%g343128343132%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp347233
                                   '()
                                   _%$%clause342999343037%_))))
                          (__tmp347234
                           (cons '%#case-lambda _%clauses343135%_)))
                     (##fast-call
                      gxc#xform-wrap-source
                      __tmp347234
                      _%$%hd342340342402%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop342994343022%_
                                                _%$%target342991343017%_
                                                '())))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342985343004%_
                                              _%$%g342986343007%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342985343004%_
                                    _%$%g342986343007%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342985343004%_ _%$%g342986343007%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g342984343137%_
                                                      _%$%hd342340342402%_)))
                                                  (_%specializer-impl343142%_
                                                   (let ((__tmp347235
                                                          (cons '%#let-values
                                                                (cons (cons (cons (cons _%$%hd342334342386%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                '())
                                          (cons _%specializer-lambda-expr342983%_
                                                '()))
                                    '())
                              (cons _%specializer-case-lambda-expr343140%_
                                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      gxc#xform-wrap-source
                                                      __tmp347235
                                                      _%stx341045%_)))
                                                  (_%specializer-impl343144%_
                                                   (let ((__tmp347236
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%wrap-rich-lambda341048%_
                                                             _%specializer-impl343142%_))))
                                                     (declare (not safe))
                                                     (_%generate-specializer-impl341144%_
                                                      _%$klass342718%_
                                                      _%$method-table342720%_
                                                      _%methods-bind342814%_
                                                      _%slots-bind342905%_
                                                      __tmp347236))))
                                             (let ((__tmp347238
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g341057341119%_)))
                                                   (__tmp347237
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%specializer-id342716%_))))
                                               (declare (not safe))
                                               (gxc#verbose
                                                '"generate method specializer "
                                                __tmp347238
                                                '" => "
                                                __tmp347237))
                                             (let ()
                                               (declare (not safe))
                                               (_%generate-specializer-def341051%_
                                                _%$%g341057341119%_
                                                _%specializer-id342716%_
                                                _%specializer-impl343144%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g342316342346%_
                                        _%$%g342317342349%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g342316342346%_ _%$%g342317342349%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g342316342346%_ _%$%g342317342349%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g342316342346%_ _%$%g342317342349%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342316342346%_
                                                        _%$%g342317342349%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342316342346%_
                                                    _%$%g342317342349%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342316342346%_
                                            _%$%g342317342349%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342316342346%_
                                    _%$%g342317342349%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342316342346%_ _%$%g342317342349%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g342316342346%_ _%$%g342317342349%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342316342346%_
                                                    _%$%g342317342349%_))))))
                                     (declare (not safe))
                                     (_%$%g342315343147%_ _%rich-body341138%_))
                                   (if (and _%rich-body341138%_
                                            (let ()
                                              (##fast-call
                                               gxc#kw-lambda-expr?
                                               _%rich-body341138%_)))
                                       (let* ((_%$%g343151343204%_
                                               (lambda (_%$%g343152343201%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g343152343201%_))))
                                              (_%$%g343150344712%_
                                               (lambda (_%$%g343152343207%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g343152343207%_))
                                                     (let ((_%$%e343158343209%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g343152343207%_))))
                                                       (let ((_%$%hd343159343212%_
                                                              (##car _%$%e343158343209%_))
                                                             (_%$%tl343160343214%_
                                                              (##cdr _%$%e343158343209%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd343159343212%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#let-values
                            _%$%hd343159343212%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl343160343214%_))
                             (let ((_%$%e343161343217%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl343160343214%_))))
                               (let ((_%$%hd343162343220%_
                                      (##car _%$%e343161343217%_))
                                     (_%$%tl343163343222%_
                                      (##cdr _%$%e343161343217%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd343162343220%_))
                                     (let ((_%$%e343164343225%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd343162343220%_))))
                                       (let ((_%$%hd343165343228%_
                                              (##car _%$%e343164343225%_))
                                             (_%$%tl343166343230%_
                                              (##cdr _%$%e343164343225%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd343165343228%_))
                                             (let ((_%$%e343167343233%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd343165343228%_))))
                                               (let ((_%$%hd343168343236%_
                                                      (##car _%$%e343167343233%_))
                                                     (_%$%tl343169343238%_
                                                      (##cdr _%$%e343167343233%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd343168343236%_))
                                                     (let ((_%$%e343170343241%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd343168343236%_))))
                                                       (let ((_%$%hd343171343244%_
                                                              (##car _%$%e343170343241%_))
                                                             (_%$%tl343172343246%_
                                                              (##cdr _%$%e343170343241%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl343172343246%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl343169343238%_))
                         (let ((_%$%e343173343249%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl343169343238%_))))
                           (let ((_%$%hd343174343252%_
                                  (##car _%$%e343173343249%_))
                                 (_%$%tl343175343254%_
                                  (##cdr _%$%e343173343249%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd343174343252%_))
                                 (let ((_%$%e343176343257%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd343174343252%_))))
                                   (let ((_%$%hd343177343260%_
                                          (##car _%$%e343176343257%_))
                                         (_%$%tl343178343262%_
                                          (##cdr _%$%e343176343257%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd343177343260%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#let-values
                                                _%$%hd343177343260%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl343178343262%_))
                                                 (let ((_%$%e343179343265%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl343178343262%_))))
                                                   (let ((_%$%hd343180343268%_
                                                          (##car _%$%e343179343265%_))
                                                         (_%$%tl343181343270%_
                                                          (##cdr _%$%e343179343265%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd343180343268%_))
                                                         (let ((_%$%e343182343273%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd343180343268%_))))
                   (let ((_%$%hd343183343276%_ (##car _%$%e343182343273%_))
                         (_%$%tl343184343278%_ (##cdr _%$%e343182343273%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd343183343276%_))
                         (let ((_%$%e343185343281%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd343183343276%_))))
                           (let ((_%$%hd343186343284%_
                                  (##car _%$%e343185343281%_))
                                 (_%$%tl343187343286%_
                                  (##cdr _%$%e343185343281%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd343186343284%_))
                                 (let ((_%$%e343188343289%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd343186343284%_))))
                                   (let ((_%$%hd343189343292%_
                                          (##car _%$%e343188343289%_))
                                         (_%$%tl343190343294%_
                                          (##cdr _%$%e343188343289%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl343190343294%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl343187343286%_))
                                             (let ((_%$%e343191343297%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl343187343286%_))))
                                               (let ((_%$%hd343192343300%_
                                                      (##car _%$%e343191343297%_))
                                                     (_%$%tl343193343302%_
                                                      (##cdr _%$%e343191343297%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl343193343302%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl343184343278%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl343181343270%_))
                                                             (let ((_%$%e343194343305%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl343181343270%_))))
                       (let ((_%$%hd343195343308%_ (##car _%$%e343194343305%_))
                             (_%$%tl343196343310%_
                              (##cdr _%$%e343194343305%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl343196343310%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl343175343254%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl343166343230%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl343163343222%_))
                                         (let ((_%$%e343197343313%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl343163343222%_))))
                                           (let ((_%$%hd343198343316%_
                                                  (##car _%$%e343197343313%_))
                                                 (_%$%tl343199343318%_
                                                  (##cdr _%$%e343197343313%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl343199343318%_))
                                                 (let* ((_%$%g343365343427%_
                                                         (lambda (_%$%g343366343424%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g343366343424%_))))
                                                        (_%$%g343364344709%_
                                                         (lambda (_%$%g343366343430%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g343366343430%_))
                       (let ((_%$%e343372343432%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g343366343430%_))))
                         (let ((_%$%hd343373343435%_
                                (##car _%$%e343372343432%_))
                               (_%$%tl343374343437%_
                                (##cdr _%$%e343372343432%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd343373343435%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#lambda
                                      _%$%hd343373343435%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl343374343437%_))
                                       (let ((_%$%e343375343440%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl343374343437%_))))
                                         (let ((_%$%hd343376343443%_
                                                (##car _%$%e343375343440%_))
                                               (_%$%tl343377343445%_
                                                (##cdr _%$%e343375343440%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl343377343445%_))
                                               (let ((_%$%e343378343448%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl343377343445%_))))
                                                 (let ((_%$%hd343379343451%_
                                                        (##car _%$%e343378343448%_))
                                                       (_%$%tl343380343453%_
                                                        (##cdr _%$%e343378343448%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd343379343451%_))
                                                       (let ((_%$%e343381343456%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd343379343451%_))))
                 (let ((_%$%hd343382343459%_ (##car _%$%e343381343456%_))
                       (_%$%tl343383343461%_ (##cdr _%$%e343381343456%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd343382343459%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#call
                              _%$%hd343382343459%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl343383343461%_))
                               (let ((_%$%e343384343464%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl343383343461%_))))
                                 (let ((_%$%hd343385343467%_
                                        (##car _%$%e343384343464%_))
                                       (_%$%tl343386343469%_
                                        (##cdr _%$%e343384343464%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd343385343467%_))
                                       (let ((_%$%e343387343472%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd343385343467%_))))
                                         (let ((_%$%hd343388343475%_
                                                (##car _%$%e343387343472%_))
                                               (_%$%tl343389343477%_
                                                (##cdr _%$%e343387343472%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd343388343475%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#ref
                                                      _%$%hd343388343475%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl343389343477%_))
                                                       (let ((_%$%e343390343480%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl343389343477%_))))
                 (let ((_%$%hd343391343483%_ (##car _%$%e343390343480%_))
                       (_%$%tl343392343485%_ (##cdr _%$%e343390343480%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl343392343485%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl343386343469%_))
                           (let ((_%$%e343393343488%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl343386343469%_))))
                             (let ((_%$%hd343394343491%_
                                    (##car _%$%e343393343488%_))
                                   (_%$%tl343395343493%_
                                    (##cdr _%$%e343393343488%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd343394343491%_))
                                   (let ((_%$%e343396343496%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd343394343491%_))))
                                     (let ((_%$%hd343397343499%_
                                            (##car _%$%e343396343496%_))
                                           (_%$%tl343398343501%_
                                            (##cdr _%$%e343396343496%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd343397343499%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#ref
                                                  _%$%hd343397343499%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl343398343501%_))
                                                   (let ((_%$%e343399343504%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl343398343501%_))))
                                                     (let ((_%$%hd343400343507%_
                                                            (##car _%$%e343399343504%_))
                                                           (_%$%tl343401343509%_
                                                            (##cdr _%$%e343399343504%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl343401343509%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl343395343493%_))
                       (let ((_%$%e343402343512%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl343395343493%_))))
                         (let ((_%$%hd343403343515%_
                                (##car _%$%e343402343512%_))
                               (_%$%tl343404343517%_
                                (##cdr _%$%e343402343512%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd343403343515%_))
                               (let ((_%$%e343405343520%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd343403343515%_))))
                                 (let ((_%$%hd343406343523%_
                                        (##car _%$%e343405343520%_))
                                       (_%$%tl343407343525%_
                                        (##cdr _%$%e343405343520%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd343406343523%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd343406343523%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl343407343525%_))
                                               (let ((_%$%e343408343528%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl343407343525%_))))
                                                 (let ((_%$%hd343409343531%_
                                                        (##car _%$%e343408343528%_))
                                                       (_%$%tl343410343533%_
                                                        (##cdr _%$%e343408343528%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl343410343533%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl343404343517%_))
                                                           (if (fx>= (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gx#stx-length
                                _%$%tl343404343517%_))
                             '1)
                       (let ((_g347239_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice
                                 _%$%tl343404343517%_
                                 '1))))
                         (begin
                           #!void
                           (let ((_%$%target343411343536%_
                                  (##values-ref _g347239_ 0))
                                 (_%$%tl343413343538%_
                                  (##values-ref _g347239_ 1)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl343413343538%_))
                                 (let ((_%$%e343420343541%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl343413343538%_))))
                                   (let ((_%$%hd343421343544%_
                                          (##car _%$%e343420343541%_))
                                         (_%$%tl343422343546%_
                                          (##cdr _%$%e343420343541%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl343422343546%_))
                                         (letrec ((_%$%loop343414343549%_
                                                   (lambda (_%$%hd343412343552%_
                                                            _%$%kw-ref343418343554%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd343412343552%_))
                                                         (let ((_%$%e343415343556%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd343412343552%_))))
                   (let ((_%$%lp-hd343416343559%_ (##car _%$%e343415343556%_))
                         (_%$%lp-tl343417343561%_ (##cdr _%$%e343415343556%_)))
                     (let ((__tmp347240
                            (cons _%$%lp-hd343416343559%_
                                  _%$%kw-ref343418343554%_)))
                       (declare (not safe))
                       (_%$%loop343414343549%_
                        _%$%lp-tl343417343561%_
                        __tmp347240))))
                 (let ((_%$%kw-ref343419343564%_
                        (reverse _%$%kw-ref343418343554%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl343380343453%_))
                       (let* ((_%kw-count343621%_
                               (length (let ((__tmp347241
                                              (lambda (_%$%g343613343616%_
                                                       _%$%g343614343618%_)
                                                (cons _%$%g343613343616%_
                                                      _%$%g343614343618%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp347241
                                          '()
                                          _%$%kw-ref343419343564%_))))
                              (_%self-index343623%_
                               (fx+ _%kw-count343621%_ '1))
                              (_%rich-main343625%_
                               (let ()
                                 (declare (not safe))
                                 (_%rich-lambda-body341047%_
                                  _%$%hd343192343300%_))))
                         (if (let ()
                               (##fast-call
                                gxc#lambda-expr?
                                _%$%hd343192343300%_))
                             (let* ((_%$%g343629343643%_
                                     (lambda (_%$%g343630343640%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g343630343640%_))))
                                    (_%$%g343628343929%_
                                     (lambda (_%$%g343630343646%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g343630343646%_))
                                           (let ((_%$%e343633343648%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g343630343646%_))))
                                             (let ((_%$%hd343634343651%_
                                                    (##car _%$%e343633343648%_))
                                                   (_%$%tl343635343653%_
                                                    (##cdr _%$%e343633343648%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl343635343653%_))
                                                   (let ((_%$%e343636343656%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl343635343653%_))))
                                                     (let ((_%$%hd343637343659%_
                                                            (##car _%$%e343636343656%_))
                                                           (_%$%tl343638343661%_
                                                            (##cdr _%$%e343636343656%_)))
                                                       (let* ((_%self343683%_
                                                               (list-ref
                                                                _%$%hd343637343659%_
                                                                _%self-index343623%_))
                                                              (_%receiver343688%_
                                                               (let ((_%$e343685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gxc#apply-extract-receiver
                               (cons (let ()
                                       (##fast-call
                                        gx#datum->syntax__0
                                        '#f
                                        '%#begin))
                                     _%$%tl343638343661%_))))
                         (if _%$e343685%_ _%$e343685%_ _%self343683%_))))
                 (for-each
                  (lambda (_%$%g343690343692%_)
                    (let* ((_%stx343695%_ _%$%g343690343692%_)
                           (_%receiver343698%_ _%receiver343688%_)
                           (_%methods343701%_ _%method-calls341139%_)
                           (_%slots343704%_ _%slot-refs341140%_)
                           (_%methods343708%_ _%methods343701%_)
                           (_%slots343721%_ _%slots343704%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver343698%_
                       _%methods343708%_
                       _%slots343721%_
                       _%stx343695%_)))
                  _%$%tl343638343661%_)
                 (if (let () (declare (not safe)) (_%no-specializer?341145%_))
                     _%stx341045%_
                     (let* ((_%specializer-id343731%_
                             (let* ((_%id343725%_
                                     (let ((__tmp347242
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%g341057341119%_))))
                                       (declare (not safe))
                                       (make-symbol__1
                                        __tmp347242
                                        '"::specialize")))
                                    (_%specializer-id343728%_
                                     (let ((__tmp347243
                                            (let ()
                                              (##fast-call
                                               gx#stx-source
                                               _%stx341045%_))))
                                       (##fast-call
                                        gx#core-quote-syntax__1
                                        _%id343725%_
                                        __tmp347243))))
                               (let ()
                                 (##fast-call
                                  gxc#compile-bind-runtime!
                                  _%specializer-id343728%_))
                               _%specializer-id343728%_))
                            (_%$klass343733%_
                             (let ((__tmp347244 (##gensym '__klass)))
                               (##fast-call make-symbol__0 __tmp347244)))
                            (_%$method-table343735%_
                             (let ((__tmp347245 (##gensym '__method-table)))
                               (##fast-call make-symbol__0 __tmp347245)))
                            (_%methods343757%_
                             (let ((_%h343745%_ _%method-calls341139%_))
                               (##fast-call __hash-keys _%h343745%_)))
                            (_%$methods343761%_
                             (map (lambda (_%id343759%_)
                                    (let ((__tmp347246 (gensym _%id343759%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp347246)))
                                  _%methods343757%_))
                            (_%_343818%_
                             (for-each
                              (lambda (_%$%g343762343765%_ _%$%g343763343767%_)
                                (let* ((_%h343778%_ _%method-calls341139%_)
                                       (_%key343781%_ _%$%g343762343765%_)
                                       (_%value343784%_ _%$%g343763343767%_)
                                       (_%key343806%_
                                        (let ((_%owner343798%_ _%h343778%_)
                                              (_%candidate343800%_
                                               _%key343781%_))
                                          _%candidate343800%_))
                                       (_%value343816%_
                                        (let ((_%owner343808%_ _%h343778%_)
                                              (_%candidate343810%_
                                               _%value343784%_))
                                          _%candidate343810%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h343778%_
                                   _%key343806%_
                                   _%value343816%_)))
                              _%methods343757%_
                              _%$methods343761%_))
                            (_%methods-bind343829%_
                             (map (lambda (_%$%g343821343824%_
                                           _%$%g343822343826%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-method-bind341049%_
                                       _%$klass343733%_
                                       _%$method-table343735%_
                                       _%$%g343821343824%_
                                       _%$%g343822343826%_)))
                                  _%methods343757%_
                                  _%$methods343761%_))
                            (_%slots343849%_
                             (let ((_%h343837%_ _%slot-refs341140%_))
                               (##fast-call __hash-keys _%h343837%_)))
                            (_%$slots343853%_
                             (map (lambda (_%id343851%_)
                                    (let ((__tmp347247 (gensym _%id343851%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp347247)))
                                  _%slots343849%_))
                            (_%_343910%_
                             (for-each
                              (lambda (_%$%g343854343857%_ _%$%g343855343859%_)
                                (let* ((_%h343870%_ _%slot-refs341140%_)
                                       (_%key343873%_ _%$%g343854343857%_)
                                       (_%value343876%_ _%$%g343855343859%_)
                                       (_%key343898%_
                                        (let ((_%owner343890%_ _%h343870%_)
                                              (_%candidate343892%_
                                               _%key343873%_))
                                          _%candidate343892%_))
                                       (_%value343908%_
                                        (let ((_%owner343900%_ _%h343870%_)
                                              (_%candidate343902%_
                                               _%value343876%_))
                                          _%candidate343902%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h343870%_
                                   _%key343898%_
                                   _%value343908%_)))
                              _%slots343849%_
                              _%$slots343853%_))
                            (_%slots-bind343920%_
                             (map (lambda (_%$%g343912343915%_
                                           _%$%g343913343917%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-slot-bind341050%_
                                       _%$klass343733%_
                                       _%$%g343912343915%_
                                       _%$%g343913343917%_)))
                                  _%slots343849%_
                                  _%$slots343853%_))
                            (_%specializer-impl343924%_
                             (let* ((_%specializer-body343922%_
                                     (let ()
                                       (declare (not safe))
                                       (_%specialize-body341143%_
                                        _%$%tl343638343661%_
                                        _%receiver343688%_
                                        _%$klass343733%_)))
                                    (__tmp347248
                                     (cons '%#let-values
                                           (cons (cons (cons (cons _%$%hd343171343244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     (cons (cons '%#let-values
                                 (cons (cons (cons (cons _%$%hd343189343292%_
                                                         '())
                                                   (cons (let ((__tmp347249
                                                                (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd343637343659%_
                                    _%specializer-body343922%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp347249
                    _%$%hd343192343300%_))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd343195343308%_ '())))
                           '()))
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%hd343198343316%_
                                                       '())))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp347248
                                _%stx341045%_)))
                            (_%specializer-impl343926%_
                             (let ((__tmp347250
                                    (let ()
                                      (declare (not safe))
                                      (_%wrap-rich-lambda341048%_
                                       _%specializer-impl343924%_))))
                               (declare (not safe))
                               (_%generate-specializer-impl341144%_
                                _%$klass343733%_
                                _%$method-table343735%_
                                _%methods-bind343829%_
                                _%slots-bind343920%_
                                __tmp347250))))
                       (let ((__tmp347252
                              (let ()
                                (##fast-call gx#stx-e _%$%g341057341119%_)))
                             (__tmp347251
                              (let ()
                                (##fast-call
                                 gx#stx-e
                                 _%specializer-id343731%_))))
                         (declare (not safe))
                         (gxc#verbose
                          '"generate method specializer "
                          __tmp347252
                          '" => "
                          __tmp347251))
                       (let ()
                         (declare (not safe))
                         (_%generate-specializer-def341051%_
                          _%$%g341057341119%_
                          _%specializer-id343731%_
                          _%specializer-impl343926%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343629343643%_
                                                      _%$%g343630343646%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g343629343643%_
                                              _%$%g343630343646%_))))))
                               (declare (not safe))
                               (_%$%g343628343929%_ _%$%hd343192343300%_))
                             (if (and _%rich-main343625%_
                                      (let ()
                                        (##fast-call
                                         gxc#opt-lambda-expr?
                                         _%rich-main343625%_)))
                                 (let* ((_%$%g343933343963%_
                                         (lambda (_%$%g343934343960%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g343934343960%_))))
                                        (_%$%g343932344705%_
                                         (lambda (_%$%g343934343966%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%g343934343966%_))
                                               (let ((_%$%e343938343968%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g343934343966%_))))
                                                 (let ((_%$%hd343939343971%_
                                                        (##car _%$%e343938343968%_))
                                                       (_%$%tl343940343973%_
                                                        (##cdr _%$%e343938343968%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl343940343973%_))
                                                       (let ((_%$%e343941343976%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl343940343973%_))))
                 (let ((_%$%hd343942343979%_ (##car _%$%e343941343976%_))
                       (_%$%tl343943343981%_ (##cdr _%$%e343941343976%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd343942343979%_))
                       (let ((_%$%e343944343984%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd343942343979%_))))
                         (let ((_%$%hd343945343987%_
                                (##car _%$%e343944343984%_))
                               (_%$%tl343946343989%_
                                (##cdr _%$%e343944343984%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd343945343987%_))
                               (let ((_%$%e343947343992%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd343945343987%_))))
                                 (let ((_%$%hd343948343995%_
                                        (##car _%$%e343947343992%_))
                                       (_%$%tl343949343997%_
                                        (##cdr _%$%e343947343992%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd343948343995%_))
                                       (let ((_%$%e343950344000%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd343948343995%_))))
                                         (let ((_%$%hd343951344003%_
                                                (##car _%$%e343950344000%_))
                                               (_%$%tl343952344005%_
                                                (##cdr _%$%e343950344000%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl343952344005%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl343949343997%_))
                                                   (let ((_%$%e343953344008%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl343949343997%_))))
                                                     (let ((_%$%hd343954344011%_
                                                            (##car _%$%e343953344008%_))
                                                           (_%$%tl343955344013%_
                                                            (##cdr _%$%e343953344008%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl343955344013%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl343946343989%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl343943343981%_))
                           (let ((_%$%e343956344016%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl343943343981%_))))
                             (let ((_%$%hd343957344019%_
                                    (##car _%$%e343956344016%_))
                                   (_%$%tl343958344021%_
                                    (##cdr _%$%e343956344016%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl343958344021%_))
                                   (let ()
                                     (let* ((_%$%g344050344064%_
                                             (lambda (_%$%g344051344061%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g344051344061%_))))
                                            (_%$%g344049344141%_
                                             (lambda (_%$%g344051344067%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g344051344067%_))
                                                   (let ((_%$%e344054344069%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g344051344067%_))))
                                                     (let ((_%$%hd344055344072%_
                                                            (##car _%$%e344054344069%_))
                                                           (_%$%tl344056344074%_
                                                            (##cdr _%$%e344054344069%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl344056344074%_))
                                                           (let ((_%$%e344057344077%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl344056344074%_))))
                     (let ((_%$%hd344058344080%_ (##car _%$%e344057344077%_))
                           (_%$%tl344059344082%_ (##cdr _%$%e344057344077%_)))
                       (let* ((_%self344099%_
                               (list-ref
                                _%$%hd344058344080%_
                                _%self-index343623%_))
                              (_%receiver344104%_
                               (let ((_%$e344101%_
                                      (gxc#apply-extract-receiver
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '%#begin))
                                             _%$%tl344059344082%_))))
                                 (if _%$e344101%_
                                     _%$e344101%_
                                     _%self344099%_))))
                         (for-each
                          (lambda (_%$%g344106344108%_)
                            (let* ((_%stx344111%_ _%$%g344106344108%_)
                                   (_%receiver344114%_ _%receiver344104%_)
                                   (_%methods344117%_ _%method-calls341139%_)
                                   (_%slots344120%_ _%slot-refs341140%_)
                                   (_%methods344124%_ _%methods344117%_)
                                   (_%slots344137%_ _%slots344120%_))
                              (gxc#__apply-collect-object-refs__%
                               '#f
                               _%receiver344114%_
                               _%methods344124%_
                               _%slots344137%_
                               _%stx344111%_)))
                          _%$%tl344059344082%_))))
                   (let ()
                     (declare (not safe))
                     (_%$%g344050344064%_ _%$%g344051344067%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g344050344064%_
                                                      _%$%g344051344067%_))))))
                                       (declare (not safe))
                                       (_%$%g344049344141%_
                                        _%$%hd343954344011%_))
                                     (let* ((_%$%g344144344163%_
                                             (lambda (_%$%g344145344160%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g344145344160%_))))
                                            (_%$%g344143344302%_
                                             (lambda (_%$%g344145344166%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g344145344166%_))
                                                   (let ((_%$%e344147344168%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g344145344166%_))))
                                                     (let ((_%$%hd344148344171%_
                                                            (##car _%$%e344147344168%_))
                                                           (_%$%tl344149344173%_
                                                            (##cdr _%$%e344147344168%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl344149344173%_))
                                                           (let ((_g347253_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%tl344149344173%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target344150344176%_
                              (##values-ref _g347253_ 0))
                             (_%$%tl344152344178%_ (##values-ref _g347253_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl344152344178%_))
                             (letrec ((_%$%loop344153344181%_
                                       (lambda (_%$%hd344151344184%_
                                                _%$%clause344157344186%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd344151344184%_))
                                             (let ((_%$%e344154344188%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd344151344184%_))))
                                               (let ((_%$%lp-hd344155344191%_
                                                      (##car _%$%e344154344188%_))
                                                     (_%$%lp-tl344156344193%_
                                                      (##cdr _%$%e344154344188%_)))
                                                 (let ((__tmp347254
                                                        (cons _%$%lp-hd344155344191%_
                                                              _%$%clause344157344186%_)))
                                                   (declare (not safe))
                                                   (_%$%loop344153344181%_
                                                    _%$%lp-tl344156344193%_
                                                    __tmp347254))))
                                             (let ((_%$%clause344158344196%_
                                                    (reverse _%$%clause344157344186%_)))
                                               (for-each
                                                (lambda (_%clause344211%_)
                                                  (let* ((_%$%g344213344224%_
                                                          (lambda (_%$%g344214344221%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g344214344221%_))))
                                                         (_%$%g344212344292%_
                                                          (lambda (_%$%g344214344227%_)
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%g344214344227%_))
                        (let ((_%$%e344217344229%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%g344214344227%_))))
                          (let ((_%$%hd344218344232%_
                                 (##car _%$%e344217344229%_))
                                (_%$%tl344219344234%_
                                 (##cdr _%$%e344217344229%_)))
                            (let* ((_%self344250%_
                                    (list-ref
                                     _%$%hd344218344232%_
                                     _%self-index343623%_))
                                   (_%receiver344255%_
                                    (let ((_%$e344252%_
                                           (gxc#apply-extract-receiver
                                            (cons (let ()
                                                    (##fast-call
                                                     gx#datum->syntax__0
                                                     '#f
                                                     '%#begin))
                                                  _%$%tl344219344234%_))))
                                      (if _%$e344252%_
                                          _%$e344252%_
                                          _%self344250%_))))
                              (for-each
                               (lambda (_%$%g344257344259%_)
                                 (let* ((_%stx344262%_ _%$%g344257344259%_)
                                        (_%receiver344265%_ _%receiver344255%_)
                                        (_%methods344268%_
                                         _%method-calls341139%_)
                                        (_%slots344271%_ _%slot-refs341140%_)
                                        (_%methods344275%_ _%methods344268%_)
                                        (_%slots344288%_ _%slots344271%_))
                                   (gxc#__apply-collect-object-refs__%
                                    '#f
                                    _%receiver344265%_
                                    _%methods344275%_
                                    _%slots344288%_
                                    _%stx344262%_)))
                               _%$%tl344219344234%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%g344213344224%_ _%$%g344214344227%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g344212344292%_
                                                     _%clause344211%_)))
                                                (let ((__tmp347255
                                                       (lambda (_%$%g344294344297%_
                                                                _%$%g344295344299%_)
                                                         (cons _%$%g344294344297%_
                                                               _%$%g344295344299%_))))
                                                  (##fast-call
                                                   foldr__0
                                                   __tmp347255
                                                   '()
                                                   _%$%clause344158344196%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop344153344181%_
                                  _%$%target344150344176%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g344144344163%_ _%$%g344145344166%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g344144344163%_ _%$%g344145344166%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g344144344163%_
                                                      _%$%g344145344166%_))))))
                                       (declare (not safe))
                                       (_%$%g344143344302%_
                                        _%$%hd343957344019%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (_%no-specializer?341145%_))
                                         _%stx341045%_
                                         (let* ((_%specializer-id344311%_
                                                 (let* ((_%id344305%_
                                                         (let ((__tmp347256
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%g341057341119%_))))
                   (declare (not safe))
                   (make-symbol__1 __tmp347256 '"::specialize")))
                (_%specializer-id344308%_
                 (let ((__tmp347257
                        (let () (##fast-call gx#stx-source _%stx341045%_))))
                   (##fast-call
                    gx#core-quote-syntax__1
                    _%id344305%_
                    __tmp347257))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-bind-runtime!
                                                      _%specializer-id344308%_))
                                                   _%specializer-id344308%_))
                                                (_%$klass344313%_
                                                 (let ((__tmp347258
                                                        (##gensym '__klass)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp347258)))
                                                (_%$method-table344315%_
                                                 (let ((__tmp347259
                                                        (##gensym
                                                         '__method-table)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp347259)))
                                                (_%methods344337%_
                                                 (let ((_%h344325%_
                                                        _%method-calls341139%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h344325%_)))
                                                (_%$methods344341%_
                                                 (map (lambda (_%id344339%_)
                                                        (let ((__tmp347260
                                                               (gensym _%id344339%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp347260)))
                                                      _%methods344337%_))
                                                (_%_344398%_
                                                 (for-each
                                                  (lambda (_%$%g344342344345%_
                                                           _%$%g344343344347%_)
                                                    (let* ((_%h344358%_
                                                            _%method-calls341139%_)
                                                           (_%key344361%_
                                                            _%$%g344342344345%_)
                                                           (_%value344364%_
                                                            _%$%g344343344347%_)
                                                           (_%key344386%_
                                                            (let ((_%owner344378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h344358%_)
                          (_%candidate344380%_ _%key344361%_))
                      _%candidate344380%_))
                   (_%value344396%_
                    (let ((_%owner344388%_ _%h344358%_)
                          (_%candidate344390%_ _%value344364%_))
                      _%candidate344390%_)))
              (##fast-call
               __hash-put!
               _%h344358%_
               _%key344386%_
               _%value344396%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%methods344337%_
                                                  _%$methods344341%_))
                                                (_%methods-bind344409%_
                                                 (map (lambda (_%$%g344401344404%_
                                                               _%$%g344402344406%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-method-bind341049%_
                                                           _%$klass344313%_
                                                           _%$method-table344315%_
                                                           _%$%g344401344404%_
                                                           _%$%g344402344406%_)))
                                                      _%methods344337%_
                                                      _%$methods344341%_))
                                                (_%slots344429%_
                                                 (let ((_%h344417%_
                                                        _%slot-refs341140%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h344417%_)))
                                                (_%$slots344433%_
                                                 (map (lambda (_%id344431%_)
                                                        (let ((__tmp347261
                                                               (gensym _%id344431%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp347261)))
                                                      _%slots344429%_))
                                                (_%_344490%_
                                                 (for-each
                                                  (lambda (_%$%g344434344437%_
                                                           _%$%g344435344439%_)
                                                    (let* ((_%h344450%_
                                                            _%slot-refs341140%_)
                                                           (_%key344453%_
                                                            _%$%g344434344437%_)
                                                           (_%value344456%_
                                                            _%$%g344435344439%_)
                                                           (_%key344478%_
                                                            (let ((_%owner344470%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h344450%_)
                          (_%candidate344472%_ _%key344453%_))
                      _%candidate344472%_))
                   (_%value344488%_
                    (let ((_%owner344480%_ _%h344450%_)
                          (_%candidate344482%_ _%value344456%_))
                      _%candidate344482%_)))
              (##fast-call
               __hash-put!
               _%h344450%_
               _%key344478%_
               _%value344488%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%slots344429%_
                                                  _%$slots344433%_))
                                                (_%slots-bind344500%_
                                                 (map (lambda (_%$%g344492344495%_
                                                               _%$%g344493344497%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-slot-bind341050%_
                                                           _%$klass344313%_
                                                           _%$%g344492344495%_
                                                           _%$%g344493344497%_)))
                                                      _%slots344429%_
                                                      _%$slots344433%_))
                                                (_%specializer-lambda-expr344564%_
                                                 (let* ((_%$%g344502344516%_
                                                         (lambda (_%$%g344503344513%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g344503344513%_))))
                                                        (_%$%g344501344561%_
                                                         (lambda (_%$%g344503344519%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g344503344519%_))
                       (let ((_%$%e344506344521%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g344503344519%_))))
                         (let ((_%$%hd344507344524%_
                                (##car _%$%e344506344521%_))
                               (_%$%tl344508344526%_
                                (##cdr _%$%e344506344521%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl344508344526%_))
                               (let ((_%$%e344509344529%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl344508344526%_))))
                                 (let ((_%$%hd344510344532%_
                                        (##car _%$%e344509344529%_))
                                       (_%$%tl344511344534%_
                                        (##cdr _%$%e344509344529%_)))
                                   (let* ((_%self344551%_
                                           (list-ref
                                            _%$%hd344510344532%_
                                            _%self-index343623%_))
                                          (_%receiver344556%_
                                           (let ((_%$e344553%_
                                                  (gxc#apply-extract-receiver
                                                   (cons (let ()
                                                           (##fast-call
                                                            gx#datum->syntax__0
                                                            '#f
                                                            '%#begin))
                                                         _%$%tl344511344534%_))))
                                             (if _%$e344553%_
                                                 _%$e344553%_
                                                 _%self344551%_)))
                                          (_%body344558%_
                                           (let ()
                                             (declare (not safe))
                                             (_%specialize-body341143%_
                                              _%$%tl344511344534%_
                                              _%receiver344556%_
                                              _%$klass344313%_)))
                                          (__tmp347262
                                           (cons '%#lambda
                                                 (cons _%$%hd344510344532%_
                                                       _%body344558%_))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp347262
                                      _%$%hd343954344011%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g344502344516%_ _%$%g344503344519%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g344502344516%_ _%$%g344503344519%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g344501344561%_
                                                    _%$%hd343954344011%_)))
                                                (_%specializer-case-lambda-expr344698%_
                                                 (let* ((_%$%g344566344585%_
                                                         (lambda (_%$%g344567344582%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g344567344582%_))))
                                                        (_%$%g344565344695%_
                                                         (lambda (_%$%g344567344588%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g344567344588%_))
                       (let ((_%$%e344569344590%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g344567344588%_))))
                         (let ((_%$%hd344570344593%_
                                (##car _%$%e344569344590%_))
                               (_%$%tl344571344595%_
                                (##cdr _%$%e344569344590%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl344571344595%_))
                               (let ((_g347263_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice
                                         _%$%tl344571344595%_
                                         '0))))
                                 (begin
                                   #!void
                                   (let ((_%$%target344572344598%_
                                          (##values-ref _g347263_ 0))
                                         (_%$%tl344574344600%_
                                          (##values-ref _g347263_ 1)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl344574344600%_))
                                         (letrec ((_%$%loop344575344603%_
                                                   (lambda (_%$%hd344573344606%_
                                                            _%$%clause344579344608%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd344573344606%_))
                                                         (let ((_%$%e344576344610%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd344573344606%_))))
                   (let ((_%$%lp-hd344577344613%_ (##car _%$%e344576344610%_))
                         (_%$%lp-tl344578344615%_ (##cdr _%$%e344576344610%_)))
                     (let ((__tmp347264
                            (cons _%$%lp-hd344577344613%_
                                  _%$%clause344579344608%_)))
                       (declare (not safe))
                       (_%$%loop344575344603%_
                        _%$%lp-tl344578344615%_
                        __tmp347264))))
                 (let* ((_%$%clause344580344618%_
                         (reverse _%$%clause344579344608%_))
                        (_%clauses344693%_
                         (map (lambda (_%clause344634%_)
                                (let* ((_%$%g344636344647%_
                                        (lambda (_%$%g344637344644%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g344637344644%_))))
                                       (_%$%g344635344683%_
                                        (lambda (_%$%g344637344650%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%g344637344650%_))
                                              (let ((_%$%e344640344652%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g344637344650%_))))
                                                (let ((_%$%hd344641344655%_
                                                       (##car _%$%e344640344652%_))
                                                      (_%$%tl344642344657%_
                                                       (##cdr _%$%e344640344652%_)))
                                                  (let* ((_%self344673%_
                                                          (list-ref
                                                           _%$%hd344641344655%_
                                                           _%self-index343623%_))
                                                         (_%receiver344678%_
                                                          (let ((_%$e344675%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#apply-extract-receiver
                          (cons (let ()
                                  (##fast-call
                                   gx#datum->syntax__0
                                   '#f
                                   '%#begin))
                                _%$%tl344642344657%_))))
                    (if _%$e344675%_ _%$e344675%_ _%self344673%_)))
                 (_%body344680%_
                  (let ()
                    (declare (not safe))
                    (_%specialize-body341143%_
                     _%$%tl344642344657%_
                     _%receiver344678%_
                     _%$klass344313%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd344641344655%_
                                                          _%body344680%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g344636344647%_
                                                 _%$%g344637344650%_))))))
                                  (declare (not safe))
                                  (_%$%g344635344683%_ _%clause344634%_)))
                              (let ((__tmp347265
                                     (lambda (_%$%g344685344688%_
                                              _%$%g344686344690%_)
                                       (cons _%$%g344685344688%_
                                             _%$%g344686344690%_))))
                                (##fast-call
                                 foldr__0
                                 __tmp347265
                                 '()
                                 _%$%clause344580344618%_))))
                        (__tmp347266 (cons '%#case-lambda _%clauses344693%_)))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp347266
                    _%$%hd343957344019%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop344575344603%_
                                              _%$%target344572344598%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g344566344585%_
                                            _%$%g344567344588%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g344566344585%_ _%$%g344567344588%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g344566344585%_ _%$%g344567344588%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g344565344695%_
                                                    _%$%hd343957344019%_)))
                                                (_%specializer-impl344700%_
                                                 (let ((__tmp347267
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd343171343244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons (cons '%#let-values
                                                    (cons (cons (cons (cons _%$%hd343189343292%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '())
                              (cons (let ((__tmp347268
                                           (cons '%#let-values
                                                 (cons (cons (cons (cons _%$%hd343951344003%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons _%specializer-lambda-expr344564%_ '()))
                     '())
               (cons _%specializer-case-lambda-expr344698%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%wrap-rich-lambda341048%_ __tmp347268))
                                    '()))
                        '())
                  (cons _%$%hd343195343308%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())
                            (cons _%$%hd343198343316%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp347267
                                                    _%stx341045%_)))
                                                (_%specializer-impl344702%_
                                                 (let ((__tmp347269
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%wrap-rich-lambda341048%_
                                                           _%specializer-impl344700%_))))
                                                   (declare (not safe))
                                                   (_%generate-specializer-impl341144%_
                                                    _%$klass344313%_
                                                    _%$method-table344315%_
                                                    _%methods-bind344409%_
                                                    _%slots-bind344500%_
                                                    __tmp347269))))
                                           (let ((__tmp347271
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g341057341119%_)))
                                                 (__tmp347270
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%specializer-id344311%_))))
                                             (declare (not safe))
                                             (gxc#verbose
                                              '"generate method specializer "
                                              __tmp347271
                                              '" => "
                                              __tmp347270))
                                           (let ()
                                             (declare (not safe))
                                             (_%generate-specializer-def341051%_
                                              _%$%g341057341119%_
                                              _%specializer-id344311%_
                                              _%specializer-impl344702%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g343933343963%_
                                      _%$%g343934343966%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g343933343963%_ _%$%g343934343966%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g343933343963%_ _%$%g343934343966%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g343933343963%_ _%$%g343934343966%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343933343963%_
                                                      _%$%g343934343966%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343933343963%_
                                                  _%$%g343934343966%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g343933343963%_
                                          _%$%g343934343966%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343933343963%_ _%$%g343934343966%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343933343963%_ _%$%g343934343966%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g343933343963%_ _%$%g343934343966%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343933343963%_
                                                  _%$%g343934343966%_))))))
                                   (declare (not safe))
                                   (_%$%g343932344705%_ _%rich-main343625%_))
                                 _%stx341045%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop343414343549%_
                                              _%$%target343411343536%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343365343427%_
                                            _%$%g343366343430%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g343365343427%_
                                    _%$%g343366343430%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g343365343427%_ _%$%g343366343430%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g343365343427%_ _%$%g343366343430%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343365343427%_
                                                  _%$%g343366343430%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g343365343427%_
                                              _%$%g343366343430%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g343365343427%_
                                          _%$%g343366343430%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343365343427%_ _%$%g343366343430%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g343365343427%_ _%$%g343366343430%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343365343427%_
                                                      _%$%g343366343430%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343365343427%_
                                                  _%$%g343366343430%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g343365343427%_
                                              _%$%g343366343430%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g343365343427%_
                                      _%$%g343366343430%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g343365343427%_ _%$%g343366343430%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g343365343427%_ _%$%g343366343430%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343365343427%_
                                                      _%$%g343366343430%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343365343427%_
                                                  _%$%g343366343430%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g343365343427%_
                                          _%$%g343366343430%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343365343427%_ _%$%g343366343430%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g343365343427%_ _%$%g343366343430%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g343365343427%_ _%$%g343366343430%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343365343427%_
                                                  _%$%g343366343430%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g343365343427%_
                                          _%$%g343366343430%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g343365343427%_
                                      _%$%g343366343430%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343365343427%_ _%$%g343366343430%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343365343427%_ _%$%g343366343430%_)))))
                (__tmp347272
                 (let ()
                   (##fast-call gxc#keyword-entry-body _%$%hd343195343308%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g343364344709%_
                                                    __tmp347272))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g343151343204%_
                                                    _%$%g343152343207%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343151343204%_
                                            _%$%g343152343207%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g343151343204%_
                                        _%$%g343152343207%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g343151343204%_ _%$%g343152343207%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g343151343204%_ _%$%g343152343207%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g343151343204%_ _%$%g343152343207%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g343151343204%_ _%$%g343152343207%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g343151343204%_
                                                        _%$%g343152343207%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g343151343204%_
                                                _%$%g343152343207%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343151343204%_
                                            _%$%g343152343207%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g343151343204%_
                                    _%$%g343152343207%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g343151343204%_ _%$%g343152343207%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g343151343204%_ _%$%g343152343207%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g343151343204%_
                                                    _%$%g343152343207%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g343151343204%_
                                                _%$%g343152343207%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343151343204%_
                                            _%$%g343152343207%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g343151343204%_
                                    _%$%g343152343207%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g343151343204%_ _%$%g343152343207%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g343151343204%_ _%$%g343152343207%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g343151343204%_
                                                        _%$%g343152343207%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g343151343204%_
                                                _%$%g343152343207%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g343151343204%_
                                        _%$%g343152343207%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g343151343204%_ _%$%g343152343207%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g343151343204%_ _%$%g343152343207%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g343151343204%_ _%$%g343152343207%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g343151343204%_
                                                        _%$%g343152343207%_))))))
                                         (declare (not safe))
                                         (_%$%g343150344712%_
                                          _%rich-body341138%_))
                                       _%stx341045%_))))))))
                (_%__kont345939345940%_ (lambda () _%stx341045%_)))
            (let ((_%__match345968345969%_
                   (lambda (_%$%e341058341086%_
                            _%$%hd341059341089%_
                            _%$%tl341060341091%_
                            _%$%e341061341094%_
                            _%$%hd341062341097%_
                            _%$%tl341063341099%_
                            _%$%e341064341102%_
                            _%$%hd341065341105%_
                            _%$%tl341066341107%_
                            _%$%e341067341110%_
                            _%$%hd341068341113%_
                            _%$%tl341069341115%_)
                     (let ((_%$%g341056341118%_ _%$%hd341068341113%_)
                           (_%$%g341057341119%_ _%$%hd341065341105%_))
                       (if (let ((__tmp347273
                                  (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%$%g341057341119%_))))
                             (##fast-call
                              gxc#optimizer-top-level-method?
                              __tmp347273))
                           (_%__kont345937345938%_
                            _%$%g341056341118%_
                            _%$%g341057341119%_)
                           (_%__kont345939345940%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx345935345936%_))
                  (let ((_%$%e341058341086%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx345935345936%_))))
                    (let ((_%$%tl341060341091%_ (##cdr _%$%e341058341086%_))
                          (_%$%hd341059341089%_ (##car _%$%e341058341086%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl341060341091%_))
                          (let ((_%$%e341061341094%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl341060341091%_))))
                            (let ((_%$%tl341063341099%_
                                   (##cdr _%$%e341061341094%_))
                                  (_%$%hd341062341097%_
                                   (##car _%$%e341061341094%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd341062341097%_))
                                  (let ((_%$%e341064341102%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd341062341097%_))))
                                    (let ((_%$%tl341066341107%_
                                           (##cdr _%$%e341064341102%_))
                                          (_%$%hd341065341105%_
                                           (##car _%$%e341064341102%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl341066341107%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl341063341099%_))
                                              (let ((_%$%e341067341110%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl341063341099%_))))
                                                (let ((_%$%tl341069341115%_
                                                       (##cdr _%$%e341067341110%_))
                                                      (_%$%hd341068341113%_
                                                       (##car _%$%e341067341110%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl341069341115%_))
                                                      (_%__match345968345969%_
                                                       _%$%e341058341086%_
                                                       _%$%hd341059341089%_
                                                       _%$%tl341060341091%_
                                                       _%$%e341061341094%_
                                                       _%$%hd341062341097%_
                                                       _%$%tl341063341099%_
                                                       _%$%e341064341102%_
                                                       _%$%hd341065341105%_
                                                       _%$%tl341066341107%_
                                                       _%$%e341067341110%_
                                                       _%$%hd341068341113%_
                                                       _%$%tl341069341115%_)
                                                      (_%__kont345939345940%_))))
                                              (_%__kont345939345940%_))
                                          (_%__kont345939345940%_))))
                                  (_%__kont345939345940%_))))
                          (_%__kont345939345940%_))))
                  (_%__kont345939345940%_))))))))
  (define gxc#extract-receiver-begin-annotation%
    (lambda (_%self340897%_ _%stx340898%_)
      (let* ((_%__stx345971345972%_ _%stx340898%_)
             (_%$%g340901340934%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx345971345972%_)))))
        (let ((_%__kont345973345974%_
               (lambda (_%$%g340903341024%_) _%$%g340903341024%_))
              (_%__kont345975345976%_
               (lambda (_%$%g340919340963%_ _%$%g340920340964%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self340897%_
                    _%$%g340919340963%_)))))
          (let ((_%__match346026346027%_
                 (lambda (_%$%e340921340939%_
                          _%$%hd340922340942%_
                          _%$%tl340923340944%_
                          _%$%e340924340947%_
                          _%$%hd340925340950%_
                          _%$%tl340926340952%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl340926340952%_))
                       (let ((_%$%e340927340955%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl340926340952%_))))
                         (let ((_%$%tl340929340960%_
                                (##cdr _%$%e340927340955%_))
                               (_%$%hd340928340958%_
                                (##car _%$%e340927340955%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl340929340960%_))
                               (_%__kont345975345976%_
                                _%$%hd340928340958%_
                                _%$%hd340925340950%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g340901340934%_)))))
                       (let () (declare (not safe)) (_%$%g340901340934%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx345971345972%_))
                (let ((_%$%e340904340984%_
                       (let () (##fast-call gx#stx-e _%__stx345971345972%_))))
                  (let ((_%$%tl340906340989%_ (##cdr _%$%e340904340984%_))
                        (_%$%hd340905340987%_ (##car _%$%e340904340984%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl340906340989%_))
                        (let ((_%$%e340907340992%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl340906340989%_))))
                          (let ((_%$%tl340909340997%_
                                 (##cdr _%$%e340907340992%_))
                                (_%$%hd340908340995%_
                                 (##car _%$%e340907340992%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd340908340995%_))
                                (let ((_%$%e340910341000%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd340908340995%_))))
                                  (let ((_%$%tl340912341005%_
                                         (##cdr _%$%e340910341000%_))
                                        (_%$%hd340911341003%_
                                         (##car _%$%e340910341000%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd340911341003%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@receiver
                                               _%$%hd340911341003%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl340912341005%_))
                                                (let ((_%$%e340913341008%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl340912341005%_))))
                                                  (let ((_%$%tl340915341013%_
                                                         (##cdr _%$%e340913341008%_))
                                                        (_%$%hd340914341011%_
                                                         (##car _%$%e340913341008%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl340915341013%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl340909340997%_))
                                                            (let ((_%$%e340916341016%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl340909340997%_))))
                      (let ((_%$%tl340918341021%_ (##cdr _%$%e340916341016%_))
                            (_%$%hd340917341019%_ (##car _%$%e340916341016%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl340918341021%_))
                            (_%__kont345973345974%_ _%$%hd340914341011%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g340901340934%_)))))
                    (let () (declare (not safe)) (_%$%g340901340934%_)))
                (_%__match346026346027%_
                 _%$%e340904340984%_
                 _%$%hd340905340987%_
                 _%$%tl340906340989%_
                 _%$%e340907340992%_
                 _%$%hd340908340995%_
                 _%$%tl340909340997%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match346026346027%_
                                                 _%$%e340904340984%_
                                                 _%$%hd340905340987%_
                                                 _%$%tl340906340989%_
                                                 _%$%e340907340992%_
                                                 _%$%hd340908340995%_
                                                 _%$%tl340909340997%_))
                                            (_%__match346026346027%_
                                             _%$%e340904340984%_
                                             _%$%hd340905340987%_
                                             _%$%tl340906340989%_
                                             _%$%e340907340992%_
                                             _%$%hd340908340995%_
                                             _%$%tl340909340997%_))
                                        (_%__match346026346027%_
                                         _%$%e340904340984%_
                                         _%$%hd340905340987%_
                                         _%$%tl340906340989%_
                                         _%$%e340907340992%_
                                         _%$%hd340908340995%_
                                         _%$%tl340909340997%_))))
                                (_%__match346026346027%_
                                 _%$%e340904340984%_
                                 _%$%hd340905340987%_
                                 _%$%tl340906340989%_
                                 _%$%e340907340992%_
                                 _%$%hd340908340995%_
                                 _%$%tl340909340997%_))))
                        (let () (declare (not safe)) (_%$%g340901340934%_)))))
                (let () (declare (not safe)) (_%$%g340901340934%_))))))))
  (define gxc#extract-receiver-if%
    (lambda (_%self340813%_ _%stx340814%_)
      (let* ((_%$%g340816340837%_
              (lambda (_%$%g340817340834%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g340817340834%_))))
             (_%$%g340815340894%_
              (lambda (_%$%g340817340840%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g340817340840%_))
                    (let ((_%$%e340821340842%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g340817340840%_))))
                      (let ((_%$%hd340822340845%_ (##car _%$%e340821340842%_))
                            (_%$%tl340823340847%_ (##cdr _%$%e340821340842%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl340823340847%_))
                            (let ((_%$%e340824340850%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl340823340847%_))))
                              (let ((_%$%hd340825340853%_
                                     (##car _%$%e340824340850%_))
                                    (_%$%tl340826340855%_
                                     (##cdr _%$%e340824340850%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl340826340855%_))
                                    (let ((_%$%e340827340858%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl340826340855%_))))
                                      (let ((_%$%hd340828340861%_
                                             (##car _%$%e340827340858%_))
                                            (_%$%tl340829340863%_
                                             (##cdr _%$%e340827340858%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl340829340863%_))
                                            (let ((_%$%e340830340866%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl340829340863%_))))
                                              (let ((_%$%hd340831340869%_
                                                     (##car _%$%e340830340866%_))
                                                    (_%$%tl340832340871%_
                                                     (##cdr _%$%e340830340866%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl340832340871%_))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self340813%_
                                                       _%$%hd340828340861%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g340816340837%_
                                                       _%$%g340817340840%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g340816340837%_
                                               _%$%g340817340840%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g340816340837%_
                                       _%$%g340817340840%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g340816340837%_ _%$%g340817340840%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g340816340837%_ _%$%g340817340840%_))))))
        (declare (not safe))
        (_%$%g340815340894%_ _%stx340814%_))))
  (define gxc#__collect-object-refs-call%
    (lambda (_%self339475%_ _%stx339476%_)
      (let* ((_%self339485%_ _%self339475%_)
             (_%__stx346037346038%_ _%stx339476%_)
             (_%$%g339503339725%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx346037346038%_)))))
        (let ((_%__kont346039346040%_
               (lambda (_%$%g339505340716%_
                        _%$%g339506340717%_
                        _%$%g339507340718%_
                        _%$%g339508340719%_)
                 (let* ((_%h340759%_
                         (##unchecked-structure-ref _%self339485%_ '2 '#f '#f))
                        (_%key340762%_
                         (let () (##fast-call gx#stx-e _%$%g339506340717%_)))
                        (_%value340765%_ '#t)
                        (_%key340787%_
                         (let ((_%owner340779%_ _%h340759%_)
                               (_%candidate340781%_ _%key340762%_))
                           _%candidate340781%_))
                        (_%value340797%_
                         (let ((_%owner340789%_ _%h340759%_)
                               (_%candidate340791%_ _%value340765%_))
                           _%candidate340791%_)))
                   (##fast-call
                    __hash-put!
                    _%h340759%_
                    _%key340787%_
                    _%value340797%_))
                 (for-each
                  (lambda (_%$%g340798340800%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self339485%_
                       _%$%g340798340800%_)))
                  (let ((__tmp347274
                         (lambda (_%$%g340802340805%_ _%$%g340803340807%_)
                           (cons _%$%g340802340805%_ _%$%g340803340807%_))))
                    (##fast-call
                     foldr__0
                     __tmp347274
                     '()
                     _%$%g339505340716%_)))))
              (_%__kont346043346044%_
               (lambda (_%$%g339548340507%_
                        _%$%g339549340508%_
                        _%$%g339550340509%_
                        _%$%g339551340510%_
                        _%$%g339552340511%_)
                 (let* ((_%h340558%_
                         (##unchecked-structure-ref _%self339485%_ '2 '#f '#f))
                        (_%key340561%_
                         (let () (##fast-call gx#stx-e _%$%g339549340508%_)))
                        (_%value340564%_ '#t)
                        (_%key340586%_
                         (let ((_%owner340578%_ _%h340558%_)
                               (_%candidate340580%_ _%key340561%_))
                           _%candidate340580%_))
                        (_%value340596%_
                         (let ((_%owner340588%_ _%h340558%_)
                               (_%candidate340590%_ _%value340564%_))
                           _%candidate340590%_)))
                   (##fast-call
                    __hash-put!
                    _%h340558%_
                    _%key340586%_
                    _%value340596%_))
                 (for-each
                  (lambda (_%$%g340597340599%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self339485%_
                       _%$%g340597340599%_)))
                  (let ((__tmp347275
                         (lambda (_%$%g340601340604%_ _%$%g340602340606%_)
                           (cons _%$%g340601340604%_ _%$%g340602340606%_))))
                    (##fast-call
                     foldr__0
                     __tmp347275
                     '()
                     _%$%g339548340507%_)))))
              (_%__kont346047346048%_
               (lambda (_%$%g339601340296%_
                        _%$%g339602340297%_
                        _%$%g339603340298%_)
                 (let* ((_%h340336%_
                         (##unchecked-structure-ref _%self339485%_ '3 '#f '#f))
                        (_%key340339%_
                         (let () (##fast-call gx#stx-e _%$%g339601340296%_)))
                        (_%value340342%_ '#t)
                        (_%key340364%_
                         (let ((_%owner340356%_ _%h340336%_)
                               (_%candidate340358%_ _%key340339%_))
                           _%candidate340358%_))
                        (_%value340374%_
                         (let ((_%owner340366%_ _%h340336%_)
                               (_%candidate340368%_ _%value340342%_))
                           _%candidate340368%_)))
                   (##fast-call
                    __hash-put!
                    _%h340336%_
                    _%key340364%_
                    _%value340374%_))))
              (_%__kont346049346050%_
               (lambda (_%$%g339634340127%_
                        _%$%g339635340128%_
                        _%$%g339636340129%_
                        _%$%g339637340130%_)
                 (let* ((_%h340171%_
                         (##unchecked-structure-ref _%self339485%_ '3 '#f '#f))
                        (_%key340174%_
                         (let () (##fast-call gx#stx-e _%$%g339635340128%_)))
                        (_%value340177%_ '#t)
                        (_%key340199%_
                         (let ((_%owner340191%_ _%h340171%_)
                               (_%candidate340193%_ _%key340174%_))
                           _%candidate340193%_))
                        (_%value340209%_
                         (let ((_%owner340201%_ _%h340171%_)
                               (_%candidate340203%_ _%value340177%_))
                           _%candidate340203%_)))
                   (##fast-call
                    __hash-put!
                    _%h340171%_
                    _%key340199%_
                    _%value340209%_))
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self339485%_
                    _%$%g339634340127%_))))
              (_%__kont346051346052%_
               (lambda (_%$%g339671339951%_ _%$%g339672339952%_)
                 (let* ((_%accessor339974%_
                         (let ((__tmp347276
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g339672339952%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp347276)))
                        (_%klass339976%_
                         (let ((__tmp347277
                                (##structure-ref
                                 _%accessor339974%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx339476%_
                            __tmp347277)))
                        (_%slot339981%_
                         (##structure-ref
                          _%accessor339974%_
                          '3
                          gxc#!accessor::t
                          '#f)))
                   (if (if (##structure-ref
                            _%accessor339974%_
                            '4
                            gxc#!accessor::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass339976%_
                                  _%slot339981%_))
                               (##unchecked-structure-ref
                                _%klass339976%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h339994%_
                               (##unchecked-structure-ref
                                _%self339485%_
                                '3
                                '#f
                                '#f))
                              (_%key339997%_
                               (##structure-ref
                                _%accessor339974%_
                                '3
                                gxc#!accessor::t
                                '#f))
                              (_%value340000%_ '#t)
                              (_%key340022%_
                               (let ((_%owner340014%_ _%h339994%_)
                                     (_%candidate340016%_ _%key339997%_))
                                 _%candidate340016%_))
                              (_%value340032%_
                               (let ((_%owner340024%_ _%h339994%_)
                                     (_%candidate340026%_ _%value340000%_))
                                 _%candidate340026%_)))
                         (##fast-call
                          __hash-put!
                          _%h339994%_
                          _%key340022%_
                          _%value340032%_))))))
              (_%__kont346053346054%_
               (lambda (_%$%g339694339801%_
                        _%$%g339695339802%_
                        _%$%g339696339803%_)
                 (let* ((_%mutator339830%_
                         (let ((__tmp347278
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g339696339803%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp347278)))
                        (_%klass339832%_
                         (let ((__tmp347279
                                (##structure-ref
                                 _%mutator339830%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx339476%_
                            __tmp347279)))
                        (_%slot339837%_
                         (##structure-ref
                          _%mutator339830%_
                          '3
                          gxc#!mutator::t
                          '#f)))
                   (if (if (##structure-ref
                            _%mutator339830%_
                            '4
                            gxc#!mutator::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass339832%_
                                  _%slot339837%_))
                               (##unchecked-structure-ref
                                _%klass339832%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h339850%_
                               (##unchecked-structure-ref
                                _%self339485%_
                                '3
                                '#f
                                '#f))
                              (_%key339853%_ _%slot339837%_)
                              (_%value339856%_ '#t)
                              (_%key339878%_
                               (let ((_%owner339870%_ _%h339850%_)
                                     (_%candidate339872%_ _%key339853%_))
                                 _%candidate339872%_))
                              (_%value339888%_
                               (let ((_%owner339880%_ _%h339850%_)
                                     (_%candidate339882%_ _%value339856%_))
                                 _%candidate339882%_)))
                         (##fast-call
                          __hash-put!
                          _%h339850%_
                          _%key339878%_
                          _%value339888%_)))
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self339485%_
                      _%$%g339694339801%_)))))
              (_%__kont346055346056%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-operands
                    _%self339485%_
                    _%stx339476%_)))))
          (let* ((_%__match346536346537%_
                  (lambda (_%$%e339697339737%_
                           _%$%hd339698339740%_
                           _%$%tl339699339742%_
                           _%$%e339700339745%_
                           _%$%hd339701339748%_
                           _%$%tl339702339750%_
                           _%$%e339703339753%_
                           _%$%hd339704339756%_
                           _%$%tl339705339758%_
                           _%$%e339706339761%_
                           _%$%hd339707339764%_
                           _%$%tl339708339766%_
                           _%$%e339709339769%_
                           _%$%hd339710339772%_
                           _%$%tl339711339774%_
                           _%$%e339712339777%_
                           _%$%hd339713339780%_
                           _%$%tl339714339782%_
                           _%$%e339715339785%_
                           _%$%hd339716339788%_
                           _%$%tl339717339790%_
                           _%$%e339718339793%_
                           _%$%hd339719339796%_
                           _%$%tl339720339798%_)
                    (let ((_%$%g339694339801%_ _%$%hd339719339796%_)
                          (_%$%g339695339802%_ _%$%hd339716339788%_)
                          (_%$%g339696339803%_ _%$%hd339707339764%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp347280
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g339696339803%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp347280))
                                'gxc#!mutator::t)
                               (let ((__tmp347281
                                      (##unchecked-structure-ref
                                       _%self339485%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g339695339802%_
                                  __tmp347281)))
                          (_%__kont346053346054%_
                           _%$%g339694339801%_
                           _%$%g339695339802%_
                           _%$%g339696339803%_)
                          (_%__kont346055346056%_)))))
                 (_%__match346534346535%_
                  (lambda (_%$%e339697339737%_
                           _%$%hd339698339740%_
                           _%$%tl339699339742%_
                           _%$%e339700339745%_
                           _%$%hd339701339748%_
                           _%$%tl339702339750%_
                           _%$%e339703339753%_
                           _%$%hd339704339756%_
                           _%$%tl339705339758%_
                           _%$%e339706339761%_
                           _%$%hd339707339764%_
                           _%$%tl339708339766%_
                           _%$%e339709339769%_
                           _%$%hd339710339772%_
                           _%$%tl339711339774%_
                           _%$%e339712339777%_
                           _%$%hd339713339780%_
                           _%$%tl339714339782%_
                           _%$%e339715339785%_
                           _%$%hd339716339788%_
                           _%$%tl339717339790%_
                           _%$%e339718339793%_
                           _%$%hd339719339796%_
                           _%$%tl339720339798%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl339720339798%_))
                        (_%__match346536346537%_
                         _%$%e339697339737%_
                         _%$%hd339698339740%_
                         _%$%tl339699339742%_
                         _%$%e339700339745%_
                         _%$%hd339701339748%_
                         _%$%tl339702339750%_
                         _%$%e339703339753%_
                         _%$%hd339704339756%_
                         _%$%tl339705339758%_
                         _%$%e339706339761%_
                         _%$%hd339707339764%_
                         _%$%tl339708339766%_
                         _%$%e339709339769%_
                         _%$%hd339710339772%_
                         _%$%tl339711339774%_
                         _%$%e339712339777%_
                         _%$%hd339713339780%_
                         _%$%tl339714339782%_
                         _%$%e339715339785%_
                         _%$%hd339716339788%_
                         _%$%tl339717339790%_
                         _%$%e339718339793%_
                         _%$%hd339719339796%_
                         _%$%tl339720339798%_)
                        (_%__kont346055346056%_))))
                 (_%__match346528346529%_
                  (lambda (_%$%e339697339737%_
                           _%$%hd339698339740%_
                           _%$%tl339699339742%_
                           _%$%e339700339745%_
                           _%$%hd339701339748%_
                           _%$%tl339702339750%_
                           _%$%e339703339753%_
                           _%$%hd339704339756%_
                           _%$%tl339705339758%_
                           _%$%e339706339761%_
                           _%$%hd339707339764%_
                           _%$%tl339708339766%_
                           _%$%e339709339769%_
                           _%$%hd339710339772%_
                           _%$%tl339711339774%_
                           _%$%e339712339777%_
                           _%$%hd339713339780%_
                           _%$%tl339714339782%_
                           _%$%e339715339785%_
                           _%$%hd339716339788%_
                           _%$%tl339717339790%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl339711339774%_))
                        (let ((_%$%e339718339793%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl339711339774%_))))
                          (let ((_%$%tl339720339798%_
                                 (##cdr _%$%e339718339793%_))
                                (_%$%hd339719339796%_
                                 (##car _%$%e339718339793%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl339720339798%_))
                                (_%__match346536346537%_
                                 _%$%e339697339737%_
                                 _%$%hd339698339740%_
                                 _%$%tl339699339742%_
                                 _%$%e339700339745%_
                                 _%$%hd339701339748%_
                                 _%$%tl339702339750%_
                                 _%$%e339703339753%_
                                 _%$%hd339704339756%_
                                 _%$%tl339705339758%_
                                 _%$%e339706339761%_
                                 _%$%hd339707339764%_
                                 _%$%tl339708339766%_
                                 _%$%e339709339769%_
                                 _%$%hd339710339772%_
                                 _%$%tl339711339774%_
                                 _%$%e339712339777%_
                                 _%$%hd339713339780%_
                                 _%$%tl339714339782%_
                                 _%$%e339715339785%_
                                 _%$%hd339716339788%_
                                 _%$%tl339717339790%_
                                 _%$%e339718339793%_
                                 _%$%hd339719339796%_
                                 _%$%tl339720339798%_)
                                (_%__kont346055346056%_))))
                        (_%__kont346055346056%_))))
                 (_%__match346474346475%_
                  (lambda (_%$%e339673339895%_
                           _%$%hd339674339898%_
                           _%$%tl339675339900%_
                           _%$%e339676339903%_
                           _%$%hd339677339906%_
                           _%$%tl339678339908%_
                           _%$%e339679339911%_
                           _%$%hd339680339914%_
                           _%$%tl339681339916%_
                           _%$%e339682339919%_
                           _%$%hd339683339922%_
                           _%$%tl339684339924%_
                           _%$%e339685339927%_
                           _%$%hd339686339930%_
                           _%$%tl339687339932%_
                           _%$%e339688339935%_
                           _%$%hd339689339938%_
                           _%$%tl339690339940%_
                           _%$%e339691339943%_
                           _%$%hd339692339946%_
                           _%$%tl339693339948%_)
                    (let ((_%$%g339671339951%_ _%$%hd339692339946%_)
                          (_%$%g339672339952%_ _%$%hd339683339922%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp347282
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g339672339952%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp347282))
                                'gxc#!accessor::t)
                               (let ((__tmp347283
                                      (##unchecked-structure-ref
                                       _%self339485%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g339671339951%_
                                  __tmp347283)))
                          (_%__kont346051346052%_
                           _%$%g339671339951%_
                           _%$%g339672339952%_)
                          (_%__kont346055346056%_)))))
                 (_%__match346472346473%_
                  (lambda (_%$%e339673339895%_
                           _%$%hd339674339898%_
                           _%$%tl339675339900%_
                           _%$%e339676339903%_
                           _%$%hd339677339906%_
                           _%$%tl339678339908%_
                           _%$%e339679339911%_
                           _%$%hd339680339914%_
                           _%$%tl339681339916%_
                           _%$%e339682339919%_
                           _%$%hd339683339922%_
                           _%$%tl339684339924%_
                           _%$%e339685339927%_
                           _%$%hd339686339930%_
                           _%$%tl339687339932%_
                           _%$%e339688339935%_
                           _%$%hd339689339938%_
                           _%$%tl339690339940%_
                           _%$%e339691339943%_
                           _%$%hd339692339946%_
                           _%$%tl339693339948%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl339687339932%_))
                        (_%__match346474346475%_
                         _%$%e339673339895%_
                         _%$%hd339674339898%_
                         _%$%tl339675339900%_
                         _%$%e339676339903%_
                         _%$%hd339677339906%_
                         _%$%tl339678339908%_
                         _%$%e339679339911%_
                         _%$%hd339680339914%_
                         _%$%tl339681339916%_
                         _%$%e339682339919%_
                         _%$%hd339683339922%_
                         _%$%tl339684339924%_
                         _%$%e339685339927%_
                         _%$%hd339686339930%_
                         _%$%tl339687339932%_
                         _%$%e339688339935%_
                         _%$%hd339689339938%_
                         _%$%tl339690339940%_
                         _%$%e339691339943%_
                         _%$%hd339692339946%_
                         _%$%tl339693339948%_)
                        (_%__match346528346529%_
                         _%$%e339673339895%_
                         _%$%hd339674339898%_
                         _%$%tl339675339900%_
                         _%$%e339676339903%_
                         _%$%hd339677339906%_
                         _%$%tl339678339908%_
                         _%$%e339679339911%_
                         _%$%hd339680339914%_
                         _%$%tl339681339916%_
                         _%$%e339682339919%_
                         _%$%hd339683339922%_
                         _%$%tl339684339924%_
                         _%$%e339685339927%_
                         _%$%hd339686339930%_
                         _%$%tl339687339932%_
                         _%$%e339688339935%_
                         _%$%hd339689339938%_
                         _%$%tl339690339940%_
                         _%$%e339691339943%_
                         _%$%hd339692339946%_
                         _%$%tl339693339948%_))))
                 (_%__match346418346419%_
                  (lambda (_%$%e339638340039%_
                           _%$%hd339639340042%_
                           _%$%tl339640340044%_
                           _%$%e339641340047%_
                           _%$%hd339642340050%_
                           _%$%tl339643340052%_
                           _%$%e339644340055%_
                           _%$%hd339645340058%_
                           _%$%tl339646340060%_
                           _%$%e339647340063%_
                           _%$%hd339648340066%_
                           _%$%tl339649340068%_
                           _%$%e339650340071%_
                           _%$%hd339651340074%_
                           _%$%tl339652340076%_
                           _%$%e339653340079%_
                           _%$%hd339654340082%_
                           _%$%tl339655340084%_
                           _%$%e339656340087%_
                           _%$%hd339657340090%_
                           _%$%tl339658340092%_
                           _%$%e339659340095%_
                           _%$%hd339660340098%_
                           _%$%tl339661340100%_
                           _%$%e339662340103%_
                           _%$%hd339663340106%_
                           _%$%tl339664340108%_
                           _%$%e339665340111%_
                           _%$%hd339666340114%_
                           _%$%tl339667340116%_
                           _%$%e339668340119%_
                           _%$%hd339669340122%_
                           _%$%tl339670340124%_)
                    (let ((_%$%g339634340127%_ _%$%hd339669340122%_)
                          (_%$%g339635340128%_ _%$%hd339666340114%_)
                          (_%$%g339636340129%_ _%$%hd339657340090%_)
                          (_%$%g339637340130%_ _%$%hd339648340066%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g339637340130%_
                                      'slot-set!))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g339637340130%_
                                      'unchecked-slot-set!)))
                               (let ((__tmp347284
                                      (##unchecked-structure-ref
                                       _%self339485%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g339636340129%_
                                  __tmp347284)))
                          (_%__kont346049346050%_
                           _%$%g339634340127%_
                           _%$%g339635340128%_
                           _%$%g339636340129%_
                           _%$%g339637340130%_)
                          (_%__kont346055346056%_)))))
                 (_%__match346410346411%_
                  (lambda (_%$%e339638340039%_
                           _%$%hd339639340042%_
                           _%$%tl339640340044%_
                           _%$%e339641340047%_
                           _%$%hd339642340050%_
                           _%$%tl339643340052%_
                           _%$%e339644340055%_
                           _%$%hd339645340058%_
                           _%$%tl339646340060%_
                           _%$%e339647340063%_
                           _%$%hd339648340066%_
                           _%$%tl339649340068%_
                           _%$%e339650340071%_
                           _%$%hd339651340074%_
                           _%$%tl339652340076%_
                           _%$%e339653340079%_
                           _%$%hd339654340082%_
                           _%$%tl339655340084%_
                           _%$%e339656340087%_
                           _%$%hd339657340090%_
                           _%$%tl339658340092%_
                           _%$%e339659340095%_
                           _%$%hd339660340098%_
                           _%$%tl339661340100%_
                           _%$%e339662340103%_
                           _%$%hd339663340106%_
                           _%$%tl339664340108%_
                           _%$%e339665340111%_
                           _%$%hd339666340114%_
                           _%$%tl339667340116%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl339661340100%_))
                        (let ((_%$%e339668340119%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl339661340100%_))))
                          (let ((_%$%tl339670340124%_
                                 (##cdr _%$%e339668340119%_))
                                (_%$%hd339669340122%_
                                 (##car _%$%e339668340119%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl339670340124%_))
                                (_%__match346418346419%_
                                 _%$%e339638340039%_
                                 _%$%hd339639340042%_
                                 _%$%tl339640340044%_
                                 _%$%e339641340047%_
                                 _%$%hd339642340050%_
                                 _%$%tl339643340052%_
                                 _%$%e339644340055%_
                                 _%$%hd339645340058%_
                                 _%$%tl339646340060%_
                                 _%$%e339647340063%_
                                 _%$%hd339648340066%_
                                 _%$%tl339649340068%_
                                 _%$%e339650340071%_
                                 _%$%hd339651340074%_
                                 _%$%tl339652340076%_
                                 _%$%e339653340079%_
                                 _%$%hd339654340082%_
                                 _%$%tl339655340084%_
                                 _%$%e339656340087%_
                                 _%$%hd339657340090%_
                                 _%$%tl339658340092%_
                                 _%$%e339659340095%_
                                 _%$%hd339660340098%_
                                 _%$%tl339661340100%_
                                 _%$%e339662340103%_
                                 _%$%hd339663340106%_
                                 _%$%tl339664340108%_
                                 _%$%e339665340111%_
                                 _%$%hd339666340114%_
                                 _%$%tl339667340116%_
                                 _%$%e339668340119%_
                                 _%$%hd339669340122%_
                                 _%$%tl339670340124%_)
                                (_%__kont346055346056%_))))
                        (_%__match346534346535%_
                         _%$%e339638340039%_
                         _%$%hd339639340042%_
                         _%$%tl339640340044%_
                         _%$%e339641340047%_
                         _%$%hd339642340050%_
                         _%$%tl339643340052%_
                         _%$%e339644340055%_
                         _%$%hd339645340058%_
                         _%$%tl339646340060%_
                         _%$%e339647340063%_
                         _%$%hd339648340066%_
                         _%$%tl339649340068%_
                         _%$%e339650340071%_
                         _%$%hd339651340074%_
                         _%$%tl339652340076%_
                         _%$%e339653340079%_
                         _%$%hd339654340082%_
                         _%$%tl339655340084%_
                         _%$%e339656340087%_
                         _%$%hd339657340090%_
                         _%$%tl339658340092%_
                         _%$%e339659340095%_
                         _%$%hd339660340098%_
                         _%$%tl339661340100%_))))
                 (_%__match346332346333%_
                  (lambda (_%$%e339604340216%_
                           _%$%hd339605340219%_
                           _%$%tl339606340221%_
                           _%$%e339607340224%_
                           _%$%hd339608340227%_
                           _%$%tl339609340229%_
                           _%$%e339610340232%_
                           _%$%hd339611340235%_
                           _%$%tl339612340237%_
                           _%$%e339613340240%_
                           _%$%hd339614340243%_
                           _%$%tl339615340245%_
                           _%$%e339616340248%_
                           _%$%hd339617340251%_
                           _%$%tl339618340253%_
                           _%$%e339619340256%_
                           _%$%hd339620340259%_
                           _%$%tl339621340261%_
                           _%$%e339622340264%_
                           _%$%hd339623340267%_
                           _%$%tl339624340269%_
                           _%$%e339625340272%_
                           _%$%hd339626340275%_
                           _%$%tl339627340277%_
                           _%$%e339628340280%_
                           _%$%hd339629340283%_
                           _%$%tl339630340285%_
                           _%$%e339631340288%_
                           _%$%hd339632340291%_
                           _%$%tl339633340293%_)
                    (let ((_%$%g339601340296%_ _%$%hd339632340291%_)
                          (_%$%g339602340297%_ _%$%hd339623340267%_)
                          (_%$%g339603340298%_ _%$%hd339614340243%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g339603340298%_
                                      'slot-ref))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g339603340298%_
                                      'unchecked-slot-ref)))
                               (let ((__tmp347285
                                      (##unchecked-structure-ref
                                       _%self339485%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g339602340297%_
                                  __tmp347285)))
                          (_%__kont346047346048%_
                           _%$%g339601340296%_
                           _%$%g339602340297%_
                           _%$%g339603340298%_)
                          (_%__match346536346537%_
                           _%$%e339604340216%_
                           _%$%hd339605340219%_
                           _%$%tl339606340221%_
                           _%$%e339607340224%_
                           _%$%hd339608340227%_
                           _%$%tl339609340229%_
                           _%$%e339610340232%_
                           _%$%hd339611340235%_
                           _%$%tl339612340237%_
                           _%$%e339613340240%_
                           _%$%hd339614340243%_
                           _%$%tl339615340245%_
                           _%$%e339616340248%_
                           _%$%hd339617340251%_
                           _%$%tl339618340253%_
                           _%$%e339619340256%_
                           _%$%hd339620340259%_
                           _%$%tl339621340261%_
                           _%$%e339622340264%_
                           _%$%hd339623340267%_
                           _%$%tl339624340269%_
                           _%$%e339625340272%_
                           _%$%hd339626340275%_
                           _%$%tl339627340277%_)))))
                 (_%__match346330346331%_
                  (lambda (_%$%e339604340216%_
                           _%$%hd339605340219%_
                           _%$%tl339606340221%_
                           _%$%e339607340224%_
                           _%$%hd339608340227%_
                           _%$%tl339609340229%_
                           _%$%e339610340232%_
                           _%$%hd339611340235%_
                           _%$%tl339612340237%_
                           _%$%e339613340240%_
                           _%$%hd339614340243%_
                           _%$%tl339615340245%_
                           _%$%e339616340248%_
                           _%$%hd339617340251%_
                           _%$%tl339618340253%_
                           _%$%e339619340256%_
                           _%$%hd339620340259%_
                           _%$%tl339621340261%_
                           _%$%e339622340264%_
                           _%$%hd339623340267%_
                           _%$%tl339624340269%_
                           _%$%e339625340272%_
                           _%$%hd339626340275%_
                           _%$%tl339627340277%_
                           _%$%e339628340280%_
                           _%$%hd339629340283%_
                           _%$%tl339630340285%_
                           _%$%e339631340288%_
                           _%$%hd339632340291%_
                           _%$%tl339633340293%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl339627340277%_))
                        (_%__match346332346333%_
                         _%$%e339604340216%_
                         _%$%hd339605340219%_
                         _%$%tl339606340221%_
                         _%$%e339607340224%_
                         _%$%hd339608340227%_
                         _%$%tl339609340229%_
                         _%$%e339610340232%_
                         _%$%hd339611340235%_
                         _%$%tl339612340237%_
                         _%$%e339613340240%_
                         _%$%hd339614340243%_
                         _%$%tl339615340245%_
                         _%$%e339616340248%_
                         _%$%hd339617340251%_
                         _%$%tl339618340253%_
                         _%$%e339619340256%_
                         _%$%hd339620340259%_
                         _%$%tl339621340261%_
                         _%$%e339622340264%_
                         _%$%hd339623340267%_
                         _%$%tl339624340269%_
                         _%$%e339625340272%_
                         _%$%hd339626340275%_
                         _%$%tl339627340277%_
                         _%$%e339628340280%_
                         _%$%hd339629340283%_
                         _%$%tl339630340285%_
                         _%$%e339631340288%_
                         _%$%hd339632340291%_
                         _%$%tl339633340293%_)
                        (_%__match346410346411%_
                         _%$%e339604340216%_
                         _%$%hd339605340219%_
                         _%$%tl339606340221%_
                         _%$%e339607340224%_
                         _%$%hd339608340227%_
                         _%$%tl339609340229%_
                         _%$%e339610340232%_
                         _%$%hd339611340235%_
                         _%$%tl339612340237%_
                         _%$%e339613340240%_
                         _%$%hd339614340243%_
                         _%$%tl339615340245%_
                         _%$%e339616340248%_
                         _%$%hd339617340251%_
                         _%$%tl339618340253%_
                         _%$%e339619340256%_
                         _%$%hd339620340259%_
                         _%$%tl339621340261%_
                         _%$%e339622340264%_
                         _%$%hd339623340267%_
                         _%$%tl339624340269%_
                         _%$%e339625340272%_
                         _%$%hd339626340275%_
                         _%$%tl339627340277%_
                         _%$%e339628340280%_
                         _%$%hd339629340283%_
                         _%$%tl339630340285%_
                         _%$%e339631340288%_
                         _%$%hd339632340291%_
                         _%$%tl339633340293%_))))
                 (_%__match346320346321%_
                  (lambda (_%$%e339604340216%_
                           _%$%hd339605340219%_
                           _%$%tl339606340221%_
                           _%$%e339607340224%_
                           _%$%hd339608340227%_
                           _%$%tl339609340229%_
                           _%$%e339610340232%_
                           _%$%hd339611340235%_
                           _%$%tl339612340237%_
                           _%$%e339613340240%_
                           _%$%hd339614340243%_
                           _%$%tl339615340245%_
                           _%$%e339616340248%_
                           _%$%hd339617340251%_
                           _%$%tl339618340253%_
                           _%$%e339619340256%_
                           _%$%hd339620340259%_
                           _%$%tl339621340261%_
                           _%$%e339622340264%_
                           _%$%hd339623340267%_
                           _%$%tl339624340269%_
                           _%$%e339625340272%_
                           _%$%hd339626340275%_
                           _%$%tl339627340277%_
                           _%$%e339628340280%_
                           _%$%hd339629340283%_
                           _%$%tl339630340285%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd339629340283%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl339630340285%_))
                            (let ((_%$%e339631340288%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl339630340285%_))))
                              (let ((_%$%tl339633340293%_
                                     (##cdr _%$%e339631340288%_))
                                    (_%$%hd339632340291%_
                                     (##car _%$%e339631340288%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl339633340293%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl339627340277%_))
                                        (_%__match346332346333%_
                                         _%$%e339604340216%_
                                         _%$%hd339605340219%_
                                         _%$%tl339606340221%_
                                         _%$%e339607340224%_
                                         _%$%hd339608340227%_
                                         _%$%tl339609340229%_
                                         _%$%e339610340232%_
                                         _%$%hd339611340235%_
                                         _%$%tl339612340237%_
                                         _%$%e339613340240%_
                                         _%$%hd339614340243%_
                                         _%$%tl339615340245%_
                                         _%$%e339616340248%_
                                         _%$%hd339617340251%_
                                         _%$%tl339618340253%_
                                         _%$%e339619340256%_
                                         _%$%hd339620340259%_
                                         _%$%tl339621340261%_
                                         _%$%e339622340264%_
                                         _%$%hd339623340267%_
                                         _%$%tl339624340269%_
                                         _%$%e339625340272%_
                                         _%$%hd339626340275%_
                                         _%$%tl339627340277%_
                                         _%$%e339628340280%_
                                         _%$%hd339629340283%_
                                         _%$%tl339630340285%_
                                         _%$%e339631340288%_
                                         _%$%hd339632340291%_
                                         _%$%tl339633340293%_)
                                        (_%__match346410346411%_
                                         _%$%e339604340216%_
                                         _%$%hd339605340219%_
                                         _%$%tl339606340221%_
                                         _%$%e339607340224%_
                                         _%$%hd339608340227%_
                                         _%$%tl339609340229%_
                                         _%$%e339610340232%_
                                         _%$%hd339611340235%_
                                         _%$%tl339612340237%_
                                         _%$%e339613340240%_
                                         _%$%hd339614340243%_
                                         _%$%tl339615340245%_
                                         _%$%e339616340248%_
                                         _%$%hd339617340251%_
                                         _%$%tl339618340253%_
                                         _%$%e339619340256%_
                                         _%$%hd339620340259%_
                                         _%$%tl339621340261%_
                                         _%$%e339622340264%_
                                         _%$%hd339623340267%_
                                         _%$%tl339624340269%_
                                         _%$%e339625340272%_
                                         _%$%hd339626340275%_
                                         _%$%tl339627340277%_
                                         _%$%e339628340280%_
                                         _%$%hd339629340283%_
                                         _%$%tl339630340285%_
                                         _%$%e339631340288%_
                                         _%$%hd339632340291%_
                                         _%$%tl339633340293%_))
                                    (_%__match346534346535%_
                                     _%$%e339604340216%_
                                     _%$%hd339605340219%_
                                     _%$%tl339606340221%_
                                     _%$%e339607340224%_
                                     _%$%hd339608340227%_
                                     _%$%tl339609340229%_
                                     _%$%e339610340232%_
                                     _%$%hd339611340235%_
                                     _%$%tl339612340237%_
                                     _%$%e339613340240%_
                                     _%$%hd339614340243%_
                                     _%$%tl339615340245%_
                                     _%$%e339616340248%_
                                     _%$%hd339617340251%_
                                     _%$%tl339618340253%_
                                     _%$%e339619340256%_
                                     _%$%hd339620340259%_
                                     _%$%tl339621340261%_
                                     _%$%e339622340264%_
                                     _%$%hd339623340267%_
                                     _%$%tl339624340269%_
                                     _%$%e339625340272%_
                                     _%$%hd339626340275%_
                                     _%$%tl339627340277%_))))
                            (_%__match346534346535%_
                             _%$%e339604340216%_
                             _%$%hd339605340219%_
                             _%$%tl339606340221%_
                             _%$%e339607340224%_
                             _%$%hd339608340227%_
                             _%$%tl339609340229%_
                             _%$%e339610340232%_
                             _%$%hd339611340235%_
                             _%$%tl339612340237%_
                             _%$%e339613340240%_
                             _%$%hd339614340243%_
                             _%$%tl339615340245%_
                             _%$%e339616340248%_
                             _%$%hd339617340251%_
                             _%$%tl339618340253%_
                             _%$%e339619340256%_
                             _%$%hd339620340259%_
                             _%$%tl339621340261%_
                             _%$%e339622340264%_
                             _%$%hd339623340267%_
                             _%$%tl339624340269%_
                             _%$%e339625340272%_
                             _%$%hd339626340275%_
                             _%$%tl339627340277%_))
                        (_%__match346534346535%_
                         _%$%e339604340216%_
                         _%$%hd339605340219%_
                         _%$%tl339606340221%_
                         _%$%e339607340224%_
                         _%$%hd339608340227%_
                         _%$%tl339609340229%_
                         _%$%e339610340232%_
                         _%$%hd339611340235%_
                         _%$%tl339612340237%_
                         _%$%e339613340240%_
                         _%$%hd339614340243%_
                         _%$%tl339615340245%_
                         _%$%e339616340248%_
                         _%$%hd339617340251%_
                         _%$%tl339618340253%_
                         _%$%e339619340256%_
                         _%$%hd339620340259%_
                         _%$%tl339621340261%_
                         _%$%e339622340264%_
                         _%$%hd339623340267%_
                         _%$%tl339624340269%_
                         _%$%e339625340272%_
                         _%$%hd339626340275%_
                         _%$%tl339627340277%_))))
                 (_%__match346252346253%_
                  (lambda (_%$%e339553340381%_
                           _%$%hd339554340384%_
                           _%$%tl339555340386%_
                           _%$%e339556340389%_
                           _%$%hd339557340392%_
                           _%$%tl339558340394%_
                           _%$%e339559340397%_
                           _%$%hd339560340400%_
                           _%$%tl339561340402%_
                           _%$%e339562340405%_
                           _%$%hd339563340408%_
                           _%$%tl339564340410%_
                           _%$%e339565340413%_
                           _%$%hd339566340416%_
                           _%$%tl339567340418%_
                           _%$%e339568340421%_
                           _%$%hd339569340424%_
                           _%$%tl339570340426%_
                           _%$%e339571340429%_
                           _%$%hd339572340432%_
                           _%$%tl339573340434%_
                           _%$%e339574340437%_
                           _%$%hd339575340440%_
                           _%$%tl339576340442%_
                           _%$%e339577340445%_
                           _%$%hd339578340448%_
                           _%$%tl339579340450%_
                           _%$%e339580340453%_
                           _%$%hd339581340456%_
                           _%$%tl339582340458%_
                           _%$%e339583340461%_
                           _%$%hd339584340464%_
                           _%$%tl339585340466%_
                           _%$%e339586340469%_
                           _%$%hd339587340472%_
                           _%$%tl339588340474%_
                           _%$%e339589340477%_
                           _%$%hd339590340480%_
                           _%$%tl339591340482%_
                           _%__splice346045346046%_
                           _%$%target339592340485%_
                           _%$%tl339594340487%_)
                    (letrec ((_%$%loop339595340490%_
                              (lambda (_%$%hd339593340493%_
                                       _%$%args339599340495%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd339593340493%_))
                                    (let ((_%$%e339596340497%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd339593340493%_))))
                                      (let ((_%$%lp-tl339598340502%_
                                             (##cdr _%$%e339596340497%_))
                                            (_%$%lp-hd339597340500%_
                                             (##car _%$%e339596340497%_)))
                                        (let ((__tmp347286
                                               (cons _%$%lp-hd339597340500%_
                                                     _%$%args339599340495%_)))
                                          (declare (not safe))
                                          (_%$%loop339595340490%_
                                           _%$%lp-tl339598340502%_
                                           __tmp347286))))
                                    (let ((_%$%args339600340505%_
                                           (reverse _%$%args339599340495%_)))
                                      (let ((_%$%g339548340507%_
                                             _%$%args339600340505%_)
                                            (_%$%g339549340508%_
                                             _%$%hd339590340480%_)
                                            (_%$%g339550340509%_
                                             _%$%hd339581340456%_)
                                            (_%$%g339551340510%_
                                             _%$%hd339572340432%_)
                                            (_%$%g339552340511%_
                                             _%$%hd339563340408%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g339552340511%_
                                                    'apply))
                                                 (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g339551340510%_
                                                    'call-method))
                                                 (let ((__tmp347287
                                                        (##unchecked-structure-ref
                                                         _%self339485%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g339550340509%_
                                                    __tmp347287)))
                                            (_%__kont346043346044%_
                                             _%$%g339548340507%_
                                             _%$%g339549340508%_
                                             _%$%g339550340509%_
                                             _%$%g339551340510%_
                                             _%$%g339552340511%_)
                                            (_%__kont346055346056%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop339595340490%_
                         _%$%target339592340485%_
                         '())))))
                 (_%__match346210346211%_
                  (lambda (_%$%e339553340381%_
                           _%$%hd339554340384%_
                           _%$%tl339555340386%_
                           _%$%e339556340389%_
                           _%$%hd339557340392%_
                           _%$%tl339558340394%_
                           _%$%e339559340397%_
                           _%$%hd339560340400%_
                           _%$%tl339561340402%_
                           _%$%e339562340405%_
                           _%$%hd339563340408%_
                           _%$%tl339564340410%_
                           _%$%e339565340413%_
                           _%$%hd339566340416%_
                           _%$%tl339567340418%_
                           _%$%e339568340421%_
                           _%$%hd339569340424%_
                           _%$%tl339570340426%_
                           _%$%e339571340429%_
                           _%$%hd339572340432%_
                           _%$%tl339573340434%_
                           _%$%e339574340437%_
                           _%$%hd339575340440%_
                           _%$%tl339576340442%_
                           _%$%e339577340445%_
                           _%$%hd339578340448%_
                           _%$%tl339579340450%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd339578340448%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl339579340450%_))
                            (let ((_%$%e339580340453%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl339579340450%_))))
                              (let ((_%$%tl339582340458%_
                                     (##cdr _%$%e339580340453%_))
                                    (_%$%hd339581340456%_
                                     (##car _%$%e339580340453%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl339582340458%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl339576340442%_))
                                        (let ((_%$%e339583340461%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl339576340442%_))))
                                          (let ((_%$%tl339585340466%_
                                                 (##cdr _%$%e339583340461%_))
                                                (_%$%hd339584340464%_
                                                 (##car _%$%e339583340461%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd339584340464%_))
                                                (let ((_%$%e339586340469%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd339584340464%_))))
                                                  (let ((_%$%tl339588340474%_
                                                         (##cdr _%$%e339586340469%_))
                                                        (_%$%hd339587340472%_
                                                         (##car _%$%e339586340469%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd339587340472%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd339587340472%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl339588340474%_))
                        (let ((_%$%e339589340477%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl339588340474%_))))
                          (let ((_%$%tl339591340482%_
                                 (##cdr _%$%e339589340477%_))
                                (_%$%hd339590340480%_
                                 (##car _%$%e339589340477%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl339591340482%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl339585340466%_))
                                    (let ((_%__splice346045346046%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl339585340466%_
                                              '0))))
                                      (let ((_%$%tl339594340487%_
                                             (##vector-ref
                                              _%__splice346045346046%_
                                              '1))
                                            (_%$%target339592340485%_
                                             (##vector-ref
                                              _%__splice346045346046%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl339594340487%_))
                                            (_%__match346252346253%_
                                             _%$%e339553340381%_
                                             _%$%hd339554340384%_
                                             _%$%tl339555340386%_
                                             _%$%e339556340389%_
                                             _%$%hd339557340392%_
                                             _%$%tl339558340394%_
                                             _%$%e339559340397%_
                                             _%$%hd339560340400%_
                                             _%$%tl339561340402%_
                                             _%$%e339562340405%_
                                             _%$%hd339563340408%_
                                             _%$%tl339564340410%_
                                             _%$%e339565340413%_
                                             _%$%hd339566340416%_
                                             _%$%tl339567340418%_
                                             _%$%e339568340421%_
                                             _%$%hd339569340424%_
                                             _%$%tl339570340426%_
                                             _%$%e339571340429%_
                                             _%$%hd339572340432%_
                                             _%$%tl339573340434%_
                                             _%$%e339574340437%_
                                             _%$%hd339575340440%_
                                             _%$%tl339576340442%_
                                             _%$%e339577340445%_
                                             _%$%hd339578340448%_
                                             _%$%tl339579340450%_
                                             _%$%e339580340453%_
                                             _%$%hd339581340456%_
                                             _%$%tl339582340458%_
                                             _%$%e339583340461%_
                                             _%$%hd339584340464%_
                                             _%$%tl339585340466%_
                                             _%$%e339586340469%_
                                             _%$%hd339587340472%_
                                             _%$%tl339588340474%_
                                             _%$%e339589340477%_
                                             _%$%hd339590340480%_
                                             _%$%tl339591340482%_
                                             _%__splice346045346046%_
                                             _%$%target339592340485%_
                                             _%$%tl339594340487%_)
                                            (_%__kont346055346056%_))))
                                    (_%__kont346055346056%_))
                                (_%__kont346055346056%_))))
                        (_%__kont346055346056%_))
                    (_%__kont346055346056%_))
                (_%__kont346055346056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont346055346056%_))))
                                        (_%__match346534346535%_
                                         _%$%e339553340381%_
                                         _%$%hd339554340384%_
                                         _%$%tl339555340386%_
                                         _%$%e339556340389%_
                                         _%$%hd339557340392%_
                                         _%$%tl339558340394%_
                                         _%$%e339559340397%_
                                         _%$%hd339560340400%_
                                         _%$%tl339561340402%_
                                         _%$%e339562340405%_
                                         _%$%hd339563340408%_
                                         _%$%tl339564340410%_
                                         _%$%e339565340413%_
                                         _%$%hd339566340416%_
                                         _%$%tl339567340418%_
                                         _%$%e339568340421%_
                                         _%$%hd339569340424%_
                                         _%$%tl339570340426%_
                                         _%$%e339571340429%_
                                         _%$%hd339572340432%_
                                         _%$%tl339573340434%_
                                         _%$%e339574340437%_
                                         _%$%hd339575340440%_
                                         _%$%tl339576340442%_))
                                    (_%__match346534346535%_
                                     _%$%e339553340381%_
                                     _%$%hd339554340384%_
                                     _%$%tl339555340386%_
                                     _%$%e339556340389%_
                                     _%$%hd339557340392%_
                                     _%$%tl339558340394%_
                                     _%$%e339559340397%_
                                     _%$%hd339560340400%_
                                     _%$%tl339561340402%_
                                     _%$%e339562340405%_
                                     _%$%hd339563340408%_
                                     _%$%tl339564340410%_
                                     _%$%e339565340413%_
                                     _%$%hd339566340416%_
                                     _%$%tl339567340418%_
                                     _%$%e339568340421%_
                                     _%$%hd339569340424%_
                                     _%$%tl339570340426%_
                                     _%$%e339571340429%_
                                     _%$%hd339572340432%_
                                     _%$%tl339573340434%_
                                     _%$%e339574340437%_
                                     _%$%hd339575340440%_
                                     _%$%tl339576340442%_))))
                            (_%__match346534346535%_
                             _%$%e339553340381%_
                             _%$%hd339554340384%_
                             _%$%tl339555340386%_
                             _%$%e339556340389%_
                             _%$%hd339557340392%_
                             _%$%tl339558340394%_
                             _%$%e339559340397%_
                             _%$%hd339560340400%_
                             _%$%tl339561340402%_
                             _%$%e339562340405%_
                             _%$%hd339563340408%_
                             _%$%tl339564340410%_
                             _%$%e339565340413%_
                             _%$%hd339566340416%_
                             _%$%tl339567340418%_
                             _%$%e339568340421%_
                             _%$%hd339569340424%_
                             _%$%tl339570340426%_
                             _%$%e339571340429%_
                             _%$%hd339572340432%_
                             _%$%tl339573340434%_
                             _%$%e339574340437%_
                             _%$%hd339575340440%_
                             _%$%tl339576340442%_))
                        (_%__match346320346321%_
                         _%$%e339553340381%_
                         _%$%hd339554340384%_
                         _%$%tl339555340386%_
                         _%$%e339556340389%_
                         _%$%hd339557340392%_
                         _%$%tl339558340394%_
                         _%$%e339559340397%_
                         _%$%hd339560340400%_
                         _%$%tl339561340402%_
                         _%$%e339562340405%_
                         _%$%hd339563340408%_
                         _%$%tl339564340410%_
                         _%$%e339565340413%_
                         _%$%hd339566340416%_
                         _%$%tl339567340418%_
                         _%$%e339568340421%_
                         _%$%hd339569340424%_
                         _%$%tl339570340426%_
                         _%$%e339571340429%_
                         _%$%hd339572340432%_
                         _%$%tl339573340434%_
                         _%$%e339574340437%_
                         _%$%hd339575340440%_
                         _%$%tl339576340442%_
                         _%$%e339577340445%_
                         _%$%hd339578340448%_
                         _%$%tl339579340450%_))))
                 (_%__match346142346143%_
                  (lambda (_%$%e339509340614%_
                           _%$%hd339510340617%_
                           _%$%tl339511340619%_
                           _%$%e339512340622%_
                           _%$%hd339513340625%_
                           _%$%tl339514340627%_
                           _%$%e339515340630%_
                           _%$%hd339516340633%_
                           _%$%tl339517340635%_
                           _%$%e339518340638%_
                           _%$%hd339519340641%_
                           _%$%tl339520340643%_
                           _%$%e339521340646%_
                           _%$%hd339522340649%_
                           _%$%tl339523340651%_
                           _%$%e339524340654%_
                           _%$%hd339525340657%_
                           _%$%tl339526340659%_
                           _%$%e339527340662%_
                           _%$%hd339528340665%_
                           _%$%tl339529340667%_
                           _%$%e339530340670%_
                           _%$%hd339531340673%_
                           _%$%tl339532340675%_
                           _%$%e339533340678%_
                           _%$%hd339534340681%_
                           _%$%tl339535340683%_
                           _%$%e339536340686%_
                           _%$%hd339537340689%_
                           _%$%tl339538340691%_
                           _%__splice346041346042%_
                           _%$%target339539340694%_
                           _%$%tl339541340696%_)
                    (letrec ((_%$%loop339542340699%_
                              (lambda (_%$%hd339540340702%_
                                       _%$%args339546340704%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd339540340702%_))
                                    (let ((_%$%e339543340706%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd339540340702%_))))
                                      (let ((_%$%lp-tl339545340711%_
                                             (##cdr _%$%e339543340706%_))
                                            (_%$%lp-hd339544340709%_
                                             (##car _%$%e339543340706%_)))
                                        (let ((__tmp347288
                                               (cons _%$%lp-hd339544340709%_
                                                     _%$%args339546340704%_)))
                                          (declare (not safe))
                                          (_%$%loop339542340699%_
                                           _%$%lp-tl339545340711%_
                                           __tmp347288))))
                                    (let ((_%$%args339547340714%_
                                           (reverse _%$%args339546340704%_)))
                                      (let ((_%$%g339505340716%_
                                             _%$%args339547340714%_)
                                            (_%$%g339506340717%_
                                             _%$%hd339537340689%_)
                                            (_%$%g339507340718%_
                                             _%$%hd339528340665%_)
                                            (_%$%g339508340719%_
                                             _%$%hd339519340641%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g339508340719%_
                                                    'call-method))
                                                 (let ((__tmp347289
                                                        (##unchecked-structure-ref
                                                         _%self339485%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g339507340718%_
                                                    __tmp347289)))
                                            (_%__kont346039346040%_
                                             _%$%g339505340716%_
                                             _%$%g339506340717%_
                                             _%$%g339507340718%_
                                             _%$%g339508340719%_)
                                            (_%__match346330346331%_
                                             _%$%e339509340614%_
                                             _%$%hd339510340617%_
                                             _%$%tl339511340619%_
                                             _%$%e339512340622%_
                                             _%$%hd339513340625%_
                                             _%$%tl339514340627%_
                                             _%$%e339515340630%_
                                             _%$%hd339516340633%_
                                             _%$%tl339517340635%_
                                             _%$%e339518340638%_
                                             _%$%hd339519340641%_
                                             _%$%tl339520340643%_
                                             _%$%e339521340646%_
                                             _%$%hd339522340649%_
                                             _%$%tl339523340651%_
                                             _%$%e339524340654%_
                                             _%$%hd339525340657%_
                                             _%$%tl339526340659%_
                                             _%$%e339527340662%_
                                             _%$%hd339528340665%_
                                             _%$%tl339529340667%_
                                             _%$%e339530340670%_
                                             _%$%hd339531340673%_
                                             _%$%tl339532340675%_
                                             _%$%e339533340678%_
                                             _%$%hd339534340681%_
                                             _%$%tl339535340683%_
                                             _%$%e339536340686%_
                                             _%$%hd339537340689%_
                                             _%$%tl339538340691%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop339542340699%_
                         _%$%target339539340694%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx346037346038%_))
                (let ((_%$%e339509340614%_
                       (let () (##fast-call gx#stx-e _%__stx346037346038%_))))
                  (let ((_%$%tl339511340619%_ (##cdr _%$%e339509340614%_))
                        (_%$%hd339510340617%_ (##car _%$%e339509340614%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl339511340619%_))
                        (let ((_%$%e339512340622%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl339511340619%_))))
                          (let ((_%$%tl339514340627%_
                                 (##cdr _%$%e339512340622%_))
                                (_%$%hd339513340625%_
                                 (##car _%$%e339512340622%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd339513340625%_))
                                (let ((_%$%e339515340630%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd339513340625%_))))
                                  (let ((_%$%tl339517340635%_
                                         (##cdr _%$%e339515340630%_))
                                        (_%$%hd339516340633%_
                                         (##car _%$%e339515340630%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd339516340633%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd339516340633%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl339517340635%_))
                                                (let ((_%$%e339518340638%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl339517340635%_))))
                                                  (let ((_%$%tl339520340643%_
                                                         (##cdr _%$%e339518340638%_))
                                                        (_%$%hd339519340641%_
                                                         (##car _%$%e339518340638%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl339520340643%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl339514340627%_))
                                                            (let ((_%$%e339521340646%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl339514340627%_))))
                      (let ((_%$%tl339523340651%_ (##cdr _%$%e339521340646%_))
                            (_%$%hd339522340649%_ (##car _%$%e339521340646%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd339522340649%_))
                            (let ((_%$%e339524340654%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd339522340649%_))))
                              (let ((_%$%tl339526340659%_
                                     (##cdr _%$%e339524340654%_))
                                    (_%$%hd339525340657%_
                                     (##car _%$%e339524340654%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd339525340657%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd339525340657%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl339526340659%_))
                                            (let ((_%$%e339527340662%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl339526340659%_))))
                                              (let ((_%$%tl339529340667%_
                                                     (##cdr _%$%e339527340662%_))
                                                    (_%$%hd339528340665%_
                                                     (##car _%$%e339527340662%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl339529340667%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl339523340651%_))
                                                        (let ((_%$%e339530340670%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl339523340651%_))))
                  (let ((_%$%tl339532340675%_ (##cdr _%$%e339530340670%_))
                        (_%$%hd339531340673%_ (##car _%$%e339530340670%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd339531340673%_))
                        (let ((_%$%e339533340678%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd339531340673%_))))
                          (let ((_%$%tl339535340683%_
                                 (##cdr _%$%e339533340678%_))
                                (_%$%hd339534340681%_
                                 (##car _%$%e339533340678%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd339534340681%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#quote
                                       _%$%hd339534340681%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl339535340683%_))
                                        (let ((_%$%e339536340686%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl339535340683%_))))
                                          (let ((_%$%tl339538340691%_
                                                 (##cdr _%$%e339536340686%_))
                                                (_%$%hd339537340689%_
                                                 (##car _%$%e339536340686%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl339538340691%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair/null?
                                                       _%$%tl339532340675%_))
                                                    (let ((_%__splice346041346042%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#syntax-split-splice->vector
                                                              _%$%tl339532340675%_
                                                              '0))))
                                                      (let ((_%$%tl339541340696%_
                                                             (##vector-ref
                                                              _%__splice346041346042%_
                                                              '1))
                                                            (_%$%target339539340694%_
                                                             (##vector-ref
                                                              _%__splice346041346042%_
                                                              '0)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl339541340696%_))
                                                            (_%__match346142346143%_
                                                             _%$%e339509340614%_
                                                             _%$%hd339510340617%_
                                                             _%$%tl339511340619%_
                                                             _%$%e339512340622%_
                                                             _%$%hd339513340625%_
                                                             _%$%tl339514340627%_
                                                             _%$%e339515340630%_
                                                             _%$%hd339516340633%_
                                                             _%$%tl339517340635%_
                                                             _%$%e339518340638%_
                                                             _%$%hd339519340641%_
                                                             _%$%tl339520340643%_
                                                             _%$%e339521340646%_
                                                             _%$%hd339522340649%_
                                                             _%$%tl339523340651%_
                                                             _%$%e339524340654%_
                                                             _%$%hd339525340657%_
                                                             _%$%tl339526340659%_
                                                             _%$%e339527340662%_
                                                             _%$%hd339528340665%_
                                                             _%$%tl339529340667%_
                                                             _%$%e339530340670%_
                                                             _%$%hd339531340673%_
                                                             _%$%tl339532340675%_
                                                             _%$%e339533340678%_
                                                             _%$%hd339534340681%_
                                                             _%$%tl339535340683%_
                                                             _%$%e339536340686%_
                                                             _%$%hd339537340689%_
                                                             _%$%tl339538340691%_
                                                             _%__splice346041346042%_
                                                             _%$%target339539340694%_
                                                             _%$%tl339541340696%_)
                                                            (_%__match346330346331%_
                                                             _%$%e339509340614%_
                                                             _%$%hd339510340617%_
                                                             _%$%tl339511340619%_
                                                             _%$%e339512340622%_
                                                             _%$%hd339513340625%_
                                                             _%$%tl339514340627%_
                                                             _%$%e339515340630%_
                                                             _%$%hd339516340633%_
                                                             _%$%tl339517340635%_
                                                             _%$%e339518340638%_
                                                             _%$%hd339519340641%_
                                                             _%$%tl339520340643%_
                                                             _%$%e339521340646%_
                                                             _%$%hd339522340649%_
                                                             _%$%tl339523340651%_
                                                             _%$%e339524340654%_
                                                             _%$%hd339525340657%_
                                                             _%$%tl339526340659%_
                                                             _%$%e339527340662%_
                                                             _%$%hd339528340665%_
                                                             _%$%tl339529340667%_
                                                             _%$%e339530340670%_
                                                             _%$%hd339531340673%_
                                                             _%$%tl339532340675%_
                                                             _%$%e339533340678%_
                                                             _%$%hd339534340681%_
                                                             _%$%tl339535340683%_
                                                             _%$%e339536340686%_
                                                             _%$%hd339537340689%_
                                                             _%$%tl339538340691%_))))
                                                    (_%__match346330346331%_
                                                     _%$%e339509340614%_
                                                     _%$%hd339510340617%_
                                                     _%$%tl339511340619%_
                                                     _%$%e339512340622%_
                                                     _%$%hd339513340625%_
                                                     _%$%tl339514340627%_
                                                     _%$%e339515340630%_
                                                     _%$%hd339516340633%_
                                                     _%$%tl339517340635%_
                                                     _%$%e339518340638%_
                                                     _%$%hd339519340641%_
                                                     _%$%tl339520340643%_
                                                     _%$%e339521340646%_
                                                     _%$%hd339522340649%_
                                                     _%$%tl339523340651%_
                                                     _%$%e339524340654%_
                                                     _%$%hd339525340657%_
                                                     _%$%tl339526340659%_
                                                     _%$%e339527340662%_
                                                     _%$%hd339528340665%_
                                                     _%$%tl339529340667%_
                                                     _%$%e339530340670%_
                                                     _%$%hd339531340673%_
                                                     _%$%tl339532340675%_
                                                     _%$%e339533340678%_
                                                     _%$%hd339534340681%_
                                                     _%$%tl339535340683%_
                                                     _%$%e339536340686%_
                                                     _%$%hd339537340689%_
                                                     _%$%tl339538340691%_))
                                                (_%__match346534346535%_
                                                 _%$%e339509340614%_
                                                 _%$%hd339510340617%_
                                                 _%$%tl339511340619%_
                                                 _%$%e339512340622%_
                                                 _%$%hd339513340625%_
                                                 _%$%tl339514340627%_
                                                 _%$%e339515340630%_
                                                 _%$%hd339516340633%_
                                                 _%$%tl339517340635%_
                                                 _%$%e339518340638%_
                                                 _%$%hd339519340641%_
                                                 _%$%tl339520340643%_
                                                 _%$%e339521340646%_
                                                 _%$%hd339522340649%_
                                                 _%$%tl339523340651%_
                                                 _%$%e339524340654%_
                                                 _%$%hd339525340657%_
                                                 _%$%tl339526340659%_
                                                 _%$%e339527340662%_
                                                 _%$%hd339528340665%_
                                                 _%$%tl339529340667%_
                                                 _%$%e339530340670%_
                                                 _%$%hd339531340673%_
                                                 _%$%tl339532340675%_))))
                                        (_%__match346534346535%_
                                         _%$%e339509340614%_
                                         _%$%hd339510340617%_
                                         _%$%tl339511340619%_
                                         _%$%e339512340622%_
                                         _%$%hd339513340625%_
                                         _%$%tl339514340627%_
                                         _%$%e339515340630%_
                                         _%$%hd339516340633%_
                                         _%$%tl339517340635%_
                                         _%$%e339518340638%_
                                         _%$%hd339519340641%_
                                         _%$%tl339520340643%_
                                         _%$%e339521340646%_
                                         _%$%hd339522340649%_
                                         _%$%tl339523340651%_
                                         _%$%e339524340654%_
                                         _%$%hd339525340657%_
                                         _%$%tl339526340659%_
                                         _%$%e339527340662%_
                                         _%$%hd339528340665%_
                                         _%$%tl339529340667%_
                                         _%$%e339530340670%_
                                         _%$%hd339531340673%_
                                         _%$%tl339532340675%_))
                                    (_%__match346210346211%_
                                     _%$%e339509340614%_
                                     _%$%hd339510340617%_
                                     _%$%tl339511340619%_
                                     _%$%e339512340622%_
                                     _%$%hd339513340625%_
                                     _%$%tl339514340627%_
                                     _%$%e339515340630%_
                                     _%$%hd339516340633%_
                                     _%$%tl339517340635%_
                                     _%$%e339518340638%_
                                     _%$%hd339519340641%_
                                     _%$%tl339520340643%_
                                     _%$%e339521340646%_
                                     _%$%hd339522340649%_
                                     _%$%tl339523340651%_
                                     _%$%e339524340654%_
                                     _%$%hd339525340657%_
                                     _%$%tl339526340659%_
                                     _%$%e339527340662%_
                                     _%$%hd339528340665%_
                                     _%$%tl339529340667%_
                                     _%$%e339530340670%_
                                     _%$%hd339531340673%_
                                     _%$%tl339532340675%_
                                     _%$%e339533340678%_
                                     _%$%hd339534340681%_
                                     _%$%tl339535340683%_))
                                (_%__match346534346535%_
                                 _%$%e339509340614%_
                                 _%$%hd339510340617%_
                                 _%$%tl339511340619%_
                                 _%$%e339512340622%_
                                 _%$%hd339513340625%_
                                 _%$%tl339514340627%_
                                 _%$%e339515340630%_
                                 _%$%hd339516340633%_
                                 _%$%tl339517340635%_
                                 _%$%e339518340638%_
                                 _%$%hd339519340641%_
                                 _%$%tl339520340643%_
                                 _%$%e339521340646%_
                                 _%$%hd339522340649%_
                                 _%$%tl339523340651%_
                                 _%$%e339524340654%_
                                 _%$%hd339525340657%_
                                 _%$%tl339526340659%_
                                 _%$%e339527340662%_
                                 _%$%hd339528340665%_
                                 _%$%tl339529340667%_
                                 _%$%e339530340670%_
                                 _%$%hd339531340673%_
                                 _%$%tl339532340675%_))))
                        (_%__match346534346535%_
                         _%$%e339509340614%_
                         _%$%hd339510340617%_
                         _%$%tl339511340619%_
                         _%$%e339512340622%_
                         _%$%hd339513340625%_
                         _%$%tl339514340627%_
                         _%$%e339515340630%_
                         _%$%hd339516340633%_
                         _%$%tl339517340635%_
                         _%$%e339518340638%_
                         _%$%hd339519340641%_
                         _%$%tl339520340643%_
                         _%$%e339521340646%_
                         _%$%hd339522340649%_
                         _%$%tl339523340651%_
                         _%$%e339524340654%_
                         _%$%hd339525340657%_
                         _%$%tl339526340659%_
                         _%$%e339527340662%_
                         _%$%hd339528340665%_
                         _%$%tl339529340667%_
                         _%$%e339530340670%_
                         _%$%hd339531340673%_
                         _%$%tl339532340675%_))))
                (_%__match346472346473%_
                 _%$%e339509340614%_
                 _%$%hd339510340617%_
                 _%$%tl339511340619%_
                 _%$%e339512340622%_
                 _%$%hd339513340625%_
                 _%$%tl339514340627%_
                 _%$%e339515340630%_
                 _%$%hd339516340633%_
                 _%$%tl339517340635%_
                 _%$%e339518340638%_
                 _%$%hd339519340641%_
                 _%$%tl339520340643%_
                 _%$%e339521340646%_
                 _%$%hd339522340649%_
                 _%$%tl339523340651%_
                 _%$%e339524340654%_
                 _%$%hd339525340657%_
                 _%$%tl339526340659%_
                 _%$%e339527340662%_
                 _%$%hd339528340665%_
                 _%$%tl339529340667%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont346055346056%_))))
                                            (_%__kont346055346056%_))
                                        (_%__kont346055346056%_))
                                    (_%__kont346055346056%_))))
                            (_%__kont346055346056%_))))
                    (_%__kont346055346056%_))
                (_%__kont346055346056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont346055346056%_))
                                            (_%__kont346055346056%_))
                                        (_%__kont346055346056%_))))
                                (_%__kont346055346056%_))))
                        (_%__kont346055346056%_))))
                (_%__kont346055346056%_)))))))
  (define gxc#collect-object-refs-call%
    (lambda (_%self339453%_ _%stx339454%_)
      (let ((_%self339463%_ _%self339453%_))
        (gxc#__collect-object-refs-call% _%self339463%_ _%stx339454%_))))
  (define gxc#__subst-object-refs-call%
    (lambda (_%self338147%_ _%stx338148%_)
      (let ((_%self338157%_ _%self338147%_))
        (letrec ((_%field-for-slot338169%_
                  (lambda (_%slot339370%_ _%owner339371%_ _%checked?339372%_)
                    (if _%checked?339372%_
                        (let* ((_%h339380%_
                                (##unchecked-structure-ref
                                 _%self338157%_
                                 '5
                                 '#f
                                 '#f))
                               (_%key339383%_ _%owner339371%_)
                               (_%value339386%_ '#t)
                               (_%key339408%_
                                (let ((_%owner339400%_ _%h339380%_)
                                      (_%candidate339402%_ _%key339383%_))
                                  _%candidate339402%_))
                               (_%value339418%_
                                (let ((_%owner339410%_ _%h339380%_)
                                      (_%candidate339412%_ _%value339386%_))
                                  _%candidate339412%_)))
                          (##fast-call
                           __hash-put!
                           _%h339380%_
                           _%key339408%_
                           _%value339418%_))
                        '#!void)
                    (let* ((_%h339427%_
                            (##unchecked-structure-ref
                             _%self338157%_
                             '4
                             '#f
                             '#f))
                           (_%key339430%_ _%slot339370%_)
                           (_%key339451%_
                            (let ((_%owner339443%_ _%h339427%_)
                                  (_%candidate339445%_ _%key339430%_))
                              _%candidate339445%_)))
                      (##fast-call
                       __hash-ref__case0
                       _%h339427%_
                       _%key339451%_))))
                 (_%force-e338170%_
                  (lambda (_%target339368%_)
                    (cons '%#call
                          (cons (cons '%#ref (cons 'force '()))
                                (cons (cons '%#ref (cons _%target339368%_ '()))
                                      '()))))))
          (let* ((_%__stx346539346540%_ _%stx338148%_)
                 (_%$%g338178338400%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx346539346540%_)))))
            (let ((_%__kont346541346542%_
                   (lambda (_%$%g338180339279%_
                            _%$%g338181339280%_
                            _%$%g338182339281%_
                            _%$%g338183339282%_)
                     (let ((_%$method339361%_
                            (let* ((_%h339324%_
                                    (##unchecked-structure-ref
                                     _%self338157%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key339327%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g338181339280%_)))
                                   (_%key339348%_
                                    (let ((_%owner339340%_ _%h339324%_)
                                          (_%candidate339342%_ _%key339327%_))
                                      _%candidate339342%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h339324%_
                               _%key339348%_)))
                           (_%args339363%_
                            (map (lambda (_%$%g339349339351%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self338157%_
                                      _%$%g339349339351%_)))
                                 (let ((__tmp347290
                                        (lambda (_%$%g339353339356%_
                                                 _%$%g339354339358%_)
                                          (cons _%$%g339353339356%_
                                                _%$%g339354339358%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp347290
                                    '()
                                    _%$%g338180339279%_)))))
                       (let ((__tmp347291
                              (cons '%#call
                                    (cons (let ()
                                            (declare (not safe))
                                            (_%force-e338170%_
                                             _%$method339361%_))
                                          (cons (cons '%#ref
                                                      (cons (##unchecked-structure-ref
                                                             _%self338157%_
                                                             '1
                                                             '#f
                                                             '#f)
                                                            '()))
                                                _%args339363%_)))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp347291
                          _%stx338148%_)))))
                  (_%__kont346545346546%_
                   (lambda (_%$%g338223339078%_
                            _%$%g338224339079%_
                            _%$%g338225339080%_
                            _%$%g338226339081%_
                            _%$%g338227339082%_)
                     (let ((_%$method339168%_
                            (let* ((_%h339131%_
                                    (##unchecked-structure-ref
                                     _%self338157%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key339134%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g338224339079%_)))
                                   (_%key339155%_
                                    (let ((_%owner339147%_ _%h339131%_)
                                          (_%candidate339149%_ _%key339134%_))
                                      _%candidate339149%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h339131%_
                               _%key339155%_)))
                           (_%args339170%_
                            (map (lambda (_%$%g339156339158%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self338157%_
                                      _%$%g339156339158%_)))
                                 (let ((__tmp347292
                                        (lambda (_%$%g339160339163%_
                                                 _%$%g339161339165%_)
                                          (cons _%$%g339160339163%_
                                                _%$%g339161339165%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp347292
                                    '()
                                    _%$%g338223339078%_)))))
                       (let ((__tmp347293
                              (cons '%#call
                                    (cons (cons '%#ref (cons 'apply '()))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (_%force-e338170%_
                                                   _%$method339168%_))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self338157%_
                           '1
                           '#f
                           '#f)
                          '()))
              _%args339170%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp347293
                          _%stx338148%_)))))
                  (_%__kont346549346550%_
                   (lambda (_%$%g338276338876%_
                            _%$%g338277338877%_
                            _%$%g338278338878%_)
                     (let* ((_%$field338944%_
                             (let* ((_%h338918%_
                                     (##unchecked-structure-ref
                                      _%self338157%_
                                      '4
                                      '#f
                                      '#f))
                                    (_%key338921%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g338276338876%_)))
                                    (_%key338942%_
                                     (let ((_%owner338934%_ _%h338918%_)
                                           (_%candidate338936%_ _%key338921%_))
                                       _%candidate338936%_)))
                               (##fast-call
                                __hash-ref__case0
                                _%h338918%_
                                _%key338942%_)))
                            (__tmp347294
                             (cons '%#struct-unchecked-ref
                                   (cons (cons '%#ref
                                               (cons (##unchecked-structure-ref
                                                      _%self338157%_
                                                      '2
                                                      '#f
                                                      '#f)
                                                     '()))
                                         (cons (cons '%#ref
                                                     (cons _%$field338944%_
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self338157%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))))
                       (##fast-call
                        gxc#xform-wrap-source
                        __tmp347294
                        _%stx338148%_))))
                  (_%__kont346551346552%_
                   (lambda (_%$%g338309338715%_
                            _%$%g338310338716%_
                            _%$%g338311338717%_
                            _%$%g338312338718%_)
                     (let ((_%$field338787%_
                            (let* ((_%h338761%_
                                    (##unchecked-structure-ref
                                     _%self338157%_
                                     '4
                                     '#f
                                     '#f))
                                   (_%key338764%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g338310338716%_)))
                                   (_%key338785%_
                                    (let ((_%owner338777%_ _%h338761%_)
                                          (_%candidate338779%_ _%key338764%_))
                                      _%candidate338779%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h338761%_
                               _%key338785%_)))
                           (_%expr338789%_
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self338157%_
                               _%$%g338309338715%_))))
                       (let ((__tmp347295
                              (cons '%#struct-unchecked-set!
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%self338157%_
                                                       '2
                                                       '#f
                                                       '#f)
                                                      '()))
                                          (cons (cons '%#ref
                                                      (cons _%$field338787%_
                                                            '()))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self338157%_
                           '1
                           '#f
                           '#f)
                          '()))
              (cons _%expr338789%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp347295
                          _%stx338148%_)))))
                  (_%__kont346553346554%_
                   (lambda (_%$%g338346338584%_ _%$%g338347338585%_)
                     (let* ((_%accessor338607%_
                             (let ((__tmp347296
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g338347338585%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp347296)))
                            (_%klass338609%_
                             (let ((__tmp347297
                                    (##structure-ref
                                     _%accessor338607%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx338148%_
                                __tmp347297)))
                            (_%slot338614%_
                             (##structure-ref
                              _%accessor338607%_
                              '3
                              gxc#!accessor::t
                              '#f)))
                       (if (if (##structure-ref
                                _%accessor338607%_
                                '4
                                gxc#!accessor::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass338609%_
                                      _%slot338614%_))
                                   (##unchecked-structure-ref
                                    _%klass338609%_
                                    '8
                                    '#f
                                    '#f)))
                           _%stx338148%_
                           (let* ((_%$field338620%_
                                   (let ((__tmp347299
                                          (##structure-ref
                                           _%accessor338607%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp347298
                                          (##structure-ref
                                           _%accessor338607%_
                                           '4
                                           gxc#!accessor::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot338169%_
                                      _%slot338614%_
                                      __tmp347299
                                      __tmp347298)))
                                  (__tmp347300
                                   (cons '%#struct-unchecked-ref
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self338157%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field338620%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self338157%_
                                '1
                                '#f
                                '#f)
                               '()))
                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp347300
                              _%stx338148%_))))))
                  (_%__kont346555346556%_
                   (lambda (_%$%g338369338476%_
                            _%$%g338370338477%_
                            _%$%g338371338478%_)
                     (let* ((_%mutator338506%_
                             (let ((__tmp347301
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g338371338478%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp347301)))
                            (_%klass338508%_
                             (let ((__tmp347302
                                    (##structure-ref
                                     _%mutator338506%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx338148%_
                                __tmp347302)))
                            (_%slot338513%_
                             (##structure-ref
                              _%mutator338506%_
                              '3
                              gxc#!mutator::t
                              '#f))
                            (_%expr338515%_
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self338157%_
                                _%$%g338369338476%_))))
                       (if (if (##structure-ref
                                _%mutator338506%_
                                '4
                                gxc#!mutator::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass338508%_
                                      _%slot338513%_))
                                   (##unchecked-structure-ref
                                    _%klass338508%_
                                    '8
                                    '#f
                                    '#f)))
                           (let ((__tmp347303
                                  (cons '%#call
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g338371338478%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g338370338477%_
                                                                '()))
                                                    (cons _%expr338515%_
                                                          '()))))))
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp347303
                              _%stx338148%_))
                           (let* ((_%$field338521%_
                                   (let ((__tmp347305
                                          (##structure-ref
                                           _%mutator338506%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp347304
                                          (##structure-ref
                                           _%mutator338506%_
                                           '4
                                           gxc#!mutator::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot338169%_
                                      _%slot338513%_
                                      __tmp347305
                                      __tmp347304)))
                                  (__tmp347306
                                   (cons '%#struct-unchecked-set!
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self338157%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field338521%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self338157%_
                                '1
                                '#f
                                '#f)
                               '()))
                   (cons _%expr338515%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp347306
                              _%stx338148%_))))))
                  (_%__kont346557346558%_
                   (lambda ()
                     (let ()
                       (##fast-call
                        gxc#xform-operands
                        _%self338157%_
                        _%stx338148%_)))))
              (let* ((_%__match347038347039%_
                      (lambda (_%$%e338372338412%_
                               _%$%hd338373338415%_
                               _%$%tl338374338417%_
                               _%$%e338375338420%_
                               _%$%hd338376338423%_
                               _%$%tl338377338425%_
                               _%$%e338378338428%_
                               _%$%hd338379338431%_
                               _%$%tl338380338433%_
                               _%$%e338381338436%_
                               _%$%hd338382338439%_
                               _%$%tl338383338441%_
                               _%$%e338384338444%_
                               _%$%hd338385338447%_
                               _%$%tl338386338449%_
                               _%$%e338387338452%_
                               _%$%hd338388338455%_
                               _%$%tl338389338457%_
                               _%$%e338390338460%_
                               _%$%hd338391338463%_
                               _%$%tl338392338465%_
                               _%$%e338393338468%_
                               _%$%hd338394338471%_
                               _%$%tl338395338473%_)
                        (let ((_%$%g338369338476%_ _%$%hd338394338471%_)
                              (_%$%g338370338477%_ _%$%hd338391338463%_)
                              (_%$%g338371338478%_ _%$%hd338382338439%_))
                          (if (and (let ((__tmp347307
                                          (##unchecked-structure-ref
                                           _%self338157%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g338370338477%_
                                      __tmp347307))
                                   (##structure-instance-of?
                                    (let ((__tmp347308
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g338371338478%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp347308))
                                    'gxc#!mutator::t))
                              (_%__kont346555346556%_
                               _%$%g338369338476%_
                               _%$%g338370338477%_
                               _%$%g338371338478%_)
                              (_%__kont346557346558%_)))))
                     (_%__match347036347037%_
                      (lambda (_%$%e338372338412%_
                               _%$%hd338373338415%_
                               _%$%tl338374338417%_
                               _%$%e338375338420%_
                               _%$%hd338376338423%_
                               _%$%tl338377338425%_
                               _%$%e338378338428%_
                               _%$%hd338379338431%_
                               _%$%tl338380338433%_
                               _%$%e338381338436%_
                               _%$%hd338382338439%_
                               _%$%tl338383338441%_
                               _%$%e338384338444%_
                               _%$%hd338385338447%_
                               _%$%tl338386338449%_
                               _%$%e338387338452%_
                               _%$%hd338388338455%_
                               _%$%tl338389338457%_
                               _%$%e338390338460%_
                               _%$%hd338391338463%_
                               _%$%tl338392338465%_
                               _%$%e338393338468%_
                               _%$%hd338394338471%_
                               _%$%tl338395338473%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl338395338473%_))
                            (_%__match347038347039%_
                             _%$%e338372338412%_
                             _%$%hd338373338415%_
                             _%$%tl338374338417%_
                             _%$%e338375338420%_
                             _%$%hd338376338423%_
                             _%$%tl338377338425%_
                             _%$%e338378338428%_
                             _%$%hd338379338431%_
                             _%$%tl338380338433%_
                             _%$%e338381338436%_
                             _%$%hd338382338439%_
                             _%$%tl338383338441%_
                             _%$%e338384338444%_
                             _%$%hd338385338447%_
                             _%$%tl338386338449%_
                             _%$%e338387338452%_
                             _%$%hd338388338455%_
                             _%$%tl338389338457%_
                             _%$%e338390338460%_
                             _%$%hd338391338463%_
                             _%$%tl338392338465%_
                             _%$%e338393338468%_
                             _%$%hd338394338471%_
                             _%$%tl338395338473%_)
                            (_%__kont346557346558%_))))
                     (_%__match347030347031%_
                      (lambda (_%$%e338372338412%_
                               _%$%hd338373338415%_
                               _%$%tl338374338417%_
                               _%$%e338375338420%_
                               _%$%hd338376338423%_
                               _%$%tl338377338425%_
                               _%$%e338378338428%_
                               _%$%hd338379338431%_
                               _%$%tl338380338433%_
                               _%$%e338381338436%_
                               _%$%hd338382338439%_
                               _%$%tl338383338441%_
                               _%$%e338384338444%_
                               _%$%hd338385338447%_
                               _%$%tl338386338449%_
                               _%$%e338387338452%_
                               _%$%hd338388338455%_
                               _%$%tl338389338457%_
                               _%$%e338390338460%_
                               _%$%hd338391338463%_
                               _%$%tl338392338465%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338386338449%_))
                            (let ((_%$%e338393338468%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338386338449%_))))
                              (let ((_%$%tl338395338473%_
                                     (##cdr _%$%e338393338468%_))
                                    (_%$%hd338394338471%_
                                     (##car _%$%e338393338468%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338395338473%_))
                                    (_%__match347038347039%_
                                     _%$%e338372338412%_
                                     _%$%hd338373338415%_
                                     _%$%tl338374338417%_
                                     _%$%e338375338420%_
                                     _%$%hd338376338423%_
                                     _%$%tl338377338425%_
                                     _%$%e338378338428%_
                                     _%$%hd338379338431%_
                                     _%$%tl338380338433%_
                                     _%$%e338381338436%_
                                     _%$%hd338382338439%_
                                     _%$%tl338383338441%_
                                     _%$%e338384338444%_
                                     _%$%hd338385338447%_
                                     _%$%tl338386338449%_
                                     _%$%e338387338452%_
                                     _%$%hd338388338455%_
                                     _%$%tl338389338457%_
                                     _%$%e338390338460%_
                                     _%$%hd338391338463%_
                                     _%$%tl338392338465%_
                                     _%$%e338393338468%_
                                     _%$%hd338394338471%_
                                     _%$%tl338395338473%_)
                                    (_%__kont346557346558%_))))
                            (_%__kont346557346558%_))))
                     (_%__match346976346977%_
                      (lambda (_%$%e338348338528%_
                               _%$%hd338349338531%_
                               _%$%tl338350338533%_
                               _%$%e338351338536%_
                               _%$%hd338352338539%_
                               _%$%tl338353338541%_
                               _%$%e338354338544%_
                               _%$%hd338355338547%_
                               _%$%tl338356338549%_
                               _%$%e338357338552%_
                               _%$%hd338358338555%_
                               _%$%tl338359338557%_
                               _%$%e338360338560%_
                               _%$%hd338361338563%_
                               _%$%tl338362338565%_
                               _%$%e338363338568%_
                               _%$%hd338364338571%_
                               _%$%tl338365338573%_
                               _%$%e338366338576%_
                               _%$%hd338367338579%_
                               _%$%tl338368338581%_)
                        (let ((_%$%g338346338584%_ _%$%hd338367338579%_)
                              (_%$%g338347338585%_ _%$%hd338358338555%_))
                          (if (and (let ((__tmp347309
                                          (##unchecked-structure-ref
                                           _%self338157%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g338346338584%_
                                      __tmp347309))
                                   (##structure-instance-of?
                                    (let ((__tmp347310
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g338347338585%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp347310))
                                    'gxc#!accessor::t))
                              (_%__kont346553346554%_
                               _%$%g338346338584%_
                               _%$%g338347338585%_)
                              (_%__kont346557346558%_)))))
                     (_%__match346974346975%_
                      (lambda (_%$%e338348338528%_
                               _%$%hd338349338531%_
                               _%$%tl338350338533%_
                               _%$%e338351338536%_
                               _%$%hd338352338539%_
                               _%$%tl338353338541%_
                               _%$%e338354338544%_
                               _%$%hd338355338547%_
                               _%$%tl338356338549%_
                               _%$%e338357338552%_
                               _%$%hd338358338555%_
                               _%$%tl338359338557%_
                               _%$%e338360338560%_
                               _%$%hd338361338563%_
                               _%$%tl338362338565%_
                               _%$%e338363338568%_
                               _%$%hd338364338571%_
                               _%$%tl338365338573%_
                               _%$%e338366338576%_
                               _%$%hd338367338579%_
                               _%$%tl338368338581%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl338362338565%_))
                            (_%__match346976346977%_
                             _%$%e338348338528%_
                             _%$%hd338349338531%_
                             _%$%tl338350338533%_
                             _%$%e338351338536%_
                             _%$%hd338352338539%_
                             _%$%tl338353338541%_
                             _%$%e338354338544%_
                             _%$%hd338355338547%_
                             _%$%tl338356338549%_
                             _%$%e338357338552%_
                             _%$%hd338358338555%_
                             _%$%tl338359338557%_
                             _%$%e338360338560%_
                             _%$%hd338361338563%_
                             _%$%tl338362338565%_
                             _%$%e338363338568%_
                             _%$%hd338364338571%_
                             _%$%tl338365338573%_
                             _%$%e338366338576%_
                             _%$%hd338367338579%_
                             _%$%tl338368338581%_)
                            (_%__match347030347031%_
                             _%$%e338348338528%_
                             _%$%hd338349338531%_
                             _%$%tl338350338533%_
                             _%$%e338351338536%_
                             _%$%hd338352338539%_
                             _%$%tl338353338541%_
                             _%$%e338354338544%_
                             _%$%hd338355338547%_
                             _%$%tl338356338549%_
                             _%$%e338357338552%_
                             _%$%hd338358338555%_
                             _%$%tl338359338557%_
                             _%$%e338360338560%_
                             _%$%hd338361338563%_
                             _%$%tl338362338565%_
                             _%$%e338363338568%_
                             _%$%hd338364338571%_
                             _%$%tl338365338573%_
                             _%$%e338366338576%_
                             _%$%hd338367338579%_
                             _%$%tl338368338581%_))))
                     (_%__match346920346921%_
                      (lambda (_%$%e338313338627%_
                               _%$%hd338314338630%_
                               _%$%tl338315338632%_
                               _%$%e338316338635%_
                               _%$%hd338317338638%_
                               _%$%tl338318338640%_
                               _%$%e338319338643%_
                               _%$%hd338320338646%_
                               _%$%tl338321338648%_
                               _%$%e338322338651%_
                               _%$%hd338323338654%_
                               _%$%tl338324338656%_
                               _%$%e338325338659%_
                               _%$%hd338326338662%_
                               _%$%tl338327338664%_
                               _%$%e338328338667%_
                               _%$%hd338329338670%_
                               _%$%tl338330338672%_
                               _%$%e338331338675%_
                               _%$%hd338332338678%_
                               _%$%tl338333338680%_
                               _%$%e338334338683%_
                               _%$%hd338335338686%_
                               _%$%tl338336338688%_
                               _%$%e338337338691%_
                               _%$%hd338338338694%_
                               _%$%tl338339338696%_
                               _%$%e338340338699%_
                               _%$%hd338341338702%_
                               _%$%tl338342338704%_
                               _%$%e338343338707%_
                               _%$%hd338344338710%_
                               _%$%tl338345338712%_)
                        (let ((_%$%g338309338715%_ _%$%hd338344338710%_)
                              (_%$%g338310338716%_ _%$%hd338341338702%_)
                              (_%$%g338311338717%_ _%$%hd338332338678%_)
                              (_%$%g338312338718%_ _%$%hd338323338654%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g338312338718%_
                                          'slot-set!))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g338312338718%_
                                          'unchecked-slot-set!)))
                                   (let ((__tmp347311
                                          (##unchecked-structure-ref
                                           _%self338157%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g338311338717%_
                                      __tmp347311)))
                              (_%__kont346551346552%_
                               _%$%g338309338715%_
                               _%$%g338310338716%_
                               _%$%g338311338717%_
                               _%$%g338312338718%_)
                              (_%__kont346557346558%_)))))
                     (_%__match346912346913%_
                      (lambda (_%$%e338313338627%_
                               _%$%hd338314338630%_
                               _%$%tl338315338632%_
                               _%$%e338316338635%_
                               _%$%hd338317338638%_
                               _%$%tl338318338640%_
                               _%$%e338319338643%_
                               _%$%hd338320338646%_
                               _%$%tl338321338648%_
                               _%$%e338322338651%_
                               _%$%hd338323338654%_
                               _%$%tl338324338656%_
                               _%$%e338325338659%_
                               _%$%hd338326338662%_
                               _%$%tl338327338664%_
                               _%$%e338328338667%_
                               _%$%hd338329338670%_
                               _%$%tl338330338672%_
                               _%$%e338331338675%_
                               _%$%hd338332338678%_
                               _%$%tl338333338680%_
                               _%$%e338334338683%_
                               _%$%hd338335338686%_
                               _%$%tl338336338688%_
                               _%$%e338337338691%_
                               _%$%hd338338338694%_
                               _%$%tl338339338696%_
                               _%$%e338340338699%_
                               _%$%hd338341338702%_
                               _%$%tl338342338704%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338336338688%_))
                            (let ((_%$%e338343338707%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338336338688%_))))
                              (let ((_%$%tl338345338712%_
                                     (##cdr _%$%e338343338707%_))
                                    (_%$%hd338344338710%_
                                     (##car _%$%e338343338707%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338345338712%_))
                                    (_%__match346920346921%_
                                     _%$%e338313338627%_
                                     _%$%hd338314338630%_
                                     _%$%tl338315338632%_
                                     _%$%e338316338635%_
                                     _%$%hd338317338638%_
                                     _%$%tl338318338640%_
                                     _%$%e338319338643%_
                                     _%$%hd338320338646%_
                                     _%$%tl338321338648%_
                                     _%$%e338322338651%_
                                     _%$%hd338323338654%_
                                     _%$%tl338324338656%_
                                     _%$%e338325338659%_
                                     _%$%hd338326338662%_
                                     _%$%tl338327338664%_
                                     _%$%e338328338667%_
                                     _%$%hd338329338670%_
                                     _%$%tl338330338672%_
                                     _%$%e338331338675%_
                                     _%$%hd338332338678%_
                                     _%$%tl338333338680%_
                                     _%$%e338334338683%_
                                     _%$%hd338335338686%_
                                     _%$%tl338336338688%_
                                     _%$%e338337338691%_
                                     _%$%hd338338338694%_
                                     _%$%tl338339338696%_
                                     _%$%e338340338699%_
                                     _%$%hd338341338702%_
                                     _%$%tl338342338704%_
                                     _%$%e338343338707%_
                                     _%$%hd338344338710%_
                                     _%$%tl338345338712%_)
                                    (_%__kont346557346558%_))))
                            (_%__match347036347037%_
                             _%$%e338313338627%_
                             _%$%hd338314338630%_
                             _%$%tl338315338632%_
                             _%$%e338316338635%_
                             _%$%hd338317338638%_
                             _%$%tl338318338640%_
                             _%$%e338319338643%_
                             _%$%hd338320338646%_
                             _%$%tl338321338648%_
                             _%$%e338322338651%_
                             _%$%hd338323338654%_
                             _%$%tl338324338656%_
                             _%$%e338325338659%_
                             _%$%hd338326338662%_
                             _%$%tl338327338664%_
                             _%$%e338328338667%_
                             _%$%hd338329338670%_
                             _%$%tl338330338672%_
                             _%$%e338331338675%_
                             _%$%hd338332338678%_
                             _%$%tl338333338680%_
                             _%$%e338334338683%_
                             _%$%hd338335338686%_
                             _%$%tl338336338688%_))))
                     (_%__match346834346835%_
                      (lambda (_%$%e338279338796%_
                               _%$%hd338280338799%_
                               _%$%tl338281338801%_
                               _%$%e338282338804%_
                               _%$%hd338283338807%_
                               _%$%tl338284338809%_
                               _%$%e338285338812%_
                               _%$%hd338286338815%_
                               _%$%tl338287338817%_
                               _%$%e338288338820%_
                               _%$%hd338289338823%_
                               _%$%tl338290338825%_
                               _%$%e338291338828%_
                               _%$%hd338292338831%_
                               _%$%tl338293338833%_
                               _%$%e338294338836%_
                               _%$%hd338295338839%_
                               _%$%tl338296338841%_
                               _%$%e338297338844%_
                               _%$%hd338298338847%_
                               _%$%tl338299338849%_
                               _%$%e338300338852%_
                               _%$%hd338301338855%_
                               _%$%tl338302338857%_
                               _%$%e338303338860%_
                               _%$%hd338304338863%_
                               _%$%tl338305338865%_
                               _%$%e338306338868%_
                               _%$%hd338307338871%_
                               _%$%tl338308338873%_)
                        (let ((_%$%g338276338876%_ _%$%hd338307338871%_)
                              (_%$%g338277338877%_ _%$%hd338298338847%_)
                              (_%$%g338278338878%_ _%$%hd338289338823%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g338278338878%_
                                          'slot-ref))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g338278338878%_
                                          'unchecked-slot-ref)))
                                   (let ((__tmp347312
                                          (##unchecked-structure-ref
                                           _%self338157%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g338277338877%_
                                      __tmp347312)))
                              (_%__kont346549346550%_
                               _%$%g338276338876%_
                               _%$%g338277338877%_
                               _%$%g338278338878%_)
                              (_%__match347038347039%_
                               _%$%e338279338796%_
                               _%$%hd338280338799%_
                               _%$%tl338281338801%_
                               _%$%e338282338804%_
                               _%$%hd338283338807%_
                               _%$%tl338284338809%_
                               _%$%e338285338812%_
                               _%$%hd338286338815%_
                               _%$%tl338287338817%_
                               _%$%e338288338820%_
                               _%$%hd338289338823%_
                               _%$%tl338290338825%_
                               _%$%e338291338828%_
                               _%$%hd338292338831%_
                               _%$%tl338293338833%_
                               _%$%e338294338836%_
                               _%$%hd338295338839%_
                               _%$%tl338296338841%_
                               _%$%e338297338844%_
                               _%$%hd338298338847%_
                               _%$%tl338299338849%_
                               _%$%e338300338852%_
                               _%$%hd338301338855%_
                               _%$%tl338302338857%_)))))
                     (_%__match346832346833%_
                      (lambda (_%$%e338279338796%_
                               _%$%hd338280338799%_
                               _%$%tl338281338801%_
                               _%$%e338282338804%_
                               _%$%hd338283338807%_
                               _%$%tl338284338809%_
                               _%$%e338285338812%_
                               _%$%hd338286338815%_
                               _%$%tl338287338817%_
                               _%$%e338288338820%_
                               _%$%hd338289338823%_
                               _%$%tl338290338825%_
                               _%$%e338291338828%_
                               _%$%hd338292338831%_
                               _%$%tl338293338833%_
                               _%$%e338294338836%_
                               _%$%hd338295338839%_
                               _%$%tl338296338841%_
                               _%$%e338297338844%_
                               _%$%hd338298338847%_
                               _%$%tl338299338849%_
                               _%$%e338300338852%_
                               _%$%hd338301338855%_
                               _%$%tl338302338857%_
                               _%$%e338303338860%_
                               _%$%hd338304338863%_
                               _%$%tl338305338865%_
                               _%$%e338306338868%_
                               _%$%hd338307338871%_
                               _%$%tl338308338873%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl338302338857%_))
                            (_%__match346834346835%_
                             _%$%e338279338796%_
                             _%$%hd338280338799%_
                             _%$%tl338281338801%_
                             _%$%e338282338804%_
                             _%$%hd338283338807%_
                             _%$%tl338284338809%_
                             _%$%e338285338812%_
                             _%$%hd338286338815%_
                             _%$%tl338287338817%_
                             _%$%e338288338820%_
                             _%$%hd338289338823%_
                             _%$%tl338290338825%_
                             _%$%e338291338828%_
                             _%$%hd338292338831%_
                             _%$%tl338293338833%_
                             _%$%e338294338836%_
                             _%$%hd338295338839%_
                             _%$%tl338296338841%_
                             _%$%e338297338844%_
                             _%$%hd338298338847%_
                             _%$%tl338299338849%_
                             _%$%e338300338852%_
                             _%$%hd338301338855%_
                             _%$%tl338302338857%_
                             _%$%e338303338860%_
                             _%$%hd338304338863%_
                             _%$%tl338305338865%_
                             _%$%e338306338868%_
                             _%$%hd338307338871%_
                             _%$%tl338308338873%_)
                            (_%__match346912346913%_
                             _%$%e338279338796%_
                             _%$%hd338280338799%_
                             _%$%tl338281338801%_
                             _%$%e338282338804%_
                             _%$%hd338283338807%_
                             _%$%tl338284338809%_
                             _%$%e338285338812%_
                             _%$%hd338286338815%_
                             _%$%tl338287338817%_
                             _%$%e338288338820%_
                             _%$%hd338289338823%_
                             _%$%tl338290338825%_
                             _%$%e338291338828%_
                             _%$%hd338292338831%_
                             _%$%tl338293338833%_
                             _%$%e338294338836%_
                             _%$%hd338295338839%_
                             _%$%tl338296338841%_
                             _%$%e338297338844%_
                             _%$%hd338298338847%_
                             _%$%tl338299338849%_
                             _%$%e338300338852%_
                             _%$%hd338301338855%_
                             _%$%tl338302338857%_
                             _%$%e338303338860%_
                             _%$%hd338304338863%_
                             _%$%tl338305338865%_
                             _%$%e338306338868%_
                             _%$%hd338307338871%_
                             _%$%tl338308338873%_))))
                     (_%__match346822346823%_
                      (lambda (_%$%e338279338796%_
                               _%$%hd338280338799%_
                               _%$%tl338281338801%_
                               _%$%e338282338804%_
                               _%$%hd338283338807%_
                               _%$%tl338284338809%_
                               _%$%e338285338812%_
                               _%$%hd338286338815%_
                               _%$%tl338287338817%_
                               _%$%e338288338820%_
                               _%$%hd338289338823%_
                               _%$%tl338290338825%_
                               _%$%e338291338828%_
                               _%$%hd338292338831%_
                               _%$%tl338293338833%_
                               _%$%e338294338836%_
                               _%$%hd338295338839%_
                               _%$%tl338296338841%_
                               _%$%e338297338844%_
                               _%$%hd338298338847%_
                               _%$%tl338299338849%_
                               _%$%e338300338852%_
                               _%$%hd338301338855%_
                               _%$%tl338302338857%_
                               _%$%e338303338860%_
                               _%$%hd338304338863%_
                               _%$%tl338305338865%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#quote
                               _%$%hd338304338863%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl338305338865%_))
                                (let ((_%$%e338306338868%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl338305338865%_))))
                                  (let ((_%$%tl338308338873%_
                                         (##cdr _%$%e338306338868%_))
                                        (_%$%hd338307338871%_
                                         (##car _%$%e338306338868%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl338308338873%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl338302338857%_))
                                            (_%__match346834346835%_
                                             _%$%e338279338796%_
                                             _%$%hd338280338799%_
                                             _%$%tl338281338801%_
                                             _%$%e338282338804%_
                                             _%$%hd338283338807%_
                                             _%$%tl338284338809%_
                                             _%$%e338285338812%_
                                             _%$%hd338286338815%_
                                             _%$%tl338287338817%_
                                             _%$%e338288338820%_
                                             _%$%hd338289338823%_
                                             _%$%tl338290338825%_
                                             _%$%e338291338828%_
                                             _%$%hd338292338831%_
                                             _%$%tl338293338833%_
                                             _%$%e338294338836%_
                                             _%$%hd338295338839%_
                                             _%$%tl338296338841%_
                                             _%$%e338297338844%_
                                             _%$%hd338298338847%_
                                             _%$%tl338299338849%_
                                             _%$%e338300338852%_
                                             _%$%hd338301338855%_
                                             _%$%tl338302338857%_
                                             _%$%e338303338860%_
                                             _%$%hd338304338863%_
                                             _%$%tl338305338865%_
                                             _%$%e338306338868%_
                                             _%$%hd338307338871%_
                                             _%$%tl338308338873%_)
                                            (_%__match346912346913%_
                                             _%$%e338279338796%_
                                             _%$%hd338280338799%_
                                             _%$%tl338281338801%_
                                             _%$%e338282338804%_
                                             _%$%hd338283338807%_
                                             _%$%tl338284338809%_
                                             _%$%e338285338812%_
                                             _%$%hd338286338815%_
                                             _%$%tl338287338817%_
                                             _%$%e338288338820%_
                                             _%$%hd338289338823%_
                                             _%$%tl338290338825%_
                                             _%$%e338291338828%_
                                             _%$%hd338292338831%_
                                             _%$%tl338293338833%_
                                             _%$%e338294338836%_
                                             _%$%hd338295338839%_
                                             _%$%tl338296338841%_
                                             _%$%e338297338844%_
                                             _%$%hd338298338847%_
                                             _%$%tl338299338849%_
                                             _%$%e338300338852%_
                                             _%$%hd338301338855%_
                                             _%$%tl338302338857%_
                                             _%$%e338303338860%_
                                             _%$%hd338304338863%_
                                             _%$%tl338305338865%_
                                             _%$%e338306338868%_
                                             _%$%hd338307338871%_
                                             _%$%tl338308338873%_))
                                        (_%__match347036347037%_
                                         _%$%e338279338796%_
                                         _%$%hd338280338799%_
                                         _%$%tl338281338801%_
                                         _%$%e338282338804%_
                                         _%$%hd338283338807%_
                                         _%$%tl338284338809%_
                                         _%$%e338285338812%_
                                         _%$%hd338286338815%_
                                         _%$%tl338287338817%_
                                         _%$%e338288338820%_
                                         _%$%hd338289338823%_
                                         _%$%tl338290338825%_
                                         _%$%e338291338828%_
                                         _%$%hd338292338831%_
                                         _%$%tl338293338833%_
                                         _%$%e338294338836%_
                                         _%$%hd338295338839%_
                                         _%$%tl338296338841%_
                                         _%$%e338297338844%_
                                         _%$%hd338298338847%_
                                         _%$%tl338299338849%_
                                         _%$%e338300338852%_
                                         _%$%hd338301338855%_
                                         _%$%tl338302338857%_))))
                                (_%__match347036347037%_
                                 _%$%e338279338796%_
                                 _%$%hd338280338799%_
                                 _%$%tl338281338801%_
                                 _%$%e338282338804%_
                                 _%$%hd338283338807%_
                                 _%$%tl338284338809%_
                                 _%$%e338285338812%_
                                 _%$%hd338286338815%_
                                 _%$%tl338287338817%_
                                 _%$%e338288338820%_
                                 _%$%hd338289338823%_
                                 _%$%tl338290338825%_
                                 _%$%e338291338828%_
                                 _%$%hd338292338831%_
                                 _%$%tl338293338833%_
                                 _%$%e338294338836%_
                                 _%$%hd338295338839%_
                                 _%$%tl338296338841%_
                                 _%$%e338297338844%_
                                 _%$%hd338298338847%_
                                 _%$%tl338299338849%_
                                 _%$%e338300338852%_
                                 _%$%hd338301338855%_
                                 _%$%tl338302338857%_))
                            (_%__match347036347037%_
                             _%$%e338279338796%_
                             _%$%hd338280338799%_
                             _%$%tl338281338801%_
                             _%$%e338282338804%_
                             _%$%hd338283338807%_
                             _%$%tl338284338809%_
                             _%$%e338285338812%_
                             _%$%hd338286338815%_
                             _%$%tl338287338817%_
                             _%$%e338288338820%_
                             _%$%hd338289338823%_
                             _%$%tl338290338825%_
                             _%$%e338291338828%_
                             _%$%hd338292338831%_
                             _%$%tl338293338833%_
                             _%$%e338294338836%_
                             _%$%hd338295338839%_
                             _%$%tl338296338841%_
                             _%$%e338297338844%_
                             _%$%hd338298338847%_
                             _%$%tl338299338849%_
                             _%$%e338300338852%_
                             _%$%hd338301338855%_
                             _%$%tl338302338857%_))))
                     (_%__match346754346755%_
                      (lambda (_%$%e338228338952%_
                               _%$%hd338229338955%_
                               _%$%tl338230338957%_
                               _%$%e338231338960%_
                               _%$%hd338232338963%_
                               _%$%tl338233338965%_
                               _%$%e338234338968%_
                               _%$%hd338235338971%_
                               _%$%tl338236338973%_
                               _%$%e338237338976%_
                               _%$%hd338238338979%_
                               _%$%tl338239338981%_
                               _%$%e338240338984%_
                               _%$%hd338241338987%_
                               _%$%tl338242338989%_
                               _%$%e338243338992%_
                               _%$%hd338244338995%_
                               _%$%tl338245338997%_
                               _%$%e338246339000%_
                               _%$%hd338247339003%_
                               _%$%tl338248339005%_
                               _%$%e338249339008%_
                               _%$%hd338250339011%_
                               _%$%tl338251339013%_
                               _%$%e338252339016%_
                               _%$%hd338253339019%_
                               _%$%tl338254339021%_
                               _%$%e338255339024%_
                               _%$%hd338256339027%_
                               _%$%tl338257339029%_
                               _%$%e338258339032%_
                               _%$%hd338259339035%_
                               _%$%tl338260339037%_
                               _%$%e338261339040%_
                               _%$%hd338262339043%_
                               _%$%tl338263339045%_
                               _%$%e338264339048%_
                               _%$%hd338265339051%_
                               _%$%tl338266339053%_
                               _%__splice346547346548%_
                               _%$%target338267339056%_
                               _%$%tl338269339058%_)
                        (letrec ((_%$%loop338270339061%_
                                  (lambda (_%$%hd338268339064%_
                                           _%$%args338274339066%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd338268339064%_))
                                        (let ((_%$%e338271339068%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd338268339064%_))))
                                          (let ((_%$%lp-tl338273339073%_
                                                 (##cdr _%$%e338271339068%_))
                                                (_%$%lp-hd338272339071%_
                                                 (##car _%$%e338271339068%_)))
                                            (let ((__tmp347313
                                                   (cons _%$%lp-hd338272339071%_
                                                         _%$%args338274339066%_)))
                                              (declare (not safe))
                                              (_%$%loop338270339061%_
                                               _%$%lp-tl338273339073%_
                                               __tmp347313))))
                                        (let ((_%$%args338275339076%_
                                               (reverse _%$%args338274339066%_)))
                                          (let ((_%$%g338223339078%_
                                                 _%$%args338275339076%_)
                                                (_%$%g338224339079%_
                                                 _%$%hd338265339051%_)
                                                (_%$%g338225339080%_
                                                 _%$%hd338256339027%_)
                                                (_%$%g338226339081%_
                                                 _%$%hd338247339003%_)
                                                (_%$%g338227339082%_
                                                 _%$%hd338238338979%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g338227339082%_
                                                        'apply))
                                                     (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g338226339081%_
                                                        'call-method))
                                                     (let ((__tmp347314
                                                            (##unchecked-structure-ref
                                                             _%self338157%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g338225339080%_
                                                        __tmp347314)))
                                                (_%__kont346545346546%_
                                                 _%$%g338223339078%_
                                                 _%$%g338224339079%_
                                                 _%$%g338225339080%_
                                                 _%$%g338226339081%_
                                                 _%$%g338227339082%_)
                                                (_%__kont346557346558%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop338270339061%_
                             _%$%target338267339056%_
                             '())))))
                     (_%__match346712346713%_
                      (lambda (_%$%e338228338952%_
                               _%$%hd338229338955%_
                               _%$%tl338230338957%_
                               _%$%e338231338960%_
                               _%$%hd338232338963%_
                               _%$%tl338233338965%_
                               _%$%e338234338968%_
                               _%$%hd338235338971%_
                               _%$%tl338236338973%_
                               _%$%e338237338976%_
                               _%$%hd338238338979%_
                               _%$%tl338239338981%_
                               _%$%e338240338984%_
                               _%$%hd338241338987%_
                               _%$%tl338242338989%_
                               _%$%e338243338992%_
                               _%$%hd338244338995%_
                               _%$%tl338245338997%_
                               _%$%e338246339000%_
                               _%$%hd338247339003%_
                               _%$%tl338248339005%_
                               _%$%e338249339008%_
                               _%$%hd338250339011%_
                               _%$%tl338251339013%_
                               _%$%e338252339016%_
                               _%$%hd338253339019%_
                               _%$%tl338254339021%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd338253339019%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl338254339021%_))
                                (let ((_%$%e338255339024%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl338254339021%_))))
                                  (let ((_%$%tl338257339029%_
                                         (##cdr _%$%e338255339024%_))
                                        (_%$%hd338256339027%_
                                         (##car _%$%e338255339024%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl338257339029%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl338251339013%_))
                                            (let ((_%$%e338258339032%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl338251339013%_))))
                                              (let ((_%$%tl338260339037%_
                                                     (##cdr _%$%e338258339032%_))
                                                    (_%$%hd338259339035%_
                                                     (##car _%$%e338258339032%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd338259339035%_))
                                                    (let ((_%$%e338261339040%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd338259339035%_))))
                                                      (let ((_%$%tl338263339045%_
                                                             (##cdr _%$%e338261339040%_))
                                                            (_%$%hd338262339043%_
                                                             (##car _%$%e338261339040%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd338262339043%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd338262339043%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338263339045%_))
                            (let ((_%$%e338264339048%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338263339045%_))))
                              (let ((_%$%tl338266339053%_
                                     (##cdr _%$%e338264339048%_))
                                    (_%$%hd338265339051%_
                                     (##car _%$%e338264339048%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338266339053%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl338260339037%_))
                                        (let ((_%__splice346547346548%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl338260339037%_
                                                  '0))))
                                          (let ((_%$%tl338269339058%_
                                                 (##vector-ref
                                                  _%__splice346547346548%_
                                                  '1))
                                                (_%$%target338267339056%_
                                                 (##vector-ref
                                                  _%__splice346547346548%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl338269339058%_))
                                                (_%__match346754346755%_
                                                 _%$%e338228338952%_
                                                 _%$%hd338229338955%_
                                                 _%$%tl338230338957%_
                                                 _%$%e338231338960%_
                                                 _%$%hd338232338963%_
                                                 _%$%tl338233338965%_
                                                 _%$%e338234338968%_
                                                 _%$%hd338235338971%_
                                                 _%$%tl338236338973%_
                                                 _%$%e338237338976%_
                                                 _%$%hd338238338979%_
                                                 _%$%tl338239338981%_
                                                 _%$%e338240338984%_
                                                 _%$%hd338241338987%_
                                                 _%$%tl338242338989%_
                                                 _%$%e338243338992%_
                                                 _%$%hd338244338995%_
                                                 _%$%tl338245338997%_
                                                 _%$%e338246339000%_
                                                 _%$%hd338247339003%_
                                                 _%$%tl338248339005%_
                                                 _%$%e338249339008%_
                                                 _%$%hd338250339011%_
                                                 _%$%tl338251339013%_
                                                 _%$%e338252339016%_
                                                 _%$%hd338253339019%_
                                                 _%$%tl338254339021%_
                                                 _%$%e338255339024%_
                                                 _%$%hd338256339027%_
                                                 _%$%tl338257339029%_
                                                 _%$%e338258339032%_
                                                 _%$%hd338259339035%_
                                                 _%$%tl338260339037%_
                                                 _%$%e338261339040%_
                                                 _%$%hd338262339043%_
                                                 _%$%tl338263339045%_
                                                 _%$%e338264339048%_
                                                 _%$%hd338265339051%_
                                                 _%$%tl338266339053%_
                                                 _%__splice346547346548%_
                                                 _%$%target338267339056%_
                                                 _%$%tl338269339058%_)
                                                (_%__kont346557346558%_))))
                                        (_%__kont346557346558%_))
                                    (_%__kont346557346558%_))))
                            (_%__kont346557346558%_))
                        (_%__kont346557346558%_))
                    (_%__kont346557346558%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont346557346558%_))))
                                            (_%__match347036347037%_
                                             _%$%e338228338952%_
                                             _%$%hd338229338955%_
                                             _%$%tl338230338957%_
                                             _%$%e338231338960%_
                                             _%$%hd338232338963%_
                                             _%$%tl338233338965%_
                                             _%$%e338234338968%_
                                             _%$%hd338235338971%_
                                             _%$%tl338236338973%_
                                             _%$%e338237338976%_
                                             _%$%hd338238338979%_
                                             _%$%tl338239338981%_
                                             _%$%e338240338984%_
                                             _%$%hd338241338987%_
                                             _%$%tl338242338989%_
                                             _%$%e338243338992%_
                                             _%$%hd338244338995%_
                                             _%$%tl338245338997%_
                                             _%$%e338246339000%_
                                             _%$%hd338247339003%_
                                             _%$%tl338248339005%_
                                             _%$%e338249339008%_
                                             _%$%hd338250339011%_
                                             _%$%tl338251339013%_))
                                        (_%__match347036347037%_
                                         _%$%e338228338952%_
                                         _%$%hd338229338955%_
                                         _%$%tl338230338957%_
                                         _%$%e338231338960%_
                                         _%$%hd338232338963%_
                                         _%$%tl338233338965%_
                                         _%$%e338234338968%_
                                         _%$%hd338235338971%_
                                         _%$%tl338236338973%_
                                         _%$%e338237338976%_
                                         _%$%hd338238338979%_
                                         _%$%tl338239338981%_
                                         _%$%e338240338984%_
                                         _%$%hd338241338987%_
                                         _%$%tl338242338989%_
                                         _%$%e338243338992%_
                                         _%$%hd338244338995%_
                                         _%$%tl338245338997%_
                                         _%$%e338246339000%_
                                         _%$%hd338247339003%_
                                         _%$%tl338248339005%_
                                         _%$%e338249339008%_
                                         _%$%hd338250339011%_
                                         _%$%tl338251339013%_))))
                                (_%__match347036347037%_
                                 _%$%e338228338952%_
                                 _%$%hd338229338955%_
                                 _%$%tl338230338957%_
                                 _%$%e338231338960%_
                                 _%$%hd338232338963%_
                                 _%$%tl338233338965%_
                                 _%$%e338234338968%_
                                 _%$%hd338235338971%_
                                 _%$%tl338236338973%_
                                 _%$%e338237338976%_
                                 _%$%hd338238338979%_
                                 _%$%tl338239338981%_
                                 _%$%e338240338984%_
                                 _%$%hd338241338987%_
                                 _%$%tl338242338989%_
                                 _%$%e338243338992%_
                                 _%$%hd338244338995%_
                                 _%$%tl338245338997%_
                                 _%$%e338246339000%_
                                 _%$%hd338247339003%_
                                 _%$%tl338248339005%_
                                 _%$%e338249339008%_
                                 _%$%hd338250339011%_
                                 _%$%tl338251339013%_))
                            (_%__match346822346823%_
                             _%$%e338228338952%_
                             _%$%hd338229338955%_
                             _%$%tl338230338957%_
                             _%$%e338231338960%_
                             _%$%hd338232338963%_
                             _%$%tl338233338965%_
                             _%$%e338234338968%_
                             _%$%hd338235338971%_
                             _%$%tl338236338973%_
                             _%$%e338237338976%_
                             _%$%hd338238338979%_
                             _%$%tl338239338981%_
                             _%$%e338240338984%_
                             _%$%hd338241338987%_
                             _%$%tl338242338989%_
                             _%$%e338243338992%_
                             _%$%hd338244338995%_
                             _%$%tl338245338997%_
                             _%$%e338246339000%_
                             _%$%hd338247339003%_
                             _%$%tl338248339005%_
                             _%$%e338249339008%_
                             _%$%hd338250339011%_
                             _%$%tl338251339013%_
                             _%$%e338252339016%_
                             _%$%hd338253339019%_
                             _%$%tl338254339021%_))))
                     (_%__match346644346645%_
                      (lambda (_%$%e338184339177%_
                               _%$%hd338185339180%_
                               _%$%tl338186339182%_
                               _%$%e338187339185%_
                               _%$%hd338188339188%_
                               _%$%tl338189339190%_
                               _%$%e338190339193%_
                               _%$%hd338191339196%_
                               _%$%tl338192339198%_
                               _%$%e338193339201%_
                               _%$%hd338194339204%_
                               _%$%tl338195339206%_
                               _%$%e338196339209%_
                               _%$%hd338197339212%_
                               _%$%tl338198339214%_
                               _%$%e338199339217%_
                               _%$%hd338200339220%_
                               _%$%tl338201339222%_
                               _%$%e338202339225%_
                               _%$%hd338203339228%_
                               _%$%tl338204339230%_
                               _%$%e338205339233%_
                               _%$%hd338206339236%_
                               _%$%tl338207339238%_
                               _%$%e338208339241%_
                               _%$%hd338209339244%_
                               _%$%tl338210339246%_
                               _%$%e338211339249%_
                               _%$%hd338212339252%_
                               _%$%tl338213339254%_
                               _%__splice346543346544%_
                               _%$%target338214339257%_
                               _%$%tl338216339259%_)
                        (letrec ((_%$%loop338217339262%_
                                  (lambda (_%$%hd338215339265%_
                                           _%$%args338221339267%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd338215339265%_))
                                        (let ((_%$%e338218339269%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd338215339265%_))))
                                          (let ((_%$%lp-tl338220339274%_
                                                 (##cdr _%$%e338218339269%_))
                                                (_%$%lp-hd338219339272%_
                                                 (##car _%$%e338218339269%_)))
                                            (let ((__tmp347315
                                                   (cons _%$%lp-hd338219339272%_
                                                         _%$%args338221339267%_)))
                                              (declare (not safe))
                                              (_%$%loop338217339262%_
                                               _%$%lp-tl338220339274%_
                                               __tmp347315))))
                                        (let ((_%$%args338222339277%_
                                               (reverse _%$%args338221339267%_)))
                                          (let ((_%$%g338180339279%_
                                                 _%$%args338222339277%_)
                                                (_%$%g338181339280%_
                                                 _%$%hd338212339252%_)
                                                (_%$%g338182339281%_
                                                 _%$%hd338203339228%_)
                                                (_%$%g338183339282%_
                                                 _%$%hd338194339204%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g338183339282%_
                                                        'call-method))
                                                     (let ((__tmp347316
                                                            (##unchecked-structure-ref
                                                             _%self338157%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g338182339281%_
                                                        __tmp347316)))
                                                (_%__kont346541346542%_
                                                 _%$%g338180339279%_
                                                 _%$%g338181339280%_
                                                 _%$%g338182339281%_
                                                 _%$%g338183339282%_)
                                                (_%__match346832346833%_
                                                 _%$%e338184339177%_
                                                 _%$%hd338185339180%_
                                                 _%$%tl338186339182%_
                                                 _%$%e338187339185%_
                                                 _%$%hd338188339188%_
                                                 _%$%tl338189339190%_
                                                 _%$%e338190339193%_
                                                 _%$%hd338191339196%_
                                                 _%$%tl338192339198%_
                                                 _%$%e338193339201%_
                                                 _%$%hd338194339204%_
                                                 _%$%tl338195339206%_
                                                 _%$%e338196339209%_
                                                 _%$%hd338197339212%_
                                                 _%$%tl338198339214%_
                                                 _%$%e338199339217%_
                                                 _%$%hd338200339220%_
                                                 _%$%tl338201339222%_
                                                 _%$%e338202339225%_
                                                 _%$%hd338203339228%_
                                                 _%$%tl338204339230%_
                                                 _%$%e338205339233%_
                                                 _%$%hd338206339236%_
                                                 _%$%tl338207339238%_
                                                 _%$%e338208339241%_
                                                 _%$%hd338209339244%_
                                                 _%$%tl338210339246%_
                                                 _%$%e338211339249%_
                                                 _%$%hd338212339252%_
                                                 _%$%tl338213339254%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop338217339262%_
                             _%$%target338214339257%_
                             '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx346539346540%_))
                    (let ((_%$%e338184339177%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx346539346540%_))))
                      (let ((_%$%tl338186339182%_ (##cdr _%$%e338184339177%_))
                            (_%$%hd338185339180%_ (##car _%$%e338184339177%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338186339182%_))
                            (let ((_%$%e338187339185%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338186339182%_))))
                              (let ((_%$%tl338189339190%_
                                     (##cdr _%$%e338187339185%_))
                                    (_%$%hd338188339188%_
                                     (##car _%$%e338187339185%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd338188339188%_))
                                    (let ((_%$%e338190339193%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd338188339188%_))))
                                      (let ((_%$%tl338192339198%_
                                             (##cdr _%$%e338190339193%_))
                                            (_%$%hd338191339196%_
                                             (##car _%$%e338190339193%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd338191339196%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd338191339196%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl338192339198%_))
                                                    (let ((_%$%e338193339201%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl338192339198%_))))
                                                      (let ((_%$%tl338195339206%_
                                                             (##cdr _%$%e338193339201%_))
                                                            (_%$%hd338194339204%_
                                                             (##car _%$%e338193339201%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl338195339206%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl338189339190%_))
                        (let ((_%$%e338196339209%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338189339190%_))))
                          (let ((_%$%tl338198339214%_
                                 (##cdr _%$%e338196339209%_))
                                (_%$%hd338197339212%_
                                 (##car _%$%e338196339209%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd338197339212%_))
                                (let ((_%$%e338199339217%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd338197339212%_))))
                                  (let ((_%$%tl338201339222%_
                                         (##cdr _%$%e338199339217%_))
                                        (_%$%hd338200339220%_
                                         (##car _%$%e338199339217%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd338200339220%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd338200339220%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl338201339222%_))
                                                (let ((_%$%e338202339225%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl338201339222%_))))
                                                  (let ((_%$%tl338204339230%_
                                                         (##cdr _%$%e338202339225%_))
                                                        (_%$%hd338203339228%_
                                                         (##car _%$%e338202339225%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl338204339230%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl338198339214%_))
                                                            (let ((_%$%e338205339233%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl338198339214%_))))
                      (let ((_%$%tl338207339238%_ (##cdr _%$%e338205339233%_))
                            (_%$%hd338206339236%_ (##car _%$%e338205339233%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd338206339236%_))
                            (let ((_%$%e338208339241%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd338206339236%_))))
                              (let ((_%$%tl338210339246%_
                                     (##cdr _%$%e338208339241%_))
                                    (_%$%hd338209339244%_
                                     (##car _%$%e338208339241%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd338209339244%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#quote
                                           _%$%hd338209339244%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl338210339246%_))
                                            (let ((_%$%e338211339249%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl338210339246%_))))
                                              (let ((_%$%tl338213339254%_
                                                     (##cdr _%$%e338211339249%_))
                                                    (_%$%hd338212339252%_
                                                     (##car _%$%e338211339249%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl338213339254%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%tl338207339238%_))
                                                        (let ((_%__splice346543346544%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice->vector
                          _%$%tl338207339238%_
                          '0))))
                  (let ((_%$%tl338216339259%_
                         (##vector-ref _%__splice346543346544%_ '1))
                        (_%$%target338214339257%_
                         (##vector-ref _%__splice346543346544%_ '0)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338216339259%_))
                        (_%__match346644346645%_
                         _%$%e338184339177%_
                         _%$%hd338185339180%_
                         _%$%tl338186339182%_
                         _%$%e338187339185%_
                         _%$%hd338188339188%_
                         _%$%tl338189339190%_
                         _%$%e338190339193%_
                         _%$%hd338191339196%_
                         _%$%tl338192339198%_
                         _%$%e338193339201%_
                         _%$%hd338194339204%_
                         _%$%tl338195339206%_
                         _%$%e338196339209%_
                         _%$%hd338197339212%_
                         _%$%tl338198339214%_
                         _%$%e338199339217%_
                         _%$%hd338200339220%_
                         _%$%tl338201339222%_
                         _%$%e338202339225%_
                         _%$%hd338203339228%_
                         _%$%tl338204339230%_
                         _%$%e338205339233%_
                         _%$%hd338206339236%_
                         _%$%tl338207339238%_
                         _%$%e338208339241%_
                         _%$%hd338209339244%_
                         _%$%tl338210339246%_
                         _%$%e338211339249%_
                         _%$%hd338212339252%_
                         _%$%tl338213339254%_
                         _%__splice346543346544%_
                         _%$%target338214339257%_
                         _%$%tl338216339259%_)
                        (_%__match346832346833%_
                         _%$%e338184339177%_
                         _%$%hd338185339180%_
                         _%$%tl338186339182%_
                         _%$%e338187339185%_
                         _%$%hd338188339188%_
                         _%$%tl338189339190%_
                         _%$%e338190339193%_
                         _%$%hd338191339196%_
                         _%$%tl338192339198%_
                         _%$%e338193339201%_
                         _%$%hd338194339204%_
                         _%$%tl338195339206%_
                         _%$%e338196339209%_
                         _%$%hd338197339212%_
                         _%$%tl338198339214%_
                         _%$%e338199339217%_
                         _%$%hd338200339220%_
                         _%$%tl338201339222%_
                         _%$%e338202339225%_
                         _%$%hd338203339228%_
                         _%$%tl338204339230%_
                         _%$%e338205339233%_
                         _%$%hd338206339236%_
                         _%$%tl338207339238%_
                         _%$%e338208339241%_
                         _%$%hd338209339244%_
                         _%$%tl338210339246%_
                         _%$%e338211339249%_
                         _%$%hd338212339252%_
                         _%$%tl338213339254%_))))
                (_%__match346832346833%_
                 _%$%e338184339177%_
                 _%$%hd338185339180%_
                 _%$%tl338186339182%_
                 _%$%e338187339185%_
                 _%$%hd338188339188%_
                 _%$%tl338189339190%_
                 _%$%e338190339193%_
                 _%$%hd338191339196%_
                 _%$%tl338192339198%_
                 _%$%e338193339201%_
                 _%$%hd338194339204%_
                 _%$%tl338195339206%_
                 _%$%e338196339209%_
                 _%$%hd338197339212%_
                 _%$%tl338198339214%_
                 _%$%e338199339217%_
                 _%$%hd338200339220%_
                 _%$%tl338201339222%_
                 _%$%e338202339225%_
                 _%$%hd338203339228%_
                 _%$%tl338204339230%_
                 _%$%e338205339233%_
                 _%$%hd338206339236%_
                 _%$%tl338207339238%_
                 _%$%e338208339241%_
                 _%$%hd338209339244%_
                 _%$%tl338210339246%_
                 _%$%e338211339249%_
                 _%$%hd338212339252%_
                 _%$%tl338213339254%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match347036347037%_
                                                     _%$%e338184339177%_
                                                     _%$%hd338185339180%_
                                                     _%$%tl338186339182%_
                                                     _%$%e338187339185%_
                                                     _%$%hd338188339188%_
                                                     _%$%tl338189339190%_
                                                     _%$%e338190339193%_
                                                     _%$%hd338191339196%_
                                                     _%$%tl338192339198%_
                                                     _%$%e338193339201%_
                                                     _%$%hd338194339204%_
                                                     _%$%tl338195339206%_
                                                     _%$%e338196339209%_
                                                     _%$%hd338197339212%_
                                                     _%$%tl338198339214%_
                                                     _%$%e338199339217%_
                                                     _%$%hd338200339220%_
                                                     _%$%tl338201339222%_
                                                     _%$%e338202339225%_
                                                     _%$%hd338203339228%_
                                                     _%$%tl338204339230%_
                                                     _%$%e338205339233%_
                                                     _%$%hd338206339236%_
                                                     _%$%tl338207339238%_))))
                                            (_%__match347036347037%_
                                             _%$%e338184339177%_
                                             _%$%hd338185339180%_
                                             _%$%tl338186339182%_
                                             _%$%e338187339185%_
                                             _%$%hd338188339188%_
                                             _%$%tl338189339190%_
                                             _%$%e338190339193%_
                                             _%$%hd338191339196%_
                                             _%$%tl338192339198%_
                                             _%$%e338193339201%_
                                             _%$%hd338194339204%_
                                             _%$%tl338195339206%_
                                             _%$%e338196339209%_
                                             _%$%hd338197339212%_
                                             _%$%tl338198339214%_
                                             _%$%e338199339217%_
                                             _%$%hd338200339220%_
                                             _%$%tl338201339222%_
                                             _%$%e338202339225%_
                                             _%$%hd338203339228%_
                                             _%$%tl338204339230%_
                                             _%$%e338205339233%_
                                             _%$%hd338206339236%_
                                             _%$%tl338207339238%_))
                                        (_%__match346712346713%_
                                         _%$%e338184339177%_
                                         _%$%hd338185339180%_
                                         _%$%tl338186339182%_
                                         _%$%e338187339185%_
                                         _%$%hd338188339188%_
                                         _%$%tl338189339190%_
                                         _%$%e338190339193%_
                                         _%$%hd338191339196%_
                                         _%$%tl338192339198%_
                                         _%$%e338193339201%_
                                         _%$%hd338194339204%_
                                         _%$%tl338195339206%_
                                         _%$%e338196339209%_
                                         _%$%hd338197339212%_
                                         _%$%tl338198339214%_
                                         _%$%e338199339217%_
                                         _%$%hd338200339220%_
                                         _%$%tl338201339222%_
                                         _%$%e338202339225%_
                                         _%$%hd338203339228%_
                                         _%$%tl338204339230%_
                                         _%$%e338205339233%_
                                         _%$%hd338206339236%_
                                         _%$%tl338207339238%_
                                         _%$%e338208339241%_
                                         _%$%hd338209339244%_
                                         _%$%tl338210339246%_))
                                    (_%__match347036347037%_
                                     _%$%e338184339177%_
                                     _%$%hd338185339180%_
                                     _%$%tl338186339182%_
                                     _%$%e338187339185%_
                                     _%$%hd338188339188%_
                                     _%$%tl338189339190%_
                                     _%$%e338190339193%_
                                     _%$%hd338191339196%_
                                     _%$%tl338192339198%_
                                     _%$%e338193339201%_
                                     _%$%hd338194339204%_
                                     _%$%tl338195339206%_
                                     _%$%e338196339209%_
                                     _%$%hd338197339212%_
                                     _%$%tl338198339214%_
                                     _%$%e338199339217%_
                                     _%$%hd338200339220%_
                                     _%$%tl338201339222%_
                                     _%$%e338202339225%_
                                     _%$%hd338203339228%_
                                     _%$%tl338204339230%_
                                     _%$%e338205339233%_
                                     _%$%hd338206339236%_
                                     _%$%tl338207339238%_))))
                            (_%__match347036347037%_
                             _%$%e338184339177%_
                             _%$%hd338185339180%_
                             _%$%tl338186339182%_
                             _%$%e338187339185%_
                             _%$%hd338188339188%_
                             _%$%tl338189339190%_
                             _%$%e338190339193%_
                             _%$%hd338191339196%_
                             _%$%tl338192339198%_
                             _%$%e338193339201%_
                             _%$%hd338194339204%_
                             _%$%tl338195339206%_
                             _%$%e338196339209%_
                             _%$%hd338197339212%_
                             _%$%tl338198339214%_
                             _%$%e338199339217%_
                             _%$%hd338200339220%_
                             _%$%tl338201339222%_
                             _%$%e338202339225%_
                             _%$%hd338203339228%_
                             _%$%tl338204339230%_
                             _%$%e338205339233%_
                             _%$%hd338206339236%_
                             _%$%tl338207339238%_))))
                    (_%__match346974346975%_
                     _%$%e338184339177%_
                     _%$%hd338185339180%_
                     _%$%tl338186339182%_
                     _%$%e338187339185%_
                     _%$%hd338188339188%_
                     _%$%tl338189339190%_
                     _%$%e338190339193%_
                     _%$%hd338191339196%_
                     _%$%tl338192339198%_
                     _%$%e338193339201%_
                     _%$%hd338194339204%_
                     _%$%tl338195339206%_
                     _%$%e338196339209%_
                     _%$%hd338197339212%_
                     _%$%tl338198339214%_
                     _%$%e338199339217%_
                     _%$%hd338200339220%_
                     _%$%tl338201339222%_
                     _%$%e338202339225%_
                     _%$%hd338203339228%_
                     _%$%tl338204339230%_))
                (_%__kont346557346558%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont346557346558%_))
                                            (_%__kont346557346558%_))
                                        (_%__kont346557346558%_))))
                                (_%__kont346557346558%_))))
                        (_%__kont346557346558%_))
                    (_%__kont346557346558%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont346557346558%_))
                                                (_%__kont346557346558%_))
                                            (_%__kont346557346558%_))))
                                    (_%__kont346557346558%_))))
                            (_%__kont346557346558%_))))
                    (_%__kont346557346558%_)))))))))
  (define gxc#subst-object-refs-call%
    (lambda (_%self338125%_ _%stx338126%_)
      (let ((_%self338135%_ _%self338125%_))
        (gxc#__subst-object-refs-call% _%self338135%_ _%stx338126%_)))))
