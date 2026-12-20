(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::generate-method-specializers::t
    (let ((__tmp346073 (list gxc#::identity::t))
          (__tmp346072 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-method-specializers::t
       '::generate-method-specializers
       __tmp346073
       '()
       __tmp346072
       '#f)))
  (define gxc#::generate-method-specializers?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#::generate-method-specializers::t)))
  (define gxc#make-::generate-method-specializers
    (lambda _%$args344812%_
      (##apply make-instance
               gxc#::generate-method-specializers::t
               _%$args344812%_)))
  (define gxc#::generate-method-specializers-bind-methods!
    (let ((__tmp346074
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
      (##fast-call make-atomic-promise __tmp346074)))
  (define gxc#apply-generate-method-specializers
    (lambda (_%stx344802%_)
      (force gxc#::generate-method-specializers-bind-methods!)
      (let* ((_%self344805%_
              (let ((__obj346052
                     (##structure gxc#::generate-method-specializers::t)))
                __obj346052))
             (__tmp346075
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self344805%_
                   _%stx344802%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp346075
         gxc#current-compile-method
         _%self344805%_))))
  (define gxc#::extract-receiver::t
    (let ((__tmp346077 (list gxc#::false::t))
          (__tmp346076 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::extract-receiver::t
       '::extract-receiver
       __tmp346077
       '()
       __tmp346076
       '#f)))
  (define gxc#::extract-receiver?
    (let () (##fast-call __make-class-predicate gxc#::extract-receiver::t)))
  (define gxc#make-::extract-receiver
    (lambda _%$args344799%_
      (##apply make-instance gxc#::extract-receiver::t _%$args344799%_)))
  (define gxc#::extract-receiver-bind-methods!
    (let ((__tmp346078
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
      (##fast-call make-atomic-promise __tmp346078)))
  (define gxc#apply-extract-receiver
    (lambda (_%stx344789%_)
      (force gxc#::extract-receiver-bind-methods!)
      (let* ((_%self344792%_
              (let ((__obj346054 (##structure gxc#::extract-receiver::t)))
                __obj346054))
             (__tmp346079
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self344792%_
                   _%stx344789%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp346079
         gxc#current-compile-method
         _%self344792%_))))
  (define gxc#::collect-object-refs::t
    (let ((__tmp346081 (list gxc#::void::t))
          (__tmp346080 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-object-refs::t
       '::collect-object-refs
       __tmp346081
       '(receiver methods slots)
       __tmp346080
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
    (lambda (_%@@keywords344737%_
             _%$%receiver344732344738%_
             _%$%methods344733344740%_
             _%$%slots344734344742%_)
      (let* ((_%receiver344745%_
              (if (eq? _%$%receiver344732344738%_ absent-value)
                  '#f
                  _%$%receiver344732344738%_))
             (_%methods344747%_
              (if (eq? _%$%methods344733344740%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344733344740%_))
             (_%slots344749%_
              (if (eq? _%$%slots344734344742%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344734344742%_))
             (_%methods344761%_ _%methods344747%_)
             (_%slots344766%_ _%slots344749%_))
        (##structure
         gxc#::collect-object-refs::t
         _%receiver344745%_
         _%methods344761%_
         _%slots344766%_))))
  (define gxc#__make-::collect-object-refs__@
    (letrec ((_g346085_
              (lambda (_g346086_
                       #!optional
                       (_g346088_ '#!missing-argument)
                       #!rest
                       _g346087_)
                (if (##vector? _g346086_)
                    (let _g346089_ ((_g346091_ _g346088_) (_g346092_ #f))
                      (cond ((##not (##pair? _g346091_))
                             (##apply gxc#__make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346088_))
                            ((##keyword? (##car _g346091_))
                             (let _g346090_ ((_g346091_ _g346091_)
                                             (_g346082_ absent-value)
                                             (_g346083_ absent-value)
                                             (_g346084_ absent-value))
                               (if (##pair? _g346091_)
                                   (let ((_g346093_ (##car _g346091_))
                                         (_g346094_ (##cdr _g346091_)))
                                     (cond ((##not (##pair? _g346094_))
                                            (##apply keyword-dispatch
                                                     _g346086_
                                                     _g346085_
                                                     _g346088_))
                                           ((and (##eq? _g346093_ 'receiver:)
                                                 (##eq? _g346082_
                                                        absent-value))
                                            (_g346090_
                                             (##cdr _g346094_)
                                             (##car _g346094_)
                                             _g346083_
                                             _g346084_))
                                           ((and (##eq? _g346093_ 'methods:)
                                                 (##eq? _g346083_
                                                        absent-value))
                                            (_g346090_
                                             (##cdr _g346094_)
                                             _g346082_
                                             (##car _g346094_)
                                             _g346084_))
                                           ((and (##eq? _g346093_ 'slots:)
                                                 (##eq? _g346084_
                                                        absent-value))
                                            (_g346090_
                                             (##cdr _g346094_)
                                             _g346082_
                                             _g346083_
                                             (##car _g346094_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346086_
                                                     _g346085_
                                                     _g346088_))))
                                   (if _g346092_
                                       (begin
                                         (##set-cdr! _g346092_ '())
                                         (##apply gxc#__make-::collect-object-refs__%
                                                  #f
                                                  _g346082_
                                                  _g346083_
                                                  _g346084_
                                                  _g346088_))
                                       (gxc#__make-::collect-object-refs__%
                                        #f
                                        _g346082_
                                        _g346083_
                                        _g346084_)))))
                            ((or (##eq? (##car _g346091_) '#!key)
                                 (##eq? (##car _g346091_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346086_
                                      _g346085_
                                      _g346088_))
                            (else (_g346089_ (##cdr _g346091_) _g346091_))))
                    (##apply gxc#__make-::collect-object-refs__%
                             _g346086_
                             (symbolic-table-ref
                              _g346086_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346086_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346086_
                              'slots:
                              absent-value)
                             (if (##eq? _g346088_ '#!missing-argument)
                                 _g346087_
                                 (##cons _g346088_ _g346087_)))))))
      _g346085_))
  (define gxc#__make-::collect-object-refs
    (lambda _%$%args344735344786%_
      (gxc#__make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344735344786%_)))
  (define gxc#make-::collect-object-refs__%
    (lambda (_%@@keywords344678%_
             _%$%receiver344673344679%_
             _%$%methods344674344681%_
             _%$%slots344675344683%_)
      (let* ((_%receiver344686%_
              (if (eq? _%$%receiver344673344679%_ absent-value)
                  '#f
                  _%$%receiver344673344679%_))
             (_%methods344689%_
              (if (eq? _%$%methods344674344681%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344674344681%_))
             (_%slots344691%_
              (if (eq? _%$%slots344675344683%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344675344683%_))
             (_%methods344703%_
              (let ((_g346056_ _%methods344689%_))
                (if (##structure-direct-instance-of? _g346056_ 'HashTable::t)
                    _g346056_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346056_)))))
             (_%slots344708%_
              (let ((_g346057_ _%slots344691%_))
                (if (##structure-direct-instance-of? _g346057_ 'HashTable::t)
                    _g346057_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346057_))))))
        (gxc#__make-::collect-object-refs__%
         '#f
         _%receiver344686%_
         _%methods344703%_
         _%slots344708%_))))
  (define gxc#make-::collect-object-refs__@
    (letrec ((_g346098_
              (lambda (_g346099_
                       #!optional
                       (_g346101_ '#!missing-argument)
                       #!rest
                       _g346100_)
                (if (##vector? _g346099_)
                    (let _g346102_ ((_g346104_ _g346101_) (_g346105_ #f))
                      (cond ((##not (##pair? _g346104_))
                             (##apply gxc#make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346101_))
                            ((##keyword? (##car _g346104_))
                             (let _g346103_ ((_g346104_ _g346104_)
                                             (_g346095_ absent-value)
                                             (_g346096_ absent-value)
                                             (_g346097_ absent-value))
                               (if (##pair? _g346104_)
                                   (let ((_g346106_ (##car _g346104_))
                                         (_g346107_ (##cdr _g346104_)))
                                     (cond ((##not (##pair? _g346107_))
                                            (##apply keyword-dispatch
                                                     _g346099_
                                                     _g346098_
                                                     _g346101_))
                                           ((and (##eq? _g346106_ 'receiver:)
                                                 (##eq? _g346095_
                                                        absent-value))
                                            (_g346103_
                                             (##cdr _g346107_)
                                             (##car _g346107_)
                                             _g346096_
                                             _g346097_))
                                           ((and (##eq? _g346106_ 'methods:)
                                                 (##eq? _g346096_
                                                        absent-value))
                                            (_g346103_
                                             (##cdr _g346107_)
                                             _g346095_
                                             (##car _g346107_)
                                             _g346097_))
                                           ((and (##eq? _g346106_ 'slots:)
                                                 (##eq? _g346097_
                                                        absent-value))
                                            (_g346103_
                                             (##cdr _g346107_)
                                             _g346095_
                                             _g346096_
                                             (##car _g346107_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346099_
                                                     _g346098_
                                                     _g346101_))))
                                   (if _g346105_
                                       (begin
                                         (##set-cdr! _g346105_ '())
                                         (##apply gxc#make-::collect-object-refs__%
                                                  #f
                                                  _g346095_
                                                  _g346096_
                                                  _g346097_
                                                  _g346101_))
                                       (gxc#make-::collect-object-refs__%
                                        #f
                                        _g346095_
                                        _g346096_
                                        _g346097_)))))
                            ((or (##eq? (##car _g346104_) '#!key)
                                 (##eq? (##car _g346104_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346099_
                                      _g346098_
                                      _g346101_))
                            (else (_g346102_ (##cdr _g346104_) _g346104_))))
                    (##apply gxc#make-::collect-object-refs__%
                             _g346099_
                             (symbolic-table-ref
                              _g346099_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346099_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346099_
                              'slots:
                              absent-value)
                             (if (##eq? _g346101_ '#!missing-argument)
                                 _g346100_
                                 (##cons _g346101_ _g346100_)))))))
      _g346098_))
  (define gxc#make-::collect-object-refs
    (lambda _%$%args344676344728%_
      (gxc#make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344676344728%_)))
  (define gxc#__::collect-object-refs-methods-set!
    (lambda (_%$obj344647%_ _%methods344648%_)
      (let* ((_%$obj344657%_ _%$obj344647%_)
             (_%methods344662%_ _%methods344648%_))
        (##unchecked-structure-set!
         _%$obj344657%_
         _%methods344662%_
         '2
         '#f
         '#f))))
  (define gxc#::collect-object-refs-methods-set!
    (lambda (_%$obj344618%_ _%methods344619%_)
      (let* ((_%$obj344632%_
              (let ((_%val344629%_ _%$obj344618%_))
                (if (##structure-direct-instance-of?
                     _%val344629%_
                     'gxc#::collect-object-refs::t)
                    _%val344629%_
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
                         _%val344629%_))
                      '#!void))))
             (_%methods344637%_
              (let ((_g346058_ _%methods344619%_))
                (if (##structure-direct-instance-of? _g346058_ 'HashTable::t)
                    _g346058_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346058_))))))
        (gxc#__::collect-object-refs-methods-set!
         _%$obj344632%_
         _%methods344637%_))))
  (define gxc#__::collect-object-refs-slots-set!
    (lambda (_%$obj344593%_ _%slots344594%_)
      (let* ((_%$obj344603%_ _%$obj344593%_) (_%slots344608%_ _%slots344594%_))
        (##unchecked-structure-set!
         _%$obj344603%_
         _%slots344608%_
         '3
         '#f
         '#f))))
  (define gxc#::collect-object-refs-slots-set!
    (lambda (_%$obj344563%_ _%slots344565%_)
      (let* ((_%$obj344578%_
              (let ((_%val344575%_ _%$obj344563%_))
                (if (##structure-direct-instance-of?
                     _%val344575%_
                     'gxc#::collect-object-refs::t)
                    _%val344575%_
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
                         _%val344575%_))
                      '#!void))))
             (_%slots344583%_
              (let ((_g346059_ _%slots344565%_))
                (if (##structure-direct-instance-of? _g346059_ 'HashTable::t)
                    _g346059_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346059_))))))
        (gxc#__::collect-object-refs-slots-set!
         _%$obj344578%_
         _%slots344583%_))))
  (define gxc#::collect-object-refs-bind-methods!
    (let ((__tmp346108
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
      (##fast-call make-atomic-promise __tmp346108)))
  (define gxc#__apply-collect-object-refs__%
    (lambda (_%@@keywords344485%_
             _%$%receiver344480344486%_
             _%$%methods344481344487%_
             _%$%slots344482344488%_
             _%stx344489%_)
      (let* ((_%receiver344491%_
              (if (eq? _%$%receiver344480344486%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344480344486%_))
             (_%methods344493%_
              (if (eq? _%$%methods344481344487%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344481344487%_))
             (_%slots344495%_
              (if (eq? _%$%slots344482344488%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344482344488%_))
             (_%methods344507%_ _%methods344493%_)
             (_%slots344512%_ _%slots344495%_))
        (force gxc#::collect-object-refs-bind-methods!)
        (let* ((_%self344544%_
                (let* ((_%receiver344522%_ _%receiver344491%_)
                       (_%methods344525%_ _%methods344507%_)
                       (_%slots344528%_ _%slots344512%_)
                       (_%methods344532%_ _%methods344525%_)
                       (_%slots344540%_ _%slots344528%_))
                  (gxc#__make-::collect-object-refs__%
                   '#f
                   _%receiver344522%_
                   _%methods344532%_
                   _%slots344540%_)))
               (__tmp346109
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self344544%_
                     _%stx344489%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp346109
           gxc#current-compile-method
           _%self344544%_)))))
  (define gxc#__apply-collect-object-refs__@
    (letrec ((_g346113_
              (lambda (_g346114_
                       #!optional
                       (_g346116_ '#!missing-argument)
                       #!rest
                       _g346115_)
                (if (##vector? _g346114_)
                    (let _g346117_ ((_g346119_ _g346116_) (_g346120_ #f))
                      (cond ((##not (##pair? _g346119_))
                             (##apply gxc#__apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346116_))
                            ((##keyword? (##car _g346119_))
                             (let _g346118_ ((_g346119_ _g346119_)
                                             (_g346110_ absent-value)
                                             (_g346111_ absent-value)
                                             (_g346112_ absent-value))
                               (if (##pair? _g346119_)
                                   (let ((_g346121_ (##car _g346119_))
                                         (_g346122_ (##cdr _g346119_)))
                                     (cond ((##not (##pair? _g346122_))
                                            (##apply keyword-dispatch
                                                     _g346114_
                                                     _g346113_
                                                     _g346116_))
                                           ((and (##eq? _g346121_ 'receiver:)
                                                 (##eq? _g346110_
                                                        absent-value))
                                            (_g346118_
                                             (##cdr _g346122_)
                                             (##car _g346122_)
                                             _g346111_
                                             _g346112_))
                                           ((and (##eq? _g346121_ 'methods:)
                                                 (##eq? _g346111_
                                                        absent-value))
                                            (_g346118_
                                             (##cdr _g346122_)
                                             _g346110_
                                             (##car _g346122_)
                                             _g346112_))
                                           ((and (##eq? _g346121_ 'slots:)
                                                 (##eq? _g346112_
                                                        absent-value))
                                            (_g346118_
                                             (##cdr _g346122_)
                                             _g346110_
                                             _g346111_
                                             (##car _g346122_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346114_
                                                     _g346113_
                                                     _g346116_))))
                                   (if _g346120_
                                       (begin
                                         (##set-cdr! _g346120_ '())
                                         (##apply gxc#__apply-collect-object-refs__%
                                                  #f
                                                  _g346110_
                                                  _g346111_
                                                  _g346112_
                                                  _g346116_))
                                       (gxc#__apply-collect-object-refs__%
                                        #f
                                        _g346110_
                                        _g346111_
                                        _g346112_)))))
                            ((or (##eq? (##car _g346119_) '#!key)
                                 (##eq? (##car _g346119_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346114_
                                      _g346113_
                                      _g346116_))
                            (else (_g346117_ (##cdr _g346119_) _g346119_))))
                    (##apply gxc#__apply-collect-object-refs__%
                             _g346114_
                             (symbolic-table-ref
                              _g346114_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346114_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346114_
                              'slots:
                              absent-value)
                             (if (##eq? _g346116_ '#!missing-argument)
                                 _g346115_
                                 (##cons _g346116_ _g346115_)))))))
      _g346113_))
  (define gxc#__apply-collect-object-refs
    (lambda _%$%args344483344559%_
      (gxc#__apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344483344559%_)))
  (define gxc#apply-collect-object-refs__%
    (lambda (_%@@keywords344428%_
             _%$%receiver344423344429%_
             _%$%methods344424344430%_
             _%$%slots344425344431%_
             _%stx344432%_)
      (let* ((_%receiver344435%_
              (if (eq? _%$%receiver344423344429%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344423344429%_))
             (_%methods344437%_
              (if (eq? _%$%methods344424344430%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344424344430%_))
             (_%slots344439%_
              (if (eq? _%$%slots344425344431%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344425344431%_))
             (_%methods344451%_
              (let ((_g346060_ _%methods344437%_))
                (if (##structure-direct-instance-of? _g346060_ 'HashTable::t)
                    _g346060_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346060_)))))
             (_%slots344456%_
              (let ((_g346061_ _%slots344439%_))
                (if (##structure-direct-instance-of? _g346061_ 'HashTable::t)
                    _g346061_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346061_))))))
        (gxc#__apply-collect-object-refs__%
         '#f
         _%receiver344435%_
         _%methods344451%_
         _%slots344456%_
         _%stx344432%_))))
  (define gxc#apply-collect-object-refs__@
    (letrec ((_g346126_
              (lambda (_g346127_
                       #!optional
                       (_g346129_ '#!missing-argument)
                       #!rest
                       _g346128_)
                (if (##vector? _g346127_)
                    (let _g346130_ ((_g346132_ _g346129_) (_g346133_ #f))
                      (cond ((##not (##pair? _g346132_))
                             (##apply gxc#apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346129_))
                            ((##keyword? (##car _g346132_))
                             (let _g346131_ ((_g346132_ _g346132_)
                                             (_g346123_ absent-value)
                                             (_g346124_ absent-value)
                                             (_g346125_ absent-value))
                               (if (##pair? _g346132_)
                                   (let ((_g346134_ (##car _g346132_))
                                         (_g346135_ (##cdr _g346132_)))
                                     (cond ((##not (##pair? _g346135_))
                                            (##apply keyword-dispatch
                                                     _g346127_
                                                     _g346126_
                                                     _g346129_))
                                           ((and (##eq? _g346134_ 'receiver:)
                                                 (##eq? _g346123_
                                                        absent-value))
                                            (_g346131_
                                             (##cdr _g346135_)
                                             (##car _g346135_)
                                             _g346124_
                                             _g346125_))
                                           ((and (##eq? _g346134_ 'methods:)
                                                 (##eq? _g346124_
                                                        absent-value))
                                            (_g346131_
                                             (##cdr _g346135_)
                                             _g346123_
                                             (##car _g346135_)
                                             _g346125_))
                                           ((and (##eq? _g346134_ 'slots:)
                                                 (##eq? _g346125_
                                                        absent-value))
                                            (_g346131_
                                             (##cdr _g346135_)
                                             _g346123_
                                             _g346124_
                                             (##car _g346135_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346127_
                                                     _g346126_
                                                     _g346129_))))
                                   (if _g346133_
                                       (begin
                                         (##set-cdr! _g346133_ '())
                                         (##apply gxc#apply-collect-object-refs__%
                                                  #f
                                                  _g346123_
                                                  _g346124_
                                                  _g346125_
                                                  _g346129_))
                                       (gxc#apply-collect-object-refs__%
                                        #f
                                        _g346123_
                                        _g346124_
                                        _g346125_)))))
                            ((or (##eq? (##car _g346132_) '#!key)
                                 (##eq? (##car _g346132_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346127_
                                      _g346126_
                                      _g346129_))
                            (else (_g346130_ (##cdr _g346132_) _g346132_))))
                    (##apply gxc#apply-collect-object-refs__%
                             _g346127_
                             (symbolic-table-ref
                              _g346127_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346127_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346127_
                              'slots:
                              absent-value)
                             (if (##eq? _g346129_ '#!missing-argument)
                                 _g346128_
                                 (##cons _g346129_ _g346128_)))))))
      _g346126_))
  (define gxc#apply-collect-object-refs
    (lambda _%$%args344426344476%_
      (gxc#apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344426344476%_)))
  (define gxc#::subst-object-refs::t
    (let ((__tmp346137 (list gxc#::basic-xform-expression::t))
          (__tmp346136 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::subst-object-refs::t
       '::subst-object-refs
       __tmp346137
       '(receiver klass methods slots classes)
       __tmp346136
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
    (lambda (_%@@keywords344357%_
             _%$%receiver344350344358%_
             _%$%klass344351344360%_
             _%$%methods344352344362%_
             _%$%slots344353344364%_
             _%$%classes344354344366%_)
      (let* ((_%receiver344369%_
              (if (eq? _%$%receiver344350344358%_ absent-value)
                  '#f
                  _%$%receiver344350344358%_))
             (_%klass344371%_
              (if (eq? _%$%klass344351344360%_ absent-value)
                  '#f
                  _%$%klass344351344360%_))
             (_%methods344373%_
              (if (eq? _%$%methods344352344362%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344352344362%_))
             (_%slots344375%_
              (if (eq? _%$%slots344353344364%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344353344364%_))
             (_%classes344377%_
              (if (eq? _%$%classes344354344366%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344354344366%_))
             (_%methods344391%_ _%methods344373%_)
             (_%slots344396%_ _%slots344375%_)
             (_%classes344399%_ _%classes344377%_))
        (##structure
         gxc#::subst-object-refs::t
         _%receiver344369%_
         _%klass344371%_
         _%methods344391%_
         _%slots344396%_
         _%classes344399%_))))
  (define gxc#__make-::subst-object-refs__@
    (letrec ((_g346143_
              (lambda (_g346144_
                       #!optional
                       (_g346146_ '#!missing-argument)
                       #!rest
                       _g346145_)
                (if (##vector? _g346144_)
                    (let _g346147_ ((_g346149_ _g346146_) (_g346150_ #f))
                      (cond ((##not (##pair? _g346149_))
                             (##apply gxc#__make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346146_))
                            ((##keyword? (##car _g346149_))
                             (let _g346148_ ((_g346149_ _g346149_)
                                             (_g346138_ absent-value)
                                             (_g346139_ absent-value)
                                             (_g346140_ absent-value)
                                             (_g346141_ absent-value)
                                             (_g346142_ absent-value))
                               (if (##pair? _g346149_)
                                   (let ((_g346151_ (##car _g346149_))
                                         (_g346152_ (##cdr _g346149_)))
                                     (cond ((##not (##pair? _g346152_))
                                            (##apply keyword-dispatch
                                                     _g346144_
                                                     _g346143_
                                                     _g346146_))
                                           ((and (##eq? _g346151_ 'receiver:)
                                                 (##eq? _g346138_
                                                        absent-value))
                                            (_g346148_
                                             (##cdr _g346152_)
                                             (##car _g346152_)
                                             _g346139_
                                             _g346140_
                                             _g346141_
                                             _g346142_))
                                           ((and (##eq? _g346151_ 'klass:)
                                                 (##eq? _g346139_
                                                        absent-value))
                                            (_g346148_
                                             (##cdr _g346152_)
                                             _g346138_
                                             (##car _g346152_)
                                             _g346140_
                                             _g346141_
                                             _g346142_))
                                           ((and (##eq? _g346151_ 'methods:)
                                                 (##eq? _g346140_
                                                        absent-value))
                                            (_g346148_
                                             (##cdr _g346152_)
                                             _g346138_
                                             _g346139_
                                             (##car _g346152_)
                                             _g346141_
                                             _g346142_))
                                           ((and (##eq? _g346151_ 'slots:)
                                                 (##eq? _g346141_
                                                        absent-value))
                                            (_g346148_
                                             (##cdr _g346152_)
                                             _g346138_
                                             _g346139_
                                             _g346140_
                                             (##car _g346152_)
                                             _g346142_))
                                           ((and (##eq? _g346151_ 'classes:)
                                                 (##eq? _g346142_
                                                        absent-value))
                                            (_g346148_
                                             (##cdr _g346152_)
                                             _g346138_
                                             _g346139_
                                             _g346140_
                                             _g346141_
                                             (##car _g346152_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346144_
                                                     _g346143_
                                                     _g346146_))))
                                   (if _g346150_
                                       (begin
                                         (##set-cdr! _g346150_ '())
                                         (##apply gxc#__make-::subst-object-refs__%
                                                  #f
                                                  _g346138_
                                                  _g346139_
                                                  _g346140_
                                                  _g346141_
                                                  _g346142_
                                                  _g346146_))
                                       (gxc#__make-::subst-object-refs__%
                                        #f
                                        _g346138_
                                        _g346139_
                                        _g346140_
                                        _g346141_
                                        _g346142_)))))
                            ((or (##eq? (##car _g346149_) '#!key)
                                 (##eq? (##car _g346149_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346144_
                                      _g346143_
                                      _g346146_))
                            (else (_g346147_ (##cdr _g346149_) _g346149_))))
                    (##apply gxc#__make-::subst-object-refs__%
                             _g346144_
                             (symbolic-table-ref
                              _g346144_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346144_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346144_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346144_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346144_
                              'classes:
                              absent-value)
                             (if (##eq? _g346146_ '#!missing-argument)
                                 _g346145_
                                 (##cons _g346146_ _g346145_)))))))
      _g346143_))
  (define gxc#__make-::subst-object-refs
    (lambda _%$%args344355344419%_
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
       _%$%args344355344419%_)))
  (define gxc#make-::subst-object-refs__%
    (lambda (_%@@keywords344282%_
             _%$%receiver344275344283%_
             _%$%klass344276344285%_
             _%$%methods344277344287%_
             _%$%slots344278344289%_
             _%$%classes344279344291%_)
      (let* ((_%receiver344294%_
              (if (eq? _%$%receiver344275344283%_ absent-value)
                  '#f
                  _%$%receiver344275344283%_))
             (_%klass344297%_
              (if (eq? _%$%klass344276344285%_ absent-value)
                  '#f
                  _%$%klass344276344285%_))
             (_%methods344300%_
              (if (eq? _%$%methods344277344287%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344277344287%_))
             (_%slots344302%_
              (if (eq? _%$%slots344278344289%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344278344289%_))
             (_%classes344304%_
              (if (eq? _%$%classes344279344291%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344279344291%_))
             (_%methods344318%_
              (let ((_g346063_ _%methods344300%_))
                (if (##structure-direct-instance-of? _g346063_ 'HashTable::t)
                    _g346063_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346063_)))))
             (_%slots344323%_
              (let ((_g346064_ _%slots344302%_))
                (if (##structure-direct-instance-of? _g346064_ 'HashTable::t)
                    _g346064_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346064_)))))
             (_%classes344326%_
              (let ((_g346065_ _%classes344304%_))
                (if (##structure-direct-instance-of? _g346065_ 'HashTable::t)
                    _g346065_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346065_))))))
        (gxc#__make-::subst-object-refs__%
         '#f
         _%receiver344294%_
         _%klass344297%_
         _%methods344318%_
         _%slots344323%_
         _%classes344326%_))))
  (define gxc#make-::subst-object-refs__@
    (letrec ((_g346158_
              (lambda (_g346159_
                       #!optional
                       (_g346161_ '#!missing-argument)
                       #!rest
                       _g346160_)
                (if (##vector? _g346159_)
                    (let _g346162_ ((_g346164_ _g346161_) (_g346165_ #f))
                      (cond ((##not (##pair? _g346164_))
                             (##apply gxc#make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346161_))
                            ((##keyword? (##car _g346164_))
                             (let _g346163_ ((_g346164_ _g346164_)
                                             (_g346153_ absent-value)
                                             (_g346154_ absent-value)
                                             (_g346155_ absent-value)
                                             (_g346156_ absent-value)
                                             (_g346157_ absent-value))
                               (if (##pair? _g346164_)
                                   (let ((_g346166_ (##car _g346164_))
                                         (_g346167_ (##cdr _g346164_)))
                                     (cond ((##not (##pair? _g346167_))
                                            (##apply keyword-dispatch
                                                     _g346159_
                                                     _g346158_
                                                     _g346161_))
                                           ((and (##eq? _g346166_ 'receiver:)
                                                 (##eq? _g346153_
                                                        absent-value))
                                            (_g346163_
                                             (##cdr _g346167_)
                                             (##car _g346167_)
                                             _g346154_
                                             _g346155_
                                             _g346156_
                                             _g346157_))
                                           ((and (##eq? _g346166_ 'klass:)
                                                 (##eq? _g346154_
                                                        absent-value))
                                            (_g346163_
                                             (##cdr _g346167_)
                                             _g346153_
                                             (##car _g346167_)
                                             _g346155_
                                             _g346156_
                                             _g346157_))
                                           ((and (##eq? _g346166_ 'methods:)
                                                 (##eq? _g346155_
                                                        absent-value))
                                            (_g346163_
                                             (##cdr _g346167_)
                                             _g346153_
                                             _g346154_
                                             (##car _g346167_)
                                             _g346156_
                                             _g346157_))
                                           ((and (##eq? _g346166_ 'slots:)
                                                 (##eq? _g346156_
                                                        absent-value))
                                            (_g346163_
                                             (##cdr _g346167_)
                                             _g346153_
                                             _g346154_
                                             _g346155_
                                             (##car _g346167_)
                                             _g346157_))
                                           ((and (##eq? _g346166_ 'classes:)
                                                 (##eq? _g346157_
                                                        absent-value))
                                            (_g346163_
                                             (##cdr _g346167_)
                                             _g346153_
                                             _g346154_
                                             _g346155_
                                             _g346156_
                                             (##car _g346167_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346159_
                                                     _g346158_
                                                     _g346161_))))
                                   (if _g346165_
                                       (begin
                                         (##set-cdr! _g346165_ '())
                                         (##apply gxc#make-::subst-object-refs__%
                                                  #f
                                                  _g346153_
                                                  _g346154_
                                                  _g346155_
                                                  _g346156_
                                                  _g346157_
                                                  _g346161_))
                                       (gxc#make-::subst-object-refs__%
                                        #f
                                        _g346153_
                                        _g346154_
                                        _g346155_
                                        _g346156_
                                        _g346157_)))))
                            ((or (##eq? (##car _g346164_) '#!key)
                                 (##eq? (##car _g346164_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346159_
                                      _g346158_
                                      _g346161_))
                            (else (_g346162_ (##cdr _g346164_) _g346164_))))
                    (##apply gxc#make-::subst-object-refs__%
                             _g346159_
                             (symbolic-table-ref
                              _g346159_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346159_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346159_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346159_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346159_
                              'classes:
                              absent-value)
                             (if (##eq? _g346161_ '#!missing-argument)
                                 _g346160_
                                 (##cons _g346161_ _g346160_)))))))
      _g346158_))
  (define gxc#make-::subst-object-refs
    (lambda _%$%args344280344346%_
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
       _%$%args344280344346%_)))
  (define gxc#__::subst-object-refs-methods-set!
    (lambda (_%$obj344249%_ _%methods344250%_)
      (let* ((_%$obj344259%_ _%$obj344249%_)
             (_%methods344264%_ _%methods344250%_))
        (##unchecked-structure-set!
         _%$obj344259%_
         _%methods344264%_
         '3
         '#f
         '#f))))
  (define gxc#::subst-object-refs-methods-set!
    (lambda (_%$obj344220%_ _%methods344221%_)
      (let* ((_%$obj344234%_
              (let ((_%val344231%_ _%$obj344220%_))
                (if (##structure-direct-instance-of?
                     _%val344231%_
                     'gxc#::subst-object-refs::t)
                    _%val344231%_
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
                         _%val344231%_))
                      '#!void))))
             (_%methods344239%_
              (let ((_g346066_ _%methods344221%_))
                (if (##structure-direct-instance-of? _g346066_ 'HashTable::t)
                    _g346066_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346066_))))))
        (gxc#__::subst-object-refs-methods-set!
         _%$obj344234%_
         _%methods344239%_))))
  (define gxc#__::subst-object-refs-slots-set!
    (lambda (_%$obj344195%_ _%slots344196%_)
      (let* ((_%$obj344205%_ _%$obj344195%_) (_%slots344210%_ _%slots344196%_))
        (##unchecked-structure-set!
         _%$obj344205%_
         _%slots344210%_
         '4
         '#f
         '#f))))
  (define gxc#::subst-object-refs-slots-set!
    (lambda (_%$obj344166%_ _%slots344167%_)
      (let* ((_%$obj344180%_
              (let ((_%val344177%_ _%$obj344166%_))
                (if (##structure-direct-instance-of?
                     _%val344177%_
                     'gxc#::subst-object-refs::t)
                    _%val344177%_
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
                         _%val344177%_))
                      '#!void))))
             (_%slots344185%_
              (let ((_g346067_ _%slots344167%_))
                (if (##structure-direct-instance-of? _g346067_ 'HashTable::t)
                    _g346067_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346067_))))))
        (gxc#__::subst-object-refs-slots-set!
         _%$obj344180%_
         _%slots344185%_))))
  (define gxc#__::subst-object-refs-classes-set!
    (lambda (_%$obj344141%_ _%classes344142%_)
      (let* ((_%$obj344151%_ _%$obj344141%_)
             (_%classes344156%_ _%classes344142%_))
        (##unchecked-structure-set!
         _%$obj344151%_
         _%classes344156%_
         '5
         '#f
         '#f))))
  (define gxc#::subst-object-refs-classes-set!
    (lambda (_%$obj344111%_ _%classes344113%_)
      (let* ((_%$obj344126%_
              (let ((_%val344123%_ _%$obj344111%_))
                (if (##structure-direct-instance-of?
                     _%val344123%_
                     'gxc#::subst-object-refs::t)
                    _%val344123%_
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
                         _%val344123%_))
                      '#!void))))
             (_%classes344131%_
              (let ((_g346068_ _%classes344113%_))
                (if (##structure-direct-instance-of? _g346068_ 'HashTable::t)
                    _g346068_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346068_))))))
        (gxc#__::subst-object-refs-classes-set!
         _%$obj344126%_
         _%classes344131%_))))
  (define gxc#::subst-object-refs-bind-methods!
    (let ((__tmp346168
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
      (##fast-call make-atomic-promise __tmp346168)))
  (define gxc#__apply-subst-object-refs__%
    (lambda (_%@@keywords344011%_
             _%$%receiver344004344012%_
             _%$%klass344005344013%_
             _%$%methods344006344014%_
             _%$%slots344007344015%_
             _%$%classes344008344016%_
             _%stx344017%_)
      (let* ((_%receiver344019%_
              (if (eq? _%$%receiver344004344012%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344004344012%_))
             (_%klass344021%_
              (if (eq? _%$%klass344005344013%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass344005344013%_))
             (_%methods344023%_
              (if (eq? _%$%methods344006344014%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344006344014%_))
             (_%slots344025%_
              (if (eq? _%$%slots344007344015%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344007344015%_))
             (_%classes344027%_
              (if (eq? _%$%classes344008344016%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344008344016%_))
             (_%methods344041%_ _%methods344023%_)
             (_%slots344046%_ _%slots344025%_)
             (_%classes344049%_ _%classes344027%_))
        (force gxc#::subst-object-refs-bind-methods!)
        (let* ((_%self344092%_
                (let* ((_%receiver344059%_ _%receiver344019%_)
                       (_%klass344062%_ _%klass344021%_)
                       (_%methods344065%_ _%methods344041%_)
                       (_%slots344068%_ _%slots344046%_)
                       (_%classes344071%_ _%classes344049%_)
                       (_%methods344075%_ _%methods344065%_)
                       (_%slots344085%_ _%slots344068%_)
                       (_%classes344088%_ _%classes344071%_))
                  (gxc#__make-::subst-object-refs__%
                   '#f
                   _%receiver344059%_
                   _%klass344062%_
                   _%methods344075%_
                   _%slots344085%_
                   _%classes344088%_)))
               (__tmp346169
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self344092%_
                     _%stx344017%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp346169
           gxc#current-compile-method
           _%self344092%_)))))
  (define gxc#__apply-subst-object-refs__@
    (letrec ((_g346175_
              (lambda (_g346176_
                       #!optional
                       (_g346178_ '#!missing-argument)
                       #!rest
                       _g346177_)
                (if (##vector? _g346176_)
                    (let _g346179_ ((_g346181_ _g346178_) (_g346182_ #f))
                      (cond ((##not (##pair? _g346181_))
                             (##apply gxc#__apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346178_))
                            ((##keyword? (##car _g346181_))
                             (let _g346180_ ((_g346181_ _g346181_)
                                             (_g346170_ absent-value)
                                             (_g346171_ absent-value)
                                             (_g346172_ absent-value)
                                             (_g346173_ absent-value)
                                             (_g346174_ absent-value))
                               (if (##pair? _g346181_)
                                   (let ((_g346183_ (##car _g346181_))
                                         (_g346184_ (##cdr _g346181_)))
                                     (cond ((##not (##pair? _g346184_))
                                            (##apply keyword-dispatch
                                                     _g346176_
                                                     _g346175_
                                                     _g346178_))
                                           ((and (##eq? _g346183_ 'receiver:)
                                                 (##eq? _g346170_
                                                        absent-value))
                                            (_g346180_
                                             (##cdr _g346184_)
                                             (##car _g346184_)
                                             _g346171_
                                             _g346172_
                                             _g346173_
                                             _g346174_))
                                           ((and (##eq? _g346183_ 'klass:)
                                                 (##eq? _g346171_
                                                        absent-value))
                                            (_g346180_
                                             (##cdr _g346184_)
                                             _g346170_
                                             (##car _g346184_)
                                             _g346172_
                                             _g346173_
                                             _g346174_))
                                           ((and (##eq? _g346183_ 'methods:)
                                                 (##eq? _g346172_
                                                        absent-value))
                                            (_g346180_
                                             (##cdr _g346184_)
                                             _g346170_
                                             _g346171_
                                             (##car _g346184_)
                                             _g346173_
                                             _g346174_))
                                           ((and (##eq? _g346183_ 'slots:)
                                                 (##eq? _g346173_
                                                        absent-value))
                                            (_g346180_
                                             (##cdr _g346184_)
                                             _g346170_
                                             _g346171_
                                             _g346172_
                                             (##car _g346184_)
                                             _g346174_))
                                           ((and (##eq? _g346183_ 'classes:)
                                                 (##eq? _g346174_
                                                        absent-value))
                                            (_g346180_
                                             (##cdr _g346184_)
                                             _g346170_
                                             _g346171_
                                             _g346172_
                                             _g346173_
                                             (##car _g346184_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346176_
                                                     _g346175_
                                                     _g346178_))))
                                   (if _g346182_
                                       (begin
                                         (##set-cdr! _g346182_ '())
                                         (##apply gxc#__apply-subst-object-refs__%
                                                  #f
                                                  _g346170_
                                                  _g346171_
                                                  _g346172_
                                                  _g346173_
                                                  _g346174_
                                                  _g346178_))
                                       (gxc#__apply-subst-object-refs__%
                                        #f
                                        _g346170_
                                        _g346171_
                                        _g346172_
                                        _g346173_
                                        _g346174_)))))
                            ((or (##eq? (##car _g346181_) '#!key)
                                 (##eq? (##car _g346181_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346176_
                                      _g346175_
                                      _g346178_))
                            (else (_g346179_ (##cdr _g346181_) _g346181_))))
                    (##apply gxc#__apply-subst-object-refs__%
                             _g346176_
                             (symbolic-table-ref
                              _g346176_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346176_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346176_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346176_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346176_
                              'classes:
                              absent-value)
                             (if (##eq? _g346178_ '#!missing-argument)
                                 _g346177_
                                 (##cons _g346178_ _g346177_)))))))
      _g346175_))
  (define gxc#__apply-subst-object-refs
    (lambda _%$%args344009344107%_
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
       _%$%args344009344107%_)))
  (define gxc#apply-subst-object-refs__%
    (lambda (_%@@keywords343941%_
             _%$%receiver343934343942%_
             _%$%klass343935343943%_
             _%$%methods343936343944%_
             _%$%slots343937343945%_
             _%$%classes343938343946%_
             _%stx343947%_)
      (let* ((_%receiver343950%_
              (if (eq? _%$%receiver343934343942%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver343934343942%_))
             (_%klass343952%_
              (if (eq? _%$%klass343935343943%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass343935343943%_))
             (_%methods343954%_
              (if (eq? _%$%methods343936343944%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods343936343944%_))
             (_%slots343956%_
              (if (eq? _%$%slots343937343945%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots343937343945%_))
             (_%classes343958%_
              (if (eq? _%$%classes343938343946%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes343938343946%_))
             (_%methods343972%_
              (let ((_g346069_ _%methods343954%_))
                (if (##structure-direct-instance-of? _g346069_ 'HashTable::t)
                    _g346069_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346069_)))))
             (_%slots343977%_
              (let ((_g346070_ _%slots343956%_))
                (if (##structure-direct-instance-of? _g346070_ 'HashTable::t)
                    _g346070_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346070_)))))
             (_%classes343980%_
              (let ((_g346071_ _%classes343958%_))
                (if (##structure-direct-instance-of? _g346071_ 'HashTable::t)
                    _g346071_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346071_))))))
        (gxc#__apply-subst-object-refs__%
         '#f
         _%receiver343950%_
         _%klass343952%_
         _%methods343972%_
         _%slots343977%_
         _%classes343980%_
         _%stx343947%_))))
  (define gxc#apply-subst-object-refs__@
    (letrec ((_g346190_
              (lambda (_g346191_
                       #!optional
                       (_g346193_ '#!missing-argument)
                       #!rest
                       _g346192_)
                (if (##vector? _g346191_)
                    (let _g346194_ ((_g346196_ _g346193_) (_g346197_ #f))
                      (cond ((##not (##pair? _g346196_))
                             (##apply gxc#apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346193_))
                            ((##keyword? (##car _g346196_))
                             (let _g346195_ ((_g346196_ _g346196_)
                                             (_g346185_ absent-value)
                                             (_g346186_ absent-value)
                                             (_g346187_ absent-value)
                                             (_g346188_ absent-value)
                                             (_g346189_ absent-value))
                               (if (##pair? _g346196_)
                                   (let ((_g346198_ (##car _g346196_))
                                         (_g346199_ (##cdr _g346196_)))
                                     (cond ((##not (##pair? _g346199_))
                                            (##apply keyword-dispatch
                                                     _g346191_
                                                     _g346190_
                                                     _g346193_))
                                           ((and (##eq? _g346198_ 'receiver:)
                                                 (##eq? _g346185_
                                                        absent-value))
                                            (_g346195_
                                             (##cdr _g346199_)
                                             (##car _g346199_)
                                             _g346186_
                                             _g346187_
                                             _g346188_
                                             _g346189_))
                                           ((and (##eq? _g346198_ 'klass:)
                                                 (##eq? _g346186_
                                                        absent-value))
                                            (_g346195_
                                             (##cdr _g346199_)
                                             _g346185_
                                             (##car _g346199_)
                                             _g346187_
                                             _g346188_
                                             _g346189_))
                                           ((and (##eq? _g346198_ 'methods:)
                                                 (##eq? _g346187_
                                                        absent-value))
                                            (_g346195_
                                             (##cdr _g346199_)
                                             _g346185_
                                             _g346186_
                                             (##car _g346199_)
                                             _g346188_
                                             _g346189_))
                                           ((and (##eq? _g346198_ 'slots:)
                                                 (##eq? _g346188_
                                                        absent-value))
                                            (_g346195_
                                             (##cdr _g346199_)
                                             _g346185_
                                             _g346186_
                                             _g346187_
                                             (##car _g346199_)
                                             _g346189_))
                                           ((and (##eq? _g346198_ 'classes:)
                                                 (##eq? _g346189_
                                                        absent-value))
                                            (_g346195_
                                             (##cdr _g346199_)
                                             _g346185_
                                             _g346186_
                                             _g346187_
                                             _g346188_
                                             (##car _g346199_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346191_
                                                     _g346190_
                                                     _g346193_))))
                                   (if _g346197_
                                       (begin
                                         (##set-cdr! _g346197_ '())
                                         (##apply gxc#apply-subst-object-refs__%
                                                  #f
                                                  _g346185_
                                                  _g346186_
                                                  _g346187_
                                                  _g346188_
                                                  _g346189_
                                                  _g346193_))
                                       (gxc#apply-subst-object-refs__%
                                        #f
                                        _g346185_
                                        _g346186_
                                        _g346187_
                                        _g346188_
                                        _g346189_)))))
                            ((or (##eq? (##car _g346196_) '#!key)
                                 (##eq? (##car _g346196_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346191_
                                      _g346190_
                                      _g346193_))
                            (else (_g346194_ (##cdr _g346196_) _g346196_))))
                    (##apply gxc#apply-subst-object-refs__%
                             _g346191_
                             (symbolic-table-ref
                              _g346191_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346191_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346191_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346191_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346191_
                              'classes:
                              absent-value)
                             (if (##eq? _g346193_ '#!missing-argument)
                                 _g346192_
                                 (##cons _g346193_ _g346192_)))))))
      _g346190_))
  (define gxc#apply-subst-object-refs
    (lambda _%$%args343939344000%_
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
       _%$%args343939344000%_)))
  (define gxc#generate-method-specializers-define-values%
    (lambda (_%self340055%_ _%stx340056%_)
      (letrec ((_%rich-lambda-body340058%_
                (lambda (_%expr343860%_)
                  (let* ((_%__stx344824344825%_ _%expr343860%_)
                         (_%$%g343863343879%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx344824344825%_)))))
                    (let ((_%__kont344826344827%_
                           (lambda (_%$%g343865343915%_) _%$%g343865343915%_))
                          (_%__kont344828344829%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx344824344825%_))
                          (let ((_%$%e343866343891%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx344824344825%_))))
                            (let ((_%$%tl343868343896%_
                                   (##cdr _%$%e343866343891%_))
                                  (_%$%hd343867343894%_
                                   (##car _%$%e343866343891%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd343867343894%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd343867343894%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl343868343896%_))
                                          (let ((_%$%e343869343899%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl343868343896%_))))
                                            (let ((_%$%tl343871343904%_
                                                   (##cdr _%$%e343869343899%_))
                                                  (_%$%hd343870343902%_
                                                   (##car _%$%e343869343899%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd343870343902%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '@rich-lambda
                                                         _%$%hd343870343902%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl343871343904%_))
                                                          (let ((_%$%e343872343907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl343871343904%_))))
                    (let ((_%$%tl343874343912%_ (##cdr _%$%e343872343907%_))
                          (_%$%hd343873343910%_ (##car _%$%e343872343907%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl343874343912%_))
                          (_%__kont344826344827%_ _%$%hd343873343910%_)
                          (_%__kont344828344829%_))))
                  (_%__kont344828344829%_))
              (_%__kont344828344829%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont344828344829%_))))
                                          (_%__kont344828344829%_))
                                      (_%__kont344828344829%_))
                                  (_%__kont344828344829%_))))
                          (_%__kont344828344829%_))))))
               (_%wrap-rich-lambda340059%_
                (lambda (_%expr343858%_)
                  (let ((__tmp346200
                         (cons '%#begin-annotation
                               (cons '@rich-lambda
                                     (cons _%expr343858%_ '())))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp346200
                     _%stx340056%_))))
               (_%generate-method-bind340060%_
                (lambda (_%$klass343851%_
                         _%$method-table343852%_
                         _%id343853%_
                         _%$id343854%_)
                  (let ((_%$tmp343856%_
                         (let ((__tmp346201 (##gensym '__method)))
                           (##fast-call make-symbol__0 __tmp346201))))
                    (cons (cons _%$id343854%_ '())
                          (cons (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons 'make-promise '()))
                                            (cons (cons '%#lambda
                                                        (cons '()
                                                              (cons (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons (cons (cons _%$tmp343856%_ '())
                                                    (cons (cons '%#call
                                                                (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons 'symbolic-table-ref '()))
                              (cons (cons '%#ref
                                          (cons _%$method-table343852%_ '()))
                                    (cons (cons '%#quote
                                                (cons _%id343853%_ '()))
                                          (cons (cons '%#quote (cons '#f '()))
                                                '())))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())
                                        (cons (cons '%#if
                                                    (cons (cons '%#ref
                                                                (cons _%$tmp343856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (cons (cons '%#ref (cons _%$tmp343856%_ '()))
                        (cons (cons '%#call
                                    (cons (cons '%#ref (cons 'error '()))
                                          (cons (cons '%#quote
                                                      (cons '"Missing method"
                                                            '()))
                                                (cons (cons '%#quote
                                                            (cons _%id343853%_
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
               (_%generate-slot-bind340061%_
                (lambda (_%$klass343845%_ _%id343846%_ _%$id343847%_)
                  (let ((_%$tmp343849%_
                         (let ((__tmp346202 (##gensym '__slot)))
                           (##fast-call make-symbol__0 __tmp346202))))
                    (cons (cons _%$id343847%_ '())
                          (cons (cons '%#let-values
                                      (cons (cons (cons (cons _%$tmp343849%_
                                                              '())
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'class-slot-offset '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass343845%_ '()))
                                        (cons (cons '%#quote
                                                    (cons _%id343846%_ '()))
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())
                                            (cons (cons '%#if
                                                        (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tmp343849%_ '()))
                      (cons (cons '%#ref (cons _%$tmp343849%_ '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref (cons 'error '()))
                                              (cons (cons '%#quote
                                                          (cons '"Unknown slot"
                                                                '()))
                                                    (cons (cons '%#quote
                                                                (cons _%id343846%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-specializer-def340062%_
                (lambda (_%id343841%_
                         _%specializer-id343842%_
                         _%specializer-impl343843%_)
                  (let ((__tmp346203
                         (cons '%#begin
                               (cons _%stx340056%_
                                     (cons (let ((__tmp346204
                                                  (cons '%#define-values
                                                        (cons (cons _%specializer-id343842%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons _%specializer-impl343843%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#xform-wrap-source
                                              __tmp346204
                                              _%stx340056%_))
                                           (cons (let ((__tmp346205
                                                        (cons '%#call
                                                              (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons 'bind-specializer! '()))
                            (cons (cons '%#ref (cons _%id343841%_ '()))
                                  (cons (cons '%#ref
                                              (cons _%specializer-id343842%_
                                                    '()))
                                        '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp346205
                                                    _%stx340056%_))
                                                 '()))))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp346203
                     _%stx340056%_)))))
        (let* ((_%__stx344946344947%_ _%stx340056%_)
               (_%$%g340065340085%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx344946344947%_)))))
          (let ((_%__kont344948344949%_
                 (lambda (_%$%g340067340129%_ _%$%g340068340130%_)
                   (let ((_%rich-body340149%_
                          (let ()
                            (declare (not safe))
                            (_%rich-lambda-body340058%_ _%$%g340067340129%_)))
                         (_%method-calls340150%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%slot-refs340151%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%required-classes340152%_
                          (let () (declare (not safe)) (make-hash-table-eq))))
                     (letrec ((_%specialize-body340154%_
                               (lambda (_%body343792%_
                                        _%receiver343793%_
                                        _%klass343794%_)
                                 (map (lambda (_%$%g343795343797%_)
                                        (let* ((_%stx343800%_
                                                _%$%g343795343797%_)
                                               (_%receiver343803%_
                                                _%receiver343793%_)
                                               (_%klass343806%_
                                                _%klass343794%_)
                                               (_%methods343809%_
                                                _%method-calls340150%_)
                                               (_%slots343812%_
                                                _%slot-refs340151%_)
                                               (_%classes343815%_
                                                _%required-classes340152%_)
                                               (_%methods343819%_
                                                _%methods343809%_)
                                               (_%slots343831%_
                                                _%slots343812%_)
                                               (_%classes343834%_
                                                _%classes343815%_))
                                          (gxc#__apply-subst-object-refs__%
                                           '#f
                                           _%receiver343803%_
                                           _%klass343806%_
                                           _%methods343819%_
                                           _%slots343831%_
                                           _%classes343834%_
                                           _%stx343800%_)))
                                      _%body343792%_)))
                              (_%generate-specializer-impl340155%_
                               (lambda (_%$klass343763%_
                                        _%$method-table343764%_
                                        _%methods-bind343765%_
                                        _%slots-bind343766%_
                                        _%impl343767%_)
                                 (let* ((_%body343790%_
                                         (let ((__tmp346208
                                                (lambda (_%owner343769%_
                                                         _%next343770%_)
                                                  (cons '%#if
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'subclass? '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass343763%_ '()))
                                        (cons (cons '%#ref
                                                    (cons _%owner343769%_ '()))
                                              '()))))
                      (cons _%next343770%_
                            (cons (cons '%#ref (cons _%$%g340068340130%_ '()))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp346207
                                                (cons '%#let-values
                                                      (cons (append _%methods-bind343765%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%slots-bind343766%_)
                    (cons _%impl343767%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp346206
                                                (let ((_%h343778%_
                                                       _%required-classes340152%_))
                                                  (##fast-call
                                                   __hash-keys
                                                   _%h343778%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp346208
                                            __tmp346207
                                            __tmp346206)))
                                        (__tmp346209
                                         (cons '%#lambda
                                               (cons (cons _%$klass343763%_
                                                           (cons _%$method-table343764%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body343790%_
                                                           '())))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp346209
                                    _%stx340056%_))))
                              (_%no-specializer?340156%_
                               (lambda ()
                                 (if (##fxzero?
                                      (let ((_%h343734%_
                                             _%method-calls340150%_))
                                        (##fast-call
                                         __hash-length
                                         _%h343734%_)))
                                     (##fxzero?
                                      (let ((_%h343751%_ _%slot-refs340151%_))
                                        (##fast-call
                                         __hash-length
                                         _%h343751%_)))
                                     '#f))))
                       (if (let ()
                             (##fast-call
                              gxc#lambda-expr?
                              _%$%g340067340129%_))
                           (let* ((_%__stx344860344861%_ _%$%g340067340129%_)
                                  (_%$%g340540340558%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx344860344861%_)))))
                             (let ((_%__kont344862344863%_
                                    (lambda (_%$%g340542340594%_
                                             _%$%g340543340595%_
                                             _%$%g340544340596%_)
                                      (let ((_%receiver340616%_
                                             (let ((_%$e340613%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%g340542340594%_))))
                                               (if _%$e340613%_
                                                   _%$e340613%_
                                                   _%$%g340544340596%_))))
                                        (for-each
                                         (lambda (_%$%g340617340619%_)
                                           (let* ((_%stx340622%_
                                                   _%$%g340617340619%_)
                                                  (_%receiver340625%_
                                                   _%receiver340616%_)
                                                  (_%methods340628%_
                                                   _%method-calls340150%_)
                                                  (_%slots340631%_
                                                   _%slot-refs340151%_)
                                                  (_%methods340635%_
                                                   _%methods340628%_)
                                                  (_%slots340646%_
                                                   _%slots340631%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver340625%_
                                              _%methods340635%_
                                              _%slots340646%_
                                              _%stx340622%_)))
                                         _%$%g340542340594%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (_%no-specializer?340156%_))
                                            _%stx340056%_
                                            (let* ((_%specializer-id340656%_
                                                    (let* ((_%id340650%_
                                                            (let ((__tmp346210
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%g340068340130%_))))
                      (declare (not safe))
                      (make-symbol__1 __tmp346210 '"::specialize")))
                   (_%specializer-id340653%_
                    (let ((__tmp346211
                           (let () (##fast-call gx#stx-source _%stx340056%_))))
                      (##fast-call
                       gx#core-quote-syntax__1
                       _%id340650%_
                       __tmp346211))))
              (let ()
                (##fast-call
                 gxc#compile-bind-runtime!
                 _%specializer-id340653%_))
              _%specializer-id340653%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$klass340658%_
                                                    (let ((__tmp346212
                                                           (##gensym
                                                            '__klass)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp346212)))
                                                   (_%$method-table340660%_
                                                    (let ((__tmp346213
                                                           (##gensym
                                                            '__method-table)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp346213)))
                                                   (_%methods340682%_
                                                    (let ((_%h340670%_
                                                           _%method-calls340150%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h340670%_)))
                                                   (_%$methods340686%_
                                                    (map (lambda (_%id340684%_)
                                                           (let ((__tmp346214
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id340684%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp346214)))
                 _%methods340682%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_340743%_
                                                    (for-each
                                                     (lambda (_%$%g340687340690%_
                                                              _%$%g340688340692%_)
                                                       (let* ((_%h340703%_
                                                               _%method-calls340150%_)
                                                              (_%key340706%_
                                                               _%$%g340687340690%_)
                                                              (_%value340709%_
                                                               _%$%g340688340692%_)
                                                              (_%key340731%_
                                                               (let ((_%owner340723%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h340703%_)
                             (_%candidate340725%_ _%key340706%_))
                         _%candidate340725%_))
                      (_%value340741%_
                       (let ((_%owner340733%_ _%h340703%_)
                             (_%candidate340735%_ _%value340709%_))
                         _%candidate340735%_)))
                 (##fast-call
                  __hash-put!
                  _%h340703%_
                  _%key340731%_
                  _%value340741%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%methods340682%_
                                                     _%$methods340686%_))
                                                   (_%methods-bind340754%_
                                                    (map (lambda (_%$%g340746340749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g340747340751%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-method-bind340060%_
                      _%$klass340658%_
                      _%$method-table340660%_
                      _%$%g340746340749%_
                      _%$%g340747340751%_)))
                 _%methods340682%_
                 _%$methods340686%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%slots340774%_
                                                    (let ((_%h340762%_
                                                           _%slot-refs340151%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h340762%_)))
                                                   (_%$slots340778%_
                                                    (map (lambda (_%id340776%_)
                                                           (let ((__tmp346215
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id340776%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp346215)))
                 _%slots340774%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_340835%_
                                                    (for-each
                                                     (lambda (_%$%g340779340782%_
                                                              _%$%g340780340784%_)
                                                       (let* ((_%h340795%_
                                                               _%slot-refs340151%_)
                                                              (_%key340798%_
                                                               _%$%g340779340782%_)
                                                              (_%value340801%_
                                                               _%$%g340780340784%_)
                                                              (_%key340823%_
                                                               (let ((_%owner340815%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h340795%_)
                             (_%candidate340817%_ _%key340798%_))
                         _%candidate340817%_))
                      (_%value340833%_
                       (let ((_%owner340825%_ _%h340795%_)
                             (_%candidate340827%_ _%value340801%_))
                         _%candidate340827%_)))
                 (##fast-call
                  __hash-put!
                  _%h340795%_
                  _%key340823%_
                  _%value340833%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%slots340774%_
                                                     _%$slots340778%_))
                                                   (_%slots-bind340845%_
                                                    (map (lambda (_%$%g340837340840%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g340838340842%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-slot-bind340061%_
                      _%$klass340658%_
                      _%$%g340837340840%_
                      _%$%g340838340842%_)))
                 _%slots340774%_
                 _%$slots340778%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-body340847%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%specialize-body340154%_
                                                       _%$%g340542340594%_
                                                       _%receiver340616%_
                                                       _%$klass340658%_)))
                                                   (_%specializer-impl340849%_
                                                    (let ((__tmp346216
                                                           (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons _%$%g340544340596%_ _%$%g340543340595%_)
                               _%specializer-body340847%_))))
              (##fast-call gxc#xform-wrap-source __tmp346216 _%stx340056%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-impl340851%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%generate-specializer-impl340155%_
                                                       _%$klass340658%_
                                                       _%$method-table340660%_
                                                       _%methods-bind340754%_
                                                       _%slots-bind340845%_
                                                       _%specializer-impl340849%_))))
                                              (let ((__tmp346218
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g340068340130%_)))
                                                    (__tmp346217
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%specializer-id340656%_))))
                                                (declare (not safe))
                                                (gxc#verbose
                                                 '"generate method specializer "
                                                 __tmp346218
                                                 '" => "
                                                 __tmp346217))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-specializer-def340062%_
                                                 _%$%g340068340130%_
                                                 _%specializer-id340656%_
                                                 _%specializer-impl340851%_)))))))
                                   (_%__kont344864344865%_
                                    (lambda () _%stx340056%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%__stx344860344861%_))
                                   (let ((_%$%e340545340570%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%__stx344860344861%_))))
                                     (let ((_%$%tl340547340575%_
                                            (##cdr _%$%e340545340570%_))
                                           (_%$%hd340546340573%_
                                            (##car _%$%e340545340570%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl340547340575%_))
                                           (let ((_%$%e340548340578%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl340547340575%_))))
                                             (let ((_%$%tl340550340583%_
                                                    (##cdr _%$%e340548340578%_))
                                                   (_%$%hd340549340581%_
                                                    (##car _%$%e340548340578%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd340549340581%_))
                                                   (let ((_%$%e340551340586%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd340549340581%_))))
                                                     (let ((_%$%tl340553340591%_
                                                            (##cdr _%$%e340551340586%_))
                                                           (_%$%hd340552340589%_
                                                            (##car _%$%e340551340586%_)))
                                                       (_%__kont344862344863%_
                                                        _%$%tl340550340583%_
                                                        _%$%tl340553340591%_
                                                        _%$%hd340552340589%_)))
                                                   (_%__kont344864344865%_))))
                                           (_%__kont344864344865%_))))
                                   (_%__kont344864344865%_))))
                           (if (let ()
                                 (##fast-call
                                  gxc#case-lambda-expr?
                                  _%$%g340067340129%_))
                               (let* ((_%$%g340858340877%_
                                       (lambda (_%$%g340859340874%_)
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g340859340874%_))))
                                      (_%$%g340857341323%_
                                       (lambda (_%$%g340859340880%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%g340859340880%_))
                                             (let ((_%$%e340861340882%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g340859340880%_))))
                                               (let ((_%$%hd340862340885%_
                                                      (##car _%$%e340861340882%_))
                                                     (_%$%tl340863340887%_
                                                      (##cdr _%$%e340861340882%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl340863340887%_))
                                                     (let ((_g346219_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice
                                                               _%$%tl340863340887%_
                                                               '0))))
                                                       (begin
                                                         #!void
                                                         (let ((_%$%target340864340890%_
                                                                (##values-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _g346219_
                         0))
                       (_%$%tl340866340892%_ (##values-ref _g346219_ 1)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl340866340892%_))
                       (letrec ((_%$%loop340867340895%_
                                 (lambda (_%$%hd340865340898%_
                                          _%$%clause340871340900%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd340865340898%_))
                                       (let ((_%$%e340868340902%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd340865340898%_))))
                                         (let ((_%$%lp-hd340869340905%_
                                                (##car _%$%e340868340902%_))
                                               (_%$%lp-tl340870340907%_
                                                (##cdr _%$%e340868340902%_)))
                                           (let ((__tmp346220
                                                  (cons _%$%lp-hd340869340905%_
                                                        _%$%clause340871340900%_)))
                                             (declare (not safe))
                                             (_%$%loop340867340895%_
                                              _%$%lp-tl340870340907%_
                                              __tmp346220))))
                                       (let ((_%$%clause340872340910%_
                                              (reverse _%$%clause340871340900%_)))
                                         (for-each
                                          (lambda (_%clause340926%_)
                                            (let* ((_%__stx344886344887%_
                                                    _%clause340926%_)
                                                   (_%$%g340929340944%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx344886344887%_)))))
                                              (let ((_%__kont344888344889%_
                                                     (lambda (_%$%g340931340972%_
                                                              _%$%g340932340973%_
                                                              _%$%g340933340974%_)
                                                       (let ((_%receiver340993%_
                                                              (let ((_%$e340990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gxc#apply-extract-receiver
                              (cons (let ()
                                      (##fast-call
                                       gx#datum->syntax__0
                                       '#f
                                       '%#begin))
                                    _%$%g340931340972%_))))
                        (if _%$e340990%_ _%$e340990%_ _%$%g340933340974%_))))
                 (for-each
                  (lambda (_%$%g340994340996%_)
                    (let* ((_%stx340999%_ _%$%g340994340996%_)
                           (_%receiver341002%_ _%receiver340993%_)
                           (_%methods341005%_ _%method-calls340150%_)
                           (_%slots341008%_ _%slot-refs340151%_)
                           (_%methods341012%_ _%methods341005%_)
                           (_%slots341023%_ _%slots341008%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver341002%_
                       _%methods341012%_
                       _%slots341023%_
                       _%stx340999%_)))
                  _%$%g340931340972%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont344890344891%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx344886344887%_))
                                                    (let ((_%$%e340934340956%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx344886344887%_))))
                                                      (let ((_%$%tl340936340961%_
                                                             (##cdr _%$%e340934340956%_))
                                                            (_%$%hd340935340959%_
                                                             (##car _%$%e340934340956%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd340935340959%_))
                                                            (let ((_%$%e340937340964%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd340935340959%_))))
                      (let ((_%$%tl340939340969%_ (##cdr _%$%e340937340964%_))
                            (_%$%hd340938340967%_ (##car _%$%e340937340964%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont344888344889%_
                           _%$%tl340936340961%_
                           _%$%tl340939340969%_
                           _%$%hd340938340967%_))))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))))
                                          (let ((__tmp346221
                                                 (lambda (_%$%g341029341032%_
                                                          _%$%g341030341034%_)
                                                   (cons _%$%g341029341032%_
                                                         _%$%g341030341034%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp346221
                                             '()
                                             _%$%clause340872340910%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%no-specializer?340156%_))
                                             _%stx340056%_
                                             (let* ((_%specializer-id341043%_
                                                     (let* ((_%id341037%_
                                                             (let ((__tmp346222
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%g340068340130%_))))
                       (declare (not safe))
                       (make-symbol__1 __tmp346222 '"::specialize")))
                    (_%specializer-id341040%_
                     (let ((__tmp346223
                            (let ()
                              (##fast-call gx#stx-source _%stx340056%_))))
                       (##fast-call
                        gx#core-quote-syntax__1
                        _%id341037%_
                        __tmp346223))))
               (let ()
                 (##fast-call
                  gxc#compile-bind-runtime!
                  _%specializer-id341040%_))
               _%specializer-id341040%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$klass341045%_
                                                     (let ((__tmp346224
                                                            (##gensym
                                                             '__klass)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp346224)))
                                                    (_%$method-table341047%_
                                                     (let ((__tmp346225
                                                            (##gensym
                                                             '__method-table)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp346225)))
                                                    (_%methods341069%_
                                                     (let ((_%h341057%_
                                                            _%method-calls340150%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h341057%_)))
                                                    (_%$methods341073%_
                                                     (map (lambda (_%id341071%_)
                                                            (let ((__tmp346226
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id341071%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp346226)))
                  _%methods341069%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_341130%_
                                                     (for-each
                                                      (lambda (_%$%g341074341077%_
                                                               _%$%g341075341079%_)
                                                        (let* ((_%h341090%_
                                                                _%method-calls340150%_)
                                                               (_%key341093%_
                                                                _%$%g341074341077%_)
                                                               (_%value341096%_
                                                                _%$%g341075341079%_)
                                                               (_%key341118%_
                                                                (let ((_%owner341110%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h341090%_)
                              (_%candidate341112%_ _%key341093%_))
                          _%candidate341112%_))
                       (_%value341128%_
                        (let ((_%owner341120%_ _%h341090%_)
                              (_%candidate341122%_ _%value341096%_))
                          _%candidate341122%_)))
                  (##fast-call
                   __hash-put!
                   _%h341090%_
                   _%key341118%_
                   _%value341128%_)))
              _%methods341069%_
              _%$methods341073%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%methods-bind341141%_
                                                     (map (lambda (_%$%g341133341136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g341134341138%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-method-bind340060%_
                       _%$klass341045%_
                       _%$method-table341047%_
                       _%$%g341133341136%_
                       _%$%g341134341138%_)))
                  _%methods341069%_
                  _%$methods341073%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots341161%_
                                                     (let ((_%h341149%_
                                                            _%slot-refs340151%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h341149%_)))
                                                    (_%$slots341165%_
                                                     (map (lambda (_%id341163%_)
                                                            (let ((__tmp346227
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id341163%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp346227)))
                  _%slots341161%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_341222%_
                                                     (for-each
                                                      (lambda (_%$%g341166341169%_
                                                               _%$%g341167341171%_)
                                                        (let* ((_%h341182%_
                                                                _%slot-refs340151%_)
                                                               (_%key341185%_
                                                                _%$%g341166341169%_)
                                                               (_%value341188%_
                                                                _%$%g341167341171%_)
                                                               (_%key341210%_
                                                                (let ((_%owner341202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h341182%_)
                              (_%candidate341204%_ _%key341185%_))
                          _%candidate341204%_))
                       (_%value341220%_
                        (let ((_%owner341212%_ _%h341182%_)
                              (_%candidate341214%_ _%value341188%_))
                          _%candidate341214%_)))
                  (##fast-call
                   __hash-put!
                   _%h341182%_
                   _%key341210%_
                   _%value341220%_)))
              _%slots341161%_
              _%$slots341165%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots-bind341232%_
                                                     (map (lambda (_%$%g341224341227%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g341225341229%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-slot-bind340061%_
                       _%$klass341045%_
                       _%$%g341224341227%_
                       _%$%g341225341229%_)))
                  _%slots341161%_
                  _%$slots341165%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-clauses341316%_
                                                     (map (lambda (_%clause341234%_)
                                                            (let* ((_%__stx344906344907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%clause341234%_)
                           (_%$%g341237341252%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx344906344907%_)))))
                      (let ((_%__kont344908344909%_
                             (lambda (_%$%g341239341280%_
                                      _%$%g341240341281%_
                                      _%$%g341241341282%_)
                               (let* ((_%receiver341301%_
                                       (let ((_%$e341298%_
                                              (gxc#apply-extract-receiver
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#begin))
                                                     _%$%g341239341280%_))))
                                         (if _%$e341298%_
                                             _%$e341298%_
                                             _%$%g341241341282%_)))
                                      (_%body341303%_
                                       (let ()
                                         (declare (not safe))
                                         (_%specialize-body340154%_
                                          _%$%g341239341280%_
                                          _%receiver341301%_
                                          _%$klass341045%_))))
                                 (cons (cons _%$%g341241341282%_
                                             _%$%g341240341281%_)
                                       _%body341303%_))))
                            (_%__kont344910344911%_
                             (lambda () _%clause341234%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx344906344907%_))
                            (let ((_%$%e341242341264%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx344906344907%_))))
                              (let ((_%$%tl341244341269%_
                                     (##cdr _%$%e341242341264%_))
                                    (_%$%hd341243341267%_
                                     (##car _%$%e341242341264%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd341243341267%_))
                                    (let ((_%$%e341245341272%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd341243341267%_))))
                                      (let ((_%$%tl341247341277%_
                                             (##cdr _%$%e341245341272%_))
                                            (_%$%hd341246341275%_
                                             (##car _%$%e341245341272%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont344908344909%_
                                           _%$%tl341244341269%_
                                           _%$%tl341247341277%_
                                           _%$%hd341246341275%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont344910344911%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont344910344911%_))))))
                  (let ((__tmp346228
                         (lambda (_%$%g341308341311%_ _%$%g341309341313%_)
                           (cons _%$%g341308341311%_ _%$%g341309341313%_))))
                    (##fast-call
                     foldr__0
                     __tmp346228
                     '()
                     _%$%clause340872340910%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl341318%_
                                                     (let ((__tmp346229
                                                            (cons '%#case-lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%specializer-clauses341316%_)))
               (##fast-call gxc#xform-wrap-source __tmp346229 _%stx340056%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl341320%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%generate-specializer-impl340155%_
                                                        _%$klass341045%_
                                                        _%$method-table341047%_
                                                        _%methods-bind341141%_
                                                        _%slots-bind341232%_
                                                        _%specializer-impl341318%_))))
                                               (let ((__tmp346231
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g340068340130%_)))
                                                     (__tmp346230
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%specializer-id341043%_))))
                                                 (declare (not safe))
                                                 (gxc#verbose
                                                  '"generate method specializer "
                                                  __tmp346231
                                                  '" => "
                                                  __tmp346230))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%generate-specializer-def340062%_
                                                  _%$%g340068340130%_
                                                  _%specializer-id341043%_
                                                  _%specializer-impl341320%_)))))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop340867340895%_
                            _%$%target340864340890%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g340858340877%_ _%$%g340859340880%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g340858340877%_
                                                        _%$%g340859340880%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g340858340877%_
                                                _%$%g340859340880%_))))))
                                 (declare (not safe))
                                 (_%$%g340857341323%_ _%$%g340067340129%_))
                               (if (and _%rich-body340149%_
                                        (let ()
                                          (##fast-call
                                           gxc#opt-lambda-expr?
                                           _%rich-body340149%_)))
                                   (let* ((_%$%g341327341357%_
                                           (lambda (_%$%g341328341354%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g341328341354%_))))
                                          (_%$%g341326342158%_
                                           (lambda (_%$%g341328341360%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g341328341360%_))
                                                 (let ((_%$%e341332341362%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g341328341360%_))))
                                                   (let ((_%$%hd341333341365%_
                                                          (##car _%$%e341332341362%_))
                                                         (_%$%tl341334341367%_
                                                          (##cdr _%$%e341332341362%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl341334341367%_))
                                                         (let ((_%$%e341335341370%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl341334341367%_))))
                   (let ((_%$%hd341336341373%_ (##car _%$%e341335341370%_))
                         (_%$%tl341337341375%_ (##cdr _%$%e341335341370%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd341336341373%_))
                         (let ((_%$%e341338341378%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd341336341373%_))))
                           (let ((_%$%hd341339341381%_
                                  (##car _%$%e341338341378%_))
                                 (_%$%tl341340341383%_
                                  (##cdr _%$%e341338341378%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd341339341381%_))
                                 (let ((_%$%e341341341386%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd341339341381%_))))
                                   (let ((_%$%hd341342341389%_
                                          (##car _%$%e341341341386%_))
                                         (_%$%tl341343341391%_
                                          (##cdr _%$%e341341341386%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd341342341389%_))
                                         (let ((_%$%e341344341394%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd341342341389%_))))
                                           (let ((_%$%hd341345341397%_
                                                  (##car _%$%e341344341394%_))
                                                 (_%$%tl341346341399%_
                                                  (##cdr _%$%e341344341394%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl341346341399%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl341343341391%_))
                                                     (let ((_%$%e341347341402%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl341343341391%_))))
                                                       (let ((_%$%hd341348341405%_
                                                              (##car _%$%e341347341402%_))
                                                             (_%$%tl341349341407%_
                                                              (##cdr _%$%e341347341402%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl341349341407%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl341340341383%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl341337341375%_))
                             (let ((_%$%e341350341410%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl341337341375%_))))
                               (let ((_%$%hd341351341413%_
                                      (##car _%$%e341350341410%_))
                                     (_%$%tl341352341415%_
                                      (##cdr _%$%e341350341410%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl341352341415%_))
                                     (let ()
                                       (let* ((_%$%g341444341462%_
                                               (lambda (_%$%g341445341459%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g341445341459%_))))
                                              (_%$%g341443341546%_
                                               (lambda (_%$%g341445341465%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g341445341465%_))
                                                     (let ((_%$%e341449341467%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g341445341465%_))))
                                                       (let ((_%$%hd341450341470%_
                                                              (##car _%$%e341449341467%_))
                                                             (_%$%tl341451341472%_
                                                              (##cdr _%$%e341449341467%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl341451341472%_))
                                                             (let ((_%$%e341452341475%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl341451341472%_))))
                       (let ((_%$%hd341453341478%_ (##car _%$%e341452341475%_))
                             (_%$%tl341454341480%_
                              (##cdr _%$%e341452341475%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd341453341478%_))
                             (let ((_%$%e341455341483%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd341453341478%_))))
                               (let ((_%$%hd341456341486%_
                                      (##car _%$%e341455341483%_))
                                     (_%$%tl341457341488%_
                                      (##cdr _%$%e341455341483%_)))
                                 (let ((_%receiver341512%_
                                        (let ((_%$e341509%_
                                               (gxc#apply-extract-receiver
                                                (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#begin))
                                                      _%$%tl341454341480%_))))
                                          (if _%$e341509%_
                                              _%$e341509%_
                                              _%$%hd341456341486%_))))
                                   (for-each
                                    (lambda (_%$%g341513341515%_)
                                      (let* ((_%stx341518%_
                                              _%$%g341513341515%_)
                                             (_%receiver341521%_
                                              _%receiver341512%_)
                                             (_%methods341524%_
                                              _%method-calls340150%_)
                                             (_%slots341527%_
                                              _%slot-refs340151%_)
                                             (_%methods341531%_
                                              _%methods341524%_)
                                             (_%slots341542%_ _%slots341527%_))
                                        (gxc#__apply-collect-object-refs__%
                                         '#f
                                         _%receiver341521%_
                                         _%methods341531%_
                                         _%slots341542%_
                                         _%stx341518%_)))
                                    _%$%tl341454341480%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g341444341462%_ _%$%g341445341465%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g341444341462%_ _%$%g341445341465%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341444341462%_
                                                        _%$%g341445341465%_))))))
                                         (declare (not safe))
                                         (_%$%g341443341546%_
                                          _%$%hd341348341405%_))
                                       (let* ((_%$%g341549341568%_
                                               (lambda (_%$%g341550341565%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g341550341565%_))))
                                              (_%$%g341548341718%_
                                               (lambda (_%$%g341550341571%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g341550341571%_))
                                                     (let ((_%$%e341552341573%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g341550341571%_))))
                                                       (let ((_%$%hd341553341576%_
                                                              (##car _%$%e341552341573%_))
                                                             (_%$%tl341554341578%_
                                                              (##cdr _%$%e341552341573%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl341554341578%_))
                                                             (let ((_g346232_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice
                               _%$%tl341554341578%_
                               '0))))
                       (begin
                         #!void
                         (let ((_%$%target341555341581%_
                                (##values-ref _g346232_ 0))
                               (_%$%tl341557341583%_
                                (##values-ref _g346232_ 1)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl341557341583%_))
                               (letrec ((_%$%loop341558341586%_
                                         (lambda (_%$%hd341556341589%_
                                                  _%$%clause341562341591%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd341556341589%_))
                                               (let ((_%$%e341559341593%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd341556341589%_))))
                                                 (let ((_%$%lp-hd341560341596%_
                                                        (##car _%$%e341559341593%_))
                                                       (_%$%lp-tl341561341598%_
                                                        (##cdr _%$%e341559341593%_)))
                                                   (let ((__tmp346233
                                                          (cons _%$%lp-hd341560341596%_
                                                                _%$%clause341562341591%_)))
                                                     (declare (not safe))
                                                     (_%$%loop341558341586%_
                                                      _%$%lp-tl341561341598%_
                                                      __tmp346233))))
                                               (let ((_%$%clause341563341601%_
                                                      (reverse _%$%clause341562341591%_)))
                                                 (for-each
                                                  (lambda (_%clause341616%_)
                                                    (let* ((_%$%g341618341633%_
                                                            (lambda (_%$%g341619341630%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g341619341630%_))))
                   (_%$%g341617341708%_
                    (lambda (_%$%g341619341636%_)
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%g341619341636%_))
                          (let ((_%$%e341623341638%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%g341619341636%_))))
                            (let ((_%$%hd341624341641%_
                                   (##car _%$%e341623341638%_))
                                  (_%$%tl341625341643%_
                                   (##cdr _%$%e341623341638%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd341624341641%_))
                                  (let ((_%$%e341626341646%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd341624341641%_))))
                                    (let ((_%$%hd341627341649%_
                                           (##car _%$%e341626341646%_))
                                          (_%$%tl341628341651%_
                                           (##cdr _%$%e341626341646%_)))
                                      (let ((_%receiver341674%_
                                             (let ((_%$e341671%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%tl341625341643%_))))
                                               (if _%$e341671%_
                                                   _%$e341671%_
                                                   _%$%hd341627341649%_))))
                                        (for-each
                                         (lambda (_%$%g341675341677%_)
                                           (let* ((_%stx341680%_
                                                   _%$%g341675341677%_)
                                                  (_%receiver341683%_
                                                   _%receiver341674%_)
                                                  (_%methods341686%_
                                                   _%method-calls340150%_)
                                                  (_%slots341689%_
                                                   _%slot-refs340151%_)
                                                  (_%methods341693%_
                                                   _%methods341686%_)
                                                  (_%slots341704%_
                                                   _%slots341689%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver341683%_
                                              _%methods341693%_
                                              _%slots341704%_
                                              _%stx341680%_)))
                                         _%$%tl341625341643%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g341618341633%_
                                     _%$%g341619341636%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g341618341633%_ _%$%g341619341636%_))))))
              (declare (not safe))
              (_%$%g341617341708%_ _%clause341616%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp346234
                                                         (lambda (_%$%g341710341713%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g341711341715%_)
                   (cons _%$%g341710341713%_ _%$%g341711341715%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp346234
                                                     '()
                                                     _%$%clause341563341601%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop341558341586%_
                                    _%$%target341555341581%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g341549341568%_ _%$%g341550341571%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g341549341568%_ _%$%g341550341571%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341549341568%_
                                                        _%$%g341550341571%_))))))
                                         (declare (not safe))
                                         (_%$%g341548341718%_
                                          _%$%hd341351341413%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (_%no-specializer?340156%_))
                                           _%stx340056%_
                                           (let* ((_%specializer-id341727%_
                                                   (let* ((_%id341721%_
                                                           (let ((__tmp346235
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let () (##fast-call gx#stx-e _%$%g340068340130%_))))
                     (declare (not safe))
                     (make-symbol__1 __tmp346235 '"::specialize")))
                  (_%specializer-id341724%_
                   (let ((__tmp346236
                          (let () (##fast-call gx#stx-source _%stx340056%_))))
                     (##fast-call
                      gx#core-quote-syntax__1
                      _%id341721%_
                      __tmp346236))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-bind-runtime!
                                                        _%specializer-id341724%_))
                                                     _%specializer-id341724%_))
                                                  (_%$klass341729%_
                                                   (let ((__tmp346237
                                                          (##gensym '__klass)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp346237)))
                                                  (_%$method-table341731%_
                                                   (let ((__tmp346238
                                                          (##gensym
                                                           '__method-table)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp346238)))
                                                  (_%methods341753%_
                                                   (let ((_%h341741%_
                                                          _%method-calls340150%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h341741%_)))
                                                  (_%$methods341757%_
                                                   (map (lambda (_%id341755%_)
                                                          (let ((__tmp346239
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id341755%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp346239)))
                _%methods341753%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_341814%_
                                                   (for-each
                                                    (lambda (_%$%g341758341761%_
                                                             _%$%g341759341763%_)
                                                      (let* ((_%h341774%_
                                                              _%method-calls340150%_)
                                                             (_%key341777%_
                                                              _%$%g341758341761%_)
                                                             (_%value341780%_
                                                              _%$%g341759341763%_)
                                                             (_%key341802%_
                                                              (let ((_%owner341794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h341774%_)
                            (_%candidate341796%_ _%key341777%_))
                        _%candidate341796%_))
                     (_%value341812%_
                      (let ((_%owner341804%_ _%h341774%_)
                            (_%candidate341806%_ _%value341780%_))
                        _%candidate341806%_)))
                (##fast-call
                 __hash-put!
                 _%h341774%_
                 _%key341802%_
                 _%value341812%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%methods341753%_
                                                    _%$methods341757%_))
                                                  (_%methods-bind341825%_
                                                   (map (lambda (_%$%g341817341820%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g341818341822%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-method-bind340060%_
                     _%$klass341729%_
                     _%$method-table341731%_
                     _%$%g341817341820%_
                     _%$%g341818341822%_)))
                _%methods341753%_
                _%$methods341757%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%slots341845%_
                                                   (let ((_%h341833%_
                                                          _%slot-refs340151%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h341833%_)))
                                                  (_%$slots341849%_
                                                   (map (lambda (_%id341847%_)
                                                          (let ((__tmp346240
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id341847%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp346240)))
                _%slots341845%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_341906%_
                                                   (for-each
                                                    (lambda (_%$%g341850341853%_
                                                             _%$%g341851341855%_)
                                                      (let* ((_%h341866%_
                                                              _%slot-refs340151%_)
                                                             (_%key341869%_
                                                              _%$%g341850341853%_)
                                                             (_%value341872%_
                                                              _%$%g341851341855%_)
                                                             (_%key341894%_
                                                              (let ((_%owner341886%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h341866%_)
                            (_%candidate341888%_ _%key341869%_))
                        _%candidate341888%_))
                     (_%value341904%_
                      (let ((_%owner341896%_ _%h341866%_)
                            (_%candidate341898%_ _%value341872%_))
                        _%candidate341898%_)))
                (##fast-call
                 __hash-put!
                 _%h341866%_
                 _%key341894%_
                 _%value341904%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%slots341845%_
                                                    _%$slots341849%_))
                                                  (_%slots-bind341916%_
                                                   (map (lambda (_%$%g341908341911%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g341909341913%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-slot-bind340061%_
                     _%$klass341729%_
                     _%$%g341908341911%_
                     _%$%g341909341913%_)))
                _%slots341845%_
                _%$slots341849%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%specializer-lambda-expr341994%_
                                                   (let* ((_%$%g341918341936%_
                                                           (lambda (_%$%g341919341933%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g341919341933%_))))
                  (_%$%g341917341991%_
                   (lambda (_%$%g341919341939%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g341919341939%_))
                         (let ((_%$%e341923341941%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g341919341939%_))))
                           (let ((_%$%hd341924341944%_
                                  (##car _%$%e341923341941%_))
                                 (_%$%tl341925341946%_
                                  (##cdr _%$%e341923341941%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl341925341946%_))
                                 (let ((_%$%e341926341949%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl341925341946%_))))
                                   (let ((_%$%hd341927341952%_
                                          (##car _%$%e341926341949%_))
                                         (_%$%tl341928341954%_
                                          (##cdr _%$%e341926341949%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd341927341952%_))
                                         (let ((_%$%e341929341957%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd341927341952%_))))
                                           (let ((_%$%hd341930341960%_
                                                  (##car _%$%e341929341957%_))
                                                 (_%$%tl341931341962%_
                                                  (##cdr _%$%e341929341957%_)))
                                             (let* ((_%receiver341986%_
                                                     (let ((_%$e341983%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%tl341928341954%_))))
               (if _%$e341983%_ _%$e341983%_ _%$%hd341930341960%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body341988%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body340154%_
                                                        _%$%tl341928341954%_
                                                        _%receiver341986%_
                                                        _%$klass341729%_)))
                                                    (__tmp346241
                                                     (cons '%#lambda
                                                           (cons (cons _%$%hd341930341960%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tl341931341962%_)
                         _%body341988%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#xform-wrap-source
                                                __tmp346241
                                                _%$%hd341348341405%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g341918341936%_
                                            _%$%g341919341939%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g341918341936%_
                                    _%$%g341919341939%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g341918341936%_ _%$%g341919341939%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g341917341991%_
                                                      _%$%hd341348341405%_)))
                                                  (_%specializer-case-lambda-expr342151%_
                                                   (let* ((_%$%g341996342015%_
                                                           (lambda (_%$%g341997342012%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g341997342012%_))))
                  (_%$%g341995342148%_
                   (lambda (_%$%g341997342018%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g341997342018%_))
                         (let ((_%$%e341999342020%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g341997342018%_))))
                           (let ((_%$%hd342000342023%_
                                  (##car _%$%e341999342020%_))
                                 (_%$%tl342001342025%_
                                  (##cdr _%$%e341999342020%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair/null?
                                    _%$%tl342001342025%_))
                                 (let ((_g346242_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-split-splice
                                           _%$%tl342001342025%_
                                           '0))))
                                   (begin
                                     #!void
                                     (let ((_%$%target342002342028%_
                                            (##values-ref _g346242_ 0))
                                           (_%$%tl342004342030%_
                                            (##values-ref _g346242_ 1)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl342004342030%_))
                                           (letrec ((_%$%loop342005342033%_
                                                     (lambda (_%$%hd342003342036%_
                                                              _%$%clause342009342038%_)
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd342003342036%_))
                                                           (let ((_%$%e342006342040%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd342003342036%_))))
                     (let ((_%$%lp-hd342007342043%_
                            (##car _%$%e342006342040%_))
                           (_%$%lp-tl342008342045%_
                            (##cdr _%$%e342006342040%_)))
                       (let ((__tmp346243
                              (cons _%$%lp-hd342007342043%_
                                    _%$%clause342009342038%_)))
                         (declare (not safe))
                         (_%$%loop342005342033%_
                          _%$%lp-tl342008342045%_
                          __tmp346243))))
                   (let* ((_%$%clause342010342048%_
                           (reverse _%$%clause342009342038%_))
                          (_%clauses342146%_
                           (map (lambda (_%clause342064%_)
                                  (let* ((_%__stx344926344927%_
                                          _%clause342064%_)
                                         (_%$%g342067342082%_
                                          (lambda ()
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx344926344927%_)))))
                                    (let ((_%__kont344928344929%_
                                           (lambda (_%$%g342069342110%_
                                                    _%$%g342070342111%_
                                                    _%$%g342071342112%_)
                                             (let* ((_%receiver342131%_
                                                     (let ((_%$e342128%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%g342069342110%_))))
               (if _%$e342128%_ _%$e342128%_ _%$%g342071342112%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body342133%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body340154%_
                                                        _%$%g342069342110%_
                                                        _%receiver342131%_
                                                        _%$klass341729%_))))
                                               (cons (cons _%$%g342071342112%_
                                                           _%$%g342070342111%_)
                                                     _%body342133%_))))
                                          (_%__kont344930344931%_
                                           (lambda () _%clause342064%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%__stx344926344927%_))
                                          (let ((_%$%e342072342094%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%__stx344926344927%_))))
                                            (let ((_%$%tl342074342099%_
                                                   (##cdr _%$%e342072342094%_))
                                                  (_%$%hd342073342097%_
                                                   (##car _%$%e342072342094%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd342073342097%_))
                                                  (let ((_%$%e342075342102%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd342073342097%_))))
                                                    (let ((_%$%tl342077342107%_
                                                           (##cdr _%$%e342075342102%_))
                                                          (_%$%hd342076342105%_
                                                           (##car _%$%e342075342102%_)))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont344928344929%_
                                                         _%$%tl342074342099%_
                                                         _%$%tl342077342107%_
                                                         _%$%hd342076342105%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont344930344931%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont344930344931%_))))))
                                (let ((__tmp346244
                                       (lambda (_%$%g342138342141%_
                                                _%$%g342139342143%_)
                                         (cons _%$%g342138342141%_
                                               _%$%g342139342143%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp346244
                                   '()
                                   _%$%clause342010342048%_))))
                          (__tmp346245
                           (cons '%#case-lambda _%clauses342146%_)))
                     (##fast-call
                      gxc#xform-wrap-source
                      __tmp346245
                      _%$%hd341351341413%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop342005342033%_
                                                _%$%target342002342028%_
                                                '())))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g341996342015%_
                                              _%$%g341997342018%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g341996342015%_
                                    _%$%g341997342018%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g341996342015%_ _%$%g341997342018%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g341995342148%_
                                                      _%$%hd341351341413%_)))
                                                  (_%specializer-impl342153%_
                                                   (let ((__tmp346246
                                                          (cons '%#let-values
                                                                (cons (cons (cons (cons _%$%hd341345341397%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                '())
                                          (cons _%specializer-lambda-expr341994%_
                                                '()))
                                    '())
                              (cons _%specializer-case-lambda-expr342151%_
                                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      gxc#xform-wrap-source
                                                      __tmp346246
                                                      _%stx340056%_)))
                                                  (_%specializer-impl342155%_
                                                   (let ((__tmp346247
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%wrap-rich-lambda340059%_
                                                             _%specializer-impl342153%_))))
                                                     (declare (not safe))
                                                     (_%generate-specializer-impl340155%_
                                                      _%$klass341729%_
                                                      _%$method-table341731%_
                                                      _%methods-bind341825%_
                                                      _%slots-bind341916%_
                                                      __tmp346247))))
                                             (let ((__tmp346249
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g340068340130%_)))
                                                   (__tmp346248
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%specializer-id341727%_))))
                                               (declare (not safe))
                                               (gxc#verbose
                                                '"generate method specializer "
                                                __tmp346249
                                                '" => "
                                                __tmp346248))
                                             (let ()
                                               (declare (not safe))
                                               (_%generate-specializer-def340062%_
                                                _%$%g340068340130%_
                                                _%specializer-id341727%_
                                                _%specializer-impl342155%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g341327341357%_
                                        _%$%g341328341360%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g341327341357%_ _%$%g341328341360%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g341327341357%_ _%$%g341328341360%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g341327341357%_ _%$%g341328341360%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341327341357%_
                                                        _%$%g341328341360%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g341327341357%_
                                                    _%$%g341328341360%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g341327341357%_
                                            _%$%g341328341360%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g341327341357%_
                                    _%$%g341328341360%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g341327341357%_ _%$%g341328341360%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g341327341357%_ _%$%g341328341360%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g341327341357%_
                                                    _%$%g341328341360%_))))))
                                     (declare (not safe))
                                     (_%$%g341326342158%_ _%rich-body340149%_))
                                   (if (and _%rich-body340149%_
                                            (let ()
                                              (##fast-call
                                               gxc#kw-lambda-expr?
                                               _%rich-body340149%_)))
                                       (let* ((_%$%g342162342215%_
                                               (lambda (_%$%g342163342212%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g342163342212%_))))
                                              (_%$%g342161343723%_
                                               (lambda (_%$%g342163342218%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g342163342218%_))
                                                     (let ((_%$%e342169342220%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g342163342218%_))))
                                                       (let ((_%$%hd342170342223%_
                                                              (##car _%$%e342169342220%_))
                                                             (_%$%tl342171342225%_
                                                              (##cdr _%$%e342169342220%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd342170342223%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#let-values
                            _%$%hd342170342223%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl342171342225%_))
                             (let ((_%$%e342172342228%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl342171342225%_))))
                               (let ((_%$%hd342173342231%_
                                      (##car _%$%e342172342228%_))
                                     (_%$%tl342174342233%_
                                      (##cdr _%$%e342172342228%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd342173342231%_))
                                     (let ((_%$%e342175342236%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd342173342231%_))))
                                       (let ((_%$%hd342176342239%_
                                              (##car _%$%e342175342236%_))
                                             (_%$%tl342177342241%_
                                              (##cdr _%$%e342175342236%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd342176342239%_))
                                             (let ((_%$%e342178342244%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd342176342239%_))))
                                               (let ((_%$%hd342179342247%_
                                                      (##car _%$%e342178342244%_))
                                                     (_%$%tl342180342249%_
                                                      (##cdr _%$%e342178342244%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd342179342247%_))
                                                     (let ((_%$%e342181342252%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd342179342247%_))))
                                                       (let ((_%$%hd342182342255%_
                                                              (##car _%$%e342181342252%_))
                                                             (_%$%tl342183342257%_
                                                              (##cdr _%$%e342181342252%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl342183342257%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl342180342249%_))
                         (let ((_%$%e342184342260%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl342180342249%_))))
                           (let ((_%$%hd342185342263%_
                                  (##car _%$%e342184342260%_))
                                 (_%$%tl342186342265%_
                                  (##cdr _%$%e342184342260%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd342185342263%_))
                                 (let ((_%$%e342187342268%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd342185342263%_))))
                                   (let ((_%$%hd342188342271%_
                                          (##car _%$%e342187342268%_))
                                         (_%$%tl342189342273%_
                                          (##cdr _%$%e342187342268%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd342188342271%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#let-values
                                                _%$%hd342188342271%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl342189342273%_))
                                                 (let ((_%$%e342190342276%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl342189342273%_))))
                                                   (let ((_%$%hd342191342279%_
                                                          (##car _%$%e342190342276%_))
                                                         (_%$%tl342192342281%_
                                                          (##cdr _%$%e342190342276%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd342191342279%_))
                                                         (let ((_%$%e342193342284%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd342191342279%_))))
                   (let ((_%$%hd342194342287%_ (##car _%$%e342193342284%_))
                         (_%$%tl342195342289%_ (##cdr _%$%e342193342284%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd342194342287%_))
                         (let ((_%$%e342196342292%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd342194342287%_))))
                           (let ((_%$%hd342197342295%_
                                  (##car _%$%e342196342292%_))
                                 (_%$%tl342198342297%_
                                  (##cdr _%$%e342196342292%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd342197342295%_))
                                 (let ((_%$%e342199342300%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd342197342295%_))))
                                   (let ((_%$%hd342200342303%_
                                          (##car _%$%e342199342300%_))
                                         (_%$%tl342201342305%_
                                          (##cdr _%$%e342199342300%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl342201342305%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl342198342297%_))
                                             (let ((_%$%e342202342308%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl342198342297%_))))
                                               (let ((_%$%hd342203342311%_
                                                      (##car _%$%e342202342308%_))
                                                     (_%$%tl342204342313%_
                                                      (##cdr _%$%e342202342308%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl342204342313%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl342195342289%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl342192342281%_))
                                                             (let ((_%$%e342205342316%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl342192342281%_))))
                       (let ((_%$%hd342206342319%_ (##car _%$%e342205342316%_))
                             (_%$%tl342207342321%_
                              (##cdr _%$%e342205342316%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl342207342321%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl342186342265%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl342177342241%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl342174342233%_))
                                         (let ((_%$%e342208342324%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl342174342233%_))))
                                           (let ((_%$%hd342209342327%_
                                                  (##car _%$%e342208342324%_))
                                                 (_%$%tl342210342329%_
                                                  (##cdr _%$%e342208342324%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl342210342329%_))
                                                 (let* ((_%$%g342376342438%_
                                                         (lambda (_%$%g342377342435%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g342377342435%_))))
                                                        (_%$%g342375343720%_
                                                         (lambda (_%$%g342377342441%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g342377342441%_))
                       (let ((_%$%e342383342443%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g342377342441%_))))
                         (let ((_%$%hd342384342446%_
                                (##car _%$%e342383342443%_))
                               (_%$%tl342385342448%_
                                (##cdr _%$%e342383342443%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd342384342446%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#lambda
                                      _%$%hd342384342446%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl342385342448%_))
                                       (let ((_%$%e342386342451%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl342385342448%_))))
                                         (let ((_%$%hd342387342454%_
                                                (##car _%$%e342386342451%_))
                                               (_%$%tl342388342456%_
                                                (##cdr _%$%e342386342451%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl342388342456%_))
                                               (let ((_%$%e342389342459%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl342388342456%_))))
                                                 (let ((_%$%hd342390342462%_
                                                        (##car _%$%e342389342459%_))
                                                       (_%$%tl342391342464%_
                                                        (##cdr _%$%e342389342459%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd342390342462%_))
                                                       (let ((_%$%e342392342467%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd342390342462%_))))
                 (let ((_%$%hd342393342470%_ (##car _%$%e342392342467%_))
                       (_%$%tl342394342472%_ (##cdr _%$%e342392342467%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd342393342470%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#call
                              _%$%hd342393342470%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl342394342472%_))
                               (let ((_%$%e342395342475%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl342394342472%_))))
                                 (let ((_%$%hd342396342478%_
                                        (##car _%$%e342395342475%_))
                                       (_%$%tl342397342480%_
                                        (##cdr _%$%e342395342475%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd342396342478%_))
                                       (let ((_%$%e342398342483%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd342396342478%_))))
                                         (let ((_%$%hd342399342486%_
                                                (##car _%$%e342398342483%_))
                                               (_%$%tl342400342488%_
                                                (##cdr _%$%e342398342483%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd342399342486%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#ref
                                                      _%$%hd342399342486%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl342400342488%_))
                                                       (let ((_%$%e342401342491%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl342400342488%_))))
                 (let ((_%$%hd342402342494%_ (##car _%$%e342401342491%_))
                       (_%$%tl342403342496%_ (##cdr _%$%e342401342491%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl342403342496%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl342397342480%_))
                           (let ((_%$%e342404342499%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl342397342480%_))))
                             (let ((_%$%hd342405342502%_
                                    (##car _%$%e342404342499%_))
                                   (_%$%tl342406342504%_
                                    (##cdr _%$%e342404342499%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd342405342502%_))
                                   (let ((_%$%e342407342507%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd342405342502%_))))
                                     (let ((_%$%hd342408342510%_
                                            (##car _%$%e342407342507%_))
                                           (_%$%tl342409342512%_
                                            (##cdr _%$%e342407342507%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd342408342510%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#ref
                                                  _%$%hd342408342510%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl342409342512%_))
                                                   (let ((_%$%e342410342515%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl342409342512%_))))
                                                     (let ((_%$%hd342411342518%_
                                                            (##car _%$%e342410342515%_))
                                                           (_%$%tl342412342520%_
                                                            (##cdr _%$%e342410342515%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl342412342520%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl342406342504%_))
                       (let ((_%$%e342413342523%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl342406342504%_))))
                         (let ((_%$%hd342414342526%_
                                (##car _%$%e342413342523%_))
                               (_%$%tl342415342528%_
                                (##cdr _%$%e342413342523%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd342414342526%_))
                               (let ((_%$%e342416342531%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd342414342526%_))))
                                 (let ((_%$%hd342417342534%_
                                        (##car _%$%e342416342531%_))
                                       (_%$%tl342418342536%_
                                        (##cdr _%$%e342416342531%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd342417342534%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd342417342534%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl342418342536%_))
                                               (let ((_%$%e342419342539%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl342418342536%_))))
                                                 (let ((_%$%hd342420342542%_
                                                        (##car _%$%e342419342539%_))
                                                       (_%$%tl342421342544%_
                                                        (##cdr _%$%e342419342539%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl342421342544%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl342415342528%_))
                                                           (if (fx>= (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gx#stx-length
                                _%$%tl342415342528%_))
                             '1)
                       (let ((_g346250_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice
                                 _%$%tl342415342528%_
                                 '1))))
                         (begin
                           #!void
                           (let ((_%$%target342422342547%_
                                  (##values-ref _g346250_ 0))
                                 (_%$%tl342424342549%_
                                  (##values-ref _g346250_ 1)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl342424342549%_))
                                 (let ((_%$%e342431342552%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl342424342549%_))))
                                   (let ((_%$%hd342432342555%_
                                          (##car _%$%e342431342552%_))
                                         (_%$%tl342433342557%_
                                          (##cdr _%$%e342431342552%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl342433342557%_))
                                         (letrec ((_%$%loop342425342560%_
                                                   (lambda (_%$%hd342423342563%_
                                                            _%$%kw-ref342429342565%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd342423342563%_))
                                                         (let ((_%$%e342426342567%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd342423342563%_))))
                   (let ((_%$%lp-hd342427342570%_ (##car _%$%e342426342567%_))
                         (_%$%lp-tl342428342572%_ (##cdr _%$%e342426342567%_)))
                     (let ((__tmp346251
                            (cons _%$%lp-hd342427342570%_
                                  _%$%kw-ref342429342565%_)))
                       (declare (not safe))
                       (_%$%loop342425342560%_
                        _%$%lp-tl342428342572%_
                        __tmp346251))))
                 (let ((_%$%kw-ref342430342575%_
                        (reverse _%$%kw-ref342429342565%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl342391342464%_))
                       (let* ((_%kw-count342632%_
                               (length (let ((__tmp346252
                                              (lambda (_%$%g342624342627%_
                                                       _%$%g342625342629%_)
                                                (cons _%$%g342624342627%_
                                                      _%$%g342625342629%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp346252
                                          '()
                                          _%$%kw-ref342430342575%_))))
                              (_%self-index342634%_
                               (fx+ _%kw-count342632%_ '1))
                              (_%rich-main342636%_
                               (let ()
                                 (declare (not safe))
                                 (_%rich-lambda-body340058%_
                                  _%$%hd342203342311%_))))
                         (if (let ()
                               (##fast-call
                                gxc#lambda-expr?
                                _%$%hd342203342311%_))
                             (let* ((_%$%g342640342654%_
                                     (lambda (_%$%g342641342651%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g342641342651%_))))
                                    (_%$%g342639342940%_
                                     (lambda (_%$%g342641342657%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g342641342657%_))
                                           (let ((_%$%e342644342659%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g342641342657%_))))
                                             (let ((_%$%hd342645342662%_
                                                    (##car _%$%e342644342659%_))
                                                   (_%$%tl342646342664%_
                                                    (##cdr _%$%e342644342659%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl342646342664%_))
                                                   (let ((_%$%e342647342667%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl342646342664%_))))
                                                     (let ((_%$%hd342648342670%_
                                                            (##car _%$%e342647342667%_))
                                                           (_%$%tl342649342672%_
                                                            (##cdr _%$%e342647342667%_)))
                                                       (let* ((_%self342694%_
                                                               (list-ref
                                                                _%$%hd342648342670%_
                                                                _%self-index342634%_))
                                                              (_%receiver342699%_
                                                               (let ((_%$e342696%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gxc#apply-extract-receiver
                               (cons (let ()
                                       (##fast-call
                                        gx#datum->syntax__0
                                        '#f
                                        '%#begin))
                                     _%$%tl342649342672%_))))
                         (if _%$e342696%_ _%$e342696%_ _%self342694%_))))
                 (for-each
                  (lambda (_%$%g342701342703%_)
                    (let* ((_%stx342706%_ _%$%g342701342703%_)
                           (_%receiver342709%_ _%receiver342699%_)
                           (_%methods342712%_ _%method-calls340150%_)
                           (_%slots342715%_ _%slot-refs340151%_)
                           (_%methods342719%_ _%methods342712%_)
                           (_%slots342732%_ _%slots342715%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver342709%_
                       _%methods342719%_
                       _%slots342732%_
                       _%stx342706%_)))
                  _%$%tl342649342672%_)
                 (if (let () (declare (not safe)) (_%no-specializer?340156%_))
                     _%stx340056%_
                     (let* ((_%specializer-id342742%_
                             (let* ((_%id342736%_
                                     (let ((__tmp346253
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%g340068340130%_))))
                                       (declare (not safe))
                                       (make-symbol__1
                                        __tmp346253
                                        '"::specialize")))
                                    (_%specializer-id342739%_
                                     (let ((__tmp346254
                                            (let ()
                                              (##fast-call
                                               gx#stx-source
                                               _%stx340056%_))))
                                       (##fast-call
                                        gx#core-quote-syntax__1
                                        _%id342736%_
                                        __tmp346254))))
                               (let ()
                                 (##fast-call
                                  gxc#compile-bind-runtime!
                                  _%specializer-id342739%_))
                               _%specializer-id342739%_))
                            (_%$klass342744%_
                             (let ((__tmp346255 (##gensym '__klass)))
                               (##fast-call make-symbol__0 __tmp346255)))
                            (_%$method-table342746%_
                             (let ((__tmp346256 (##gensym '__method-table)))
                               (##fast-call make-symbol__0 __tmp346256)))
                            (_%methods342768%_
                             (let ((_%h342756%_ _%method-calls340150%_))
                               (##fast-call __hash-keys _%h342756%_)))
                            (_%$methods342772%_
                             (map (lambda (_%id342770%_)
                                    (let ((__tmp346257 (gensym _%id342770%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp346257)))
                                  _%methods342768%_))
                            (_%_342829%_
                             (for-each
                              (lambda (_%$%g342773342776%_ _%$%g342774342778%_)
                                (let* ((_%h342789%_ _%method-calls340150%_)
                                       (_%key342792%_ _%$%g342773342776%_)
                                       (_%value342795%_ _%$%g342774342778%_)
                                       (_%key342817%_
                                        (let ((_%owner342809%_ _%h342789%_)
                                              (_%candidate342811%_
                                               _%key342792%_))
                                          _%candidate342811%_))
                                       (_%value342827%_
                                        (let ((_%owner342819%_ _%h342789%_)
                                              (_%candidate342821%_
                                               _%value342795%_))
                                          _%candidate342821%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h342789%_
                                   _%key342817%_
                                   _%value342827%_)))
                              _%methods342768%_
                              _%$methods342772%_))
                            (_%methods-bind342840%_
                             (map (lambda (_%$%g342832342835%_
                                           _%$%g342833342837%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-method-bind340060%_
                                       _%$klass342744%_
                                       _%$method-table342746%_
                                       _%$%g342832342835%_
                                       _%$%g342833342837%_)))
                                  _%methods342768%_
                                  _%$methods342772%_))
                            (_%slots342860%_
                             (let ((_%h342848%_ _%slot-refs340151%_))
                               (##fast-call __hash-keys _%h342848%_)))
                            (_%$slots342864%_
                             (map (lambda (_%id342862%_)
                                    (let ((__tmp346258 (gensym _%id342862%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp346258)))
                                  _%slots342860%_))
                            (_%_342921%_
                             (for-each
                              (lambda (_%$%g342865342868%_ _%$%g342866342870%_)
                                (let* ((_%h342881%_ _%slot-refs340151%_)
                                       (_%key342884%_ _%$%g342865342868%_)
                                       (_%value342887%_ _%$%g342866342870%_)
                                       (_%key342909%_
                                        (let ((_%owner342901%_ _%h342881%_)
                                              (_%candidate342903%_
                                               _%key342884%_))
                                          _%candidate342903%_))
                                       (_%value342919%_
                                        (let ((_%owner342911%_ _%h342881%_)
                                              (_%candidate342913%_
                                               _%value342887%_))
                                          _%candidate342913%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h342881%_
                                   _%key342909%_
                                   _%value342919%_)))
                              _%slots342860%_
                              _%$slots342864%_))
                            (_%slots-bind342931%_
                             (map (lambda (_%$%g342923342926%_
                                           _%$%g342924342928%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-slot-bind340061%_
                                       _%$klass342744%_
                                       _%$%g342923342926%_
                                       _%$%g342924342928%_)))
                                  _%slots342860%_
                                  _%$slots342864%_))
                            (_%specializer-impl342935%_
                             (let* ((_%specializer-body342933%_
                                     (let ()
                                       (declare (not safe))
                                       (_%specialize-body340154%_
                                        _%$%tl342649342672%_
                                        _%receiver342699%_
                                        _%$klass342744%_)))
                                    (__tmp346259
                                     (cons '%#let-values
                                           (cons (cons (cons (cons _%$%hd342182342255%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     (cons (cons '%#let-values
                                 (cons (cons (cons (cons _%$%hd342200342303%_
                                                         '())
                                                   (cons (let ((__tmp346260
                                                                (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd342648342670%_
                                    _%specializer-body342933%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp346260
                    _%$%hd342203342311%_))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd342206342319%_ '())))
                           '()))
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%hd342209342327%_
                                                       '())))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp346259
                                _%stx340056%_)))
                            (_%specializer-impl342937%_
                             (let ((__tmp346261
                                    (let ()
                                      (declare (not safe))
                                      (_%wrap-rich-lambda340059%_
                                       _%specializer-impl342935%_))))
                               (declare (not safe))
                               (_%generate-specializer-impl340155%_
                                _%$klass342744%_
                                _%$method-table342746%_
                                _%methods-bind342840%_
                                _%slots-bind342931%_
                                __tmp346261))))
                       (let ((__tmp346263
                              (let ()
                                (##fast-call gx#stx-e _%$%g340068340130%_)))
                             (__tmp346262
                              (let ()
                                (##fast-call
                                 gx#stx-e
                                 _%specializer-id342742%_))))
                         (declare (not safe))
                         (gxc#verbose
                          '"generate method specializer "
                          __tmp346263
                          '" => "
                          __tmp346262))
                       (let ()
                         (declare (not safe))
                         (_%generate-specializer-def340062%_
                          _%$%g340068340130%_
                          _%specializer-id342742%_
                          _%specializer-impl342937%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342640342654%_
                                                      _%$%g342641342657%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342640342654%_
                                              _%$%g342641342657%_))))))
                               (declare (not safe))
                               (_%$%g342639342940%_ _%$%hd342203342311%_))
                             (if (and _%rich-main342636%_
                                      (let ()
                                        (##fast-call
                                         gxc#opt-lambda-expr?
                                         _%rich-main342636%_)))
                                 (let* ((_%$%g342944342974%_
                                         (lambda (_%$%g342945342971%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g342945342971%_))))
                                        (_%$%g342943343716%_
                                         (lambda (_%$%g342945342977%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%g342945342977%_))
                                               (let ((_%$%e342949342979%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g342945342977%_))))
                                                 (let ((_%$%hd342950342982%_
                                                        (##car _%$%e342949342979%_))
                                                       (_%$%tl342951342984%_
                                                        (##cdr _%$%e342949342979%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl342951342984%_))
                                                       (let ((_%$%e342952342987%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl342951342984%_))))
                 (let ((_%$%hd342953342990%_ (##car _%$%e342952342987%_))
                       (_%$%tl342954342992%_ (##cdr _%$%e342952342987%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd342953342990%_))
                       (let ((_%$%e342955342995%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd342953342990%_))))
                         (let ((_%$%hd342956342998%_
                                (##car _%$%e342955342995%_))
                               (_%$%tl342957343000%_
                                (##cdr _%$%e342955342995%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd342956342998%_))
                               (let ((_%$%e342958343003%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd342956342998%_))))
                                 (let ((_%$%hd342959343006%_
                                        (##car _%$%e342958343003%_))
                                       (_%$%tl342960343008%_
                                        (##cdr _%$%e342958343003%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd342959343006%_))
                                       (let ((_%$%e342961343011%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd342959343006%_))))
                                         (let ((_%$%hd342962343014%_
                                                (##car _%$%e342961343011%_))
                                               (_%$%tl342963343016%_
                                                (##cdr _%$%e342961343011%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl342963343016%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl342960343008%_))
                                                   (let ((_%$%e342964343019%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl342960343008%_))))
                                                     (let ((_%$%hd342965343022%_
                                                            (##car _%$%e342964343019%_))
                                                           (_%$%tl342966343024%_
                                                            (##cdr _%$%e342964343019%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl342966343024%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl342957343000%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl342954342992%_))
                           (let ((_%$%e342967343027%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl342954342992%_))))
                             (let ((_%$%hd342968343030%_
                                    (##car _%$%e342967343027%_))
                                   (_%$%tl342969343032%_
                                    (##cdr _%$%e342967343027%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl342969343032%_))
                                   (let ()
                                     (let* ((_%$%g343061343075%_
                                             (lambda (_%$%g343062343072%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g343062343072%_))))
                                            (_%$%g343060343152%_
                                             (lambda (_%$%g343062343078%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g343062343078%_))
                                                   (let ((_%$%e343065343080%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g343062343078%_))))
                                                     (let ((_%$%hd343066343083%_
                                                            (##car _%$%e343065343080%_))
                                                           (_%$%tl343067343085%_
                                                            (##cdr _%$%e343065343080%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl343067343085%_))
                                                           (let ((_%$%e343068343088%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl343067343085%_))))
                     (let ((_%$%hd343069343091%_ (##car _%$%e343068343088%_))
                           (_%$%tl343070343093%_ (##cdr _%$%e343068343088%_)))
                       (let* ((_%self343110%_
                               (list-ref
                                _%$%hd343069343091%_
                                _%self-index342634%_))
                              (_%receiver343115%_
                               (let ((_%$e343112%_
                                      (gxc#apply-extract-receiver
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '%#begin))
                                             _%$%tl343070343093%_))))
                                 (if _%$e343112%_
                                     _%$e343112%_
                                     _%self343110%_))))
                         (for-each
                          (lambda (_%$%g343117343119%_)
                            (let* ((_%stx343122%_ _%$%g343117343119%_)
                                   (_%receiver343125%_ _%receiver343115%_)
                                   (_%methods343128%_ _%method-calls340150%_)
                                   (_%slots343131%_ _%slot-refs340151%_)
                                   (_%methods343135%_ _%methods343128%_)
                                   (_%slots343148%_ _%slots343131%_))
                              (gxc#__apply-collect-object-refs__%
                               '#f
                               _%receiver343125%_
                               _%methods343135%_
                               _%slots343148%_
                               _%stx343122%_)))
                          _%$%tl343070343093%_))))
                   (let ()
                     (declare (not safe))
                     (_%$%g343061343075%_ _%$%g343062343078%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343061343075%_
                                                      _%$%g343062343078%_))))))
                                       (declare (not safe))
                                       (_%$%g343060343152%_
                                        _%$%hd342965343022%_))
                                     (let* ((_%$%g343155343174%_
                                             (lambda (_%$%g343156343171%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g343156343171%_))))
                                            (_%$%g343154343313%_
                                             (lambda (_%$%g343156343177%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g343156343177%_))
                                                   (let ((_%$%e343158343179%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g343156343177%_))))
                                                     (let ((_%$%hd343159343182%_
                                                            (##car _%$%e343158343179%_))
                                                           (_%$%tl343160343184%_
                                                            (##cdr _%$%e343158343179%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl343160343184%_))
                                                           (let ((_g346264_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%tl343160343184%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target343161343187%_
                              (##values-ref _g346264_ 0))
                             (_%$%tl343163343189%_ (##values-ref _g346264_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl343163343189%_))
                             (letrec ((_%$%loop343164343192%_
                                       (lambda (_%$%hd343162343195%_
                                                _%$%clause343168343197%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd343162343195%_))
                                             (let ((_%$%e343165343199%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd343162343195%_))))
                                               (let ((_%$%lp-hd343166343202%_
                                                      (##car _%$%e343165343199%_))
                                                     (_%$%lp-tl343167343204%_
                                                      (##cdr _%$%e343165343199%_)))
                                                 (let ((__tmp346265
                                                        (cons _%$%lp-hd343166343202%_
                                                              _%$%clause343168343197%_)))
                                                   (declare (not safe))
                                                   (_%$%loop343164343192%_
                                                    _%$%lp-tl343167343204%_
                                                    __tmp346265))))
                                             (let ((_%$%clause343169343207%_
                                                    (reverse _%$%clause343168343197%_)))
                                               (for-each
                                                (lambda (_%clause343222%_)
                                                  (let* ((_%$%g343224343235%_
                                                          (lambda (_%$%g343225343232%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g343225343232%_))))
                                                         (_%$%g343223343303%_
                                                          (lambda (_%$%g343225343238%_)
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%g343225343238%_))
                        (let ((_%$%e343228343240%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%g343225343238%_))))
                          (let ((_%$%hd343229343243%_
                                 (##car _%$%e343228343240%_))
                                (_%$%tl343230343245%_
                                 (##cdr _%$%e343228343240%_)))
                            (let* ((_%self343261%_
                                    (list-ref
                                     _%$%hd343229343243%_
                                     _%self-index342634%_))
                                   (_%receiver343266%_
                                    (let ((_%$e343263%_
                                           (gxc#apply-extract-receiver
                                            (cons (let ()
                                                    (##fast-call
                                                     gx#datum->syntax__0
                                                     '#f
                                                     '%#begin))
                                                  _%$%tl343230343245%_))))
                                      (if _%$e343263%_
                                          _%$e343263%_
                                          _%self343261%_))))
                              (for-each
                               (lambda (_%$%g343268343270%_)
                                 (let* ((_%stx343273%_ _%$%g343268343270%_)
                                        (_%receiver343276%_ _%receiver343266%_)
                                        (_%methods343279%_
                                         _%method-calls340150%_)
                                        (_%slots343282%_ _%slot-refs340151%_)
                                        (_%methods343286%_ _%methods343279%_)
                                        (_%slots343299%_ _%slots343282%_))
                                   (gxc#__apply-collect-object-refs__%
                                    '#f
                                    _%receiver343276%_
                                    _%methods343286%_
                                    _%slots343299%_
                                    _%stx343273%_)))
                               _%$%tl343230343245%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%g343224343235%_ _%$%g343225343238%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g343223343303%_
                                                     _%clause343222%_)))
                                                (let ((__tmp346266
                                                       (lambda (_%$%g343305343308%_
                                                                _%$%g343306343310%_)
                                                         (cons _%$%g343305343308%_
                                                               _%$%g343306343310%_))))
                                                  (##fast-call
                                                   foldr__0
                                                   __tmp346266
                                                   '()
                                                   _%$%clause343169343207%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop343164343192%_
                                  _%$%target343161343187%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g343155343174%_ _%$%g343156343177%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g343155343174%_ _%$%g343156343177%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343155343174%_
                                                      _%$%g343156343177%_))))))
                                       (declare (not safe))
                                       (_%$%g343154343313%_
                                        _%$%hd342968343030%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (_%no-specializer?340156%_))
                                         _%stx340056%_
                                         (let* ((_%specializer-id343322%_
                                                 (let* ((_%id343316%_
                                                         (let ((__tmp346267
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%g340068340130%_))))
                   (declare (not safe))
                   (make-symbol__1 __tmp346267 '"::specialize")))
                (_%specializer-id343319%_
                 (let ((__tmp346268
                        (let () (##fast-call gx#stx-source _%stx340056%_))))
                   (##fast-call
                    gx#core-quote-syntax__1
                    _%id343316%_
                    __tmp346268))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-bind-runtime!
                                                      _%specializer-id343319%_))
                                                   _%specializer-id343319%_))
                                                (_%$klass343324%_
                                                 (let ((__tmp346269
                                                        (##gensym '__klass)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp346269)))
                                                (_%$method-table343326%_
                                                 (let ((__tmp346270
                                                        (##gensym
                                                         '__method-table)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp346270)))
                                                (_%methods343348%_
                                                 (let ((_%h343336%_
                                                        _%method-calls340150%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h343336%_)))
                                                (_%$methods343352%_
                                                 (map (lambda (_%id343350%_)
                                                        (let ((__tmp346271
                                                               (gensym _%id343350%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp346271)))
                                                      _%methods343348%_))
                                                (_%_343409%_
                                                 (for-each
                                                  (lambda (_%$%g343353343356%_
                                                           _%$%g343354343358%_)
                                                    (let* ((_%h343369%_
                                                            _%method-calls340150%_)
                                                           (_%key343372%_
                                                            _%$%g343353343356%_)
                                                           (_%value343375%_
                                                            _%$%g343354343358%_)
                                                           (_%key343397%_
                                                            (let ((_%owner343389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h343369%_)
                          (_%candidate343391%_ _%key343372%_))
                      _%candidate343391%_))
                   (_%value343407%_
                    (let ((_%owner343399%_ _%h343369%_)
                          (_%candidate343401%_ _%value343375%_))
                      _%candidate343401%_)))
              (##fast-call
               __hash-put!
               _%h343369%_
               _%key343397%_
               _%value343407%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%methods343348%_
                                                  _%$methods343352%_))
                                                (_%methods-bind343420%_
                                                 (map (lambda (_%$%g343412343415%_
                                                               _%$%g343413343417%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-method-bind340060%_
                                                           _%$klass343324%_
                                                           _%$method-table343326%_
                                                           _%$%g343412343415%_
                                                           _%$%g343413343417%_)))
                                                      _%methods343348%_
                                                      _%$methods343352%_))
                                                (_%slots343440%_
                                                 (let ((_%h343428%_
                                                        _%slot-refs340151%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h343428%_)))
                                                (_%$slots343444%_
                                                 (map (lambda (_%id343442%_)
                                                        (let ((__tmp346272
                                                               (gensym _%id343442%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp346272)))
                                                      _%slots343440%_))
                                                (_%_343501%_
                                                 (for-each
                                                  (lambda (_%$%g343445343448%_
                                                           _%$%g343446343450%_)
                                                    (let* ((_%h343461%_
                                                            _%slot-refs340151%_)
                                                           (_%key343464%_
                                                            _%$%g343445343448%_)
                                                           (_%value343467%_
                                                            _%$%g343446343450%_)
                                                           (_%key343489%_
                                                            (let ((_%owner343481%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h343461%_)
                          (_%candidate343483%_ _%key343464%_))
                      _%candidate343483%_))
                   (_%value343499%_
                    (let ((_%owner343491%_ _%h343461%_)
                          (_%candidate343493%_ _%value343467%_))
                      _%candidate343493%_)))
              (##fast-call
               __hash-put!
               _%h343461%_
               _%key343489%_
               _%value343499%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%slots343440%_
                                                  _%$slots343444%_))
                                                (_%slots-bind343511%_
                                                 (map (lambda (_%$%g343503343506%_
                                                               _%$%g343504343508%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-slot-bind340061%_
                                                           _%$klass343324%_
                                                           _%$%g343503343506%_
                                                           _%$%g343504343508%_)))
                                                      _%slots343440%_
                                                      _%$slots343444%_))
                                                (_%specializer-lambda-expr343575%_
                                                 (let* ((_%$%g343513343527%_
                                                         (lambda (_%$%g343514343524%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g343514343524%_))))
                                                        (_%$%g343512343572%_
                                                         (lambda (_%$%g343514343530%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g343514343530%_))
                       (let ((_%$%e343517343532%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g343514343530%_))))
                         (let ((_%$%hd343518343535%_
                                (##car _%$%e343517343532%_))
                               (_%$%tl343519343537%_
                                (##cdr _%$%e343517343532%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl343519343537%_))
                               (let ((_%$%e343520343540%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl343519343537%_))))
                                 (let ((_%$%hd343521343543%_
                                        (##car _%$%e343520343540%_))
                                       (_%$%tl343522343545%_
                                        (##cdr _%$%e343520343540%_)))
                                   (let* ((_%self343562%_
                                           (list-ref
                                            _%$%hd343521343543%_
                                            _%self-index342634%_))
                                          (_%receiver343567%_
                                           (let ((_%$e343564%_
                                                  (gxc#apply-extract-receiver
                                                   (cons (let ()
                                                           (##fast-call
                                                            gx#datum->syntax__0
                                                            '#f
                                                            '%#begin))
                                                         _%$%tl343522343545%_))))
                                             (if _%$e343564%_
                                                 _%$e343564%_
                                                 _%self343562%_)))
                                          (_%body343569%_
                                           (let ()
                                             (declare (not safe))
                                             (_%specialize-body340154%_
                                              _%$%tl343522343545%_
                                              _%receiver343567%_
                                              _%$klass343324%_)))
                                          (__tmp346273
                                           (cons '%#lambda
                                                 (cons _%$%hd343521343543%_
                                                       _%body343569%_))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp346273
                                      _%$%hd342965343022%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343513343527%_ _%$%g343514343530%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343513343527%_ _%$%g343514343530%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g343512343572%_
                                                    _%$%hd342965343022%_)))
                                                (_%specializer-case-lambda-expr343709%_
                                                 (let* ((_%$%g343577343596%_
                                                         (lambda (_%$%g343578343593%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g343578343593%_))))
                                                        (_%$%g343576343706%_
                                                         (lambda (_%$%g343578343599%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g343578343599%_))
                       (let ((_%$%e343580343601%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g343578343599%_))))
                         (let ((_%$%hd343581343604%_
                                (##car _%$%e343580343601%_))
                               (_%$%tl343582343606%_
                                (##cdr _%$%e343580343601%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl343582343606%_))
                               (let ((_g346274_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice
                                         _%$%tl343582343606%_
                                         '0))))
                                 (begin
                                   #!void
                                   (let ((_%$%target343583343609%_
                                          (##values-ref _g346274_ 0))
                                         (_%$%tl343585343611%_
                                          (##values-ref _g346274_ 1)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl343585343611%_))
                                         (letrec ((_%$%loop343586343614%_
                                                   (lambda (_%$%hd343584343617%_
                                                            _%$%clause343590343619%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd343584343617%_))
                                                         (let ((_%$%e343587343621%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd343584343617%_))))
                   (let ((_%$%lp-hd343588343624%_ (##car _%$%e343587343621%_))
                         (_%$%lp-tl343589343626%_ (##cdr _%$%e343587343621%_)))
                     (let ((__tmp346275
                            (cons _%$%lp-hd343588343624%_
                                  _%$%clause343590343619%_)))
                       (declare (not safe))
                       (_%$%loop343586343614%_
                        _%$%lp-tl343589343626%_
                        __tmp346275))))
                 (let* ((_%$%clause343591343629%_
                         (reverse _%$%clause343590343619%_))
                        (_%clauses343704%_
                         (map (lambda (_%clause343645%_)
                                (let* ((_%$%g343647343658%_
                                        (lambda (_%$%g343648343655%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g343648343655%_))))
                                       (_%$%g343646343694%_
                                        (lambda (_%$%g343648343661%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%g343648343661%_))
                                              (let ((_%$%e343651343663%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g343648343661%_))))
                                                (let ((_%$%hd343652343666%_
                                                       (##car _%$%e343651343663%_))
                                                      (_%$%tl343653343668%_
                                                       (##cdr _%$%e343651343663%_)))
                                                  (let* ((_%self343684%_
                                                          (list-ref
                                                           _%$%hd343652343666%_
                                                           _%self-index342634%_))
                                                         (_%receiver343689%_
                                                          (let ((_%$e343686%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#apply-extract-receiver
                          (cons (let ()
                                  (##fast-call
                                   gx#datum->syntax__0
                                   '#f
                                   '%#begin))
                                _%$%tl343653343668%_))))
                    (if _%$e343686%_ _%$e343686%_ _%self343684%_)))
                 (_%body343691%_
                  (let ()
                    (declare (not safe))
                    (_%specialize-body340154%_
                     _%$%tl343653343668%_
                     _%receiver343689%_
                     _%$klass343324%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd343652343666%_
                                                          _%body343691%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g343647343658%_
                                                 _%$%g343648343661%_))))))
                                  (declare (not safe))
                                  (_%$%g343646343694%_ _%clause343645%_)))
                              (let ((__tmp346276
                                     (lambda (_%$%g343696343699%_
                                              _%$%g343697343701%_)
                                       (cons _%$%g343696343699%_
                                             _%$%g343697343701%_))))
                                (##fast-call
                                 foldr__0
                                 __tmp346276
                                 '()
                                 _%$%clause343591343629%_))))
                        (__tmp346277 (cons '%#case-lambda _%clauses343704%_)))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp346277
                    _%$%hd342968343030%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop343586343614%_
                                              _%$%target343583343609%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343577343596%_
                                            _%$%g343578343599%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343577343596%_ _%$%g343578343599%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343577343596%_ _%$%g343578343599%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g343576343706%_
                                                    _%$%hd342968343030%_)))
                                                (_%specializer-impl343711%_
                                                 (let ((__tmp346278
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd342182342255%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons (cons '%#let-values
                                                    (cons (cons (cons (cons _%$%hd342200342303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '())
                              (cons (let ((__tmp346279
                                           (cons '%#let-values
                                                 (cons (cons (cons (cons _%$%hd342962343014%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons _%specializer-lambda-expr343575%_ '()))
                     '())
               (cons _%specializer-case-lambda-expr343709%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%wrap-rich-lambda340059%_ __tmp346279))
                                    '()))
                        '())
                  (cons _%$%hd342206342319%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())
                            (cons _%$%hd342209342327%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp346278
                                                    _%stx340056%_)))
                                                (_%specializer-impl343713%_
                                                 (let ((__tmp346280
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%wrap-rich-lambda340059%_
                                                           _%specializer-impl343711%_))))
                                                   (declare (not safe))
                                                   (_%generate-specializer-impl340155%_
                                                    _%$klass343324%_
                                                    _%$method-table343326%_
                                                    _%methods-bind343420%_
                                                    _%slots-bind343511%_
                                                    __tmp346280))))
                                           (let ((__tmp346282
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g340068340130%_)))
                                                 (__tmp346281
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%specializer-id343322%_))))
                                             (declare (not safe))
                                             (gxc#verbose
                                              '"generate method specializer "
                                              __tmp346282
                                              '" => "
                                              __tmp346281))
                                           (let ()
                                             (declare (not safe))
                                             (_%generate-specializer-def340062%_
                                              _%$%g340068340130%_
                                              _%specializer-id343322%_
                                              _%specializer-impl343713%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g342944342974%_
                                      _%$%g342945342977%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g342944342974%_ _%$%g342945342977%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342944342974%_ _%$%g342945342977%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g342944342974%_ _%$%g342945342977%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342944342974%_
                                                      _%$%g342945342977%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342944342974%_
                                                  _%$%g342945342977%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342944342974%_
                                          _%$%g342945342977%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342944342974%_ _%$%g342945342977%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342944342974%_ _%$%g342945342977%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g342944342974%_ _%$%g342945342977%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342944342974%_
                                                  _%$%g342945342977%_))))))
                                   (declare (not safe))
                                   (_%$%g342943343716%_ _%rich-main342636%_))
                                 _%stx340056%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop342425342560%_
                                              _%$%target342422342547%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342376342438%_
                                            _%$%g342377342441%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342376342438%_
                                    _%$%g342377342441%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g342376342438%_ _%$%g342377342441%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g342376342438%_ _%$%g342377342441%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342376342438%_
                                                  _%$%g342377342441%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342376342438%_
                                              _%$%g342377342441%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342376342438%_
                                          _%$%g342377342441%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342376342438%_ _%$%g342377342441%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g342376342438%_ _%$%g342377342441%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342376342438%_
                                                      _%$%g342377342441%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342376342438%_
                                                  _%$%g342377342441%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342376342438%_
                                              _%$%g342377342441%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g342376342438%_
                                      _%$%g342377342441%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g342376342438%_ _%$%g342377342441%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g342376342438%_ _%$%g342377342441%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342376342438%_
                                                      _%$%g342377342441%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342376342438%_
                                                  _%$%g342377342441%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342376342438%_
                                          _%$%g342377342441%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342376342438%_ _%$%g342377342441%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g342376342438%_ _%$%g342377342441%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g342376342438%_ _%$%g342377342441%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342376342438%_
                                                  _%$%g342377342441%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342376342438%_
                                          _%$%g342377342441%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g342376342438%_
                                      _%$%g342377342441%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342376342438%_ _%$%g342377342441%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342376342438%_ _%$%g342377342441%_)))))
                (__tmp346283
                 (let ()
                   (##fast-call gxc#keyword-entry-body _%$%hd342206342319%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g342375343720%_
                                                    __tmp346283))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342162342215%_
                                                    _%$%g342163342218%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342162342215%_
                                            _%$%g342163342218%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g342162342215%_
                                        _%$%g342163342218%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342162342215%_ _%$%g342163342218%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g342162342215%_ _%$%g342163342218%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g342162342215%_ _%$%g342163342218%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g342162342215%_ _%$%g342163342218%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342162342215%_
                                                        _%$%g342163342218%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342162342215%_
                                                _%$%g342163342218%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342162342215%_
                                            _%$%g342163342218%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342162342215%_
                                    _%$%g342163342218%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342162342215%_ _%$%g342163342218%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g342162342215%_ _%$%g342163342218%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342162342215%_
                                                    _%$%g342163342218%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342162342215%_
                                                _%$%g342163342218%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342162342215%_
                                            _%$%g342163342218%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342162342215%_
                                    _%$%g342163342218%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342162342215%_ _%$%g342163342218%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g342162342215%_ _%$%g342163342218%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342162342215%_
                                                        _%$%g342163342218%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342162342215%_
                                                _%$%g342163342218%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g342162342215%_
                                        _%$%g342163342218%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g342162342215%_ _%$%g342163342218%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g342162342215%_ _%$%g342163342218%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g342162342215%_ _%$%g342163342218%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342162342215%_
                                                        _%$%g342163342218%_))))))
                                         (declare (not safe))
                                         (_%$%g342161343723%_
                                          _%rich-body340149%_))
                                       _%stx340056%_))))))))
                (_%__kont344950344951%_ (lambda () _%stx340056%_)))
            (let ((_%__match344979344980%_
                   (lambda (_%$%e340069340097%_
                            _%$%hd340070340100%_
                            _%$%tl340071340102%_
                            _%$%e340072340105%_
                            _%$%hd340073340108%_
                            _%$%tl340074340110%_
                            _%$%e340075340113%_
                            _%$%hd340076340116%_
                            _%$%tl340077340118%_
                            _%$%e340078340121%_
                            _%$%hd340079340124%_
                            _%$%tl340080340126%_)
                     (let ((_%$%g340067340129%_ _%$%hd340079340124%_)
                           (_%$%g340068340130%_ _%$%hd340076340116%_))
                       (if (let ((__tmp346284
                                  (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%$%g340068340130%_))))
                             (##fast-call
                              gxc#optimizer-top-level-method?
                              __tmp346284))
                           (_%__kont344948344949%_
                            _%$%g340067340129%_
                            _%$%g340068340130%_)
                           (_%__kont344950344951%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx344946344947%_))
                  (let ((_%$%e340069340097%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx344946344947%_))))
                    (let ((_%$%tl340071340102%_ (##cdr _%$%e340069340097%_))
                          (_%$%hd340070340100%_ (##car _%$%e340069340097%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl340071340102%_))
                          (let ((_%$%e340072340105%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl340071340102%_))))
                            (let ((_%$%tl340074340110%_
                                   (##cdr _%$%e340072340105%_))
                                  (_%$%hd340073340108%_
                                   (##car _%$%e340072340105%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd340073340108%_))
                                  (let ((_%$%e340075340113%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd340073340108%_))))
                                    (let ((_%$%tl340077340118%_
                                           (##cdr _%$%e340075340113%_))
                                          (_%$%hd340076340116%_
                                           (##car _%$%e340075340113%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl340077340118%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl340074340110%_))
                                              (let ((_%$%e340078340121%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl340074340110%_))))
                                                (let ((_%$%tl340080340126%_
                                                       (##cdr _%$%e340078340121%_))
                                                      (_%$%hd340079340124%_
                                                       (##car _%$%e340078340121%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl340080340126%_))
                                                      (_%__match344979344980%_
                                                       _%$%e340069340097%_
                                                       _%$%hd340070340100%_
                                                       _%$%tl340071340102%_
                                                       _%$%e340072340105%_
                                                       _%$%hd340073340108%_
                                                       _%$%tl340074340110%_
                                                       _%$%e340075340113%_
                                                       _%$%hd340076340116%_
                                                       _%$%tl340077340118%_
                                                       _%$%e340078340121%_
                                                       _%$%hd340079340124%_
                                                       _%$%tl340080340126%_)
                                                      (_%__kont344950344951%_))))
                                              (_%__kont344950344951%_))
                                          (_%__kont344950344951%_))))
                                  (_%__kont344950344951%_))))
                          (_%__kont344950344951%_))))
                  (_%__kont344950344951%_))))))))
  (define gxc#extract-receiver-begin-annotation%
    (lambda (_%self339908%_ _%stx339909%_)
      (let* ((_%__stx344982344983%_ _%stx339909%_)
             (_%$%g339912339945%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx344982344983%_)))))
        (let ((_%__kont344984344985%_
               (lambda (_%$%g339914340035%_) _%$%g339914340035%_))
              (_%__kont344986344987%_
               (lambda (_%$%g339930339974%_ _%$%g339931339975%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self339908%_
                    _%$%g339930339974%_)))))
          (let ((_%__match345037345038%_
                 (lambda (_%$%e339932339950%_
                          _%$%hd339933339953%_
                          _%$%tl339934339955%_
                          _%$%e339935339958%_
                          _%$%hd339936339961%_
                          _%$%tl339937339963%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl339937339963%_))
                       (let ((_%$%e339938339966%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl339937339963%_))))
                         (let ((_%$%tl339940339971%_
                                (##cdr _%$%e339938339966%_))
                               (_%$%hd339939339969%_
                                (##car _%$%e339938339966%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl339940339971%_))
                               (_%__kont344986344987%_
                                _%$%hd339939339969%_
                                _%$%hd339936339961%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g339912339945%_)))))
                       (let () (declare (not safe)) (_%$%g339912339945%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx344982344983%_))
                (let ((_%$%e339915339995%_
                       (let () (##fast-call gx#stx-e _%__stx344982344983%_))))
                  (let ((_%$%tl339917340000%_ (##cdr _%$%e339915339995%_))
                        (_%$%hd339916339998%_ (##car _%$%e339915339995%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl339917340000%_))
                        (let ((_%$%e339918340003%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl339917340000%_))))
                          (let ((_%$%tl339920340008%_
                                 (##cdr _%$%e339918340003%_))
                                (_%$%hd339919340006%_
                                 (##car _%$%e339918340003%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd339919340006%_))
                                (let ((_%$%e339921340011%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd339919340006%_))))
                                  (let ((_%$%tl339923340016%_
                                         (##cdr _%$%e339921340011%_))
                                        (_%$%hd339922340014%_
                                         (##car _%$%e339921340011%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd339922340014%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@receiver
                                               _%$%hd339922340014%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl339923340016%_))
                                                (let ((_%$%e339924340019%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl339923340016%_))))
                                                  (let ((_%$%tl339926340024%_
                                                         (##cdr _%$%e339924340019%_))
                                                        (_%$%hd339925340022%_
                                                         (##car _%$%e339924340019%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl339926340024%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl339920340008%_))
                                                            (let ((_%$%e339927340027%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl339920340008%_))))
                      (let ((_%$%tl339929340032%_ (##cdr _%$%e339927340027%_))
                            (_%$%hd339928340030%_ (##car _%$%e339927340027%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl339929340032%_))
                            (_%__kont344984344985%_ _%$%hd339925340022%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g339912339945%_)))))
                    (let () (declare (not safe)) (_%$%g339912339945%_)))
                (_%__match345037345038%_
                 _%$%e339915339995%_
                 _%$%hd339916339998%_
                 _%$%tl339917340000%_
                 _%$%e339918340003%_
                 _%$%hd339919340006%_
                 _%$%tl339920340008%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match345037345038%_
                                                 _%$%e339915339995%_
                                                 _%$%hd339916339998%_
                                                 _%$%tl339917340000%_
                                                 _%$%e339918340003%_
                                                 _%$%hd339919340006%_
                                                 _%$%tl339920340008%_))
                                            (_%__match345037345038%_
                                             _%$%e339915339995%_
                                             _%$%hd339916339998%_
                                             _%$%tl339917340000%_
                                             _%$%e339918340003%_
                                             _%$%hd339919340006%_
                                             _%$%tl339920340008%_))
                                        (_%__match345037345038%_
                                         _%$%e339915339995%_
                                         _%$%hd339916339998%_
                                         _%$%tl339917340000%_
                                         _%$%e339918340003%_
                                         _%$%hd339919340006%_
                                         _%$%tl339920340008%_))))
                                (_%__match345037345038%_
                                 _%$%e339915339995%_
                                 _%$%hd339916339998%_
                                 _%$%tl339917340000%_
                                 _%$%e339918340003%_
                                 _%$%hd339919340006%_
                                 _%$%tl339920340008%_))))
                        (let () (declare (not safe)) (_%$%g339912339945%_)))))
                (let () (declare (not safe)) (_%$%g339912339945%_))))))))
  (define gxc#extract-receiver-if%
    (lambda (_%self339824%_ _%stx339825%_)
      (let* ((_%$%g339827339848%_
              (lambda (_%$%g339828339845%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g339828339845%_))))
             (_%$%g339826339905%_
              (lambda (_%$%g339828339851%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g339828339851%_))
                    (let ((_%$%e339832339853%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g339828339851%_))))
                      (let ((_%$%hd339833339856%_ (##car _%$%e339832339853%_))
                            (_%$%tl339834339858%_ (##cdr _%$%e339832339853%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl339834339858%_))
                            (let ((_%$%e339835339861%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl339834339858%_))))
                              (let ((_%$%hd339836339864%_
                                     (##car _%$%e339835339861%_))
                                    (_%$%tl339837339866%_
                                     (##cdr _%$%e339835339861%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl339837339866%_))
                                    (let ((_%$%e339838339869%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl339837339866%_))))
                                      (let ((_%$%hd339839339872%_
                                             (##car _%$%e339838339869%_))
                                            (_%$%tl339840339874%_
                                             (##cdr _%$%e339838339869%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl339840339874%_))
                                            (let ((_%$%e339841339877%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl339840339874%_))))
                                              (let ((_%$%hd339842339880%_
                                                     (##car _%$%e339841339877%_))
                                                    (_%$%tl339843339882%_
                                                     (##cdr _%$%e339841339877%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl339843339882%_))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self339824%_
                                                       _%$%hd339839339872%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g339827339848%_
                                                       _%$%g339828339851%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g339827339848%_
                                               _%$%g339828339851%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g339827339848%_
                                       _%$%g339828339851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g339827339848%_ _%$%g339828339851%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g339827339848%_ _%$%g339828339851%_))))))
        (declare (not safe))
        (_%$%g339826339905%_ _%stx339825%_))))
  (define gxc#__collect-object-refs-call%
    (lambda (_%self338486%_ _%stx338487%_)
      (let* ((_%self338496%_ _%self338486%_)
             (_%__stx345048345049%_ _%stx338487%_)
             (_%$%g338514338736%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx345048345049%_)))))
        (let ((_%__kont345050345051%_
               (lambda (_%$%g338516339727%_
                        _%$%g338517339728%_
                        _%$%g338518339729%_
                        _%$%g338519339730%_)
                 (let* ((_%h339770%_
                         (##unchecked-structure-ref _%self338496%_ '2 '#f '#f))
                        (_%key339773%_
                         (let () (##fast-call gx#stx-e _%$%g338517339728%_)))
                        (_%value339776%_ '#t)
                        (_%key339798%_
                         (let ((_%owner339790%_ _%h339770%_)
                               (_%candidate339792%_ _%key339773%_))
                           _%candidate339792%_))
                        (_%value339808%_
                         (let ((_%owner339800%_ _%h339770%_)
                               (_%candidate339802%_ _%value339776%_))
                           _%candidate339802%_)))
                   (##fast-call
                    __hash-put!
                    _%h339770%_
                    _%key339798%_
                    _%value339808%_))
                 (for-each
                  (lambda (_%$%g339809339811%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self338496%_
                       _%$%g339809339811%_)))
                  (let ((__tmp346285
                         (lambda (_%$%g339813339816%_ _%$%g339814339818%_)
                           (cons _%$%g339813339816%_ _%$%g339814339818%_))))
                    (##fast-call
                     foldr__0
                     __tmp346285
                     '()
                     _%$%g338516339727%_)))))
              (_%__kont345054345055%_
               (lambda (_%$%g338559339518%_
                        _%$%g338560339519%_
                        _%$%g338561339520%_
                        _%$%g338562339521%_
                        _%$%g338563339522%_)
                 (let* ((_%h339569%_
                         (##unchecked-structure-ref _%self338496%_ '2 '#f '#f))
                        (_%key339572%_
                         (let () (##fast-call gx#stx-e _%$%g338560339519%_)))
                        (_%value339575%_ '#t)
                        (_%key339597%_
                         (let ((_%owner339589%_ _%h339569%_)
                               (_%candidate339591%_ _%key339572%_))
                           _%candidate339591%_))
                        (_%value339607%_
                         (let ((_%owner339599%_ _%h339569%_)
                               (_%candidate339601%_ _%value339575%_))
                           _%candidate339601%_)))
                   (##fast-call
                    __hash-put!
                    _%h339569%_
                    _%key339597%_
                    _%value339607%_))
                 (for-each
                  (lambda (_%$%g339608339610%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self338496%_
                       _%$%g339608339610%_)))
                  (let ((__tmp346286
                         (lambda (_%$%g339612339615%_ _%$%g339613339617%_)
                           (cons _%$%g339612339615%_ _%$%g339613339617%_))))
                    (##fast-call
                     foldr__0
                     __tmp346286
                     '()
                     _%$%g338559339518%_)))))
              (_%__kont345058345059%_
               (lambda (_%$%g338612339307%_
                        _%$%g338613339308%_
                        _%$%g338614339309%_)
                 (let* ((_%h339347%_
                         (##unchecked-structure-ref _%self338496%_ '3 '#f '#f))
                        (_%key339350%_
                         (let () (##fast-call gx#stx-e _%$%g338612339307%_)))
                        (_%value339353%_ '#t)
                        (_%key339375%_
                         (let ((_%owner339367%_ _%h339347%_)
                               (_%candidate339369%_ _%key339350%_))
                           _%candidate339369%_))
                        (_%value339385%_
                         (let ((_%owner339377%_ _%h339347%_)
                               (_%candidate339379%_ _%value339353%_))
                           _%candidate339379%_)))
                   (##fast-call
                    __hash-put!
                    _%h339347%_
                    _%key339375%_
                    _%value339385%_))))
              (_%__kont345060345061%_
               (lambda (_%$%g338645339138%_
                        _%$%g338646339139%_
                        _%$%g338647339140%_
                        _%$%g338648339141%_)
                 (let* ((_%h339182%_
                         (##unchecked-structure-ref _%self338496%_ '3 '#f '#f))
                        (_%key339185%_
                         (let () (##fast-call gx#stx-e _%$%g338646339139%_)))
                        (_%value339188%_ '#t)
                        (_%key339210%_
                         (let ((_%owner339202%_ _%h339182%_)
                               (_%candidate339204%_ _%key339185%_))
                           _%candidate339204%_))
                        (_%value339220%_
                         (let ((_%owner339212%_ _%h339182%_)
                               (_%candidate339214%_ _%value339188%_))
                           _%candidate339214%_)))
                   (##fast-call
                    __hash-put!
                    _%h339182%_
                    _%key339210%_
                    _%value339220%_))
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self338496%_
                    _%$%g338645339138%_))))
              (_%__kont345062345063%_
               (lambda (_%$%g338682338962%_ _%$%g338683338963%_)
                 (let* ((_%accessor338985%_
                         (let ((__tmp346287
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g338683338963%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp346287)))
                        (_%klass338987%_
                         (let ((__tmp346288
                                (##structure-ref
                                 _%accessor338985%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx338487%_
                            __tmp346288)))
                        (_%slot338992%_
                         (##structure-ref
                          _%accessor338985%_
                          '3
                          gxc#!accessor::t
                          '#f)))
                   (if (if (##structure-ref
                            _%accessor338985%_
                            '4
                            gxc#!accessor::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass338987%_
                                  _%slot338992%_))
                               (##unchecked-structure-ref
                                _%klass338987%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h339005%_
                               (##unchecked-structure-ref
                                _%self338496%_
                                '3
                                '#f
                                '#f))
                              (_%key339008%_
                               (##structure-ref
                                _%accessor338985%_
                                '3
                                gxc#!accessor::t
                                '#f))
                              (_%value339011%_ '#t)
                              (_%key339033%_
                               (let ((_%owner339025%_ _%h339005%_)
                                     (_%candidate339027%_ _%key339008%_))
                                 _%candidate339027%_))
                              (_%value339043%_
                               (let ((_%owner339035%_ _%h339005%_)
                                     (_%candidate339037%_ _%value339011%_))
                                 _%candidate339037%_)))
                         (##fast-call
                          __hash-put!
                          _%h339005%_
                          _%key339033%_
                          _%value339043%_))))))
              (_%__kont345064345065%_
               (lambda (_%$%g338705338812%_
                        _%$%g338706338813%_
                        _%$%g338707338814%_)
                 (let* ((_%mutator338841%_
                         (let ((__tmp346289
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g338707338814%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp346289)))
                        (_%klass338843%_
                         (let ((__tmp346290
                                (##structure-ref
                                 _%mutator338841%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx338487%_
                            __tmp346290)))
                        (_%slot338848%_
                         (##structure-ref
                          _%mutator338841%_
                          '3
                          gxc#!mutator::t
                          '#f)))
                   (if (if (##structure-ref
                            _%mutator338841%_
                            '4
                            gxc#!mutator::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass338843%_
                                  _%slot338848%_))
                               (##unchecked-structure-ref
                                _%klass338843%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h338861%_
                               (##unchecked-structure-ref
                                _%self338496%_
                                '3
                                '#f
                                '#f))
                              (_%key338864%_ _%slot338848%_)
                              (_%value338867%_ '#t)
                              (_%key338889%_
                               (let ((_%owner338881%_ _%h338861%_)
                                     (_%candidate338883%_ _%key338864%_))
                                 _%candidate338883%_))
                              (_%value338899%_
                               (let ((_%owner338891%_ _%h338861%_)
                                     (_%candidate338893%_ _%value338867%_))
                                 _%candidate338893%_)))
                         (##fast-call
                          __hash-put!
                          _%h338861%_
                          _%key338889%_
                          _%value338899%_)))
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self338496%_
                      _%$%g338705338812%_)))))
              (_%__kont345066345067%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-operands
                    _%self338496%_
                    _%stx338487%_)))))
          (let* ((_%__match345547345548%_
                  (lambda (_%$%e338708338748%_
                           _%$%hd338709338751%_
                           _%$%tl338710338753%_
                           _%$%e338711338756%_
                           _%$%hd338712338759%_
                           _%$%tl338713338761%_
                           _%$%e338714338764%_
                           _%$%hd338715338767%_
                           _%$%tl338716338769%_
                           _%$%e338717338772%_
                           _%$%hd338718338775%_
                           _%$%tl338719338777%_
                           _%$%e338720338780%_
                           _%$%hd338721338783%_
                           _%$%tl338722338785%_
                           _%$%e338723338788%_
                           _%$%hd338724338791%_
                           _%$%tl338725338793%_
                           _%$%e338726338796%_
                           _%$%hd338727338799%_
                           _%$%tl338728338801%_
                           _%$%e338729338804%_
                           _%$%hd338730338807%_
                           _%$%tl338731338809%_)
                    (let ((_%$%g338705338812%_ _%$%hd338730338807%_)
                          (_%$%g338706338813%_ _%$%hd338727338799%_)
                          (_%$%g338707338814%_ _%$%hd338718338775%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp346291
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g338707338814%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp346291))
                                'gxc#!mutator::t)
                               (let ((__tmp346292
                                      (##unchecked-structure-ref
                                       _%self338496%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338706338813%_
                                  __tmp346292)))
                          (_%__kont345064345065%_
                           _%$%g338705338812%_
                           _%$%g338706338813%_
                           _%$%g338707338814%_)
                          (_%__kont345066345067%_)))))
                 (_%__match345545345546%_
                  (lambda (_%$%e338708338748%_
                           _%$%hd338709338751%_
                           _%$%tl338710338753%_
                           _%$%e338711338756%_
                           _%$%hd338712338759%_
                           _%$%tl338713338761%_
                           _%$%e338714338764%_
                           _%$%hd338715338767%_
                           _%$%tl338716338769%_
                           _%$%e338717338772%_
                           _%$%hd338718338775%_
                           _%$%tl338719338777%_
                           _%$%e338720338780%_
                           _%$%hd338721338783%_
                           _%$%tl338722338785%_
                           _%$%e338723338788%_
                           _%$%hd338724338791%_
                           _%$%tl338725338793%_
                           _%$%e338726338796%_
                           _%$%hd338727338799%_
                           _%$%tl338728338801%_
                           _%$%e338729338804%_
                           _%$%hd338730338807%_
                           _%$%tl338731338809%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338731338809%_))
                        (_%__match345547345548%_
                         _%$%e338708338748%_
                         _%$%hd338709338751%_
                         _%$%tl338710338753%_
                         _%$%e338711338756%_
                         _%$%hd338712338759%_
                         _%$%tl338713338761%_
                         _%$%e338714338764%_
                         _%$%hd338715338767%_
                         _%$%tl338716338769%_
                         _%$%e338717338772%_
                         _%$%hd338718338775%_
                         _%$%tl338719338777%_
                         _%$%e338720338780%_
                         _%$%hd338721338783%_
                         _%$%tl338722338785%_
                         _%$%e338723338788%_
                         _%$%hd338724338791%_
                         _%$%tl338725338793%_
                         _%$%e338726338796%_
                         _%$%hd338727338799%_
                         _%$%tl338728338801%_
                         _%$%e338729338804%_
                         _%$%hd338730338807%_
                         _%$%tl338731338809%_)
                        (_%__kont345066345067%_))))
                 (_%__match345539345540%_
                  (lambda (_%$%e338708338748%_
                           _%$%hd338709338751%_
                           _%$%tl338710338753%_
                           _%$%e338711338756%_
                           _%$%hd338712338759%_
                           _%$%tl338713338761%_
                           _%$%e338714338764%_
                           _%$%hd338715338767%_
                           _%$%tl338716338769%_
                           _%$%e338717338772%_
                           _%$%hd338718338775%_
                           _%$%tl338719338777%_
                           _%$%e338720338780%_
                           _%$%hd338721338783%_
                           _%$%tl338722338785%_
                           _%$%e338723338788%_
                           _%$%hd338724338791%_
                           _%$%tl338725338793%_
                           _%$%e338726338796%_
                           _%$%hd338727338799%_
                           _%$%tl338728338801%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338722338785%_))
                        (let ((_%$%e338729338804%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338722338785%_))))
                          (let ((_%$%tl338731338809%_
                                 (##cdr _%$%e338729338804%_))
                                (_%$%hd338730338807%_
                                 (##car _%$%e338729338804%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338731338809%_))
                                (_%__match345547345548%_
                                 _%$%e338708338748%_
                                 _%$%hd338709338751%_
                                 _%$%tl338710338753%_
                                 _%$%e338711338756%_
                                 _%$%hd338712338759%_
                                 _%$%tl338713338761%_
                                 _%$%e338714338764%_
                                 _%$%hd338715338767%_
                                 _%$%tl338716338769%_
                                 _%$%e338717338772%_
                                 _%$%hd338718338775%_
                                 _%$%tl338719338777%_
                                 _%$%e338720338780%_
                                 _%$%hd338721338783%_
                                 _%$%tl338722338785%_
                                 _%$%e338723338788%_
                                 _%$%hd338724338791%_
                                 _%$%tl338725338793%_
                                 _%$%e338726338796%_
                                 _%$%hd338727338799%_
                                 _%$%tl338728338801%_
                                 _%$%e338729338804%_
                                 _%$%hd338730338807%_
                                 _%$%tl338731338809%_)
                                (_%__kont345066345067%_))))
                        (_%__kont345066345067%_))))
                 (_%__match345485345486%_
                  (lambda (_%$%e338684338906%_
                           _%$%hd338685338909%_
                           _%$%tl338686338911%_
                           _%$%e338687338914%_
                           _%$%hd338688338917%_
                           _%$%tl338689338919%_
                           _%$%e338690338922%_
                           _%$%hd338691338925%_
                           _%$%tl338692338927%_
                           _%$%e338693338930%_
                           _%$%hd338694338933%_
                           _%$%tl338695338935%_
                           _%$%e338696338938%_
                           _%$%hd338697338941%_
                           _%$%tl338698338943%_
                           _%$%e338699338946%_
                           _%$%hd338700338949%_
                           _%$%tl338701338951%_
                           _%$%e338702338954%_
                           _%$%hd338703338957%_
                           _%$%tl338704338959%_)
                    (let ((_%$%g338682338962%_ _%$%hd338703338957%_)
                          (_%$%g338683338963%_ _%$%hd338694338933%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp346293
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g338683338963%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp346293))
                                'gxc#!accessor::t)
                               (let ((__tmp346294
                                      (##unchecked-structure-ref
                                       _%self338496%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338682338962%_
                                  __tmp346294)))
                          (_%__kont345062345063%_
                           _%$%g338682338962%_
                           _%$%g338683338963%_)
                          (_%__kont345066345067%_)))))
                 (_%__match345483345484%_
                  (lambda (_%$%e338684338906%_
                           _%$%hd338685338909%_
                           _%$%tl338686338911%_
                           _%$%e338687338914%_
                           _%$%hd338688338917%_
                           _%$%tl338689338919%_
                           _%$%e338690338922%_
                           _%$%hd338691338925%_
                           _%$%tl338692338927%_
                           _%$%e338693338930%_
                           _%$%hd338694338933%_
                           _%$%tl338695338935%_
                           _%$%e338696338938%_
                           _%$%hd338697338941%_
                           _%$%tl338698338943%_
                           _%$%e338699338946%_
                           _%$%hd338700338949%_
                           _%$%tl338701338951%_
                           _%$%e338702338954%_
                           _%$%hd338703338957%_
                           _%$%tl338704338959%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338698338943%_))
                        (_%__match345485345486%_
                         _%$%e338684338906%_
                         _%$%hd338685338909%_
                         _%$%tl338686338911%_
                         _%$%e338687338914%_
                         _%$%hd338688338917%_
                         _%$%tl338689338919%_
                         _%$%e338690338922%_
                         _%$%hd338691338925%_
                         _%$%tl338692338927%_
                         _%$%e338693338930%_
                         _%$%hd338694338933%_
                         _%$%tl338695338935%_
                         _%$%e338696338938%_
                         _%$%hd338697338941%_
                         _%$%tl338698338943%_
                         _%$%e338699338946%_
                         _%$%hd338700338949%_
                         _%$%tl338701338951%_
                         _%$%e338702338954%_
                         _%$%hd338703338957%_
                         _%$%tl338704338959%_)
                        (_%__match345539345540%_
                         _%$%e338684338906%_
                         _%$%hd338685338909%_
                         _%$%tl338686338911%_
                         _%$%e338687338914%_
                         _%$%hd338688338917%_
                         _%$%tl338689338919%_
                         _%$%e338690338922%_
                         _%$%hd338691338925%_
                         _%$%tl338692338927%_
                         _%$%e338693338930%_
                         _%$%hd338694338933%_
                         _%$%tl338695338935%_
                         _%$%e338696338938%_
                         _%$%hd338697338941%_
                         _%$%tl338698338943%_
                         _%$%e338699338946%_
                         _%$%hd338700338949%_
                         _%$%tl338701338951%_
                         _%$%e338702338954%_
                         _%$%hd338703338957%_
                         _%$%tl338704338959%_))))
                 (_%__match345429345430%_
                  (lambda (_%$%e338649339050%_
                           _%$%hd338650339053%_
                           _%$%tl338651339055%_
                           _%$%e338652339058%_
                           _%$%hd338653339061%_
                           _%$%tl338654339063%_
                           _%$%e338655339066%_
                           _%$%hd338656339069%_
                           _%$%tl338657339071%_
                           _%$%e338658339074%_
                           _%$%hd338659339077%_
                           _%$%tl338660339079%_
                           _%$%e338661339082%_
                           _%$%hd338662339085%_
                           _%$%tl338663339087%_
                           _%$%e338664339090%_
                           _%$%hd338665339093%_
                           _%$%tl338666339095%_
                           _%$%e338667339098%_
                           _%$%hd338668339101%_
                           _%$%tl338669339103%_
                           _%$%e338670339106%_
                           _%$%hd338671339109%_
                           _%$%tl338672339111%_
                           _%$%e338673339114%_
                           _%$%hd338674339117%_
                           _%$%tl338675339119%_
                           _%$%e338676339122%_
                           _%$%hd338677339125%_
                           _%$%tl338678339127%_
                           _%$%e338679339130%_
                           _%$%hd338680339133%_
                           _%$%tl338681339135%_)
                    (let ((_%$%g338645339138%_ _%$%hd338680339133%_)
                          (_%$%g338646339139%_ _%$%hd338677339125%_)
                          (_%$%g338647339140%_ _%$%hd338668339101%_)
                          (_%$%g338648339141%_ _%$%hd338659339077%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338648339141%_
                                      'slot-set!))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338648339141%_
                                      'unchecked-slot-set!)))
                               (let ((__tmp346295
                                      (##unchecked-structure-ref
                                       _%self338496%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338647339140%_
                                  __tmp346295)))
                          (_%__kont345060345061%_
                           _%$%g338645339138%_
                           _%$%g338646339139%_
                           _%$%g338647339140%_
                           _%$%g338648339141%_)
                          (_%__kont345066345067%_)))))
                 (_%__match345421345422%_
                  (lambda (_%$%e338649339050%_
                           _%$%hd338650339053%_
                           _%$%tl338651339055%_
                           _%$%e338652339058%_
                           _%$%hd338653339061%_
                           _%$%tl338654339063%_
                           _%$%e338655339066%_
                           _%$%hd338656339069%_
                           _%$%tl338657339071%_
                           _%$%e338658339074%_
                           _%$%hd338659339077%_
                           _%$%tl338660339079%_
                           _%$%e338661339082%_
                           _%$%hd338662339085%_
                           _%$%tl338663339087%_
                           _%$%e338664339090%_
                           _%$%hd338665339093%_
                           _%$%tl338666339095%_
                           _%$%e338667339098%_
                           _%$%hd338668339101%_
                           _%$%tl338669339103%_
                           _%$%e338670339106%_
                           _%$%hd338671339109%_
                           _%$%tl338672339111%_
                           _%$%e338673339114%_
                           _%$%hd338674339117%_
                           _%$%tl338675339119%_
                           _%$%e338676339122%_
                           _%$%hd338677339125%_
                           _%$%tl338678339127%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338672339111%_))
                        (let ((_%$%e338679339130%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338672339111%_))))
                          (let ((_%$%tl338681339135%_
                                 (##cdr _%$%e338679339130%_))
                                (_%$%hd338680339133%_
                                 (##car _%$%e338679339130%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338681339135%_))
                                (_%__match345429345430%_
                                 _%$%e338649339050%_
                                 _%$%hd338650339053%_
                                 _%$%tl338651339055%_
                                 _%$%e338652339058%_
                                 _%$%hd338653339061%_
                                 _%$%tl338654339063%_
                                 _%$%e338655339066%_
                                 _%$%hd338656339069%_
                                 _%$%tl338657339071%_
                                 _%$%e338658339074%_
                                 _%$%hd338659339077%_
                                 _%$%tl338660339079%_
                                 _%$%e338661339082%_
                                 _%$%hd338662339085%_
                                 _%$%tl338663339087%_
                                 _%$%e338664339090%_
                                 _%$%hd338665339093%_
                                 _%$%tl338666339095%_
                                 _%$%e338667339098%_
                                 _%$%hd338668339101%_
                                 _%$%tl338669339103%_
                                 _%$%e338670339106%_
                                 _%$%hd338671339109%_
                                 _%$%tl338672339111%_
                                 _%$%e338673339114%_
                                 _%$%hd338674339117%_
                                 _%$%tl338675339119%_
                                 _%$%e338676339122%_
                                 _%$%hd338677339125%_
                                 _%$%tl338678339127%_
                                 _%$%e338679339130%_
                                 _%$%hd338680339133%_
                                 _%$%tl338681339135%_)
                                (_%__kont345066345067%_))))
                        (_%__match345545345546%_
                         _%$%e338649339050%_
                         _%$%hd338650339053%_
                         _%$%tl338651339055%_
                         _%$%e338652339058%_
                         _%$%hd338653339061%_
                         _%$%tl338654339063%_
                         _%$%e338655339066%_
                         _%$%hd338656339069%_
                         _%$%tl338657339071%_
                         _%$%e338658339074%_
                         _%$%hd338659339077%_
                         _%$%tl338660339079%_
                         _%$%e338661339082%_
                         _%$%hd338662339085%_
                         _%$%tl338663339087%_
                         _%$%e338664339090%_
                         _%$%hd338665339093%_
                         _%$%tl338666339095%_
                         _%$%e338667339098%_
                         _%$%hd338668339101%_
                         _%$%tl338669339103%_
                         _%$%e338670339106%_
                         _%$%hd338671339109%_
                         _%$%tl338672339111%_))))
                 (_%__match345343345344%_
                  (lambda (_%$%e338615339227%_
                           _%$%hd338616339230%_
                           _%$%tl338617339232%_
                           _%$%e338618339235%_
                           _%$%hd338619339238%_
                           _%$%tl338620339240%_
                           _%$%e338621339243%_
                           _%$%hd338622339246%_
                           _%$%tl338623339248%_
                           _%$%e338624339251%_
                           _%$%hd338625339254%_
                           _%$%tl338626339256%_
                           _%$%e338627339259%_
                           _%$%hd338628339262%_
                           _%$%tl338629339264%_
                           _%$%e338630339267%_
                           _%$%hd338631339270%_
                           _%$%tl338632339272%_
                           _%$%e338633339275%_
                           _%$%hd338634339278%_
                           _%$%tl338635339280%_
                           _%$%e338636339283%_
                           _%$%hd338637339286%_
                           _%$%tl338638339288%_
                           _%$%e338639339291%_
                           _%$%hd338640339294%_
                           _%$%tl338641339296%_
                           _%$%e338642339299%_
                           _%$%hd338643339302%_
                           _%$%tl338644339304%_)
                    (let ((_%$%g338612339307%_ _%$%hd338643339302%_)
                          (_%$%g338613339308%_ _%$%hd338634339278%_)
                          (_%$%g338614339309%_ _%$%hd338625339254%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338614339309%_
                                      'slot-ref))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338614339309%_
                                      'unchecked-slot-ref)))
                               (let ((__tmp346296
                                      (##unchecked-structure-ref
                                       _%self338496%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338613339308%_
                                  __tmp346296)))
                          (_%__kont345058345059%_
                           _%$%g338612339307%_
                           _%$%g338613339308%_
                           _%$%g338614339309%_)
                          (_%__match345547345548%_
                           _%$%e338615339227%_
                           _%$%hd338616339230%_
                           _%$%tl338617339232%_
                           _%$%e338618339235%_
                           _%$%hd338619339238%_
                           _%$%tl338620339240%_
                           _%$%e338621339243%_
                           _%$%hd338622339246%_
                           _%$%tl338623339248%_
                           _%$%e338624339251%_
                           _%$%hd338625339254%_
                           _%$%tl338626339256%_
                           _%$%e338627339259%_
                           _%$%hd338628339262%_
                           _%$%tl338629339264%_
                           _%$%e338630339267%_
                           _%$%hd338631339270%_
                           _%$%tl338632339272%_
                           _%$%e338633339275%_
                           _%$%hd338634339278%_
                           _%$%tl338635339280%_
                           _%$%e338636339283%_
                           _%$%hd338637339286%_
                           _%$%tl338638339288%_)))))
                 (_%__match345341345342%_
                  (lambda (_%$%e338615339227%_
                           _%$%hd338616339230%_
                           _%$%tl338617339232%_
                           _%$%e338618339235%_
                           _%$%hd338619339238%_
                           _%$%tl338620339240%_
                           _%$%e338621339243%_
                           _%$%hd338622339246%_
                           _%$%tl338623339248%_
                           _%$%e338624339251%_
                           _%$%hd338625339254%_
                           _%$%tl338626339256%_
                           _%$%e338627339259%_
                           _%$%hd338628339262%_
                           _%$%tl338629339264%_
                           _%$%e338630339267%_
                           _%$%hd338631339270%_
                           _%$%tl338632339272%_
                           _%$%e338633339275%_
                           _%$%hd338634339278%_
                           _%$%tl338635339280%_
                           _%$%e338636339283%_
                           _%$%hd338637339286%_
                           _%$%tl338638339288%_
                           _%$%e338639339291%_
                           _%$%hd338640339294%_
                           _%$%tl338641339296%_
                           _%$%e338642339299%_
                           _%$%hd338643339302%_
                           _%$%tl338644339304%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338638339288%_))
                        (_%__match345343345344%_
                         _%$%e338615339227%_
                         _%$%hd338616339230%_
                         _%$%tl338617339232%_
                         _%$%e338618339235%_
                         _%$%hd338619339238%_
                         _%$%tl338620339240%_
                         _%$%e338621339243%_
                         _%$%hd338622339246%_
                         _%$%tl338623339248%_
                         _%$%e338624339251%_
                         _%$%hd338625339254%_
                         _%$%tl338626339256%_
                         _%$%e338627339259%_
                         _%$%hd338628339262%_
                         _%$%tl338629339264%_
                         _%$%e338630339267%_
                         _%$%hd338631339270%_
                         _%$%tl338632339272%_
                         _%$%e338633339275%_
                         _%$%hd338634339278%_
                         _%$%tl338635339280%_
                         _%$%e338636339283%_
                         _%$%hd338637339286%_
                         _%$%tl338638339288%_
                         _%$%e338639339291%_
                         _%$%hd338640339294%_
                         _%$%tl338641339296%_
                         _%$%e338642339299%_
                         _%$%hd338643339302%_
                         _%$%tl338644339304%_)
                        (_%__match345421345422%_
                         _%$%e338615339227%_
                         _%$%hd338616339230%_
                         _%$%tl338617339232%_
                         _%$%e338618339235%_
                         _%$%hd338619339238%_
                         _%$%tl338620339240%_
                         _%$%e338621339243%_
                         _%$%hd338622339246%_
                         _%$%tl338623339248%_
                         _%$%e338624339251%_
                         _%$%hd338625339254%_
                         _%$%tl338626339256%_
                         _%$%e338627339259%_
                         _%$%hd338628339262%_
                         _%$%tl338629339264%_
                         _%$%e338630339267%_
                         _%$%hd338631339270%_
                         _%$%tl338632339272%_
                         _%$%e338633339275%_
                         _%$%hd338634339278%_
                         _%$%tl338635339280%_
                         _%$%e338636339283%_
                         _%$%hd338637339286%_
                         _%$%tl338638339288%_
                         _%$%e338639339291%_
                         _%$%hd338640339294%_
                         _%$%tl338641339296%_
                         _%$%e338642339299%_
                         _%$%hd338643339302%_
                         _%$%tl338644339304%_))))
                 (_%__match345331345332%_
                  (lambda (_%$%e338615339227%_
                           _%$%hd338616339230%_
                           _%$%tl338617339232%_
                           _%$%e338618339235%_
                           _%$%hd338619339238%_
                           _%$%tl338620339240%_
                           _%$%e338621339243%_
                           _%$%hd338622339246%_
                           _%$%tl338623339248%_
                           _%$%e338624339251%_
                           _%$%hd338625339254%_
                           _%$%tl338626339256%_
                           _%$%e338627339259%_
                           _%$%hd338628339262%_
                           _%$%tl338629339264%_
                           _%$%e338630339267%_
                           _%$%hd338631339270%_
                           _%$%tl338632339272%_
                           _%$%e338633339275%_
                           _%$%hd338634339278%_
                           _%$%tl338635339280%_
                           _%$%e338636339283%_
                           _%$%hd338637339286%_
                           _%$%tl338638339288%_
                           _%$%e338639339291%_
                           _%$%hd338640339294%_
                           _%$%tl338641339296%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd338640339294%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338641339296%_))
                            (let ((_%$%e338642339299%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338641339296%_))))
                              (let ((_%$%tl338644339304%_
                                     (##cdr _%$%e338642339299%_))
                                    (_%$%hd338643339302%_
                                     (##car _%$%e338642339299%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338644339304%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl338638339288%_))
                                        (_%__match345343345344%_
                                         _%$%e338615339227%_
                                         _%$%hd338616339230%_
                                         _%$%tl338617339232%_
                                         _%$%e338618339235%_
                                         _%$%hd338619339238%_
                                         _%$%tl338620339240%_
                                         _%$%e338621339243%_
                                         _%$%hd338622339246%_
                                         _%$%tl338623339248%_
                                         _%$%e338624339251%_
                                         _%$%hd338625339254%_
                                         _%$%tl338626339256%_
                                         _%$%e338627339259%_
                                         _%$%hd338628339262%_
                                         _%$%tl338629339264%_
                                         _%$%e338630339267%_
                                         _%$%hd338631339270%_
                                         _%$%tl338632339272%_
                                         _%$%e338633339275%_
                                         _%$%hd338634339278%_
                                         _%$%tl338635339280%_
                                         _%$%e338636339283%_
                                         _%$%hd338637339286%_
                                         _%$%tl338638339288%_
                                         _%$%e338639339291%_
                                         _%$%hd338640339294%_
                                         _%$%tl338641339296%_
                                         _%$%e338642339299%_
                                         _%$%hd338643339302%_
                                         _%$%tl338644339304%_)
                                        (_%__match345421345422%_
                                         _%$%e338615339227%_
                                         _%$%hd338616339230%_
                                         _%$%tl338617339232%_
                                         _%$%e338618339235%_
                                         _%$%hd338619339238%_
                                         _%$%tl338620339240%_
                                         _%$%e338621339243%_
                                         _%$%hd338622339246%_
                                         _%$%tl338623339248%_
                                         _%$%e338624339251%_
                                         _%$%hd338625339254%_
                                         _%$%tl338626339256%_
                                         _%$%e338627339259%_
                                         _%$%hd338628339262%_
                                         _%$%tl338629339264%_
                                         _%$%e338630339267%_
                                         _%$%hd338631339270%_
                                         _%$%tl338632339272%_
                                         _%$%e338633339275%_
                                         _%$%hd338634339278%_
                                         _%$%tl338635339280%_
                                         _%$%e338636339283%_
                                         _%$%hd338637339286%_
                                         _%$%tl338638339288%_
                                         _%$%e338639339291%_
                                         _%$%hd338640339294%_
                                         _%$%tl338641339296%_
                                         _%$%e338642339299%_
                                         _%$%hd338643339302%_
                                         _%$%tl338644339304%_))
                                    (_%__match345545345546%_
                                     _%$%e338615339227%_
                                     _%$%hd338616339230%_
                                     _%$%tl338617339232%_
                                     _%$%e338618339235%_
                                     _%$%hd338619339238%_
                                     _%$%tl338620339240%_
                                     _%$%e338621339243%_
                                     _%$%hd338622339246%_
                                     _%$%tl338623339248%_
                                     _%$%e338624339251%_
                                     _%$%hd338625339254%_
                                     _%$%tl338626339256%_
                                     _%$%e338627339259%_
                                     _%$%hd338628339262%_
                                     _%$%tl338629339264%_
                                     _%$%e338630339267%_
                                     _%$%hd338631339270%_
                                     _%$%tl338632339272%_
                                     _%$%e338633339275%_
                                     _%$%hd338634339278%_
                                     _%$%tl338635339280%_
                                     _%$%e338636339283%_
                                     _%$%hd338637339286%_
                                     _%$%tl338638339288%_))))
                            (_%__match345545345546%_
                             _%$%e338615339227%_
                             _%$%hd338616339230%_
                             _%$%tl338617339232%_
                             _%$%e338618339235%_
                             _%$%hd338619339238%_
                             _%$%tl338620339240%_
                             _%$%e338621339243%_
                             _%$%hd338622339246%_
                             _%$%tl338623339248%_
                             _%$%e338624339251%_
                             _%$%hd338625339254%_
                             _%$%tl338626339256%_
                             _%$%e338627339259%_
                             _%$%hd338628339262%_
                             _%$%tl338629339264%_
                             _%$%e338630339267%_
                             _%$%hd338631339270%_
                             _%$%tl338632339272%_
                             _%$%e338633339275%_
                             _%$%hd338634339278%_
                             _%$%tl338635339280%_
                             _%$%e338636339283%_
                             _%$%hd338637339286%_
                             _%$%tl338638339288%_))
                        (_%__match345545345546%_
                         _%$%e338615339227%_
                         _%$%hd338616339230%_
                         _%$%tl338617339232%_
                         _%$%e338618339235%_
                         _%$%hd338619339238%_
                         _%$%tl338620339240%_
                         _%$%e338621339243%_
                         _%$%hd338622339246%_
                         _%$%tl338623339248%_
                         _%$%e338624339251%_
                         _%$%hd338625339254%_
                         _%$%tl338626339256%_
                         _%$%e338627339259%_
                         _%$%hd338628339262%_
                         _%$%tl338629339264%_
                         _%$%e338630339267%_
                         _%$%hd338631339270%_
                         _%$%tl338632339272%_
                         _%$%e338633339275%_
                         _%$%hd338634339278%_
                         _%$%tl338635339280%_
                         _%$%e338636339283%_
                         _%$%hd338637339286%_
                         _%$%tl338638339288%_))))
                 (_%__match345263345264%_
                  (lambda (_%$%e338564339392%_
                           _%$%hd338565339395%_
                           _%$%tl338566339397%_
                           _%$%e338567339400%_
                           _%$%hd338568339403%_
                           _%$%tl338569339405%_
                           _%$%e338570339408%_
                           _%$%hd338571339411%_
                           _%$%tl338572339413%_
                           _%$%e338573339416%_
                           _%$%hd338574339419%_
                           _%$%tl338575339421%_
                           _%$%e338576339424%_
                           _%$%hd338577339427%_
                           _%$%tl338578339429%_
                           _%$%e338579339432%_
                           _%$%hd338580339435%_
                           _%$%tl338581339437%_
                           _%$%e338582339440%_
                           _%$%hd338583339443%_
                           _%$%tl338584339445%_
                           _%$%e338585339448%_
                           _%$%hd338586339451%_
                           _%$%tl338587339453%_
                           _%$%e338588339456%_
                           _%$%hd338589339459%_
                           _%$%tl338590339461%_
                           _%$%e338591339464%_
                           _%$%hd338592339467%_
                           _%$%tl338593339469%_
                           _%$%e338594339472%_
                           _%$%hd338595339475%_
                           _%$%tl338596339477%_
                           _%$%e338597339480%_
                           _%$%hd338598339483%_
                           _%$%tl338599339485%_
                           _%$%e338600339488%_
                           _%$%hd338601339491%_
                           _%$%tl338602339493%_
                           _%__splice345056345057%_
                           _%$%target338603339496%_
                           _%$%tl338605339498%_)
                    (letrec ((_%$%loop338606339501%_
                              (lambda (_%$%hd338604339504%_
                                       _%$%args338610339506%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd338604339504%_))
                                    (let ((_%$%e338607339508%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd338604339504%_))))
                                      (let ((_%$%lp-tl338609339513%_
                                             (##cdr _%$%e338607339508%_))
                                            (_%$%lp-hd338608339511%_
                                             (##car _%$%e338607339508%_)))
                                        (let ((__tmp346297
                                               (cons _%$%lp-hd338608339511%_
                                                     _%$%args338610339506%_)))
                                          (declare (not safe))
                                          (_%$%loop338606339501%_
                                           _%$%lp-tl338609339513%_
                                           __tmp346297))))
                                    (let ((_%$%args338611339516%_
                                           (reverse _%$%args338610339506%_)))
                                      (let ((_%$%g338559339518%_
                                             _%$%args338611339516%_)
                                            (_%$%g338560339519%_
                                             _%$%hd338601339491%_)
                                            (_%$%g338561339520%_
                                             _%$%hd338592339467%_)
                                            (_%$%g338562339521%_
                                             _%$%hd338583339443%_)
                                            (_%$%g338563339522%_
                                             _%$%hd338574339419%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338563339522%_
                                                    'apply))
                                                 (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338562339521%_
                                                    'call-method))
                                                 (let ((__tmp346298
                                                        (##unchecked-structure-ref
                                                         _%self338496%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g338561339520%_
                                                    __tmp346298)))
                                            (_%__kont345054345055%_
                                             _%$%g338559339518%_
                                             _%$%g338560339519%_
                                             _%$%g338561339520%_
                                             _%$%g338562339521%_
                                             _%$%g338563339522%_)
                                            (_%__kont345066345067%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop338606339501%_
                         _%$%target338603339496%_
                         '())))))
                 (_%__match345221345222%_
                  (lambda (_%$%e338564339392%_
                           _%$%hd338565339395%_
                           _%$%tl338566339397%_
                           _%$%e338567339400%_
                           _%$%hd338568339403%_
                           _%$%tl338569339405%_
                           _%$%e338570339408%_
                           _%$%hd338571339411%_
                           _%$%tl338572339413%_
                           _%$%e338573339416%_
                           _%$%hd338574339419%_
                           _%$%tl338575339421%_
                           _%$%e338576339424%_
                           _%$%hd338577339427%_
                           _%$%tl338578339429%_
                           _%$%e338579339432%_
                           _%$%hd338580339435%_
                           _%$%tl338581339437%_
                           _%$%e338582339440%_
                           _%$%hd338583339443%_
                           _%$%tl338584339445%_
                           _%$%e338585339448%_
                           _%$%hd338586339451%_
                           _%$%tl338587339453%_
                           _%$%e338588339456%_
                           _%$%hd338589339459%_
                           _%$%tl338590339461%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd338589339459%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338590339461%_))
                            (let ((_%$%e338591339464%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338590339461%_))))
                              (let ((_%$%tl338593339469%_
                                     (##cdr _%$%e338591339464%_))
                                    (_%$%hd338592339467%_
                                     (##car _%$%e338591339464%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338593339469%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl338587339453%_))
                                        (let ((_%$%e338594339472%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl338587339453%_))))
                                          (let ((_%$%tl338596339477%_
                                                 (##cdr _%$%e338594339472%_))
                                                (_%$%hd338595339475%_
                                                 (##car _%$%e338594339472%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd338595339475%_))
                                                (let ((_%$%e338597339480%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd338595339475%_))))
                                                  (let ((_%$%tl338599339485%_
                                                         (##cdr _%$%e338597339480%_))
                                                        (_%$%hd338598339483%_
                                                         (##car _%$%e338597339480%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd338598339483%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd338598339483%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl338599339485%_))
                        (let ((_%$%e338600339488%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338599339485%_))))
                          (let ((_%$%tl338602339493%_
                                 (##cdr _%$%e338600339488%_))
                                (_%$%hd338601339491%_
                                 (##car _%$%e338600339488%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338602339493%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl338596339477%_))
                                    (let ((_%__splice345056345057%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl338596339477%_
                                              '0))))
                                      (let ((_%$%tl338605339498%_
                                             (##vector-ref
                                              _%__splice345056345057%_
                                              '1))
                                            (_%$%target338603339496%_
                                             (##vector-ref
                                              _%__splice345056345057%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl338605339498%_))
                                            (_%__match345263345264%_
                                             _%$%e338564339392%_
                                             _%$%hd338565339395%_
                                             _%$%tl338566339397%_
                                             _%$%e338567339400%_
                                             _%$%hd338568339403%_
                                             _%$%tl338569339405%_
                                             _%$%e338570339408%_
                                             _%$%hd338571339411%_
                                             _%$%tl338572339413%_
                                             _%$%e338573339416%_
                                             _%$%hd338574339419%_
                                             _%$%tl338575339421%_
                                             _%$%e338576339424%_
                                             _%$%hd338577339427%_
                                             _%$%tl338578339429%_
                                             _%$%e338579339432%_
                                             _%$%hd338580339435%_
                                             _%$%tl338581339437%_
                                             _%$%e338582339440%_
                                             _%$%hd338583339443%_
                                             _%$%tl338584339445%_
                                             _%$%e338585339448%_
                                             _%$%hd338586339451%_
                                             _%$%tl338587339453%_
                                             _%$%e338588339456%_
                                             _%$%hd338589339459%_
                                             _%$%tl338590339461%_
                                             _%$%e338591339464%_
                                             _%$%hd338592339467%_
                                             _%$%tl338593339469%_
                                             _%$%e338594339472%_
                                             _%$%hd338595339475%_
                                             _%$%tl338596339477%_
                                             _%$%e338597339480%_
                                             _%$%hd338598339483%_
                                             _%$%tl338599339485%_
                                             _%$%e338600339488%_
                                             _%$%hd338601339491%_
                                             _%$%tl338602339493%_
                                             _%__splice345056345057%_
                                             _%$%target338603339496%_
                                             _%$%tl338605339498%_)
                                            (_%__kont345066345067%_))))
                                    (_%__kont345066345067%_))
                                (_%__kont345066345067%_))))
                        (_%__kont345066345067%_))
                    (_%__kont345066345067%_))
                (_%__kont345066345067%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345066345067%_))))
                                        (_%__match345545345546%_
                                         _%$%e338564339392%_
                                         _%$%hd338565339395%_
                                         _%$%tl338566339397%_
                                         _%$%e338567339400%_
                                         _%$%hd338568339403%_
                                         _%$%tl338569339405%_
                                         _%$%e338570339408%_
                                         _%$%hd338571339411%_
                                         _%$%tl338572339413%_
                                         _%$%e338573339416%_
                                         _%$%hd338574339419%_
                                         _%$%tl338575339421%_
                                         _%$%e338576339424%_
                                         _%$%hd338577339427%_
                                         _%$%tl338578339429%_
                                         _%$%e338579339432%_
                                         _%$%hd338580339435%_
                                         _%$%tl338581339437%_
                                         _%$%e338582339440%_
                                         _%$%hd338583339443%_
                                         _%$%tl338584339445%_
                                         _%$%e338585339448%_
                                         _%$%hd338586339451%_
                                         _%$%tl338587339453%_))
                                    (_%__match345545345546%_
                                     _%$%e338564339392%_
                                     _%$%hd338565339395%_
                                     _%$%tl338566339397%_
                                     _%$%e338567339400%_
                                     _%$%hd338568339403%_
                                     _%$%tl338569339405%_
                                     _%$%e338570339408%_
                                     _%$%hd338571339411%_
                                     _%$%tl338572339413%_
                                     _%$%e338573339416%_
                                     _%$%hd338574339419%_
                                     _%$%tl338575339421%_
                                     _%$%e338576339424%_
                                     _%$%hd338577339427%_
                                     _%$%tl338578339429%_
                                     _%$%e338579339432%_
                                     _%$%hd338580339435%_
                                     _%$%tl338581339437%_
                                     _%$%e338582339440%_
                                     _%$%hd338583339443%_
                                     _%$%tl338584339445%_
                                     _%$%e338585339448%_
                                     _%$%hd338586339451%_
                                     _%$%tl338587339453%_))))
                            (_%__match345545345546%_
                             _%$%e338564339392%_
                             _%$%hd338565339395%_
                             _%$%tl338566339397%_
                             _%$%e338567339400%_
                             _%$%hd338568339403%_
                             _%$%tl338569339405%_
                             _%$%e338570339408%_
                             _%$%hd338571339411%_
                             _%$%tl338572339413%_
                             _%$%e338573339416%_
                             _%$%hd338574339419%_
                             _%$%tl338575339421%_
                             _%$%e338576339424%_
                             _%$%hd338577339427%_
                             _%$%tl338578339429%_
                             _%$%e338579339432%_
                             _%$%hd338580339435%_
                             _%$%tl338581339437%_
                             _%$%e338582339440%_
                             _%$%hd338583339443%_
                             _%$%tl338584339445%_
                             _%$%e338585339448%_
                             _%$%hd338586339451%_
                             _%$%tl338587339453%_))
                        (_%__match345331345332%_
                         _%$%e338564339392%_
                         _%$%hd338565339395%_
                         _%$%tl338566339397%_
                         _%$%e338567339400%_
                         _%$%hd338568339403%_
                         _%$%tl338569339405%_
                         _%$%e338570339408%_
                         _%$%hd338571339411%_
                         _%$%tl338572339413%_
                         _%$%e338573339416%_
                         _%$%hd338574339419%_
                         _%$%tl338575339421%_
                         _%$%e338576339424%_
                         _%$%hd338577339427%_
                         _%$%tl338578339429%_
                         _%$%e338579339432%_
                         _%$%hd338580339435%_
                         _%$%tl338581339437%_
                         _%$%e338582339440%_
                         _%$%hd338583339443%_
                         _%$%tl338584339445%_
                         _%$%e338585339448%_
                         _%$%hd338586339451%_
                         _%$%tl338587339453%_
                         _%$%e338588339456%_
                         _%$%hd338589339459%_
                         _%$%tl338590339461%_))))
                 (_%__match345153345154%_
                  (lambda (_%$%e338520339625%_
                           _%$%hd338521339628%_
                           _%$%tl338522339630%_
                           _%$%e338523339633%_
                           _%$%hd338524339636%_
                           _%$%tl338525339638%_
                           _%$%e338526339641%_
                           _%$%hd338527339644%_
                           _%$%tl338528339646%_
                           _%$%e338529339649%_
                           _%$%hd338530339652%_
                           _%$%tl338531339654%_
                           _%$%e338532339657%_
                           _%$%hd338533339660%_
                           _%$%tl338534339662%_
                           _%$%e338535339665%_
                           _%$%hd338536339668%_
                           _%$%tl338537339670%_
                           _%$%e338538339673%_
                           _%$%hd338539339676%_
                           _%$%tl338540339678%_
                           _%$%e338541339681%_
                           _%$%hd338542339684%_
                           _%$%tl338543339686%_
                           _%$%e338544339689%_
                           _%$%hd338545339692%_
                           _%$%tl338546339694%_
                           _%$%e338547339697%_
                           _%$%hd338548339700%_
                           _%$%tl338549339702%_
                           _%__splice345052345053%_
                           _%$%target338550339705%_
                           _%$%tl338552339707%_)
                    (letrec ((_%$%loop338553339710%_
                              (lambda (_%$%hd338551339713%_
                                       _%$%args338557339715%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd338551339713%_))
                                    (let ((_%$%e338554339717%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd338551339713%_))))
                                      (let ((_%$%lp-tl338556339722%_
                                             (##cdr _%$%e338554339717%_))
                                            (_%$%lp-hd338555339720%_
                                             (##car _%$%e338554339717%_)))
                                        (let ((__tmp346299
                                               (cons _%$%lp-hd338555339720%_
                                                     _%$%args338557339715%_)))
                                          (declare (not safe))
                                          (_%$%loop338553339710%_
                                           _%$%lp-tl338556339722%_
                                           __tmp346299))))
                                    (let ((_%$%args338558339725%_
                                           (reverse _%$%args338557339715%_)))
                                      (let ((_%$%g338516339727%_
                                             _%$%args338558339725%_)
                                            (_%$%g338517339728%_
                                             _%$%hd338548339700%_)
                                            (_%$%g338518339729%_
                                             _%$%hd338539339676%_)
                                            (_%$%g338519339730%_
                                             _%$%hd338530339652%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338519339730%_
                                                    'call-method))
                                                 (let ((__tmp346300
                                                        (##unchecked-structure-ref
                                                         _%self338496%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g338518339729%_
                                                    __tmp346300)))
                                            (_%__kont345050345051%_
                                             _%$%g338516339727%_
                                             _%$%g338517339728%_
                                             _%$%g338518339729%_
                                             _%$%g338519339730%_)
                                            (_%__match345341345342%_
                                             _%$%e338520339625%_
                                             _%$%hd338521339628%_
                                             _%$%tl338522339630%_
                                             _%$%e338523339633%_
                                             _%$%hd338524339636%_
                                             _%$%tl338525339638%_
                                             _%$%e338526339641%_
                                             _%$%hd338527339644%_
                                             _%$%tl338528339646%_
                                             _%$%e338529339649%_
                                             _%$%hd338530339652%_
                                             _%$%tl338531339654%_
                                             _%$%e338532339657%_
                                             _%$%hd338533339660%_
                                             _%$%tl338534339662%_
                                             _%$%e338535339665%_
                                             _%$%hd338536339668%_
                                             _%$%tl338537339670%_
                                             _%$%e338538339673%_
                                             _%$%hd338539339676%_
                                             _%$%tl338540339678%_
                                             _%$%e338541339681%_
                                             _%$%hd338542339684%_
                                             _%$%tl338543339686%_
                                             _%$%e338544339689%_
                                             _%$%hd338545339692%_
                                             _%$%tl338546339694%_
                                             _%$%e338547339697%_
                                             _%$%hd338548339700%_
                                             _%$%tl338549339702%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop338553339710%_
                         _%$%target338550339705%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx345048345049%_))
                (let ((_%$%e338520339625%_
                       (let () (##fast-call gx#stx-e _%__stx345048345049%_))))
                  (let ((_%$%tl338522339630%_ (##cdr _%$%e338520339625%_))
                        (_%$%hd338521339628%_ (##car _%$%e338520339625%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338522339630%_))
                        (let ((_%$%e338523339633%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338522339630%_))))
                          (let ((_%$%tl338525339638%_
                                 (##cdr _%$%e338523339633%_))
                                (_%$%hd338524339636%_
                                 (##car _%$%e338523339633%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd338524339636%_))
                                (let ((_%$%e338526339641%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd338524339636%_))))
                                  (let ((_%$%tl338528339646%_
                                         (##cdr _%$%e338526339641%_))
                                        (_%$%hd338527339644%_
                                         (##car _%$%e338526339641%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd338527339644%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd338527339644%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl338528339646%_))
                                                (let ((_%$%e338529339649%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl338528339646%_))))
                                                  (let ((_%$%tl338531339654%_
                                                         (##cdr _%$%e338529339649%_))
                                                        (_%$%hd338530339652%_
                                                         (##car _%$%e338529339649%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl338531339654%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl338525339638%_))
                                                            (let ((_%$%e338532339657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl338525339638%_))))
                      (let ((_%$%tl338534339662%_ (##cdr _%$%e338532339657%_))
                            (_%$%hd338533339660%_ (##car _%$%e338532339657%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd338533339660%_))
                            (let ((_%$%e338535339665%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd338533339660%_))))
                              (let ((_%$%tl338537339670%_
                                     (##cdr _%$%e338535339665%_))
                                    (_%$%hd338536339668%_
                                     (##car _%$%e338535339665%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd338536339668%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd338536339668%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl338537339670%_))
                                            (let ((_%$%e338538339673%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl338537339670%_))))
                                              (let ((_%$%tl338540339678%_
                                                     (##cdr _%$%e338538339673%_))
                                                    (_%$%hd338539339676%_
                                                     (##car _%$%e338538339673%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl338540339678%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl338534339662%_))
                                                        (let ((_%$%e338541339681%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl338534339662%_))))
                  (let ((_%$%tl338543339686%_ (##cdr _%$%e338541339681%_))
                        (_%$%hd338542339684%_ (##car _%$%e338541339681%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd338542339684%_))
                        (let ((_%$%e338544339689%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd338542339684%_))))
                          (let ((_%$%tl338546339694%_
                                 (##cdr _%$%e338544339689%_))
                                (_%$%hd338545339692%_
                                 (##car _%$%e338544339689%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd338545339692%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#quote
                                       _%$%hd338545339692%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl338546339694%_))
                                        (let ((_%$%e338547339697%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl338546339694%_))))
                                          (let ((_%$%tl338549339702%_
                                                 (##cdr _%$%e338547339697%_))
                                                (_%$%hd338548339700%_
                                                 (##car _%$%e338547339697%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl338549339702%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair/null?
                                                       _%$%tl338543339686%_))
                                                    (let ((_%__splice345052345053%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#syntax-split-splice->vector
                                                              _%$%tl338543339686%_
                                                              '0))))
                                                      (let ((_%$%tl338552339707%_
                                                             (##vector-ref
                                                              _%__splice345052345053%_
                                                              '1))
                                                            (_%$%target338550339705%_
                                                             (##vector-ref
                                                              _%__splice345052345053%_
                                                              '0)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl338552339707%_))
                                                            (_%__match345153345154%_
                                                             _%$%e338520339625%_
                                                             _%$%hd338521339628%_
                                                             _%$%tl338522339630%_
                                                             _%$%e338523339633%_
                                                             _%$%hd338524339636%_
                                                             _%$%tl338525339638%_
                                                             _%$%e338526339641%_
                                                             _%$%hd338527339644%_
                                                             _%$%tl338528339646%_
                                                             _%$%e338529339649%_
                                                             _%$%hd338530339652%_
                                                             _%$%tl338531339654%_
                                                             _%$%e338532339657%_
                                                             _%$%hd338533339660%_
                                                             _%$%tl338534339662%_
                                                             _%$%e338535339665%_
                                                             _%$%hd338536339668%_
                                                             _%$%tl338537339670%_
                                                             _%$%e338538339673%_
                                                             _%$%hd338539339676%_
                                                             _%$%tl338540339678%_
                                                             _%$%e338541339681%_
                                                             _%$%hd338542339684%_
                                                             _%$%tl338543339686%_
                                                             _%$%e338544339689%_
                                                             _%$%hd338545339692%_
                                                             _%$%tl338546339694%_
                                                             _%$%e338547339697%_
                                                             _%$%hd338548339700%_
                                                             _%$%tl338549339702%_
                                                             _%__splice345052345053%_
                                                             _%$%target338550339705%_
                                                             _%$%tl338552339707%_)
                                                            (_%__match345341345342%_
                                                             _%$%e338520339625%_
                                                             _%$%hd338521339628%_
                                                             _%$%tl338522339630%_
                                                             _%$%e338523339633%_
                                                             _%$%hd338524339636%_
                                                             _%$%tl338525339638%_
                                                             _%$%e338526339641%_
                                                             _%$%hd338527339644%_
                                                             _%$%tl338528339646%_
                                                             _%$%e338529339649%_
                                                             _%$%hd338530339652%_
                                                             _%$%tl338531339654%_
                                                             _%$%e338532339657%_
                                                             _%$%hd338533339660%_
                                                             _%$%tl338534339662%_
                                                             _%$%e338535339665%_
                                                             _%$%hd338536339668%_
                                                             _%$%tl338537339670%_
                                                             _%$%e338538339673%_
                                                             _%$%hd338539339676%_
                                                             _%$%tl338540339678%_
                                                             _%$%e338541339681%_
                                                             _%$%hd338542339684%_
                                                             _%$%tl338543339686%_
                                                             _%$%e338544339689%_
                                                             _%$%hd338545339692%_
                                                             _%$%tl338546339694%_
                                                             _%$%e338547339697%_
                                                             _%$%hd338548339700%_
                                                             _%$%tl338549339702%_))))
                                                    (_%__match345341345342%_
                                                     _%$%e338520339625%_
                                                     _%$%hd338521339628%_
                                                     _%$%tl338522339630%_
                                                     _%$%e338523339633%_
                                                     _%$%hd338524339636%_
                                                     _%$%tl338525339638%_
                                                     _%$%e338526339641%_
                                                     _%$%hd338527339644%_
                                                     _%$%tl338528339646%_
                                                     _%$%e338529339649%_
                                                     _%$%hd338530339652%_
                                                     _%$%tl338531339654%_
                                                     _%$%e338532339657%_
                                                     _%$%hd338533339660%_
                                                     _%$%tl338534339662%_
                                                     _%$%e338535339665%_
                                                     _%$%hd338536339668%_
                                                     _%$%tl338537339670%_
                                                     _%$%e338538339673%_
                                                     _%$%hd338539339676%_
                                                     _%$%tl338540339678%_
                                                     _%$%e338541339681%_
                                                     _%$%hd338542339684%_
                                                     _%$%tl338543339686%_
                                                     _%$%e338544339689%_
                                                     _%$%hd338545339692%_
                                                     _%$%tl338546339694%_
                                                     _%$%e338547339697%_
                                                     _%$%hd338548339700%_
                                                     _%$%tl338549339702%_))
                                                (_%__match345545345546%_
                                                 _%$%e338520339625%_
                                                 _%$%hd338521339628%_
                                                 _%$%tl338522339630%_
                                                 _%$%e338523339633%_
                                                 _%$%hd338524339636%_
                                                 _%$%tl338525339638%_
                                                 _%$%e338526339641%_
                                                 _%$%hd338527339644%_
                                                 _%$%tl338528339646%_
                                                 _%$%e338529339649%_
                                                 _%$%hd338530339652%_
                                                 _%$%tl338531339654%_
                                                 _%$%e338532339657%_
                                                 _%$%hd338533339660%_
                                                 _%$%tl338534339662%_
                                                 _%$%e338535339665%_
                                                 _%$%hd338536339668%_
                                                 _%$%tl338537339670%_
                                                 _%$%e338538339673%_
                                                 _%$%hd338539339676%_
                                                 _%$%tl338540339678%_
                                                 _%$%e338541339681%_
                                                 _%$%hd338542339684%_
                                                 _%$%tl338543339686%_))))
                                        (_%__match345545345546%_
                                         _%$%e338520339625%_
                                         _%$%hd338521339628%_
                                         _%$%tl338522339630%_
                                         _%$%e338523339633%_
                                         _%$%hd338524339636%_
                                         _%$%tl338525339638%_
                                         _%$%e338526339641%_
                                         _%$%hd338527339644%_
                                         _%$%tl338528339646%_
                                         _%$%e338529339649%_
                                         _%$%hd338530339652%_
                                         _%$%tl338531339654%_
                                         _%$%e338532339657%_
                                         _%$%hd338533339660%_
                                         _%$%tl338534339662%_
                                         _%$%e338535339665%_
                                         _%$%hd338536339668%_
                                         _%$%tl338537339670%_
                                         _%$%e338538339673%_
                                         _%$%hd338539339676%_
                                         _%$%tl338540339678%_
                                         _%$%e338541339681%_
                                         _%$%hd338542339684%_
                                         _%$%tl338543339686%_))
                                    (_%__match345221345222%_
                                     _%$%e338520339625%_
                                     _%$%hd338521339628%_
                                     _%$%tl338522339630%_
                                     _%$%e338523339633%_
                                     _%$%hd338524339636%_
                                     _%$%tl338525339638%_
                                     _%$%e338526339641%_
                                     _%$%hd338527339644%_
                                     _%$%tl338528339646%_
                                     _%$%e338529339649%_
                                     _%$%hd338530339652%_
                                     _%$%tl338531339654%_
                                     _%$%e338532339657%_
                                     _%$%hd338533339660%_
                                     _%$%tl338534339662%_
                                     _%$%e338535339665%_
                                     _%$%hd338536339668%_
                                     _%$%tl338537339670%_
                                     _%$%e338538339673%_
                                     _%$%hd338539339676%_
                                     _%$%tl338540339678%_
                                     _%$%e338541339681%_
                                     _%$%hd338542339684%_
                                     _%$%tl338543339686%_
                                     _%$%e338544339689%_
                                     _%$%hd338545339692%_
                                     _%$%tl338546339694%_))
                                (_%__match345545345546%_
                                 _%$%e338520339625%_
                                 _%$%hd338521339628%_
                                 _%$%tl338522339630%_
                                 _%$%e338523339633%_
                                 _%$%hd338524339636%_
                                 _%$%tl338525339638%_
                                 _%$%e338526339641%_
                                 _%$%hd338527339644%_
                                 _%$%tl338528339646%_
                                 _%$%e338529339649%_
                                 _%$%hd338530339652%_
                                 _%$%tl338531339654%_
                                 _%$%e338532339657%_
                                 _%$%hd338533339660%_
                                 _%$%tl338534339662%_
                                 _%$%e338535339665%_
                                 _%$%hd338536339668%_
                                 _%$%tl338537339670%_
                                 _%$%e338538339673%_
                                 _%$%hd338539339676%_
                                 _%$%tl338540339678%_
                                 _%$%e338541339681%_
                                 _%$%hd338542339684%_
                                 _%$%tl338543339686%_))))
                        (_%__match345545345546%_
                         _%$%e338520339625%_
                         _%$%hd338521339628%_
                         _%$%tl338522339630%_
                         _%$%e338523339633%_
                         _%$%hd338524339636%_
                         _%$%tl338525339638%_
                         _%$%e338526339641%_
                         _%$%hd338527339644%_
                         _%$%tl338528339646%_
                         _%$%e338529339649%_
                         _%$%hd338530339652%_
                         _%$%tl338531339654%_
                         _%$%e338532339657%_
                         _%$%hd338533339660%_
                         _%$%tl338534339662%_
                         _%$%e338535339665%_
                         _%$%hd338536339668%_
                         _%$%tl338537339670%_
                         _%$%e338538339673%_
                         _%$%hd338539339676%_
                         _%$%tl338540339678%_
                         _%$%e338541339681%_
                         _%$%hd338542339684%_
                         _%$%tl338543339686%_))))
                (_%__match345483345484%_
                 _%$%e338520339625%_
                 _%$%hd338521339628%_
                 _%$%tl338522339630%_
                 _%$%e338523339633%_
                 _%$%hd338524339636%_
                 _%$%tl338525339638%_
                 _%$%e338526339641%_
                 _%$%hd338527339644%_
                 _%$%tl338528339646%_
                 _%$%e338529339649%_
                 _%$%hd338530339652%_
                 _%$%tl338531339654%_
                 _%$%e338532339657%_
                 _%$%hd338533339660%_
                 _%$%tl338534339662%_
                 _%$%e338535339665%_
                 _%$%hd338536339668%_
                 _%$%tl338537339670%_
                 _%$%e338538339673%_
                 _%$%hd338539339676%_
                 _%$%tl338540339678%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345066345067%_))))
                                            (_%__kont345066345067%_))
                                        (_%__kont345066345067%_))
                                    (_%__kont345066345067%_))))
                            (_%__kont345066345067%_))))
                    (_%__kont345066345067%_))
                (_%__kont345066345067%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345066345067%_))
                                            (_%__kont345066345067%_))
                                        (_%__kont345066345067%_))))
                                (_%__kont345066345067%_))))
                        (_%__kont345066345067%_))))
                (_%__kont345066345067%_)))))))
  (define gxc#collect-object-refs-call%
    (lambda (_%self338464%_ _%stx338465%_)
      (let ((_%self338474%_ _%self338464%_))
        (gxc#__collect-object-refs-call% _%self338474%_ _%stx338465%_))))
  (define gxc#__subst-object-refs-call%
    (lambda (_%self337158%_ _%stx337159%_)
      (let ((_%self337168%_ _%self337158%_))
        (letrec ((_%field-for-slot337180%_
                  (lambda (_%slot338381%_ _%owner338382%_ _%checked?338383%_)
                    (if _%checked?338383%_
                        (let* ((_%h338391%_
                                (##unchecked-structure-ref
                                 _%self337168%_
                                 '5
                                 '#f
                                 '#f))
                               (_%key338394%_ _%owner338382%_)
                               (_%value338397%_ '#t)
                               (_%key338419%_
                                (let ((_%owner338411%_ _%h338391%_)
                                      (_%candidate338413%_ _%key338394%_))
                                  _%candidate338413%_))
                               (_%value338429%_
                                (let ((_%owner338421%_ _%h338391%_)
                                      (_%candidate338423%_ _%value338397%_))
                                  _%candidate338423%_)))
                          (##fast-call
                           __hash-put!
                           _%h338391%_
                           _%key338419%_
                           _%value338429%_))
                        '#!void)
                    (let* ((_%h338438%_
                            (##unchecked-structure-ref
                             _%self337168%_
                             '4
                             '#f
                             '#f))
                           (_%key338441%_ _%slot338381%_)
                           (_%key338462%_
                            (let ((_%owner338454%_ _%h338438%_)
                                  (_%candidate338456%_ _%key338441%_))
                              _%candidate338456%_)))
                      (##fast-call
                       __hash-ref__case0
                       _%h338438%_
                       _%key338462%_))))
                 (_%force-e337181%_
                  (lambda (_%target338379%_)
                    (cons '%#call
                          (cons (cons '%#ref (cons 'force '()))
                                (cons (cons '%#ref (cons _%target338379%_ '()))
                                      '()))))))
          (let* ((_%__stx345550345551%_ _%stx337159%_)
                 (_%$%g337189337411%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx345550345551%_)))))
            (let ((_%__kont345552345553%_
                   (lambda (_%$%g337191338290%_
                            _%$%g337192338291%_
                            _%$%g337193338292%_
                            _%$%g337194338293%_)
                     (let ((_%$method338372%_
                            (let* ((_%h338335%_
                                    (##unchecked-structure-ref
                                     _%self337168%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key338338%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337192338291%_)))
                                   (_%key338359%_
                                    (let ((_%owner338351%_ _%h338335%_)
                                          (_%candidate338353%_ _%key338338%_))
                                      _%candidate338353%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h338335%_
                               _%key338359%_)))
                           (_%args338374%_
                            (map (lambda (_%$%g338360338362%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self337168%_
                                      _%$%g338360338362%_)))
                                 (let ((__tmp346301
                                        (lambda (_%$%g338364338367%_
                                                 _%$%g338365338369%_)
                                          (cons _%$%g338364338367%_
                                                _%$%g338365338369%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp346301
                                    '()
                                    _%$%g337191338290%_)))))
                       (let ((__tmp346302
                              (cons '%#call
                                    (cons (let ()
                                            (declare (not safe))
                                            (_%force-e337181%_
                                             _%$method338372%_))
                                          (cons (cons '%#ref
                                                      (cons (##unchecked-structure-ref
                                                             _%self337168%_
                                                             '1
                                                             '#f
                                                             '#f)
                                                            '()))
                                                _%args338374%_)))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346302
                          _%stx337159%_)))))
                  (_%__kont345556345557%_
                   (lambda (_%$%g337234338089%_
                            _%$%g337235338090%_
                            _%$%g337236338091%_
                            _%$%g337237338092%_
                            _%$%g337238338093%_)
                     (let ((_%$method338179%_
                            (let* ((_%h338142%_
                                    (##unchecked-structure-ref
                                     _%self337168%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key338145%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337235338090%_)))
                                   (_%key338166%_
                                    (let ((_%owner338158%_ _%h338142%_)
                                          (_%candidate338160%_ _%key338145%_))
                                      _%candidate338160%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h338142%_
                               _%key338166%_)))
                           (_%args338181%_
                            (map (lambda (_%$%g338167338169%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self337168%_
                                      _%$%g338167338169%_)))
                                 (let ((__tmp346303
                                        (lambda (_%$%g338171338174%_
                                                 _%$%g338172338176%_)
                                          (cons _%$%g338171338174%_
                                                _%$%g338172338176%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp346303
                                    '()
                                    _%$%g337234338089%_)))))
                       (let ((__tmp346304
                              (cons '%#call
                                    (cons (cons '%#ref (cons 'apply '()))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (_%force-e337181%_
                                                   _%$method338179%_))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self337168%_
                           '1
                           '#f
                           '#f)
                          '()))
              _%args338181%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346304
                          _%stx337159%_)))))
                  (_%__kont345560345561%_
                   (lambda (_%$%g337287337887%_
                            _%$%g337288337888%_
                            _%$%g337289337889%_)
                     (let* ((_%$field337955%_
                             (let* ((_%h337929%_
                                     (##unchecked-structure-ref
                                      _%self337168%_
                                      '4
                                      '#f
                                      '#f))
                                    (_%key337932%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g337287337887%_)))
                                    (_%key337953%_
                                     (let ((_%owner337945%_ _%h337929%_)
                                           (_%candidate337947%_ _%key337932%_))
                                       _%candidate337947%_)))
                               (##fast-call
                                __hash-ref__case0
                                _%h337929%_
                                _%key337953%_)))
                            (__tmp346305
                             (cons '%#struct-unchecked-ref
                                   (cons (cons '%#ref
                                               (cons (##unchecked-structure-ref
                                                      _%self337168%_
                                                      '2
                                                      '#f
                                                      '#f)
                                                     '()))
                                         (cons (cons '%#ref
                                                     (cons _%$field337955%_
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self337168%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))))
                       (##fast-call
                        gxc#xform-wrap-source
                        __tmp346305
                        _%stx337159%_))))
                  (_%__kont345562345563%_
                   (lambda (_%$%g337320337726%_
                            _%$%g337321337727%_
                            _%$%g337322337728%_
                            _%$%g337323337729%_)
                     (let ((_%$field337798%_
                            (let* ((_%h337772%_
                                    (##unchecked-structure-ref
                                     _%self337168%_
                                     '4
                                     '#f
                                     '#f))
                                   (_%key337775%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337321337727%_)))
                                   (_%key337796%_
                                    (let ((_%owner337788%_ _%h337772%_)
                                          (_%candidate337790%_ _%key337775%_))
                                      _%candidate337790%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h337772%_
                               _%key337796%_)))
                           (_%expr337800%_
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self337168%_
                               _%$%g337320337726%_))))
                       (let ((__tmp346306
                              (cons '%#struct-unchecked-set!
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%self337168%_
                                                       '2
                                                       '#f
                                                       '#f)
                                                      '()))
                                          (cons (cons '%#ref
                                                      (cons _%$field337798%_
                                                            '()))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self337168%_
                           '1
                           '#f
                           '#f)
                          '()))
              (cons _%expr337800%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346306
                          _%stx337159%_)))))
                  (_%__kont345564345565%_
                   (lambda (_%$%g337357337595%_ _%$%g337358337596%_)
                     (let* ((_%accessor337618%_
                             (let ((__tmp346307
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g337358337596%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp346307)))
                            (_%klass337620%_
                             (let ((__tmp346308
                                    (##structure-ref
                                     _%accessor337618%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx337159%_
                                __tmp346308)))
                            (_%slot337625%_
                             (##structure-ref
                              _%accessor337618%_
                              '3
                              gxc#!accessor::t
                              '#f)))
                       (if (if (##structure-ref
                                _%accessor337618%_
                                '4
                                gxc#!accessor::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass337620%_
                                      _%slot337625%_))
                                   (##unchecked-structure-ref
                                    _%klass337620%_
                                    '8
                                    '#f
                                    '#f)))
                           _%stx337159%_
                           (let* ((_%$field337631%_
                                   (let ((__tmp346310
                                          (##structure-ref
                                           _%accessor337618%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp346309
                                          (##structure-ref
                                           _%accessor337618%_
                                           '4
                                           gxc#!accessor::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot337180%_
                                      _%slot337625%_
                                      __tmp346310
                                      __tmp346309)))
                                  (__tmp346311
                                   (cons '%#struct-unchecked-ref
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self337168%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field337631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self337168%_
                                '1
                                '#f
                                '#f)
                               '()))
                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346311
                              _%stx337159%_))))))
                  (_%__kont345566345567%_
                   (lambda (_%$%g337380337487%_
                            _%$%g337381337488%_
                            _%$%g337382337489%_)
                     (let* ((_%mutator337517%_
                             (let ((__tmp346312
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g337382337489%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp346312)))
                            (_%klass337519%_
                             (let ((__tmp346313
                                    (##structure-ref
                                     _%mutator337517%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx337159%_
                                __tmp346313)))
                            (_%slot337524%_
                             (##structure-ref
                              _%mutator337517%_
                              '3
                              gxc#!mutator::t
                              '#f))
                            (_%expr337526%_
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self337168%_
                                _%$%g337380337487%_))))
                       (if (if (##structure-ref
                                _%mutator337517%_
                                '4
                                gxc#!mutator::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass337519%_
                                      _%slot337524%_))
                                   (##unchecked-structure-ref
                                    _%klass337519%_
                                    '8
                                    '#f
                                    '#f)))
                           (let ((__tmp346314
                                  (cons '%#call
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g337382337489%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g337381337488%_
                                                                '()))
                                                    (cons _%expr337526%_
                                                          '()))))))
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346314
                              _%stx337159%_))
                           (let* ((_%$field337532%_
                                   (let ((__tmp346316
                                          (##structure-ref
                                           _%mutator337517%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp346315
                                          (##structure-ref
                                           _%mutator337517%_
                                           '4
                                           gxc#!mutator::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot337180%_
                                      _%slot337524%_
                                      __tmp346316
                                      __tmp346315)))
                                  (__tmp346317
                                   (cons '%#struct-unchecked-set!
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self337168%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field337532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self337168%_
                                '1
                                '#f
                                '#f)
                               '()))
                   (cons _%expr337526%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346317
                              _%stx337159%_))))))
                  (_%__kont345568345569%_
                   (lambda ()
                     (let ()
                       (##fast-call
                        gxc#xform-operands
                        _%self337168%_
                        _%stx337159%_)))))
              (let* ((_%__match346049346050%_
                      (lambda (_%$%e337383337423%_
                               _%$%hd337384337426%_
                               _%$%tl337385337428%_
                               _%$%e337386337431%_
                               _%$%hd337387337434%_
                               _%$%tl337388337436%_
                               _%$%e337389337439%_
                               _%$%hd337390337442%_
                               _%$%tl337391337444%_
                               _%$%e337392337447%_
                               _%$%hd337393337450%_
                               _%$%tl337394337452%_
                               _%$%e337395337455%_
                               _%$%hd337396337458%_
                               _%$%tl337397337460%_
                               _%$%e337398337463%_
                               _%$%hd337399337466%_
                               _%$%tl337400337468%_
                               _%$%e337401337471%_
                               _%$%hd337402337474%_
                               _%$%tl337403337476%_
                               _%$%e337404337479%_
                               _%$%hd337405337482%_
                               _%$%tl337406337484%_)
                        (let ((_%$%g337380337487%_ _%$%hd337405337482%_)
                              (_%$%g337381337488%_ _%$%hd337402337474%_)
                              (_%$%g337382337489%_ _%$%hd337393337450%_))
                          (if (and (let ((__tmp346318
                                          (##unchecked-structure-ref
                                           _%self337168%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337381337488%_
                                      __tmp346318))
                                   (##structure-instance-of?
                                    (let ((__tmp346319
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g337382337489%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp346319))
                                    'gxc#!mutator::t))
                              (_%__kont345566345567%_
                               _%$%g337380337487%_
                               _%$%g337381337488%_
                               _%$%g337382337489%_)
                              (_%__kont345568345569%_)))))
                     (_%__match346047346048%_
                      (lambda (_%$%e337383337423%_
                               _%$%hd337384337426%_
                               _%$%tl337385337428%_
                               _%$%e337386337431%_
                               _%$%hd337387337434%_
                               _%$%tl337388337436%_
                               _%$%e337389337439%_
                               _%$%hd337390337442%_
                               _%$%tl337391337444%_
                               _%$%e337392337447%_
                               _%$%hd337393337450%_
                               _%$%tl337394337452%_
                               _%$%e337395337455%_
                               _%$%hd337396337458%_
                               _%$%tl337397337460%_
                               _%$%e337398337463%_
                               _%$%hd337399337466%_
                               _%$%tl337400337468%_
                               _%$%e337401337471%_
                               _%$%hd337402337474%_
                               _%$%tl337403337476%_
                               _%$%e337404337479%_
                               _%$%hd337405337482%_
                               _%$%tl337406337484%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337406337484%_))
                            (_%__match346049346050%_
                             _%$%e337383337423%_
                             _%$%hd337384337426%_
                             _%$%tl337385337428%_
                             _%$%e337386337431%_
                             _%$%hd337387337434%_
                             _%$%tl337388337436%_
                             _%$%e337389337439%_
                             _%$%hd337390337442%_
                             _%$%tl337391337444%_
                             _%$%e337392337447%_
                             _%$%hd337393337450%_
                             _%$%tl337394337452%_
                             _%$%e337395337455%_
                             _%$%hd337396337458%_
                             _%$%tl337397337460%_
                             _%$%e337398337463%_
                             _%$%hd337399337466%_
                             _%$%tl337400337468%_
                             _%$%e337401337471%_
                             _%$%hd337402337474%_
                             _%$%tl337403337476%_
                             _%$%e337404337479%_
                             _%$%hd337405337482%_
                             _%$%tl337406337484%_)
                            (_%__kont345568345569%_))))
                     (_%__match346041346042%_
                      (lambda (_%$%e337383337423%_
                               _%$%hd337384337426%_
                               _%$%tl337385337428%_
                               _%$%e337386337431%_
                               _%$%hd337387337434%_
                               _%$%tl337388337436%_
                               _%$%e337389337439%_
                               _%$%hd337390337442%_
                               _%$%tl337391337444%_
                               _%$%e337392337447%_
                               _%$%hd337393337450%_
                               _%$%tl337394337452%_
                               _%$%e337395337455%_
                               _%$%hd337396337458%_
                               _%$%tl337397337460%_
                               _%$%e337398337463%_
                               _%$%hd337399337466%_
                               _%$%tl337400337468%_
                               _%$%e337401337471%_
                               _%$%hd337402337474%_
                               _%$%tl337403337476%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337397337460%_))
                            (let ((_%$%e337404337479%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337397337460%_))))
                              (let ((_%$%tl337406337484%_
                                     (##cdr _%$%e337404337479%_))
                                    (_%$%hd337405337482%_
                                     (##car _%$%e337404337479%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337406337484%_))
                                    (_%__match346049346050%_
                                     _%$%e337383337423%_
                                     _%$%hd337384337426%_
                                     _%$%tl337385337428%_
                                     _%$%e337386337431%_
                                     _%$%hd337387337434%_
                                     _%$%tl337388337436%_
                                     _%$%e337389337439%_
                                     _%$%hd337390337442%_
                                     _%$%tl337391337444%_
                                     _%$%e337392337447%_
                                     _%$%hd337393337450%_
                                     _%$%tl337394337452%_
                                     _%$%e337395337455%_
                                     _%$%hd337396337458%_
                                     _%$%tl337397337460%_
                                     _%$%e337398337463%_
                                     _%$%hd337399337466%_
                                     _%$%tl337400337468%_
                                     _%$%e337401337471%_
                                     _%$%hd337402337474%_
                                     _%$%tl337403337476%_
                                     _%$%e337404337479%_
                                     _%$%hd337405337482%_
                                     _%$%tl337406337484%_)
                                    (_%__kont345568345569%_))))
                            (_%__kont345568345569%_))))
                     (_%__match345987345988%_
                      (lambda (_%$%e337359337539%_
                               _%$%hd337360337542%_
                               _%$%tl337361337544%_
                               _%$%e337362337547%_
                               _%$%hd337363337550%_
                               _%$%tl337364337552%_
                               _%$%e337365337555%_
                               _%$%hd337366337558%_
                               _%$%tl337367337560%_
                               _%$%e337368337563%_
                               _%$%hd337369337566%_
                               _%$%tl337370337568%_
                               _%$%e337371337571%_
                               _%$%hd337372337574%_
                               _%$%tl337373337576%_
                               _%$%e337374337579%_
                               _%$%hd337375337582%_
                               _%$%tl337376337584%_
                               _%$%e337377337587%_
                               _%$%hd337378337590%_
                               _%$%tl337379337592%_)
                        (let ((_%$%g337357337595%_ _%$%hd337378337590%_)
                              (_%$%g337358337596%_ _%$%hd337369337566%_))
                          (if (and (let ((__tmp346320
                                          (##unchecked-structure-ref
                                           _%self337168%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337357337595%_
                                      __tmp346320))
                                   (##structure-instance-of?
                                    (let ((__tmp346321
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g337358337596%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp346321))
                                    'gxc#!accessor::t))
                              (_%__kont345564345565%_
                               _%$%g337357337595%_
                               _%$%g337358337596%_)
                              (_%__kont345568345569%_)))))
                     (_%__match345985345986%_
                      (lambda (_%$%e337359337539%_
                               _%$%hd337360337542%_
                               _%$%tl337361337544%_
                               _%$%e337362337547%_
                               _%$%hd337363337550%_
                               _%$%tl337364337552%_
                               _%$%e337365337555%_
                               _%$%hd337366337558%_
                               _%$%tl337367337560%_
                               _%$%e337368337563%_
                               _%$%hd337369337566%_
                               _%$%tl337370337568%_
                               _%$%e337371337571%_
                               _%$%hd337372337574%_
                               _%$%tl337373337576%_
                               _%$%e337374337579%_
                               _%$%hd337375337582%_
                               _%$%tl337376337584%_
                               _%$%e337377337587%_
                               _%$%hd337378337590%_
                               _%$%tl337379337592%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337373337576%_))
                            (_%__match345987345988%_
                             _%$%e337359337539%_
                             _%$%hd337360337542%_
                             _%$%tl337361337544%_
                             _%$%e337362337547%_
                             _%$%hd337363337550%_
                             _%$%tl337364337552%_
                             _%$%e337365337555%_
                             _%$%hd337366337558%_
                             _%$%tl337367337560%_
                             _%$%e337368337563%_
                             _%$%hd337369337566%_
                             _%$%tl337370337568%_
                             _%$%e337371337571%_
                             _%$%hd337372337574%_
                             _%$%tl337373337576%_
                             _%$%e337374337579%_
                             _%$%hd337375337582%_
                             _%$%tl337376337584%_
                             _%$%e337377337587%_
                             _%$%hd337378337590%_
                             _%$%tl337379337592%_)
                            (_%__match346041346042%_
                             _%$%e337359337539%_
                             _%$%hd337360337542%_
                             _%$%tl337361337544%_
                             _%$%e337362337547%_
                             _%$%hd337363337550%_
                             _%$%tl337364337552%_
                             _%$%e337365337555%_
                             _%$%hd337366337558%_
                             _%$%tl337367337560%_
                             _%$%e337368337563%_
                             _%$%hd337369337566%_
                             _%$%tl337370337568%_
                             _%$%e337371337571%_
                             _%$%hd337372337574%_
                             _%$%tl337373337576%_
                             _%$%e337374337579%_
                             _%$%hd337375337582%_
                             _%$%tl337376337584%_
                             _%$%e337377337587%_
                             _%$%hd337378337590%_
                             _%$%tl337379337592%_))))
                     (_%__match345931345932%_
                      (lambda (_%$%e337324337638%_
                               _%$%hd337325337641%_
                               _%$%tl337326337643%_
                               _%$%e337327337646%_
                               _%$%hd337328337649%_
                               _%$%tl337329337651%_
                               _%$%e337330337654%_
                               _%$%hd337331337657%_
                               _%$%tl337332337659%_
                               _%$%e337333337662%_
                               _%$%hd337334337665%_
                               _%$%tl337335337667%_
                               _%$%e337336337670%_
                               _%$%hd337337337673%_
                               _%$%tl337338337675%_
                               _%$%e337339337678%_
                               _%$%hd337340337681%_
                               _%$%tl337341337683%_
                               _%$%e337342337686%_
                               _%$%hd337343337689%_
                               _%$%tl337344337691%_
                               _%$%e337345337694%_
                               _%$%hd337346337697%_
                               _%$%tl337347337699%_
                               _%$%e337348337702%_
                               _%$%hd337349337705%_
                               _%$%tl337350337707%_
                               _%$%e337351337710%_
                               _%$%hd337352337713%_
                               _%$%tl337353337715%_
                               _%$%e337354337718%_
                               _%$%hd337355337721%_
                               _%$%tl337356337723%_)
                        (let ((_%$%g337320337726%_ _%$%hd337355337721%_)
                              (_%$%g337321337727%_ _%$%hd337352337713%_)
                              (_%$%g337322337728%_ _%$%hd337343337689%_)
                              (_%$%g337323337729%_ _%$%hd337334337665%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337323337729%_
                                          'slot-set!))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337323337729%_
                                          'unchecked-slot-set!)))
                                   (let ((__tmp346322
                                          (##unchecked-structure-ref
                                           _%self337168%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337322337728%_
                                      __tmp346322)))
                              (_%__kont345562345563%_
                               _%$%g337320337726%_
                               _%$%g337321337727%_
                               _%$%g337322337728%_
                               _%$%g337323337729%_)
                              (_%__kont345568345569%_)))))
                     (_%__match345923345924%_
                      (lambda (_%$%e337324337638%_
                               _%$%hd337325337641%_
                               _%$%tl337326337643%_
                               _%$%e337327337646%_
                               _%$%hd337328337649%_
                               _%$%tl337329337651%_
                               _%$%e337330337654%_
                               _%$%hd337331337657%_
                               _%$%tl337332337659%_
                               _%$%e337333337662%_
                               _%$%hd337334337665%_
                               _%$%tl337335337667%_
                               _%$%e337336337670%_
                               _%$%hd337337337673%_
                               _%$%tl337338337675%_
                               _%$%e337339337678%_
                               _%$%hd337340337681%_
                               _%$%tl337341337683%_
                               _%$%e337342337686%_
                               _%$%hd337343337689%_
                               _%$%tl337344337691%_
                               _%$%e337345337694%_
                               _%$%hd337346337697%_
                               _%$%tl337347337699%_
                               _%$%e337348337702%_
                               _%$%hd337349337705%_
                               _%$%tl337350337707%_
                               _%$%e337351337710%_
                               _%$%hd337352337713%_
                               _%$%tl337353337715%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337347337699%_))
                            (let ((_%$%e337354337718%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337347337699%_))))
                              (let ((_%$%tl337356337723%_
                                     (##cdr _%$%e337354337718%_))
                                    (_%$%hd337355337721%_
                                     (##car _%$%e337354337718%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337356337723%_))
                                    (_%__match345931345932%_
                                     _%$%e337324337638%_
                                     _%$%hd337325337641%_
                                     _%$%tl337326337643%_
                                     _%$%e337327337646%_
                                     _%$%hd337328337649%_
                                     _%$%tl337329337651%_
                                     _%$%e337330337654%_
                                     _%$%hd337331337657%_
                                     _%$%tl337332337659%_
                                     _%$%e337333337662%_
                                     _%$%hd337334337665%_
                                     _%$%tl337335337667%_
                                     _%$%e337336337670%_
                                     _%$%hd337337337673%_
                                     _%$%tl337338337675%_
                                     _%$%e337339337678%_
                                     _%$%hd337340337681%_
                                     _%$%tl337341337683%_
                                     _%$%e337342337686%_
                                     _%$%hd337343337689%_
                                     _%$%tl337344337691%_
                                     _%$%e337345337694%_
                                     _%$%hd337346337697%_
                                     _%$%tl337347337699%_
                                     _%$%e337348337702%_
                                     _%$%hd337349337705%_
                                     _%$%tl337350337707%_
                                     _%$%e337351337710%_
                                     _%$%hd337352337713%_
                                     _%$%tl337353337715%_
                                     _%$%e337354337718%_
                                     _%$%hd337355337721%_
                                     _%$%tl337356337723%_)
                                    (_%__kont345568345569%_))))
                            (_%__match346047346048%_
                             _%$%e337324337638%_
                             _%$%hd337325337641%_
                             _%$%tl337326337643%_
                             _%$%e337327337646%_
                             _%$%hd337328337649%_
                             _%$%tl337329337651%_
                             _%$%e337330337654%_
                             _%$%hd337331337657%_
                             _%$%tl337332337659%_
                             _%$%e337333337662%_
                             _%$%hd337334337665%_
                             _%$%tl337335337667%_
                             _%$%e337336337670%_
                             _%$%hd337337337673%_
                             _%$%tl337338337675%_
                             _%$%e337339337678%_
                             _%$%hd337340337681%_
                             _%$%tl337341337683%_
                             _%$%e337342337686%_
                             _%$%hd337343337689%_
                             _%$%tl337344337691%_
                             _%$%e337345337694%_
                             _%$%hd337346337697%_
                             _%$%tl337347337699%_))))
                     (_%__match345845345846%_
                      (lambda (_%$%e337290337807%_
                               _%$%hd337291337810%_
                               _%$%tl337292337812%_
                               _%$%e337293337815%_
                               _%$%hd337294337818%_
                               _%$%tl337295337820%_
                               _%$%e337296337823%_
                               _%$%hd337297337826%_
                               _%$%tl337298337828%_
                               _%$%e337299337831%_
                               _%$%hd337300337834%_
                               _%$%tl337301337836%_
                               _%$%e337302337839%_
                               _%$%hd337303337842%_
                               _%$%tl337304337844%_
                               _%$%e337305337847%_
                               _%$%hd337306337850%_
                               _%$%tl337307337852%_
                               _%$%e337308337855%_
                               _%$%hd337309337858%_
                               _%$%tl337310337860%_
                               _%$%e337311337863%_
                               _%$%hd337312337866%_
                               _%$%tl337313337868%_
                               _%$%e337314337871%_
                               _%$%hd337315337874%_
                               _%$%tl337316337876%_
                               _%$%e337317337879%_
                               _%$%hd337318337882%_
                               _%$%tl337319337884%_)
                        (let ((_%$%g337287337887%_ _%$%hd337318337882%_)
                              (_%$%g337288337888%_ _%$%hd337309337858%_)
                              (_%$%g337289337889%_ _%$%hd337300337834%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337289337889%_
                                          'slot-ref))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337289337889%_
                                          'unchecked-slot-ref)))
                                   (let ((__tmp346323
                                          (##unchecked-structure-ref
                                           _%self337168%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337288337888%_
                                      __tmp346323)))
                              (_%__kont345560345561%_
                               _%$%g337287337887%_
                               _%$%g337288337888%_
                               _%$%g337289337889%_)
                              (_%__match346049346050%_
                               _%$%e337290337807%_
                               _%$%hd337291337810%_
                               _%$%tl337292337812%_
                               _%$%e337293337815%_
                               _%$%hd337294337818%_
                               _%$%tl337295337820%_
                               _%$%e337296337823%_
                               _%$%hd337297337826%_
                               _%$%tl337298337828%_
                               _%$%e337299337831%_
                               _%$%hd337300337834%_
                               _%$%tl337301337836%_
                               _%$%e337302337839%_
                               _%$%hd337303337842%_
                               _%$%tl337304337844%_
                               _%$%e337305337847%_
                               _%$%hd337306337850%_
                               _%$%tl337307337852%_
                               _%$%e337308337855%_
                               _%$%hd337309337858%_
                               _%$%tl337310337860%_
                               _%$%e337311337863%_
                               _%$%hd337312337866%_
                               _%$%tl337313337868%_)))))
                     (_%__match345843345844%_
                      (lambda (_%$%e337290337807%_
                               _%$%hd337291337810%_
                               _%$%tl337292337812%_
                               _%$%e337293337815%_
                               _%$%hd337294337818%_
                               _%$%tl337295337820%_
                               _%$%e337296337823%_
                               _%$%hd337297337826%_
                               _%$%tl337298337828%_
                               _%$%e337299337831%_
                               _%$%hd337300337834%_
                               _%$%tl337301337836%_
                               _%$%e337302337839%_
                               _%$%hd337303337842%_
                               _%$%tl337304337844%_
                               _%$%e337305337847%_
                               _%$%hd337306337850%_
                               _%$%tl337307337852%_
                               _%$%e337308337855%_
                               _%$%hd337309337858%_
                               _%$%tl337310337860%_
                               _%$%e337311337863%_
                               _%$%hd337312337866%_
                               _%$%tl337313337868%_
                               _%$%e337314337871%_
                               _%$%hd337315337874%_
                               _%$%tl337316337876%_
                               _%$%e337317337879%_
                               _%$%hd337318337882%_
                               _%$%tl337319337884%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337313337868%_))
                            (_%__match345845345846%_
                             _%$%e337290337807%_
                             _%$%hd337291337810%_
                             _%$%tl337292337812%_
                             _%$%e337293337815%_
                             _%$%hd337294337818%_
                             _%$%tl337295337820%_
                             _%$%e337296337823%_
                             _%$%hd337297337826%_
                             _%$%tl337298337828%_
                             _%$%e337299337831%_
                             _%$%hd337300337834%_
                             _%$%tl337301337836%_
                             _%$%e337302337839%_
                             _%$%hd337303337842%_
                             _%$%tl337304337844%_
                             _%$%e337305337847%_
                             _%$%hd337306337850%_
                             _%$%tl337307337852%_
                             _%$%e337308337855%_
                             _%$%hd337309337858%_
                             _%$%tl337310337860%_
                             _%$%e337311337863%_
                             _%$%hd337312337866%_
                             _%$%tl337313337868%_
                             _%$%e337314337871%_
                             _%$%hd337315337874%_
                             _%$%tl337316337876%_
                             _%$%e337317337879%_
                             _%$%hd337318337882%_
                             _%$%tl337319337884%_)
                            (_%__match345923345924%_
                             _%$%e337290337807%_
                             _%$%hd337291337810%_
                             _%$%tl337292337812%_
                             _%$%e337293337815%_
                             _%$%hd337294337818%_
                             _%$%tl337295337820%_
                             _%$%e337296337823%_
                             _%$%hd337297337826%_
                             _%$%tl337298337828%_
                             _%$%e337299337831%_
                             _%$%hd337300337834%_
                             _%$%tl337301337836%_
                             _%$%e337302337839%_
                             _%$%hd337303337842%_
                             _%$%tl337304337844%_
                             _%$%e337305337847%_
                             _%$%hd337306337850%_
                             _%$%tl337307337852%_
                             _%$%e337308337855%_
                             _%$%hd337309337858%_
                             _%$%tl337310337860%_
                             _%$%e337311337863%_
                             _%$%hd337312337866%_
                             _%$%tl337313337868%_
                             _%$%e337314337871%_
                             _%$%hd337315337874%_
                             _%$%tl337316337876%_
                             _%$%e337317337879%_
                             _%$%hd337318337882%_
                             _%$%tl337319337884%_))))
                     (_%__match345833345834%_
                      (lambda (_%$%e337290337807%_
                               _%$%hd337291337810%_
                               _%$%tl337292337812%_
                               _%$%e337293337815%_
                               _%$%hd337294337818%_
                               _%$%tl337295337820%_
                               _%$%e337296337823%_
                               _%$%hd337297337826%_
                               _%$%tl337298337828%_
                               _%$%e337299337831%_
                               _%$%hd337300337834%_
                               _%$%tl337301337836%_
                               _%$%e337302337839%_
                               _%$%hd337303337842%_
                               _%$%tl337304337844%_
                               _%$%e337305337847%_
                               _%$%hd337306337850%_
                               _%$%tl337307337852%_
                               _%$%e337308337855%_
                               _%$%hd337309337858%_
                               _%$%tl337310337860%_
                               _%$%e337311337863%_
                               _%$%hd337312337866%_
                               _%$%tl337313337868%_
                               _%$%e337314337871%_
                               _%$%hd337315337874%_
                               _%$%tl337316337876%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#quote
                               _%$%hd337315337874%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl337316337876%_))
                                (let ((_%$%e337317337879%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl337316337876%_))))
                                  (let ((_%$%tl337319337884%_
                                         (##cdr _%$%e337317337879%_))
                                        (_%$%hd337318337882%_
                                         (##car _%$%e337317337879%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl337319337884%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl337313337868%_))
                                            (_%__match345845345846%_
                                             _%$%e337290337807%_
                                             _%$%hd337291337810%_
                                             _%$%tl337292337812%_
                                             _%$%e337293337815%_
                                             _%$%hd337294337818%_
                                             _%$%tl337295337820%_
                                             _%$%e337296337823%_
                                             _%$%hd337297337826%_
                                             _%$%tl337298337828%_
                                             _%$%e337299337831%_
                                             _%$%hd337300337834%_
                                             _%$%tl337301337836%_
                                             _%$%e337302337839%_
                                             _%$%hd337303337842%_
                                             _%$%tl337304337844%_
                                             _%$%e337305337847%_
                                             _%$%hd337306337850%_
                                             _%$%tl337307337852%_
                                             _%$%e337308337855%_
                                             _%$%hd337309337858%_
                                             _%$%tl337310337860%_
                                             _%$%e337311337863%_
                                             _%$%hd337312337866%_
                                             _%$%tl337313337868%_
                                             _%$%e337314337871%_
                                             _%$%hd337315337874%_
                                             _%$%tl337316337876%_
                                             _%$%e337317337879%_
                                             _%$%hd337318337882%_
                                             _%$%tl337319337884%_)
                                            (_%__match345923345924%_
                                             _%$%e337290337807%_
                                             _%$%hd337291337810%_
                                             _%$%tl337292337812%_
                                             _%$%e337293337815%_
                                             _%$%hd337294337818%_
                                             _%$%tl337295337820%_
                                             _%$%e337296337823%_
                                             _%$%hd337297337826%_
                                             _%$%tl337298337828%_
                                             _%$%e337299337831%_
                                             _%$%hd337300337834%_
                                             _%$%tl337301337836%_
                                             _%$%e337302337839%_
                                             _%$%hd337303337842%_
                                             _%$%tl337304337844%_
                                             _%$%e337305337847%_
                                             _%$%hd337306337850%_
                                             _%$%tl337307337852%_
                                             _%$%e337308337855%_
                                             _%$%hd337309337858%_
                                             _%$%tl337310337860%_
                                             _%$%e337311337863%_
                                             _%$%hd337312337866%_
                                             _%$%tl337313337868%_
                                             _%$%e337314337871%_
                                             _%$%hd337315337874%_
                                             _%$%tl337316337876%_
                                             _%$%e337317337879%_
                                             _%$%hd337318337882%_
                                             _%$%tl337319337884%_))
                                        (_%__match346047346048%_
                                         _%$%e337290337807%_
                                         _%$%hd337291337810%_
                                         _%$%tl337292337812%_
                                         _%$%e337293337815%_
                                         _%$%hd337294337818%_
                                         _%$%tl337295337820%_
                                         _%$%e337296337823%_
                                         _%$%hd337297337826%_
                                         _%$%tl337298337828%_
                                         _%$%e337299337831%_
                                         _%$%hd337300337834%_
                                         _%$%tl337301337836%_
                                         _%$%e337302337839%_
                                         _%$%hd337303337842%_
                                         _%$%tl337304337844%_
                                         _%$%e337305337847%_
                                         _%$%hd337306337850%_
                                         _%$%tl337307337852%_
                                         _%$%e337308337855%_
                                         _%$%hd337309337858%_
                                         _%$%tl337310337860%_
                                         _%$%e337311337863%_
                                         _%$%hd337312337866%_
                                         _%$%tl337313337868%_))))
                                (_%__match346047346048%_
                                 _%$%e337290337807%_
                                 _%$%hd337291337810%_
                                 _%$%tl337292337812%_
                                 _%$%e337293337815%_
                                 _%$%hd337294337818%_
                                 _%$%tl337295337820%_
                                 _%$%e337296337823%_
                                 _%$%hd337297337826%_
                                 _%$%tl337298337828%_
                                 _%$%e337299337831%_
                                 _%$%hd337300337834%_
                                 _%$%tl337301337836%_
                                 _%$%e337302337839%_
                                 _%$%hd337303337842%_
                                 _%$%tl337304337844%_
                                 _%$%e337305337847%_
                                 _%$%hd337306337850%_
                                 _%$%tl337307337852%_
                                 _%$%e337308337855%_
                                 _%$%hd337309337858%_
                                 _%$%tl337310337860%_
                                 _%$%e337311337863%_
                                 _%$%hd337312337866%_
                                 _%$%tl337313337868%_))
                            (_%__match346047346048%_
                             _%$%e337290337807%_
                             _%$%hd337291337810%_
                             _%$%tl337292337812%_
                             _%$%e337293337815%_
                             _%$%hd337294337818%_
                             _%$%tl337295337820%_
                             _%$%e337296337823%_
                             _%$%hd337297337826%_
                             _%$%tl337298337828%_
                             _%$%e337299337831%_
                             _%$%hd337300337834%_
                             _%$%tl337301337836%_
                             _%$%e337302337839%_
                             _%$%hd337303337842%_
                             _%$%tl337304337844%_
                             _%$%e337305337847%_
                             _%$%hd337306337850%_
                             _%$%tl337307337852%_
                             _%$%e337308337855%_
                             _%$%hd337309337858%_
                             _%$%tl337310337860%_
                             _%$%e337311337863%_
                             _%$%hd337312337866%_
                             _%$%tl337313337868%_))))
                     (_%__match345765345766%_
                      (lambda (_%$%e337239337963%_
                               _%$%hd337240337966%_
                               _%$%tl337241337968%_
                               _%$%e337242337971%_
                               _%$%hd337243337974%_
                               _%$%tl337244337976%_
                               _%$%e337245337979%_
                               _%$%hd337246337982%_
                               _%$%tl337247337984%_
                               _%$%e337248337987%_
                               _%$%hd337249337990%_
                               _%$%tl337250337992%_
                               _%$%e337251337995%_
                               _%$%hd337252337998%_
                               _%$%tl337253338000%_
                               _%$%e337254338003%_
                               _%$%hd337255338006%_
                               _%$%tl337256338008%_
                               _%$%e337257338011%_
                               _%$%hd337258338014%_
                               _%$%tl337259338016%_
                               _%$%e337260338019%_
                               _%$%hd337261338022%_
                               _%$%tl337262338024%_
                               _%$%e337263338027%_
                               _%$%hd337264338030%_
                               _%$%tl337265338032%_
                               _%$%e337266338035%_
                               _%$%hd337267338038%_
                               _%$%tl337268338040%_
                               _%$%e337269338043%_
                               _%$%hd337270338046%_
                               _%$%tl337271338048%_
                               _%$%e337272338051%_
                               _%$%hd337273338054%_
                               _%$%tl337274338056%_
                               _%$%e337275338059%_
                               _%$%hd337276338062%_
                               _%$%tl337277338064%_
                               _%__splice345558345559%_
                               _%$%target337278338067%_
                               _%$%tl337280338069%_)
                        (letrec ((_%$%loop337281338072%_
                                  (lambda (_%$%hd337279338075%_
                                           _%$%args337285338077%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd337279338075%_))
                                        (let ((_%$%e337282338079%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd337279338075%_))))
                                          (let ((_%$%lp-tl337284338084%_
                                                 (##cdr _%$%e337282338079%_))
                                                (_%$%lp-hd337283338082%_
                                                 (##car _%$%e337282338079%_)))
                                            (let ((__tmp346324
                                                   (cons _%$%lp-hd337283338082%_
                                                         _%$%args337285338077%_)))
                                              (declare (not safe))
                                              (_%$%loop337281338072%_
                                               _%$%lp-tl337284338084%_
                                               __tmp346324))))
                                        (let ((_%$%args337286338087%_
                                               (reverse _%$%args337285338077%_)))
                                          (let ((_%$%g337234338089%_
                                                 _%$%args337286338087%_)
                                                (_%$%g337235338090%_
                                                 _%$%hd337276338062%_)
                                                (_%$%g337236338091%_
                                                 _%$%hd337267338038%_)
                                                (_%$%g337237338092%_
                                                 _%$%hd337258338014%_)
                                                (_%$%g337238338093%_
                                                 _%$%hd337249337990%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337238338093%_
                                                        'apply))
                                                     (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337237338092%_
                                                        'call-method))
                                                     (let ((__tmp346325
                                                            (##unchecked-structure-ref
                                                             _%self337168%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g337236338091%_
                                                        __tmp346325)))
                                                (_%__kont345556345557%_
                                                 _%$%g337234338089%_
                                                 _%$%g337235338090%_
                                                 _%$%g337236338091%_
                                                 _%$%g337237338092%_
                                                 _%$%g337238338093%_)
                                                (_%__kont345568345569%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop337281338072%_
                             _%$%target337278338067%_
                             '())))))
                     (_%__match345723345724%_
                      (lambda (_%$%e337239337963%_
                               _%$%hd337240337966%_
                               _%$%tl337241337968%_
                               _%$%e337242337971%_
                               _%$%hd337243337974%_
                               _%$%tl337244337976%_
                               _%$%e337245337979%_
                               _%$%hd337246337982%_
                               _%$%tl337247337984%_
                               _%$%e337248337987%_
                               _%$%hd337249337990%_
                               _%$%tl337250337992%_
                               _%$%e337251337995%_
                               _%$%hd337252337998%_
                               _%$%tl337253338000%_
                               _%$%e337254338003%_
                               _%$%hd337255338006%_
                               _%$%tl337256338008%_
                               _%$%e337257338011%_
                               _%$%hd337258338014%_
                               _%$%tl337259338016%_
                               _%$%e337260338019%_
                               _%$%hd337261338022%_
                               _%$%tl337262338024%_
                               _%$%e337263338027%_
                               _%$%hd337264338030%_
                               _%$%tl337265338032%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd337264338030%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl337265338032%_))
                                (let ((_%$%e337266338035%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl337265338032%_))))
                                  (let ((_%$%tl337268338040%_
                                         (##cdr _%$%e337266338035%_))
                                        (_%$%hd337267338038%_
                                         (##car _%$%e337266338035%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl337268338040%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl337262338024%_))
                                            (let ((_%$%e337269338043%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl337262338024%_))))
                                              (let ((_%$%tl337271338048%_
                                                     (##cdr _%$%e337269338043%_))
                                                    (_%$%hd337270338046%_
                                                     (##car _%$%e337269338043%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd337270338046%_))
                                                    (let ((_%$%e337272338051%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd337270338046%_))))
                                                      (let ((_%$%tl337274338056%_
                                                             (##cdr _%$%e337272338051%_))
                                                            (_%$%hd337273338054%_
                                                             (##car _%$%e337272338051%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd337273338054%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd337273338054%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337274338056%_))
                            (let ((_%$%e337275338059%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337274338056%_))))
                              (let ((_%$%tl337277338064%_
                                     (##cdr _%$%e337275338059%_))
                                    (_%$%hd337276338062%_
                                     (##car _%$%e337275338059%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337277338064%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl337271338048%_))
                                        (let ((_%__splice345558345559%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl337271338048%_
                                                  '0))))
                                          (let ((_%$%tl337280338069%_
                                                 (##vector-ref
                                                  _%__splice345558345559%_
                                                  '1))
                                                (_%$%target337278338067%_
                                                 (##vector-ref
                                                  _%__splice345558345559%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl337280338069%_))
                                                (_%__match345765345766%_
                                                 _%$%e337239337963%_
                                                 _%$%hd337240337966%_
                                                 _%$%tl337241337968%_
                                                 _%$%e337242337971%_
                                                 _%$%hd337243337974%_
                                                 _%$%tl337244337976%_
                                                 _%$%e337245337979%_
                                                 _%$%hd337246337982%_
                                                 _%$%tl337247337984%_
                                                 _%$%e337248337987%_
                                                 _%$%hd337249337990%_
                                                 _%$%tl337250337992%_
                                                 _%$%e337251337995%_
                                                 _%$%hd337252337998%_
                                                 _%$%tl337253338000%_
                                                 _%$%e337254338003%_
                                                 _%$%hd337255338006%_
                                                 _%$%tl337256338008%_
                                                 _%$%e337257338011%_
                                                 _%$%hd337258338014%_
                                                 _%$%tl337259338016%_
                                                 _%$%e337260338019%_
                                                 _%$%hd337261338022%_
                                                 _%$%tl337262338024%_
                                                 _%$%e337263338027%_
                                                 _%$%hd337264338030%_
                                                 _%$%tl337265338032%_
                                                 _%$%e337266338035%_
                                                 _%$%hd337267338038%_
                                                 _%$%tl337268338040%_
                                                 _%$%e337269338043%_
                                                 _%$%hd337270338046%_
                                                 _%$%tl337271338048%_
                                                 _%$%e337272338051%_
                                                 _%$%hd337273338054%_
                                                 _%$%tl337274338056%_
                                                 _%$%e337275338059%_
                                                 _%$%hd337276338062%_
                                                 _%$%tl337277338064%_
                                                 _%__splice345558345559%_
                                                 _%$%target337278338067%_
                                                 _%$%tl337280338069%_)
                                                (_%__kont345568345569%_))))
                                        (_%__kont345568345569%_))
                                    (_%__kont345568345569%_))))
                            (_%__kont345568345569%_))
                        (_%__kont345568345569%_))
                    (_%__kont345568345569%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345568345569%_))))
                                            (_%__match346047346048%_
                                             _%$%e337239337963%_
                                             _%$%hd337240337966%_
                                             _%$%tl337241337968%_
                                             _%$%e337242337971%_
                                             _%$%hd337243337974%_
                                             _%$%tl337244337976%_
                                             _%$%e337245337979%_
                                             _%$%hd337246337982%_
                                             _%$%tl337247337984%_
                                             _%$%e337248337987%_
                                             _%$%hd337249337990%_
                                             _%$%tl337250337992%_
                                             _%$%e337251337995%_
                                             _%$%hd337252337998%_
                                             _%$%tl337253338000%_
                                             _%$%e337254338003%_
                                             _%$%hd337255338006%_
                                             _%$%tl337256338008%_
                                             _%$%e337257338011%_
                                             _%$%hd337258338014%_
                                             _%$%tl337259338016%_
                                             _%$%e337260338019%_
                                             _%$%hd337261338022%_
                                             _%$%tl337262338024%_))
                                        (_%__match346047346048%_
                                         _%$%e337239337963%_
                                         _%$%hd337240337966%_
                                         _%$%tl337241337968%_
                                         _%$%e337242337971%_
                                         _%$%hd337243337974%_
                                         _%$%tl337244337976%_
                                         _%$%e337245337979%_
                                         _%$%hd337246337982%_
                                         _%$%tl337247337984%_
                                         _%$%e337248337987%_
                                         _%$%hd337249337990%_
                                         _%$%tl337250337992%_
                                         _%$%e337251337995%_
                                         _%$%hd337252337998%_
                                         _%$%tl337253338000%_
                                         _%$%e337254338003%_
                                         _%$%hd337255338006%_
                                         _%$%tl337256338008%_
                                         _%$%e337257338011%_
                                         _%$%hd337258338014%_
                                         _%$%tl337259338016%_
                                         _%$%e337260338019%_
                                         _%$%hd337261338022%_
                                         _%$%tl337262338024%_))))
                                (_%__match346047346048%_
                                 _%$%e337239337963%_
                                 _%$%hd337240337966%_
                                 _%$%tl337241337968%_
                                 _%$%e337242337971%_
                                 _%$%hd337243337974%_
                                 _%$%tl337244337976%_
                                 _%$%e337245337979%_
                                 _%$%hd337246337982%_
                                 _%$%tl337247337984%_
                                 _%$%e337248337987%_
                                 _%$%hd337249337990%_
                                 _%$%tl337250337992%_
                                 _%$%e337251337995%_
                                 _%$%hd337252337998%_
                                 _%$%tl337253338000%_
                                 _%$%e337254338003%_
                                 _%$%hd337255338006%_
                                 _%$%tl337256338008%_
                                 _%$%e337257338011%_
                                 _%$%hd337258338014%_
                                 _%$%tl337259338016%_
                                 _%$%e337260338019%_
                                 _%$%hd337261338022%_
                                 _%$%tl337262338024%_))
                            (_%__match345833345834%_
                             _%$%e337239337963%_
                             _%$%hd337240337966%_
                             _%$%tl337241337968%_
                             _%$%e337242337971%_
                             _%$%hd337243337974%_
                             _%$%tl337244337976%_
                             _%$%e337245337979%_
                             _%$%hd337246337982%_
                             _%$%tl337247337984%_
                             _%$%e337248337987%_
                             _%$%hd337249337990%_
                             _%$%tl337250337992%_
                             _%$%e337251337995%_
                             _%$%hd337252337998%_
                             _%$%tl337253338000%_
                             _%$%e337254338003%_
                             _%$%hd337255338006%_
                             _%$%tl337256338008%_
                             _%$%e337257338011%_
                             _%$%hd337258338014%_
                             _%$%tl337259338016%_
                             _%$%e337260338019%_
                             _%$%hd337261338022%_
                             _%$%tl337262338024%_
                             _%$%e337263338027%_
                             _%$%hd337264338030%_
                             _%$%tl337265338032%_))))
                     (_%__match345655345656%_
                      (lambda (_%$%e337195338188%_
                               _%$%hd337196338191%_
                               _%$%tl337197338193%_
                               _%$%e337198338196%_
                               _%$%hd337199338199%_
                               _%$%tl337200338201%_
                               _%$%e337201338204%_
                               _%$%hd337202338207%_
                               _%$%tl337203338209%_
                               _%$%e337204338212%_
                               _%$%hd337205338215%_
                               _%$%tl337206338217%_
                               _%$%e337207338220%_
                               _%$%hd337208338223%_
                               _%$%tl337209338225%_
                               _%$%e337210338228%_
                               _%$%hd337211338231%_
                               _%$%tl337212338233%_
                               _%$%e337213338236%_
                               _%$%hd337214338239%_
                               _%$%tl337215338241%_
                               _%$%e337216338244%_
                               _%$%hd337217338247%_
                               _%$%tl337218338249%_
                               _%$%e337219338252%_
                               _%$%hd337220338255%_
                               _%$%tl337221338257%_
                               _%$%e337222338260%_
                               _%$%hd337223338263%_
                               _%$%tl337224338265%_
                               _%__splice345554345555%_
                               _%$%target337225338268%_
                               _%$%tl337227338270%_)
                        (letrec ((_%$%loop337228338273%_
                                  (lambda (_%$%hd337226338276%_
                                           _%$%args337232338278%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd337226338276%_))
                                        (let ((_%$%e337229338280%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd337226338276%_))))
                                          (let ((_%$%lp-tl337231338285%_
                                                 (##cdr _%$%e337229338280%_))
                                                (_%$%lp-hd337230338283%_
                                                 (##car _%$%e337229338280%_)))
                                            (let ((__tmp346326
                                                   (cons _%$%lp-hd337230338283%_
                                                         _%$%args337232338278%_)))
                                              (declare (not safe))
                                              (_%$%loop337228338273%_
                                               _%$%lp-tl337231338285%_
                                               __tmp346326))))
                                        (let ((_%$%args337233338288%_
                                               (reverse _%$%args337232338278%_)))
                                          (let ((_%$%g337191338290%_
                                                 _%$%args337233338288%_)
                                                (_%$%g337192338291%_
                                                 _%$%hd337223338263%_)
                                                (_%$%g337193338292%_
                                                 _%$%hd337214338239%_)
                                                (_%$%g337194338293%_
                                                 _%$%hd337205338215%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337194338293%_
                                                        'call-method))
                                                     (let ((__tmp346327
                                                            (##unchecked-structure-ref
                                                             _%self337168%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g337193338292%_
                                                        __tmp346327)))
                                                (_%__kont345552345553%_
                                                 _%$%g337191338290%_
                                                 _%$%g337192338291%_
                                                 _%$%g337193338292%_
                                                 _%$%g337194338293%_)
                                                (_%__match345843345844%_
                                                 _%$%e337195338188%_
                                                 _%$%hd337196338191%_
                                                 _%$%tl337197338193%_
                                                 _%$%e337198338196%_
                                                 _%$%hd337199338199%_
                                                 _%$%tl337200338201%_
                                                 _%$%e337201338204%_
                                                 _%$%hd337202338207%_
                                                 _%$%tl337203338209%_
                                                 _%$%e337204338212%_
                                                 _%$%hd337205338215%_
                                                 _%$%tl337206338217%_
                                                 _%$%e337207338220%_
                                                 _%$%hd337208338223%_
                                                 _%$%tl337209338225%_
                                                 _%$%e337210338228%_
                                                 _%$%hd337211338231%_
                                                 _%$%tl337212338233%_
                                                 _%$%e337213338236%_
                                                 _%$%hd337214338239%_
                                                 _%$%tl337215338241%_
                                                 _%$%e337216338244%_
                                                 _%$%hd337217338247%_
                                                 _%$%tl337218338249%_
                                                 _%$%e337219338252%_
                                                 _%$%hd337220338255%_
                                                 _%$%tl337221338257%_
                                                 _%$%e337222338260%_
                                                 _%$%hd337223338263%_
                                                 _%$%tl337224338265%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop337228338273%_
                             _%$%target337225338268%_
                             '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx345550345551%_))
                    (let ((_%$%e337195338188%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx345550345551%_))))
                      (let ((_%$%tl337197338193%_ (##cdr _%$%e337195338188%_))
                            (_%$%hd337196338191%_ (##car _%$%e337195338188%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337197338193%_))
                            (let ((_%$%e337198338196%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337197338193%_))))
                              (let ((_%$%tl337200338201%_
                                     (##cdr _%$%e337198338196%_))
                                    (_%$%hd337199338199%_
                                     (##car _%$%e337198338196%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd337199338199%_))
                                    (let ((_%$%e337201338204%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd337199338199%_))))
                                      (let ((_%$%tl337203338209%_
                                             (##cdr _%$%e337201338204%_))
                                            (_%$%hd337202338207%_
                                             (##car _%$%e337201338204%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd337202338207%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd337202338207%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl337203338209%_))
                                                    (let ((_%$%e337204338212%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl337203338209%_))))
                                                      (let ((_%$%tl337206338217%_
                                                             (##cdr _%$%e337204338212%_))
                                                            (_%$%hd337205338215%_
                                                             (##car _%$%e337204338212%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl337206338217%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl337200338201%_))
                        (let ((_%$%e337207338220%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl337200338201%_))))
                          (let ((_%$%tl337209338225%_
                                 (##cdr _%$%e337207338220%_))
                                (_%$%hd337208338223%_
                                 (##car _%$%e337207338220%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd337208338223%_))
                                (let ((_%$%e337210338228%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd337208338223%_))))
                                  (let ((_%$%tl337212338233%_
                                         (##cdr _%$%e337210338228%_))
                                        (_%$%hd337211338231%_
                                         (##car _%$%e337210338228%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd337211338231%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd337211338231%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl337212338233%_))
                                                (let ((_%$%e337213338236%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl337212338233%_))))
                                                  (let ((_%$%tl337215338241%_
                                                         (##cdr _%$%e337213338236%_))
                                                        (_%$%hd337214338239%_
                                                         (##car _%$%e337213338236%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl337215338241%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl337209338225%_))
                                                            (let ((_%$%e337216338244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl337209338225%_))))
                      (let ((_%$%tl337218338249%_ (##cdr _%$%e337216338244%_))
                            (_%$%hd337217338247%_ (##car _%$%e337216338244%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd337217338247%_))
                            (let ((_%$%e337219338252%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd337217338247%_))))
                              (let ((_%$%tl337221338257%_
                                     (##cdr _%$%e337219338252%_))
                                    (_%$%hd337220338255%_
                                     (##car _%$%e337219338252%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd337220338255%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#quote
                                           _%$%hd337220338255%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl337221338257%_))
                                            (let ((_%$%e337222338260%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl337221338257%_))))
                                              (let ((_%$%tl337224338265%_
                                                     (##cdr _%$%e337222338260%_))
                                                    (_%$%hd337223338263%_
                                                     (##car _%$%e337222338260%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl337224338265%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%tl337218338249%_))
                                                        (let ((_%__splice345554345555%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice->vector
                          _%$%tl337218338249%_
                          '0))))
                  (let ((_%$%tl337227338270%_
                         (##vector-ref _%__splice345554345555%_ '1))
                        (_%$%target337225338268%_
                         (##vector-ref _%__splice345554345555%_ '0)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl337227338270%_))
                        (_%__match345655345656%_
                         _%$%e337195338188%_
                         _%$%hd337196338191%_
                         _%$%tl337197338193%_
                         _%$%e337198338196%_
                         _%$%hd337199338199%_
                         _%$%tl337200338201%_
                         _%$%e337201338204%_
                         _%$%hd337202338207%_
                         _%$%tl337203338209%_
                         _%$%e337204338212%_
                         _%$%hd337205338215%_
                         _%$%tl337206338217%_
                         _%$%e337207338220%_
                         _%$%hd337208338223%_
                         _%$%tl337209338225%_
                         _%$%e337210338228%_
                         _%$%hd337211338231%_
                         _%$%tl337212338233%_
                         _%$%e337213338236%_
                         _%$%hd337214338239%_
                         _%$%tl337215338241%_
                         _%$%e337216338244%_
                         _%$%hd337217338247%_
                         _%$%tl337218338249%_
                         _%$%e337219338252%_
                         _%$%hd337220338255%_
                         _%$%tl337221338257%_
                         _%$%e337222338260%_
                         _%$%hd337223338263%_
                         _%$%tl337224338265%_
                         _%__splice345554345555%_
                         _%$%target337225338268%_
                         _%$%tl337227338270%_)
                        (_%__match345843345844%_
                         _%$%e337195338188%_
                         _%$%hd337196338191%_
                         _%$%tl337197338193%_
                         _%$%e337198338196%_
                         _%$%hd337199338199%_
                         _%$%tl337200338201%_
                         _%$%e337201338204%_
                         _%$%hd337202338207%_
                         _%$%tl337203338209%_
                         _%$%e337204338212%_
                         _%$%hd337205338215%_
                         _%$%tl337206338217%_
                         _%$%e337207338220%_
                         _%$%hd337208338223%_
                         _%$%tl337209338225%_
                         _%$%e337210338228%_
                         _%$%hd337211338231%_
                         _%$%tl337212338233%_
                         _%$%e337213338236%_
                         _%$%hd337214338239%_
                         _%$%tl337215338241%_
                         _%$%e337216338244%_
                         _%$%hd337217338247%_
                         _%$%tl337218338249%_
                         _%$%e337219338252%_
                         _%$%hd337220338255%_
                         _%$%tl337221338257%_
                         _%$%e337222338260%_
                         _%$%hd337223338263%_
                         _%$%tl337224338265%_))))
                (_%__match345843345844%_
                 _%$%e337195338188%_
                 _%$%hd337196338191%_
                 _%$%tl337197338193%_
                 _%$%e337198338196%_
                 _%$%hd337199338199%_
                 _%$%tl337200338201%_
                 _%$%e337201338204%_
                 _%$%hd337202338207%_
                 _%$%tl337203338209%_
                 _%$%e337204338212%_
                 _%$%hd337205338215%_
                 _%$%tl337206338217%_
                 _%$%e337207338220%_
                 _%$%hd337208338223%_
                 _%$%tl337209338225%_
                 _%$%e337210338228%_
                 _%$%hd337211338231%_
                 _%$%tl337212338233%_
                 _%$%e337213338236%_
                 _%$%hd337214338239%_
                 _%$%tl337215338241%_
                 _%$%e337216338244%_
                 _%$%hd337217338247%_
                 _%$%tl337218338249%_
                 _%$%e337219338252%_
                 _%$%hd337220338255%_
                 _%$%tl337221338257%_
                 _%$%e337222338260%_
                 _%$%hd337223338263%_
                 _%$%tl337224338265%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match346047346048%_
                                                     _%$%e337195338188%_
                                                     _%$%hd337196338191%_
                                                     _%$%tl337197338193%_
                                                     _%$%e337198338196%_
                                                     _%$%hd337199338199%_
                                                     _%$%tl337200338201%_
                                                     _%$%e337201338204%_
                                                     _%$%hd337202338207%_
                                                     _%$%tl337203338209%_
                                                     _%$%e337204338212%_
                                                     _%$%hd337205338215%_
                                                     _%$%tl337206338217%_
                                                     _%$%e337207338220%_
                                                     _%$%hd337208338223%_
                                                     _%$%tl337209338225%_
                                                     _%$%e337210338228%_
                                                     _%$%hd337211338231%_
                                                     _%$%tl337212338233%_
                                                     _%$%e337213338236%_
                                                     _%$%hd337214338239%_
                                                     _%$%tl337215338241%_
                                                     _%$%e337216338244%_
                                                     _%$%hd337217338247%_
                                                     _%$%tl337218338249%_))))
                                            (_%__match346047346048%_
                                             _%$%e337195338188%_
                                             _%$%hd337196338191%_
                                             _%$%tl337197338193%_
                                             _%$%e337198338196%_
                                             _%$%hd337199338199%_
                                             _%$%tl337200338201%_
                                             _%$%e337201338204%_
                                             _%$%hd337202338207%_
                                             _%$%tl337203338209%_
                                             _%$%e337204338212%_
                                             _%$%hd337205338215%_
                                             _%$%tl337206338217%_
                                             _%$%e337207338220%_
                                             _%$%hd337208338223%_
                                             _%$%tl337209338225%_
                                             _%$%e337210338228%_
                                             _%$%hd337211338231%_
                                             _%$%tl337212338233%_
                                             _%$%e337213338236%_
                                             _%$%hd337214338239%_
                                             _%$%tl337215338241%_
                                             _%$%e337216338244%_
                                             _%$%hd337217338247%_
                                             _%$%tl337218338249%_))
                                        (_%__match345723345724%_
                                         _%$%e337195338188%_
                                         _%$%hd337196338191%_
                                         _%$%tl337197338193%_
                                         _%$%e337198338196%_
                                         _%$%hd337199338199%_
                                         _%$%tl337200338201%_
                                         _%$%e337201338204%_
                                         _%$%hd337202338207%_
                                         _%$%tl337203338209%_
                                         _%$%e337204338212%_
                                         _%$%hd337205338215%_
                                         _%$%tl337206338217%_
                                         _%$%e337207338220%_
                                         _%$%hd337208338223%_
                                         _%$%tl337209338225%_
                                         _%$%e337210338228%_
                                         _%$%hd337211338231%_
                                         _%$%tl337212338233%_
                                         _%$%e337213338236%_
                                         _%$%hd337214338239%_
                                         _%$%tl337215338241%_
                                         _%$%e337216338244%_
                                         _%$%hd337217338247%_
                                         _%$%tl337218338249%_
                                         _%$%e337219338252%_
                                         _%$%hd337220338255%_
                                         _%$%tl337221338257%_))
                                    (_%__match346047346048%_
                                     _%$%e337195338188%_
                                     _%$%hd337196338191%_
                                     _%$%tl337197338193%_
                                     _%$%e337198338196%_
                                     _%$%hd337199338199%_
                                     _%$%tl337200338201%_
                                     _%$%e337201338204%_
                                     _%$%hd337202338207%_
                                     _%$%tl337203338209%_
                                     _%$%e337204338212%_
                                     _%$%hd337205338215%_
                                     _%$%tl337206338217%_
                                     _%$%e337207338220%_
                                     _%$%hd337208338223%_
                                     _%$%tl337209338225%_
                                     _%$%e337210338228%_
                                     _%$%hd337211338231%_
                                     _%$%tl337212338233%_
                                     _%$%e337213338236%_
                                     _%$%hd337214338239%_
                                     _%$%tl337215338241%_
                                     _%$%e337216338244%_
                                     _%$%hd337217338247%_
                                     _%$%tl337218338249%_))))
                            (_%__match346047346048%_
                             _%$%e337195338188%_
                             _%$%hd337196338191%_
                             _%$%tl337197338193%_
                             _%$%e337198338196%_
                             _%$%hd337199338199%_
                             _%$%tl337200338201%_
                             _%$%e337201338204%_
                             _%$%hd337202338207%_
                             _%$%tl337203338209%_
                             _%$%e337204338212%_
                             _%$%hd337205338215%_
                             _%$%tl337206338217%_
                             _%$%e337207338220%_
                             _%$%hd337208338223%_
                             _%$%tl337209338225%_
                             _%$%e337210338228%_
                             _%$%hd337211338231%_
                             _%$%tl337212338233%_
                             _%$%e337213338236%_
                             _%$%hd337214338239%_
                             _%$%tl337215338241%_
                             _%$%e337216338244%_
                             _%$%hd337217338247%_
                             _%$%tl337218338249%_))))
                    (_%__match345985345986%_
                     _%$%e337195338188%_
                     _%$%hd337196338191%_
                     _%$%tl337197338193%_
                     _%$%e337198338196%_
                     _%$%hd337199338199%_
                     _%$%tl337200338201%_
                     _%$%e337201338204%_
                     _%$%hd337202338207%_
                     _%$%tl337203338209%_
                     _%$%e337204338212%_
                     _%$%hd337205338215%_
                     _%$%tl337206338217%_
                     _%$%e337207338220%_
                     _%$%hd337208338223%_
                     _%$%tl337209338225%_
                     _%$%e337210338228%_
                     _%$%hd337211338231%_
                     _%$%tl337212338233%_
                     _%$%e337213338236%_
                     _%$%hd337214338239%_
                     _%$%tl337215338241%_))
                (_%__kont345568345569%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345568345569%_))
                                            (_%__kont345568345569%_))
                                        (_%__kont345568345569%_))))
                                (_%__kont345568345569%_))))
                        (_%__kont345568345569%_))
                    (_%__kont345568345569%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345568345569%_))
                                                (_%__kont345568345569%_))
                                            (_%__kont345568345569%_))))
                                    (_%__kont345568345569%_))))
                            (_%__kont345568345569%_))))
                    (_%__kont345568345569%_)))))))))
  (define gxc#subst-object-refs-call%
    (lambda (_%self337136%_ _%stx337137%_)
      (let ((_%self337146%_ _%self337136%_))
        (gxc#__subst-object-refs-call% _%self337146%_ _%stx337137%_)))))
