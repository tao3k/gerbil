(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::generate-method-specializers::t
    (let ((__tmp346269 (list gxc#::identity::t))
          (__tmp346268 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-method-specializers::t
       '::generate-method-specializers
       __tmp346269
       '()
       __tmp346268
       '#f)))
  (define gxc#::generate-method-specializers?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#::generate-method-specializers::t)))
  (define gxc#make-::generate-method-specializers
    (lambda _%$args345008%_
      (##apply make-instance
               gxc#::generate-method-specializers::t
               _%$args345008%_)))
  (define gxc#::generate-method-specializers-bind-methods!
    (let ((__tmp346270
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
      (##fast-call make-atomic-promise __tmp346270)))
  (define gxc#apply-generate-method-specializers
    (lambda (_%stx344998%_)
      (force gxc#::generate-method-specializers-bind-methods!)
      (let* ((_%self345001%_
              (let ((__obj346248
                     (##structure gxc#::generate-method-specializers::t)))
                __obj346248))
             (__tmp346271
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self345001%_
                   _%stx344998%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp346271
         gxc#current-compile-method
         _%self345001%_))))
  (define gxc#::extract-receiver::t
    (let ((__tmp346273 (list gxc#::false::t))
          (__tmp346272 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::extract-receiver::t
       '::extract-receiver
       __tmp346273
       '()
       __tmp346272
       '#f)))
  (define gxc#::extract-receiver?
    (let () (##fast-call __make-class-predicate gxc#::extract-receiver::t)))
  (define gxc#make-::extract-receiver
    (lambda _%$args344995%_
      (##apply make-instance gxc#::extract-receiver::t _%$args344995%_)))
  (define gxc#::extract-receiver-bind-methods!
    (let ((__tmp346274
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
      (##fast-call make-atomic-promise __tmp346274)))
  (define gxc#apply-extract-receiver
    (lambda (_%stx344985%_)
      (force gxc#::extract-receiver-bind-methods!)
      (let* ((_%self344988%_
              (let ((__obj346250 (##structure gxc#::extract-receiver::t)))
                __obj346250))
             (__tmp346275
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self344988%_
                   _%stx344985%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp346275
         gxc#current-compile-method
         _%self344988%_))))
  (define gxc#::collect-object-refs::t
    (let ((__tmp346277 (list gxc#::void::t))
          (__tmp346276 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-object-refs::t
       '::collect-object-refs
       __tmp346277
       '(receiver methods slots)
       __tmp346276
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
    (lambda (_%@@keywords344933%_
             _%$%receiver344928344934%_
             _%$%methods344929344936%_
             _%$%slots344930344938%_)
      (let* ((_%receiver344941%_
              (if (eq? _%$%receiver344928344934%_ absent-value)
                  '#f
                  _%$%receiver344928344934%_))
             (_%methods344943%_
              (if (eq? _%$%methods344929344936%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344929344936%_))
             (_%slots344945%_
              (if (eq? _%$%slots344930344938%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344930344938%_))
             (_%methods344957%_ _%methods344943%_)
             (_%slots344962%_ _%slots344945%_))
        (##structure
         gxc#::collect-object-refs::t
         _%receiver344941%_
         _%methods344957%_
         _%slots344962%_))))
  (define gxc#__make-::collect-object-refs__@
    (letrec ((_g346281_
              (lambda (_g346282_
                       #!optional
                       (_g346284_ '#!missing-argument)
                       #!rest
                       _g346283_)
                (if (##vector? _g346282_)
                    (let _g346285_ ((_g346287_ _g346284_) (_g346288_ #f))
                      (cond ((##not (##pair? _g346287_))
                             (##apply gxc#__make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346284_))
                            ((##keyword? (##car _g346287_))
                             (let _g346286_ ((_g346287_ _g346287_)
                                             (_g346278_ absent-value)
                                             (_g346279_ absent-value)
                                             (_g346280_ absent-value))
                               (if (##pair? _g346287_)
                                   (let ((_g346289_ (##car _g346287_))
                                         (_g346290_ (##cdr _g346287_)))
                                     (cond ((##not (##pair? _g346290_))
                                            (##apply keyword-dispatch
                                                     _g346282_
                                                     _g346281_
                                                     _g346284_))
                                           ((and (##eq? _g346289_ 'receiver:)
                                                 (##eq? _g346278_
                                                        absent-value))
                                            (_g346286_
                                             (##cdr _g346290_)
                                             (##car _g346290_)
                                             _g346279_
                                             _g346280_))
                                           ((and (##eq? _g346289_ 'methods:)
                                                 (##eq? _g346279_
                                                        absent-value))
                                            (_g346286_
                                             (##cdr _g346290_)
                                             _g346278_
                                             (##car _g346290_)
                                             _g346280_))
                                           ((and (##eq? _g346289_ 'slots:)
                                                 (##eq? _g346280_
                                                        absent-value))
                                            (_g346286_
                                             (##cdr _g346290_)
                                             _g346278_
                                             _g346279_
                                             (##car _g346290_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346282_
                                                     _g346281_
                                                     _g346284_))))
                                   (if _g346288_
                                       (begin
                                         (##set-cdr! _g346288_ '())
                                         (##apply gxc#__make-::collect-object-refs__%
                                                  #f
                                                  _g346278_
                                                  _g346279_
                                                  _g346280_
                                                  _g346284_))
                                       (gxc#__make-::collect-object-refs__%
                                        #f
                                        _g346278_
                                        _g346279_
                                        _g346280_)))))
                            ((or (##eq? (##car _g346287_) '#!key)
                                 (##eq? (##car _g346287_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346282_
                                      _g346281_
                                      _g346284_))
                            (else (_g346285_ (##cdr _g346287_) _g346287_))))
                    (##apply gxc#__make-::collect-object-refs__%
                             _g346282_
                             (symbolic-table-ref
                              _g346282_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346282_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346282_
                              'slots:
                              absent-value)
                             (if (##eq? _g346284_ '#!missing-argument)
                                 _g346283_
                                 (##cons _g346284_ _g346283_)))))))
      _g346281_))
  (define gxc#__make-::collect-object-refs
    (lambda _%$%args344931344982%_
      (gxc#__make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344931344982%_)))
  (define gxc#make-::collect-object-refs__%
    (lambda (_%@@keywords344874%_
             _%$%receiver344869344875%_
             _%$%methods344870344877%_
             _%$%slots344871344879%_)
      (let* ((_%receiver344882%_
              (if (eq? _%$%receiver344869344875%_ absent-value)
                  '#f
                  _%$%receiver344869344875%_))
             (_%methods344885%_
              (if (eq? _%$%methods344870344877%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344870344877%_))
             (_%slots344887%_
              (if (eq? _%$%slots344871344879%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344871344879%_))
             (_%methods344899%_
              (let ((_g346252_ _%methods344885%_))
                (if (##structure-direct-instance-of? _g346252_ 'HashTable::t)
                    _g346252_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346252_)))))
             (_%slots344904%_
              (let ((_g346253_ _%slots344887%_))
                (if (##structure-direct-instance-of? _g346253_ 'HashTable::t)
                    _g346253_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346253_))))))
        (gxc#__make-::collect-object-refs__%
         '#f
         _%receiver344882%_
         _%methods344899%_
         _%slots344904%_))))
  (define gxc#make-::collect-object-refs__@
    (letrec ((_g346294_
              (lambda (_g346295_
                       #!optional
                       (_g346297_ '#!missing-argument)
                       #!rest
                       _g346296_)
                (if (##vector? _g346295_)
                    (let _g346298_ ((_g346300_ _g346297_) (_g346301_ #f))
                      (cond ((##not (##pair? _g346300_))
                             (##apply gxc#make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346297_))
                            ((##keyword? (##car _g346300_))
                             (let _g346299_ ((_g346300_ _g346300_)
                                             (_g346291_ absent-value)
                                             (_g346292_ absent-value)
                                             (_g346293_ absent-value))
                               (if (##pair? _g346300_)
                                   (let ((_g346302_ (##car _g346300_))
                                         (_g346303_ (##cdr _g346300_)))
                                     (cond ((##not (##pair? _g346303_))
                                            (##apply keyword-dispatch
                                                     _g346295_
                                                     _g346294_
                                                     _g346297_))
                                           ((and (##eq? _g346302_ 'receiver:)
                                                 (##eq? _g346291_
                                                        absent-value))
                                            (_g346299_
                                             (##cdr _g346303_)
                                             (##car _g346303_)
                                             _g346292_
                                             _g346293_))
                                           ((and (##eq? _g346302_ 'methods:)
                                                 (##eq? _g346292_
                                                        absent-value))
                                            (_g346299_
                                             (##cdr _g346303_)
                                             _g346291_
                                             (##car _g346303_)
                                             _g346293_))
                                           ((and (##eq? _g346302_ 'slots:)
                                                 (##eq? _g346293_
                                                        absent-value))
                                            (_g346299_
                                             (##cdr _g346303_)
                                             _g346291_
                                             _g346292_
                                             (##car _g346303_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346295_
                                                     _g346294_
                                                     _g346297_))))
                                   (if _g346301_
                                       (begin
                                         (##set-cdr! _g346301_ '())
                                         (##apply gxc#make-::collect-object-refs__%
                                                  #f
                                                  _g346291_
                                                  _g346292_
                                                  _g346293_
                                                  _g346297_))
                                       (gxc#make-::collect-object-refs__%
                                        #f
                                        _g346291_
                                        _g346292_
                                        _g346293_)))))
                            ((or (##eq? (##car _g346300_) '#!key)
                                 (##eq? (##car _g346300_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346295_
                                      _g346294_
                                      _g346297_))
                            (else (_g346298_ (##cdr _g346300_) _g346300_))))
                    (##apply gxc#make-::collect-object-refs__%
                             _g346295_
                             (symbolic-table-ref
                              _g346295_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346295_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346295_
                              'slots:
                              absent-value)
                             (if (##eq? _g346297_ '#!missing-argument)
                                 _g346296_
                                 (##cons _g346297_ _g346296_)))))))
      _g346294_))
  (define gxc#make-::collect-object-refs
    (lambda _%$%args344872344924%_
      (gxc#make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344872344924%_)))
  (define gxc#__::collect-object-refs-methods-set!
    (lambda (_%$obj344843%_ _%methods344844%_)
      (let* ((_%$obj344853%_ _%$obj344843%_)
             (_%methods344858%_ _%methods344844%_))
        (##unchecked-structure-set!
         _%$obj344853%_
         _%methods344858%_
         '2
         '#f
         '#f))))
  (define gxc#::collect-object-refs-methods-set!
    (lambda (_%$obj344814%_ _%methods344815%_)
      (let* ((_%$obj344828%_
              (let ((_%val344825%_ _%$obj344814%_))
                (if (##structure-direct-instance-of?
                     _%val344825%_
                     'gxc#::collect-object-refs::t)
                    _%val344825%_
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
                         _%val344825%_))
                      '#!void))))
             (_%methods344833%_
              (let ((_g346254_ _%methods344815%_))
                (if (##structure-direct-instance-of? _g346254_ 'HashTable::t)
                    _g346254_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346254_))))))
        (gxc#__::collect-object-refs-methods-set!
         _%$obj344828%_
         _%methods344833%_))))
  (define gxc#__::collect-object-refs-slots-set!
    (lambda (_%$obj344789%_ _%slots344790%_)
      (let* ((_%$obj344799%_ _%$obj344789%_) (_%slots344804%_ _%slots344790%_))
        (##unchecked-structure-set!
         _%$obj344799%_
         _%slots344804%_
         '3
         '#f
         '#f))))
  (define gxc#::collect-object-refs-slots-set!
    (lambda (_%$obj344759%_ _%slots344761%_)
      (let* ((_%$obj344774%_
              (let ((_%val344771%_ _%$obj344759%_))
                (if (##structure-direct-instance-of?
                     _%val344771%_
                     'gxc#::collect-object-refs::t)
                    _%val344771%_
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
                         _%val344771%_))
                      '#!void))))
             (_%slots344779%_
              (let ((_g346255_ _%slots344761%_))
                (if (##structure-direct-instance-of? _g346255_ 'HashTable::t)
                    _g346255_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346255_))))))
        (gxc#__::collect-object-refs-slots-set!
         _%$obj344774%_
         _%slots344779%_))))
  (define gxc#::collect-object-refs-bind-methods!
    (let ((__tmp346304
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
      (##fast-call make-atomic-promise __tmp346304)))
  (define gxc#__apply-collect-object-refs__%
    (lambda (_%@@keywords344681%_
             _%$%receiver344676344682%_
             _%$%methods344677344683%_
             _%$%slots344678344684%_
             _%stx344685%_)
      (let* ((_%receiver344687%_
              (if (eq? _%$%receiver344676344682%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344676344682%_))
             (_%methods344689%_
              (if (eq? _%$%methods344677344683%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344677344683%_))
             (_%slots344691%_
              (if (eq? _%$%slots344678344684%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344678344684%_))
             (_%methods344703%_ _%methods344689%_)
             (_%slots344708%_ _%slots344691%_))
        (force gxc#::collect-object-refs-bind-methods!)
        (let* ((_%self344740%_
                (let* ((_%receiver344718%_ _%receiver344687%_)
                       (_%methods344721%_ _%methods344703%_)
                       (_%slots344724%_ _%slots344708%_)
                       (_%methods344728%_ _%methods344721%_)
                       (_%slots344736%_ _%slots344724%_))
                  (gxc#__make-::collect-object-refs__%
                   '#f
                   _%receiver344718%_
                   _%methods344728%_
                   _%slots344736%_)))
               (__tmp346305
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self344740%_
                     _%stx344685%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp346305
           gxc#current-compile-method
           _%self344740%_)))))
  (define gxc#__apply-collect-object-refs__@
    (letrec ((_g346309_
              (lambda (_g346310_
                       #!optional
                       (_g346312_ '#!missing-argument)
                       #!rest
                       _g346311_)
                (if (##vector? _g346310_)
                    (let _g346313_ ((_g346315_ _g346312_) (_g346316_ #f))
                      (cond ((##not (##pair? _g346315_))
                             (##apply gxc#__apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346312_))
                            ((##keyword? (##car _g346315_))
                             (let _g346314_ ((_g346315_ _g346315_)
                                             (_g346306_ absent-value)
                                             (_g346307_ absent-value)
                                             (_g346308_ absent-value))
                               (if (##pair? _g346315_)
                                   (let ((_g346317_ (##car _g346315_))
                                         (_g346318_ (##cdr _g346315_)))
                                     (cond ((##not (##pair? _g346318_))
                                            (##apply keyword-dispatch
                                                     _g346310_
                                                     _g346309_
                                                     _g346312_))
                                           ((and (##eq? _g346317_ 'receiver:)
                                                 (##eq? _g346306_
                                                        absent-value))
                                            (_g346314_
                                             (##cdr _g346318_)
                                             (##car _g346318_)
                                             _g346307_
                                             _g346308_))
                                           ((and (##eq? _g346317_ 'methods:)
                                                 (##eq? _g346307_
                                                        absent-value))
                                            (_g346314_
                                             (##cdr _g346318_)
                                             _g346306_
                                             (##car _g346318_)
                                             _g346308_))
                                           ((and (##eq? _g346317_ 'slots:)
                                                 (##eq? _g346308_
                                                        absent-value))
                                            (_g346314_
                                             (##cdr _g346318_)
                                             _g346306_
                                             _g346307_
                                             (##car _g346318_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346310_
                                                     _g346309_
                                                     _g346312_))))
                                   (if _g346316_
                                       (begin
                                         (##set-cdr! _g346316_ '())
                                         (##apply gxc#__apply-collect-object-refs__%
                                                  #f
                                                  _g346306_
                                                  _g346307_
                                                  _g346308_
                                                  _g346312_))
                                       (gxc#__apply-collect-object-refs__%
                                        #f
                                        _g346306_
                                        _g346307_
                                        _g346308_)))))
                            ((or (##eq? (##car _g346315_) '#!key)
                                 (##eq? (##car _g346315_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346310_
                                      _g346309_
                                      _g346312_))
                            (else (_g346313_ (##cdr _g346315_) _g346315_))))
                    (##apply gxc#__apply-collect-object-refs__%
                             _g346310_
                             (symbolic-table-ref
                              _g346310_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346310_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346310_
                              'slots:
                              absent-value)
                             (if (##eq? _g346312_ '#!missing-argument)
                                 _g346311_
                                 (##cons _g346312_ _g346311_)))))))
      _g346309_))
  (define gxc#__apply-collect-object-refs
    (lambda _%$%args344679344755%_
      (gxc#__apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344679344755%_)))
  (define gxc#apply-collect-object-refs__%
    (lambda (_%@@keywords344624%_
             _%$%receiver344619344625%_
             _%$%methods344620344626%_
             _%$%slots344621344627%_
             _%stx344628%_)
      (let* ((_%receiver344631%_
              (if (eq? _%$%receiver344619344625%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344619344625%_))
             (_%methods344633%_
              (if (eq? _%$%methods344620344626%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344620344626%_))
             (_%slots344635%_
              (if (eq? _%$%slots344621344627%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344621344627%_))
             (_%methods344647%_
              (let ((_g346256_ _%methods344633%_))
                (if (##structure-direct-instance-of? _g346256_ 'HashTable::t)
                    _g346256_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346256_)))))
             (_%slots344652%_
              (let ((_g346257_ _%slots344635%_))
                (if (##structure-direct-instance-of? _g346257_ 'HashTable::t)
                    _g346257_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346257_))))))
        (gxc#__apply-collect-object-refs__%
         '#f
         _%receiver344631%_
         _%methods344647%_
         _%slots344652%_
         _%stx344628%_))))
  (define gxc#apply-collect-object-refs__@
    (letrec ((_g346322_
              (lambda (_g346323_
                       #!optional
                       (_g346325_ '#!missing-argument)
                       #!rest
                       _g346324_)
                (if (##vector? _g346323_)
                    (let _g346326_ ((_g346328_ _g346325_) (_g346329_ #f))
                      (cond ((##not (##pair? _g346328_))
                             (##apply gxc#apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346325_))
                            ((##keyword? (##car _g346328_))
                             (let _g346327_ ((_g346328_ _g346328_)
                                             (_g346319_ absent-value)
                                             (_g346320_ absent-value)
                                             (_g346321_ absent-value))
                               (if (##pair? _g346328_)
                                   (let ((_g346330_ (##car _g346328_))
                                         (_g346331_ (##cdr _g346328_)))
                                     (cond ((##not (##pair? _g346331_))
                                            (##apply keyword-dispatch
                                                     _g346323_
                                                     _g346322_
                                                     _g346325_))
                                           ((and (##eq? _g346330_ 'receiver:)
                                                 (##eq? _g346319_
                                                        absent-value))
                                            (_g346327_
                                             (##cdr _g346331_)
                                             (##car _g346331_)
                                             _g346320_
                                             _g346321_))
                                           ((and (##eq? _g346330_ 'methods:)
                                                 (##eq? _g346320_
                                                        absent-value))
                                            (_g346327_
                                             (##cdr _g346331_)
                                             _g346319_
                                             (##car _g346331_)
                                             _g346321_))
                                           ((and (##eq? _g346330_ 'slots:)
                                                 (##eq? _g346321_
                                                        absent-value))
                                            (_g346327_
                                             (##cdr _g346331_)
                                             _g346319_
                                             _g346320_
                                             (##car _g346331_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346323_
                                                     _g346322_
                                                     _g346325_))))
                                   (if _g346329_
                                       (begin
                                         (##set-cdr! _g346329_ '())
                                         (##apply gxc#apply-collect-object-refs__%
                                                  #f
                                                  _g346319_
                                                  _g346320_
                                                  _g346321_
                                                  _g346325_))
                                       (gxc#apply-collect-object-refs__%
                                        #f
                                        _g346319_
                                        _g346320_
                                        _g346321_)))))
                            ((or (##eq? (##car _g346328_) '#!key)
                                 (##eq? (##car _g346328_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346323_
                                      _g346322_
                                      _g346325_))
                            (else (_g346326_ (##cdr _g346328_) _g346328_))))
                    (##apply gxc#apply-collect-object-refs__%
                             _g346323_
                             (symbolic-table-ref
                              _g346323_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346323_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346323_
                              'slots:
                              absent-value)
                             (if (##eq? _g346325_ '#!missing-argument)
                                 _g346324_
                                 (##cons _g346325_ _g346324_)))))))
      _g346322_))
  (define gxc#apply-collect-object-refs
    (lambda _%$%args344622344672%_
      (gxc#apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args344622344672%_)))
  (define gxc#::subst-object-refs::t
    (let ((__tmp346333 (list gxc#::basic-xform-expression::t))
          (__tmp346332 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::subst-object-refs::t
       '::subst-object-refs
       __tmp346333
       '(receiver klass methods slots classes)
       __tmp346332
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
    (lambda (_%@@keywords344553%_
             _%$%receiver344546344554%_
             _%$%klass344547344556%_
             _%$%methods344548344558%_
             _%$%slots344549344560%_
             _%$%classes344550344562%_)
      (let* ((_%receiver344565%_
              (if (eq? _%$%receiver344546344554%_ absent-value)
                  '#f
                  _%$%receiver344546344554%_))
             (_%klass344567%_
              (if (eq? _%$%klass344547344556%_ absent-value)
                  '#f
                  _%$%klass344547344556%_))
             (_%methods344569%_
              (if (eq? _%$%methods344548344558%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344548344558%_))
             (_%slots344571%_
              (if (eq? _%$%slots344549344560%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344549344560%_))
             (_%classes344573%_
              (if (eq? _%$%classes344550344562%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344550344562%_))
             (_%methods344587%_ _%methods344569%_)
             (_%slots344592%_ _%slots344571%_)
             (_%classes344595%_ _%classes344573%_))
        (##structure
         gxc#::subst-object-refs::t
         _%receiver344565%_
         _%klass344567%_
         _%methods344587%_
         _%slots344592%_
         _%classes344595%_))))
  (define gxc#__make-::subst-object-refs__@
    (letrec ((_g346339_
              (lambda (_g346340_
                       #!optional
                       (_g346342_ '#!missing-argument)
                       #!rest
                       _g346341_)
                (if (##vector? _g346340_)
                    (let _g346343_ ((_g346345_ _g346342_) (_g346346_ #f))
                      (cond ((##not (##pair? _g346345_))
                             (##apply gxc#__make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346342_))
                            ((##keyword? (##car _g346345_))
                             (let _g346344_ ((_g346345_ _g346345_)
                                             (_g346334_ absent-value)
                                             (_g346335_ absent-value)
                                             (_g346336_ absent-value)
                                             (_g346337_ absent-value)
                                             (_g346338_ absent-value))
                               (if (##pair? _g346345_)
                                   (let ((_g346347_ (##car _g346345_))
                                         (_g346348_ (##cdr _g346345_)))
                                     (cond ((##not (##pair? _g346348_))
                                            (##apply keyword-dispatch
                                                     _g346340_
                                                     _g346339_
                                                     _g346342_))
                                           ((and (##eq? _g346347_ 'receiver:)
                                                 (##eq? _g346334_
                                                        absent-value))
                                            (_g346344_
                                             (##cdr _g346348_)
                                             (##car _g346348_)
                                             _g346335_
                                             _g346336_
                                             _g346337_
                                             _g346338_))
                                           ((and (##eq? _g346347_ 'klass:)
                                                 (##eq? _g346335_
                                                        absent-value))
                                            (_g346344_
                                             (##cdr _g346348_)
                                             _g346334_
                                             (##car _g346348_)
                                             _g346336_
                                             _g346337_
                                             _g346338_))
                                           ((and (##eq? _g346347_ 'methods:)
                                                 (##eq? _g346336_
                                                        absent-value))
                                            (_g346344_
                                             (##cdr _g346348_)
                                             _g346334_
                                             _g346335_
                                             (##car _g346348_)
                                             _g346337_
                                             _g346338_))
                                           ((and (##eq? _g346347_ 'slots:)
                                                 (##eq? _g346337_
                                                        absent-value))
                                            (_g346344_
                                             (##cdr _g346348_)
                                             _g346334_
                                             _g346335_
                                             _g346336_
                                             (##car _g346348_)
                                             _g346338_))
                                           ((and (##eq? _g346347_ 'classes:)
                                                 (##eq? _g346338_
                                                        absent-value))
                                            (_g346344_
                                             (##cdr _g346348_)
                                             _g346334_
                                             _g346335_
                                             _g346336_
                                             _g346337_
                                             (##car _g346348_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346340_
                                                     _g346339_
                                                     _g346342_))))
                                   (if _g346346_
                                       (begin
                                         (##set-cdr! _g346346_ '())
                                         (##apply gxc#__make-::subst-object-refs__%
                                                  #f
                                                  _g346334_
                                                  _g346335_
                                                  _g346336_
                                                  _g346337_
                                                  _g346338_
                                                  _g346342_))
                                       (gxc#__make-::subst-object-refs__%
                                        #f
                                        _g346334_
                                        _g346335_
                                        _g346336_
                                        _g346337_
                                        _g346338_)))))
                            ((or (##eq? (##car _g346345_) '#!key)
                                 (##eq? (##car _g346345_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346340_
                                      _g346339_
                                      _g346342_))
                            (else (_g346343_ (##cdr _g346345_) _g346345_))))
                    (##apply gxc#__make-::subst-object-refs__%
                             _g346340_
                             (symbolic-table-ref
                              _g346340_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346340_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346340_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346340_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346340_
                              'classes:
                              absent-value)
                             (if (##eq? _g346342_ '#!missing-argument)
                                 _g346341_
                                 (##cons _g346342_ _g346341_)))))))
      _g346339_))
  (define gxc#__make-::subst-object-refs
    (lambda _%$%args344551344615%_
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
       _%$%args344551344615%_)))
  (define gxc#make-::subst-object-refs__%
    (lambda (_%@@keywords344478%_
             _%$%receiver344471344479%_
             _%$%klass344472344481%_
             _%$%methods344473344483%_
             _%$%slots344474344485%_
             _%$%classes344475344487%_)
      (let* ((_%receiver344490%_
              (if (eq? _%$%receiver344471344479%_ absent-value)
                  '#f
                  _%$%receiver344471344479%_))
             (_%klass344493%_
              (if (eq? _%$%klass344472344481%_ absent-value)
                  '#f
                  _%$%klass344472344481%_))
             (_%methods344496%_
              (if (eq? _%$%methods344473344483%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344473344483%_))
             (_%slots344498%_
              (if (eq? _%$%slots344474344485%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344474344485%_))
             (_%classes344500%_
              (if (eq? _%$%classes344475344487%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344475344487%_))
             (_%methods344514%_
              (let ((_g346259_ _%methods344496%_))
                (if (##structure-direct-instance-of? _g346259_ 'HashTable::t)
                    _g346259_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346259_)))))
             (_%slots344519%_
              (let ((_g346260_ _%slots344498%_))
                (if (##structure-direct-instance-of? _g346260_ 'HashTable::t)
                    _g346260_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346260_)))))
             (_%classes344522%_
              (let ((_g346261_ _%classes344500%_))
                (if (##structure-direct-instance-of? _g346261_ 'HashTable::t)
                    _g346261_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346261_))))))
        (gxc#__make-::subst-object-refs__%
         '#f
         _%receiver344490%_
         _%klass344493%_
         _%methods344514%_
         _%slots344519%_
         _%classes344522%_))))
  (define gxc#make-::subst-object-refs__@
    (letrec ((_g346354_
              (lambda (_g346355_
                       #!optional
                       (_g346357_ '#!missing-argument)
                       #!rest
                       _g346356_)
                (if (##vector? _g346355_)
                    (let _g346358_ ((_g346360_ _g346357_) (_g346361_ #f))
                      (cond ((##not (##pair? _g346360_))
                             (##apply gxc#make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346357_))
                            ((##keyword? (##car _g346360_))
                             (let _g346359_ ((_g346360_ _g346360_)
                                             (_g346349_ absent-value)
                                             (_g346350_ absent-value)
                                             (_g346351_ absent-value)
                                             (_g346352_ absent-value)
                                             (_g346353_ absent-value))
                               (if (##pair? _g346360_)
                                   (let ((_g346362_ (##car _g346360_))
                                         (_g346363_ (##cdr _g346360_)))
                                     (cond ((##not (##pair? _g346363_))
                                            (##apply keyword-dispatch
                                                     _g346355_
                                                     _g346354_
                                                     _g346357_))
                                           ((and (##eq? _g346362_ 'receiver:)
                                                 (##eq? _g346349_
                                                        absent-value))
                                            (_g346359_
                                             (##cdr _g346363_)
                                             (##car _g346363_)
                                             _g346350_
                                             _g346351_
                                             _g346352_
                                             _g346353_))
                                           ((and (##eq? _g346362_ 'klass:)
                                                 (##eq? _g346350_
                                                        absent-value))
                                            (_g346359_
                                             (##cdr _g346363_)
                                             _g346349_
                                             (##car _g346363_)
                                             _g346351_
                                             _g346352_
                                             _g346353_))
                                           ((and (##eq? _g346362_ 'methods:)
                                                 (##eq? _g346351_
                                                        absent-value))
                                            (_g346359_
                                             (##cdr _g346363_)
                                             _g346349_
                                             _g346350_
                                             (##car _g346363_)
                                             _g346352_
                                             _g346353_))
                                           ((and (##eq? _g346362_ 'slots:)
                                                 (##eq? _g346352_
                                                        absent-value))
                                            (_g346359_
                                             (##cdr _g346363_)
                                             _g346349_
                                             _g346350_
                                             _g346351_
                                             (##car _g346363_)
                                             _g346353_))
                                           ((and (##eq? _g346362_ 'classes:)
                                                 (##eq? _g346353_
                                                        absent-value))
                                            (_g346359_
                                             (##cdr _g346363_)
                                             _g346349_
                                             _g346350_
                                             _g346351_
                                             _g346352_
                                             (##car _g346363_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346355_
                                                     _g346354_
                                                     _g346357_))))
                                   (if _g346361_
                                       (begin
                                         (##set-cdr! _g346361_ '())
                                         (##apply gxc#make-::subst-object-refs__%
                                                  #f
                                                  _g346349_
                                                  _g346350_
                                                  _g346351_
                                                  _g346352_
                                                  _g346353_
                                                  _g346357_))
                                       (gxc#make-::subst-object-refs__%
                                        #f
                                        _g346349_
                                        _g346350_
                                        _g346351_
                                        _g346352_
                                        _g346353_)))))
                            ((or (##eq? (##car _g346360_) '#!key)
                                 (##eq? (##car _g346360_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346355_
                                      _g346354_
                                      _g346357_))
                            (else (_g346358_ (##cdr _g346360_) _g346360_))))
                    (##apply gxc#make-::subst-object-refs__%
                             _g346355_
                             (symbolic-table-ref
                              _g346355_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346355_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346355_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346355_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346355_
                              'classes:
                              absent-value)
                             (if (##eq? _g346357_ '#!missing-argument)
                                 _g346356_
                                 (##cons _g346357_ _g346356_)))))))
      _g346354_))
  (define gxc#make-::subst-object-refs
    (lambda _%$%args344476344542%_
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
       _%$%args344476344542%_)))
  (define gxc#__::subst-object-refs-methods-set!
    (lambda (_%$obj344445%_ _%methods344446%_)
      (let* ((_%$obj344455%_ _%$obj344445%_)
             (_%methods344460%_ _%methods344446%_))
        (##unchecked-structure-set!
         _%$obj344455%_
         _%methods344460%_
         '3
         '#f
         '#f))))
  (define gxc#::subst-object-refs-methods-set!
    (lambda (_%$obj344416%_ _%methods344417%_)
      (let* ((_%$obj344430%_
              (let ((_%val344427%_ _%$obj344416%_))
                (if (##structure-direct-instance-of?
                     _%val344427%_
                     'gxc#::subst-object-refs::t)
                    _%val344427%_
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
                         _%val344427%_))
                      '#!void))))
             (_%methods344435%_
              (let ((_g346262_ _%methods344417%_))
                (if (##structure-direct-instance-of? _g346262_ 'HashTable::t)
                    _g346262_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346262_))))))
        (gxc#__::subst-object-refs-methods-set!
         _%$obj344430%_
         _%methods344435%_))))
  (define gxc#__::subst-object-refs-slots-set!
    (lambda (_%$obj344391%_ _%slots344392%_)
      (let* ((_%$obj344401%_ _%$obj344391%_) (_%slots344406%_ _%slots344392%_))
        (##unchecked-structure-set!
         _%$obj344401%_
         _%slots344406%_
         '4
         '#f
         '#f))))
  (define gxc#::subst-object-refs-slots-set!
    (lambda (_%$obj344362%_ _%slots344363%_)
      (let* ((_%$obj344376%_
              (let ((_%val344373%_ _%$obj344362%_))
                (if (##structure-direct-instance-of?
                     _%val344373%_
                     'gxc#::subst-object-refs::t)
                    _%val344373%_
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
                         _%val344373%_))
                      '#!void))))
             (_%slots344381%_
              (let ((_g346263_ _%slots344363%_))
                (if (##structure-direct-instance-of? _g346263_ 'HashTable::t)
                    _g346263_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346263_))))))
        (gxc#__::subst-object-refs-slots-set!
         _%$obj344376%_
         _%slots344381%_))))
  (define gxc#__::subst-object-refs-classes-set!
    (lambda (_%$obj344337%_ _%classes344338%_)
      (let* ((_%$obj344347%_ _%$obj344337%_)
             (_%classes344352%_ _%classes344338%_))
        (##unchecked-structure-set!
         _%$obj344347%_
         _%classes344352%_
         '5
         '#f
         '#f))))
  (define gxc#::subst-object-refs-classes-set!
    (lambda (_%$obj344307%_ _%classes344309%_)
      (let* ((_%$obj344322%_
              (let ((_%val344319%_ _%$obj344307%_))
                (if (##structure-direct-instance-of?
                     _%val344319%_
                     'gxc#::subst-object-refs::t)
                    _%val344319%_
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
                         _%val344319%_))
                      '#!void))))
             (_%classes344327%_
              (let ((_g346264_ _%classes344309%_))
                (if (##structure-direct-instance-of? _g346264_ 'HashTable::t)
                    _g346264_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346264_))))))
        (gxc#__::subst-object-refs-classes-set!
         _%$obj344322%_
         _%classes344327%_))))
  (define gxc#::subst-object-refs-bind-methods!
    (let ((__tmp346364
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
      (##fast-call make-atomic-promise __tmp346364)))
  (define gxc#__apply-subst-object-refs__%
    (lambda (_%@@keywords344207%_
             _%$%receiver344200344208%_
             _%$%klass344201344209%_
             _%$%methods344202344210%_
             _%$%slots344203344211%_
             _%$%classes344204344212%_
             _%stx344213%_)
      (let* ((_%receiver344215%_
              (if (eq? _%$%receiver344200344208%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344200344208%_))
             (_%klass344217%_
              (if (eq? _%$%klass344201344209%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass344201344209%_))
             (_%methods344219%_
              (if (eq? _%$%methods344202344210%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344202344210%_))
             (_%slots344221%_
              (if (eq? _%$%slots344203344211%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344203344211%_))
             (_%classes344223%_
              (if (eq? _%$%classes344204344212%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344204344212%_))
             (_%methods344237%_ _%methods344219%_)
             (_%slots344242%_ _%slots344221%_)
             (_%classes344245%_ _%classes344223%_))
        (force gxc#::subst-object-refs-bind-methods!)
        (let* ((_%self344288%_
                (let* ((_%receiver344255%_ _%receiver344215%_)
                       (_%klass344258%_ _%klass344217%_)
                       (_%methods344261%_ _%methods344237%_)
                       (_%slots344264%_ _%slots344242%_)
                       (_%classes344267%_ _%classes344245%_)
                       (_%methods344271%_ _%methods344261%_)
                       (_%slots344281%_ _%slots344264%_)
                       (_%classes344284%_ _%classes344267%_))
                  (gxc#__make-::subst-object-refs__%
                   '#f
                   _%receiver344255%_
                   _%klass344258%_
                   _%methods344271%_
                   _%slots344281%_
                   _%classes344284%_)))
               (__tmp346365
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self344288%_
                     _%stx344213%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp346365
           gxc#current-compile-method
           _%self344288%_)))))
  (define gxc#__apply-subst-object-refs__@
    (letrec ((_g346371_
              (lambda (_g346372_
                       #!optional
                       (_g346374_ '#!missing-argument)
                       #!rest
                       _g346373_)
                (if (##vector? _g346372_)
                    (let _g346375_ ((_g346377_ _g346374_) (_g346378_ #f))
                      (cond ((##not (##pair? _g346377_))
                             (##apply gxc#__apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346374_))
                            ((##keyword? (##car _g346377_))
                             (let _g346376_ ((_g346377_ _g346377_)
                                             (_g346366_ absent-value)
                                             (_g346367_ absent-value)
                                             (_g346368_ absent-value)
                                             (_g346369_ absent-value)
                                             (_g346370_ absent-value))
                               (if (##pair? _g346377_)
                                   (let ((_g346379_ (##car _g346377_))
                                         (_g346380_ (##cdr _g346377_)))
                                     (cond ((##not (##pair? _g346380_))
                                            (##apply keyword-dispatch
                                                     _g346372_
                                                     _g346371_
                                                     _g346374_))
                                           ((and (##eq? _g346379_ 'receiver:)
                                                 (##eq? _g346366_
                                                        absent-value))
                                            (_g346376_
                                             (##cdr _g346380_)
                                             (##car _g346380_)
                                             _g346367_
                                             _g346368_
                                             _g346369_
                                             _g346370_))
                                           ((and (##eq? _g346379_ 'klass:)
                                                 (##eq? _g346367_
                                                        absent-value))
                                            (_g346376_
                                             (##cdr _g346380_)
                                             _g346366_
                                             (##car _g346380_)
                                             _g346368_
                                             _g346369_
                                             _g346370_))
                                           ((and (##eq? _g346379_ 'methods:)
                                                 (##eq? _g346368_
                                                        absent-value))
                                            (_g346376_
                                             (##cdr _g346380_)
                                             _g346366_
                                             _g346367_
                                             (##car _g346380_)
                                             _g346369_
                                             _g346370_))
                                           ((and (##eq? _g346379_ 'slots:)
                                                 (##eq? _g346369_
                                                        absent-value))
                                            (_g346376_
                                             (##cdr _g346380_)
                                             _g346366_
                                             _g346367_
                                             _g346368_
                                             (##car _g346380_)
                                             _g346370_))
                                           ((and (##eq? _g346379_ 'classes:)
                                                 (##eq? _g346370_
                                                        absent-value))
                                            (_g346376_
                                             (##cdr _g346380_)
                                             _g346366_
                                             _g346367_
                                             _g346368_
                                             _g346369_
                                             (##car _g346380_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346372_
                                                     _g346371_
                                                     _g346374_))))
                                   (if _g346378_
                                       (begin
                                         (##set-cdr! _g346378_ '())
                                         (##apply gxc#__apply-subst-object-refs__%
                                                  #f
                                                  _g346366_
                                                  _g346367_
                                                  _g346368_
                                                  _g346369_
                                                  _g346370_
                                                  _g346374_))
                                       (gxc#__apply-subst-object-refs__%
                                        #f
                                        _g346366_
                                        _g346367_
                                        _g346368_
                                        _g346369_
                                        _g346370_)))))
                            ((or (##eq? (##car _g346377_) '#!key)
                                 (##eq? (##car _g346377_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346372_
                                      _g346371_
                                      _g346374_))
                            (else (_g346375_ (##cdr _g346377_) _g346377_))))
                    (##apply gxc#__apply-subst-object-refs__%
                             _g346372_
                             (symbolic-table-ref
                              _g346372_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346372_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346372_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346372_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346372_
                              'classes:
                              absent-value)
                             (if (##eq? _g346374_ '#!missing-argument)
                                 _g346373_
                                 (##cons _g346374_ _g346373_)))))))
      _g346371_))
  (define gxc#__apply-subst-object-refs
    (lambda _%$%args344205344303%_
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
       _%$%args344205344303%_)))
  (define gxc#apply-subst-object-refs__%
    (lambda (_%@@keywords344137%_
             _%$%receiver344130344138%_
             _%$%klass344131344139%_
             _%$%methods344132344140%_
             _%$%slots344133344141%_
             _%$%classes344134344142%_
             _%stx344143%_)
      (let* ((_%receiver344146%_
              (if (eq? _%$%receiver344130344138%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver344130344138%_))
             (_%klass344148%_
              (if (eq? _%$%klass344131344139%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass344131344139%_))
             (_%methods344150%_
              (if (eq? _%$%methods344132344140%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods344132344140%_))
             (_%slots344152%_
              (if (eq? _%$%slots344133344141%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots344133344141%_))
             (_%classes344154%_
              (if (eq? _%$%classes344134344142%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes344134344142%_))
             (_%methods344168%_
              (let ((_g346265_ _%methods344150%_))
                (if (##structure-direct-instance-of? _g346265_ 'HashTable::t)
                    _g346265_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346265_)))))
             (_%slots344173%_
              (let ((_g346266_ _%slots344152%_))
                (if (##structure-direct-instance-of? _g346266_ 'HashTable::t)
                    _g346266_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346266_)))))
             (_%classes344176%_
              (let ((_g346267_ _%classes344154%_))
                (if (##structure-direct-instance-of? _g346267_ 'HashTable::t)
                    _g346267_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g346267_))))))
        (gxc#__apply-subst-object-refs__%
         '#f
         _%receiver344146%_
         _%klass344148%_
         _%methods344168%_
         _%slots344173%_
         _%classes344176%_
         _%stx344143%_))))
  (define gxc#apply-subst-object-refs__@
    (letrec ((_g346386_
              (lambda (_g346387_
                       #!optional
                       (_g346389_ '#!missing-argument)
                       #!rest
                       _g346388_)
                (if (##vector? _g346387_)
                    (let _g346390_ ((_g346392_ _g346389_) (_g346393_ #f))
                      (cond ((##not (##pair? _g346392_))
                             (##apply gxc#apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g346389_))
                            ((##keyword? (##car _g346392_))
                             (let _g346391_ ((_g346392_ _g346392_)
                                             (_g346381_ absent-value)
                                             (_g346382_ absent-value)
                                             (_g346383_ absent-value)
                                             (_g346384_ absent-value)
                                             (_g346385_ absent-value))
                               (if (##pair? _g346392_)
                                   (let ((_g346394_ (##car _g346392_))
                                         (_g346395_ (##cdr _g346392_)))
                                     (cond ((##not (##pair? _g346395_))
                                            (##apply keyword-dispatch
                                                     _g346387_
                                                     _g346386_
                                                     _g346389_))
                                           ((and (##eq? _g346394_ 'receiver:)
                                                 (##eq? _g346381_
                                                        absent-value))
                                            (_g346391_
                                             (##cdr _g346395_)
                                             (##car _g346395_)
                                             _g346382_
                                             _g346383_
                                             _g346384_
                                             _g346385_))
                                           ((and (##eq? _g346394_ 'klass:)
                                                 (##eq? _g346382_
                                                        absent-value))
                                            (_g346391_
                                             (##cdr _g346395_)
                                             _g346381_
                                             (##car _g346395_)
                                             _g346383_
                                             _g346384_
                                             _g346385_))
                                           ((and (##eq? _g346394_ 'methods:)
                                                 (##eq? _g346383_
                                                        absent-value))
                                            (_g346391_
                                             (##cdr _g346395_)
                                             _g346381_
                                             _g346382_
                                             (##car _g346395_)
                                             _g346384_
                                             _g346385_))
                                           ((and (##eq? _g346394_ 'slots:)
                                                 (##eq? _g346384_
                                                        absent-value))
                                            (_g346391_
                                             (##cdr _g346395_)
                                             _g346381_
                                             _g346382_
                                             _g346383_
                                             (##car _g346395_)
                                             _g346385_))
                                           ((and (##eq? _g346394_ 'classes:)
                                                 (##eq? _g346385_
                                                        absent-value))
                                            (_g346391_
                                             (##cdr _g346395_)
                                             _g346381_
                                             _g346382_
                                             _g346383_
                                             _g346384_
                                             (##car _g346395_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g346387_
                                                     _g346386_
                                                     _g346389_))))
                                   (if _g346393_
                                       (begin
                                         (##set-cdr! _g346393_ '())
                                         (##apply gxc#apply-subst-object-refs__%
                                                  #f
                                                  _g346381_
                                                  _g346382_
                                                  _g346383_
                                                  _g346384_
                                                  _g346385_
                                                  _g346389_))
                                       (gxc#apply-subst-object-refs__%
                                        #f
                                        _g346381_
                                        _g346382_
                                        _g346383_
                                        _g346384_
                                        _g346385_)))))
                            ((or (##eq? (##car _g346392_) '#!key)
                                 (##eq? (##car _g346392_) '#!rest))
                             (##apply keyword-dispatch
                                      _g346387_
                                      _g346386_
                                      _g346389_))
                            (else (_g346390_ (##cdr _g346392_) _g346392_))))
                    (##apply gxc#apply-subst-object-refs__%
                             _g346387_
                             (symbolic-table-ref
                              _g346387_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g346387_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g346387_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g346387_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g346387_
                              'classes:
                              absent-value)
                             (if (##eq? _g346389_ '#!missing-argument)
                                 _g346388_
                                 (##cons _g346389_ _g346388_)))))))
      _g346386_))
  (define gxc#apply-subst-object-refs
    (lambda _%$%args344135344196%_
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
       _%$%args344135344196%_)))
  (define gxc#generate-method-specializers-define-values%
    (lambda (_%self340251%_ _%stx340252%_)
      (letrec ((_%rich-lambda-body340254%_
                (lambda (_%expr344056%_)
                  (let* ((_%__stx345020345021%_ _%expr344056%_)
                         (_%$%g344059344075%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx345020345021%_)))))
                    (let ((_%__kont345022345023%_
                           (lambda (_%$%g344061344111%_) _%$%g344061344111%_))
                          (_%__kont345024345025%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx345020345021%_))
                          (let ((_%$%e344062344087%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx345020345021%_))))
                            (let ((_%$%tl344064344092%_
                                   (##cdr _%$%e344062344087%_))
                                  (_%$%hd344063344090%_
                                   (##car _%$%e344062344087%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd344063344090%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd344063344090%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl344064344092%_))
                                          (let ((_%$%e344065344095%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl344064344092%_))))
                                            (let ((_%$%tl344067344100%_
                                                   (##cdr _%$%e344065344095%_))
                                                  (_%$%hd344066344098%_
                                                   (##car _%$%e344065344095%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd344066344098%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '@rich-lambda
                                                         _%$%hd344066344098%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl344067344100%_))
                                                          (let ((_%$%e344068344103%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl344067344100%_))))
                    (let ((_%$%tl344070344108%_ (##cdr _%$%e344068344103%_))
                          (_%$%hd344069344106%_ (##car _%$%e344068344103%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl344070344108%_))
                          (_%__kont345022345023%_ _%$%hd344069344106%_)
                          (_%__kont345024345025%_))))
                  (_%__kont345024345025%_))
              (_%__kont345024345025%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont345024345025%_))))
                                          (_%__kont345024345025%_))
                                      (_%__kont345024345025%_))
                                  (_%__kont345024345025%_))))
                          (_%__kont345024345025%_))))))
               (_%wrap-rich-lambda340255%_
                (lambda (_%expr344054%_)
                  (let ((__tmp346396
                         (cons '%#begin-annotation
                               (cons '@rich-lambda
                                     (cons _%expr344054%_ '())))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp346396
                     _%stx340252%_))))
               (_%generate-method-bind340256%_
                (lambda (_%$klass344047%_
                         _%$method-table344048%_
                         _%id344049%_
                         _%$id344050%_)
                  (let ((_%$tmp344052%_
                         (let ((__tmp346397 (##gensym '__method)))
                           (##fast-call make-symbol__0 __tmp346397))))
                    (cons (cons _%$id344050%_ '())
                          (cons (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons 'make-promise '()))
                                            (cons (cons '%#lambda
                                                        (cons '()
                                                              (cons (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons (cons (cons _%$tmp344052%_ '())
                                                    (cons (cons '%#call
                                                                (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons 'symbolic-table-ref '()))
                              (cons (cons '%#ref
                                          (cons _%$method-table344048%_ '()))
                                    (cons (cons '%#quote
                                                (cons _%id344049%_ '()))
                                          (cons (cons '%#quote (cons '#f '()))
                                                '())))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())
                                        (cons (cons '%#if
                                                    (cons (cons '%#ref
                                                                (cons _%$tmp344052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (cons (cons '%#ref (cons _%$tmp344052%_ '()))
                        (cons (cons '%#call
                                    (cons (cons '%#ref (cons 'error '()))
                                          (cons (cons '%#quote
                                                      (cons '"Missing method"
                                                            '()))
                                                (cons (cons '%#quote
                                                            (cons _%id344049%_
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
               (_%generate-slot-bind340257%_
                (lambda (_%$klass344041%_ _%id344042%_ _%$id344043%_)
                  (let ((_%$tmp344045%_
                         (let ((__tmp346398 (##gensym '__slot)))
                           (##fast-call make-symbol__0 __tmp346398))))
                    (cons (cons _%$id344043%_ '())
                          (cons (cons '%#let-values
                                      (cons (cons (cons (cons _%$tmp344045%_
                                                              '())
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'class-slot-offset '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass344041%_ '()))
                                        (cons (cons '%#quote
                                                    (cons _%id344042%_ '()))
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())
                                            (cons (cons '%#if
                                                        (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tmp344045%_ '()))
                      (cons (cons '%#ref (cons _%$tmp344045%_ '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref (cons 'error '()))
                                              (cons (cons '%#quote
                                                          (cons '"Unknown slot"
                                                                '()))
                                                    (cons (cons '%#quote
                                                                (cons _%id344042%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-specializer-def340258%_
                (lambda (_%id344037%_
                         _%specializer-id344038%_
                         _%specializer-impl344039%_)
                  (let ((__tmp346399
                         (cons '%#begin
                               (cons _%stx340252%_
                                     (cons (let ((__tmp346400
                                                  (cons '%#define-values
                                                        (cons (cons _%specializer-id344038%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons _%specializer-impl344039%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#xform-wrap-source
                                              __tmp346400
                                              _%stx340252%_))
                                           (cons (let ((__tmp346401
                                                        (cons '%#call
                                                              (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons 'bind-specializer! '()))
                            (cons (cons '%#ref (cons _%id344037%_ '()))
                                  (cons (cons '%#ref
                                              (cons _%specializer-id344038%_
                                                    '()))
                                        '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp346401
                                                    _%stx340252%_))
                                                 '()))))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp346399
                     _%stx340252%_)))))
        (let* ((_%__stx345142345143%_ _%stx340252%_)
               (_%$%g340261340281%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx345142345143%_)))))
          (let ((_%__kont345144345145%_
                 (lambda (_%$%g340263340325%_ _%$%g340264340326%_)
                   (let ((_%rich-body340345%_
                          (let ()
                            (declare (not safe))
                            (_%rich-lambda-body340254%_ _%$%g340263340325%_)))
                         (_%method-calls340346%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%slot-refs340347%_
                          (let () (declare (not safe)) (make-hash-table-eq)))
                         (_%required-classes340348%_
                          (let () (declare (not safe)) (make-hash-table-eq))))
                     (letrec ((_%specialize-body340350%_
                               (lambda (_%body343988%_
                                        _%receiver343989%_
                                        _%klass343990%_)
                                 (map (lambda (_%$%g343991343993%_)
                                        (let* ((_%stx343996%_
                                                _%$%g343991343993%_)
                                               (_%receiver343999%_
                                                _%receiver343989%_)
                                               (_%klass344002%_
                                                _%klass343990%_)
                                               (_%methods344005%_
                                                _%method-calls340346%_)
                                               (_%slots344008%_
                                                _%slot-refs340347%_)
                                               (_%classes344011%_
                                                _%required-classes340348%_)
                                               (_%methods344015%_
                                                _%methods344005%_)
                                               (_%slots344027%_
                                                _%slots344008%_)
                                               (_%classes344030%_
                                                _%classes344011%_))
                                          (gxc#__apply-subst-object-refs__%
                                           '#f
                                           _%receiver343999%_
                                           _%klass344002%_
                                           _%methods344015%_
                                           _%slots344027%_
                                           _%classes344030%_
                                           _%stx343996%_)))
                                      _%body343988%_)))
                              (_%generate-specializer-impl340351%_
                               (lambda (_%$klass343959%_
                                        _%$method-table343960%_
                                        _%methods-bind343961%_
                                        _%slots-bind343962%_
                                        _%impl343963%_)
                                 (let* ((_%body343986%_
                                         (let ((__tmp346404
                                                (lambda (_%owner343965%_
                                                         _%next343966%_)
                                                  (cons '%#if
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'subclass? '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass343959%_ '()))
                                        (cons (cons '%#ref
                                                    (cons _%owner343965%_ '()))
                                              '()))))
                      (cons _%next343966%_
                            (cons (cons '%#ref (cons _%$%g340264340326%_ '()))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp346403
                                                (cons '%#let-values
                                                      (cons (append _%methods-bind343961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%slots-bind343962%_)
                    (cons _%impl343963%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp346402
                                                (let ((_%h343974%_
                                                       _%required-classes340348%_))
                                                  (##fast-call
                                                   __hash-keys
                                                   _%h343974%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp346404
                                            __tmp346403
                                            __tmp346402)))
                                        (__tmp346405
                                         (cons '%#lambda
                                               (cons (cons _%$klass343959%_
                                                           (cons _%$method-table343960%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body343986%_
                                                           '())))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp346405
                                    _%stx340252%_))))
                              (_%no-specializer?340352%_
                               (lambda ()
                                 (if (##fxzero?
                                      (let ((_%h343930%_
                                             _%method-calls340346%_))
                                        (##fast-call
                                         __hash-length
                                         _%h343930%_)))
                                     (##fxzero?
                                      (let ((_%h343947%_ _%slot-refs340347%_))
                                        (##fast-call
                                         __hash-length
                                         _%h343947%_)))
                                     '#f))))
                       (if (let ()
                             (##fast-call
                              gxc#lambda-expr?
                              _%$%g340263340325%_))
                           (let* ((_%__stx345056345057%_ _%$%g340263340325%_)
                                  (_%$%g340736340754%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx345056345057%_)))))
                             (let ((_%__kont345058345059%_
                                    (lambda (_%$%g340738340790%_
                                             _%$%g340739340791%_
                                             _%$%g340740340792%_)
                                      (let ((_%receiver340812%_
                                             (let ((_%$e340809%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%g340738340790%_))))
                                               (if _%$e340809%_
                                                   _%$e340809%_
                                                   _%$%g340740340792%_))))
                                        (for-each
                                         (lambda (_%$%g340813340815%_)
                                           (let* ((_%stx340818%_
                                                   _%$%g340813340815%_)
                                                  (_%receiver340821%_
                                                   _%receiver340812%_)
                                                  (_%methods340824%_
                                                   _%method-calls340346%_)
                                                  (_%slots340827%_
                                                   _%slot-refs340347%_)
                                                  (_%methods340831%_
                                                   _%methods340824%_)
                                                  (_%slots340842%_
                                                   _%slots340827%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver340821%_
                                              _%methods340831%_
                                              _%slots340842%_
                                              _%stx340818%_)))
                                         _%$%g340738340790%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (_%no-specializer?340352%_))
                                            _%stx340252%_
                                            (let* ((_%specializer-id340852%_
                                                    (let* ((_%id340846%_
                                                            (let ((__tmp346406
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%g340264340326%_))))
                      (declare (not safe))
                      (make-symbol__1 __tmp346406 '"::specialize")))
                   (_%specializer-id340849%_
                    (let ((__tmp346407
                           (let () (##fast-call gx#stx-source _%stx340252%_))))
                      (##fast-call
                       gx#core-quote-syntax__1
                       _%id340846%_
                       __tmp346407))))
              (let ()
                (##fast-call
                 gxc#compile-bind-runtime!
                 _%specializer-id340849%_))
              _%specializer-id340849%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$klass340854%_
                                                    (let ((__tmp346408
                                                           (##gensym
                                                            '__klass)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp346408)))
                                                   (_%$method-table340856%_
                                                    (let ((__tmp346409
                                                           (##gensym
                                                            '__method-table)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp346409)))
                                                   (_%methods340878%_
                                                    (let ((_%h340866%_
                                                           _%method-calls340346%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h340866%_)))
                                                   (_%$methods340882%_
                                                    (map (lambda (_%id340880%_)
                                                           (let ((__tmp346410
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id340880%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp346410)))
                 _%methods340878%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_340939%_
                                                    (for-each
                                                     (lambda (_%$%g340883340886%_
                                                              _%$%g340884340888%_)
                                                       (let* ((_%h340899%_
                                                               _%method-calls340346%_)
                                                              (_%key340902%_
                                                               _%$%g340883340886%_)
                                                              (_%value340905%_
                                                               _%$%g340884340888%_)
                                                              (_%key340927%_
                                                               (let ((_%owner340919%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h340899%_)
                             (_%candidate340921%_ _%key340902%_))
                         _%candidate340921%_))
                      (_%value340937%_
                       (let ((_%owner340929%_ _%h340899%_)
                             (_%candidate340931%_ _%value340905%_))
                         _%candidate340931%_)))
                 (##fast-call
                  __hash-put!
                  _%h340899%_
                  _%key340927%_
                  _%value340937%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%methods340878%_
                                                     _%$methods340882%_))
                                                   (_%methods-bind340950%_
                                                    (map (lambda (_%$%g340942340945%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g340943340947%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-method-bind340256%_
                      _%$klass340854%_
                      _%$method-table340856%_
                      _%$%g340942340945%_
                      _%$%g340943340947%_)))
                 _%methods340878%_
                 _%$methods340882%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%slots340970%_
                                                    (let ((_%h340958%_
                                                           _%slot-refs340347%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h340958%_)))
                                                   (_%$slots340974%_
                                                    (map (lambda (_%id340972%_)
                                                           (let ((__tmp346411
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id340972%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp346411)))
                 _%slots340970%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_341031%_
                                                    (for-each
                                                     (lambda (_%$%g340975340978%_
                                                              _%$%g340976340980%_)
                                                       (let* ((_%h340991%_
                                                               _%slot-refs340347%_)
                                                              (_%key340994%_
                                                               _%$%g340975340978%_)
                                                              (_%value340997%_
                                                               _%$%g340976340980%_)
                                                              (_%key341019%_
                                                               (let ((_%owner341011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h340991%_)
                             (_%candidate341013%_ _%key340994%_))
                         _%candidate341013%_))
                      (_%value341029%_
                       (let ((_%owner341021%_ _%h340991%_)
                             (_%candidate341023%_ _%value340997%_))
                         _%candidate341023%_)))
                 (##fast-call
                  __hash-put!
                  _%h340991%_
                  _%key341019%_
                  _%value341029%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%slots340970%_
                                                     _%$slots340974%_))
                                                   (_%slots-bind341041%_
                                                    (map (lambda (_%$%g341033341036%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g341034341038%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-slot-bind340257%_
                      _%$klass340854%_
                      _%$%g341033341036%_
                      _%$%g341034341038%_)))
                 _%slots340970%_
                 _%$slots340974%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-body341043%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%specialize-body340350%_
                                                       _%$%g340738340790%_
                                                       _%receiver340812%_
                                                       _%$klass340854%_)))
                                                   (_%specializer-impl341045%_
                                                    (let ((__tmp346412
                                                           (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons _%$%g340740340792%_ _%$%g340739340791%_)
                               _%specializer-body341043%_))))
              (##fast-call gxc#xform-wrap-source __tmp346412 _%stx340252%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-impl341047%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%generate-specializer-impl340351%_
                                                       _%$klass340854%_
                                                       _%$method-table340856%_
                                                       _%methods-bind340950%_
                                                       _%slots-bind341041%_
                                                       _%specializer-impl341045%_))))
                                              (let ((__tmp346414
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g340264340326%_)))
                                                    (__tmp346413
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%specializer-id340852%_))))
                                                (declare (not safe))
                                                (gxc#verbose
                                                 '"generate method specializer "
                                                 __tmp346414
                                                 '" => "
                                                 __tmp346413))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-specializer-def340258%_
                                                 _%$%g340264340326%_
                                                 _%specializer-id340852%_
                                                 _%specializer-impl341047%_)))))))
                                   (_%__kont345060345061%_
                                    (lambda () _%stx340252%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%__stx345056345057%_))
                                   (let ((_%$%e340741340766%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%__stx345056345057%_))))
                                     (let ((_%$%tl340743340771%_
                                            (##cdr _%$%e340741340766%_))
                                           (_%$%hd340742340769%_
                                            (##car _%$%e340741340766%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl340743340771%_))
                                           (let ((_%$%e340744340774%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl340743340771%_))))
                                             (let ((_%$%tl340746340779%_
                                                    (##cdr _%$%e340744340774%_))
                                                   (_%$%hd340745340777%_
                                                    (##car _%$%e340744340774%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd340745340777%_))
                                                   (let ((_%$%e340747340782%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd340745340777%_))))
                                                     (let ((_%$%tl340749340787%_
                                                            (##cdr _%$%e340747340782%_))
                                                           (_%$%hd340748340785%_
                                                            (##car _%$%e340747340782%_)))
                                                       (_%__kont345058345059%_
                                                        _%$%tl340746340779%_
                                                        _%$%tl340749340787%_
                                                        _%$%hd340748340785%_)))
                                                   (_%__kont345060345061%_))))
                                           (_%__kont345060345061%_))))
                                   (_%__kont345060345061%_))))
                           (if (let ()
                                 (##fast-call
                                  gxc#case-lambda-expr?
                                  _%$%g340263340325%_))
                               (let* ((_%$%g341054341073%_
                                       (lambda (_%$%g341055341070%_)
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g341055341070%_))))
                                      (_%$%g341053341519%_
                                       (lambda (_%$%g341055341076%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%g341055341076%_))
                                             (let ((_%$%e341057341078%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g341055341076%_))))
                                               (let ((_%$%hd341058341081%_
                                                      (##car _%$%e341057341078%_))
                                                     (_%$%tl341059341083%_
                                                      (##cdr _%$%e341057341078%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl341059341083%_))
                                                     (let ((_g346415_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice
                                                               _%$%tl341059341083%_
                                                               '0))))
                                                       (begin
                                                         #!void
                                                         (let ((_%$%target341060341086%_
                                                                (##values-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _g346415_
                         0))
                       (_%$%tl341062341088%_ (##values-ref _g346415_ 1)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl341062341088%_))
                       (letrec ((_%$%loop341063341091%_
                                 (lambda (_%$%hd341061341094%_
                                          _%$%clause341067341096%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd341061341094%_))
                                       (let ((_%$%e341064341098%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd341061341094%_))))
                                         (let ((_%$%lp-hd341065341101%_
                                                (##car _%$%e341064341098%_))
                                               (_%$%lp-tl341066341103%_
                                                (##cdr _%$%e341064341098%_)))
                                           (let ((__tmp346416
                                                  (cons _%$%lp-hd341065341101%_
                                                        _%$%clause341067341096%_)))
                                             (declare (not safe))
                                             (_%$%loop341063341091%_
                                              _%$%lp-tl341066341103%_
                                              __tmp346416))))
                                       (let ((_%$%clause341068341106%_
                                              (reverse _%$%clause341067341096%_)))
                                         (for-each
                                          (lambda (_%clause341122%_)
                                            (let* ((_%__stx345082345083%_
                                                    _%clause341122%_)
                                                   (_%$%g341125341140%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx345082345083%_)))))
                                              (let ((_%__kont345084345085%_
                                                     (lambda (_%$%g341127341168%_
                                                              _%$%g341128341169%_
                                                              _%$%g341129341170%_)
                                                       (let ((_%receiver341189%_
                                                              (let ((_%$e341186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gxc#apply-extract-receiver
                              (cons (let ()
                                      (##fast-call
                                       gx#datum->syntax__0
                                       '#f
                                       '%#begin))
                                    _%$%g341127341168%_))))
                        (if _%$e341186%_ _%$e341186%_ _%$%g341129341170%_))))
                 (for-each
                  (lambda (_%$%g341190341192%_)
                    (let* ((_%stx341195%_ _%$%g341190341192%_)
                           (_%receiver341198%_ _%receiver341189%_)
                           (_%methods341201%_ _%method-calls340346%_)
                           (_%slots341204%_ _%slot-refs340347%_)
                           (_%methods341208%_ _%methods341201%_)
                           (_%slots341219%_ _%slots341204%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver341198%_
                       _%methods341208%_
                       _%slots341219%_
                       _%stx341195%_)))
                  _%$%g341127341168%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345086345087%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx345082345083%_))
                                                    (let ((_%$%e341130341152%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx345082345083%_))))
                                                      (let ((_%$%tl341132341157%_
                                                             (##cdr _%$%e341130341152%_))
                                                            (_%$%hd341131341155%_
                                                             (##car _%$%e341130341152%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd341131341155%_))
                                                            (let ((_%$%e341133341160%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd341131341155%_))))
                      (let ((_%$%tl341135341165%_ (##cdr _%$%e341133341160%_))
                            (_%$%hd341134341163%_ (##car _%$%e341133341160%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont345084345085%_
                           _%$%tl341132341157%_
                           _%$%tl341135341165%_
                           _%$%hd341134341163%_))))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))))
                                          (let ((__tmp346417
                                                 (lambda (_%$%g341225341228%_
                                                          _%$%g341226341230%_)
                                                   (cons _%$%g341225341228%_
                                                         _%$%g341226341230%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp346417
                                             '()
                                             _%$%clause341068341106%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%no-specializer?340352%_))
                                             _%stx340252%_
                                             (let* ((_%specializer-id341239%_
                                                     (let* ((_%id341233%_
                                                             (let ((__tmp346418
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%g340264340326%_))))
                       (declare (not safe))
                       (make-symbol__1 __tmp346418 '"::specialize")))
                    (_%specializer-id341236%_
                     (let ((__tmp346419
                            (let ()
                              (##fast-call gx#stx-source _%stx340252%_))))
                       (##fast-call
                        gx#core-quote-syntax__1
                        _%id341233%_
                        __tmp346419))))
               (let ()
                 (##fast-call
                  gxc#compile-bind-runtime!
                  _%specializer-id341236%_))
               _%specializer-id341236%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$klass341241%_
                                                     (let ((__tmp346420
                                                            (##gensym
                                                             '__klass)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp346420)))
                                                    (_%$method-table341243%_
                                                     (let ((__tmp346421
                                                            (##gensym
                                                             '__method-table)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp346421)))
                                                    (_%methods341265%_
                                                     (let ((_%h341253%_
                                                            _%method-calls340346%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h341253%_)))
                                                    (_%$methods341269%_
                                                     (map (lambda (_%id341267%_)
                                                            (let ((__tmp346422
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id341267%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp346422)))
                  _%methods341265%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_341326%_
                                                     (for-each
                                                      (lambda (_%$%g341270341273%_
                                                               _%$%g341271341275%_)
                                                        (let* ((_%h341286%_
                                                                _%method-calls340346%_)
                                                               (_%key341289%_
                                                                _%$%g341270341273%_)
                                                               (_%value341292%_
                                                                _%$%g341271341275%_)
                                                               (_%key341314%_
                                                                (let ((_%owner341306%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h341286%_)
                              (_%candidate341308%_ _%key341289%_))
                          _%candidate341308%_))
                       (_%value341324%_
                        (let ((_%owner341316%_ _%h341286%_)
                              (_%candidate341318%_ _%value341292%_))
                          _%candidate341318%_)))
                  (##fast-call
                   __hash-put!
                   _%h341286%_
                   _%key341314%_
                   _%value341324%_)))
              _%methods341265%_
              _%$methods341269%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%methods-bind341337%_
                                                     (map (lambda (_%$%g341329341332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g341330341334%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-method-bind340256%_
                       _%$klass341241%_
                       _%$method-table341243%_
                       _%$%g341329341332%_
                       _%$%g341330341334%_)))
                  _%methods341265%_
                  _%$methods341269%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots341357%_
                                                     (let ((_%h341345%_
                                                            _%slot-refs340347%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h341345%_)))
                                                    (_%$slots341361%_
                                                     (map (lambda (_%id341359%_)
                                                            (let ((__tmp346423
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id341359%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp346423)))
                  _%slots341357%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_341418%_
                                                     (for-each
                                                      (lambda (_%$%g341362341365%_
                                                               _%$%g341363341367%_)
                                                        (let* ((_%h341378%_
                                                                _%slot-refs340347%_)
                                                               (_%key341381%_
                                                                _%$%g341362341365%_)
                                                               (_%value341384%_
                                                                _%$%g341363341367%_)
                                                               (_%key341406%_
                                                                (let ((_%owner341398%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h341378%_)
                              (_%candidate341400%_ _%key341381%_))
                          _%candidate341400%_))
                       (_%value341416%_
                        (let ((_%owner341408%_ _%h341378%_)
                              (_%candidate341410%_ _%value341384%_))
                          _%candidate341410%_)))
                  (##fast-call
                   __hash-put!
                   _%h341378%_
                   _%key341406%_
                   _%value341416%_)))
              _%slots341357%_
              _%$slots341361%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots-bind341428%_
                                                     (map (lambda (_%$%g341420341423%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g341421341425%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-slot-bind340257%_
                       _%$klass341241%_
                       _%$%g341420341423%_
                       _%$%g341421341425%_)))
                  _%slots341357%_
                  _%$slots341361%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-clauses341512%_
                                                     (map (lambda (_%clause341430%_)
                                                            (let* ((_%__stx345102345103%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%clause341430%_)
                           (_%$%g341433341448%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx345102345103%_)))))
                      (let ((_%__kont345104345105%_
                             (lambda (_%$%g341435341476%_
                                      _%$%g341436341477%_
                                      _%$%g341437341478%_)
                               (let* ((_%receiver341497%_
                                       (let ((_%$e341494%_
                                              (gxc#apply-extract-receiver
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#begin))
                                                     _%$%g341435341476%_))))
                                         (if _%$e341494%_
                                             _%$e341494%_
                                             _%$%g341437341478%_)))
                                      (_%body341499%_
                                       (let ()
                                         (declare (not safe))
                                         (_%specialize-body340350%_
                                          _%$%g341435341476%_
                                          _%receiver341497%_
                                          _%$klass341241%_))))
                                 (cons (cons _%$%g341437341478%_
                                             _%$%g341436341477%_)
                                       _%body341499%_))))
                            (_%__kont345106345107%_
                             (lambda () _%clause341430%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx345102345103%_))
                            (let ((_%$%e341438341460%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx345102345103%_))))
                              (let ((_%$%tl341440341465%_
                                     (##cdr _%$%e341438341460%_))
                                    (_%$%hd341439341463%_
                                     (##car _%$%e341438341460%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd341439341463%_))
                                    (let ((_%$%e341441341468%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd341439341463%_))))
                                      (let ((_%$%tl341443341473%_
                                             (##cdr _%$%e341441341468%_))
                                            (_%$%hd341442341471%_
                                             (##car _%$%e341441341468%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont345104345105%_
                                           _%$%tl341440341465%_
                                           _%$%tl341443341473%_
                                           _%$%hd341442341471%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont345106345107%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont345106345107%_))))))
                  (let ((__tmp346424
                         (lambda (_%$%g341504341507%_ _%$%g341505341509%_)
                           (cons _%$%g341504341507%_ _%$%g341505341509%_))))
                    (##fast-call
                     foldr__0
                     __tmp346424
                     '()
                     _%$%clause341068341106%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl341514%_
                                                     (let ((__tmp346425
                                                            (cons '%#case-lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%specializer-clauses341512%_)))
               (##fast-call gxc#xform-wrap-source __tmp346425 _%stx340252%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl341516%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%generate-specializer-impl340351%_
                                                        _%$klass341241%_
                                                        _%$method-table341243%_
                                                        _%methods-bind341337%_
                                                        _%slots-bind341428%_
                                                        _%specializer-impl341514%_))))
                                               (let ((__tmp346427
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g340264340326%_)))
                                                     (__tmp346426
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%specializer-id341239%_))))
                                                 (declare (not safe))
                                                 (gxc#verbose
                                                  '"generate method specializer "
                                                  __tmp346427
                                                  '" => "
                                                  __tmp346426))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%generate-specializer-def340258%_
                                                  _%$%g340264340326%_
                                                  _%specializer-id341239%_
                                                  _%specializer-impl341516%_)))))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop341063341091%_
                            _%$%target341060341086%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g341054341073%_ _%$%g341055341076%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341054341073%_
                                                        _%$%g341055341076%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g341054341073%_
                                                _%$%g341055341076%_))))))
                                 (declare (not safe))
                                 (_%$%g341053341519%_ _%$%g340263340325%_))
                               (if (and _%rich-body340345%_
                                        (let ()
                                          (##fast-call
                                           gxc#opt-lambda-expr?
                                           _%rich-body340345%_)))
                                   (let* ((_%$%g341523341553%_
                                           (lambda (_%$%g341524341550%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g341524341550%_))))
                                          (_%$%g341522342354%_
                                           (lambda (_%$%g341524341556%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g341524341556%_))
                                                 (let ((_%$%e341528341558%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g341524341556%_))))
                                                   (let ((_%$%hd341529341561%_
                                                          (##car _%$%e341528341558%_))
                                                         (_%$%tl341530341563%_
                                                          (##cdr _%$%e341528341558%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl341530341563%_))
                                                         (let ((_%$%e341531341566%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl341530341563%_))))
                   (let ((_%$%hd341532341569%_ (##car _%$%e341531341566%_))
                         (_%$%tl341533341571%_ (##cdr _%$%e341531341566%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd341532341569%_))
                         (let ((_%$%e341534341574%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd341532341569%_))))
                           (let ((_%$%hd341535341577%_
                                  (##car _%$%e341534341574%_))
                                 (_%$%tl341536341579%_
                                  (##cdr _%$%e341534341574%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd341535341577%_))
                                 (let ((_%$%e341537341582%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd341535341577%_))))
                                   (let ((_%$%hd341538341585%_
                                          (##car _%$%e341537341582%_))
                                         (_%$%tl341539341587%_
                                          (##cdr _%$%e341537341582%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd341538341585%_))
                                         (let ((_%$%e341540341590%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd341538341585%_))))
                                           (let ((_%$%hd341541341593%_
                                                  (##car _%$%e341540341590%_))
                                                 (_%$%tl341542341595%_
                                                  (##cdr _%$%e341540341590%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl341542341595%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl341539341587%_))
                                                     (let ((_%$%e341543341598%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl341539341587%_))))
                                                       (let ((_%$%hd341544341601%_
                                                              (##car _%$%e341543341598%_))
                                                             (_%$%tl341545341603%_
                                                              (##cdr _%$%e341543341598%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl341545341603%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl341536341579%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl341533341571%_))
                             (let ((_%$%e341546341606%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl341533341571%_))))
                               (let ((_%$%hd341547341609%_
                                      (##car _%$%e341546341606%_))
                                     (_%$%tl341548341611%_
                                      (##cdr _%$%e341546341606%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl341548341611%_))
                                     (let ()
                                       (let* ((_%$%g341640341658%_
                                               (lambda (_%$%g341641341655%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g341641341655%_))))
                                              (_%$%g341639341742%_
                                               (lambda (_%$%g341641341661%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g341641341661%_))
                                                     (let ((_%$%e341645341663%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g341641341661%_))))
                                                       (let ((_%$%hd341646341666%_
                                                              (##car _%$%e341645341663%_))
                                                             (_%$%tl341647341668%_
                                                              (##cdr _%$%e341645341663%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl341647341668%_))
                                                             (let ((_%$%e341648341671%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl341647341668%_))))
                       (let ((_%$%hd341649341674%_ (##car _%$%e341648341671%_))
                             (_%$%tl341650341676%_
                              (##cdr _%$%e341648341671%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd341649341674%_))
                             (let ((_%$%e341651341679%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd341649341674%_))))
                               (let ((_%$%hd341652341682%_
                                      (##car _%$%e341651341679%_))
                                     (_%$%tl341653341684%_
                                      (##cdr _%$%e341651341679%_)))
                                 (let ((_%receiver341708%_
                                        (let ((_%$e341705%_
                                               (gxc#apply-extract-receiver
                                                (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#begin))
                                                      _%$%tl341650341676%_))))
                                          (if _%$e341705%_
                                              _%$e341705%_
                                              _%$%hd341652341682%_))))
                                   (for-each
                                    (lambda (_%$%g341709341711%_)
                                      (let* ((_%stx341714%_
                                              _%$%g341709341711%_)
                                             (_%receiver341717%_
                                              _%receiver341708%_)
                                             (_%methods341720%_
                                              _%method-calls340346%_)
                                             (_%slots341723%_
                                              _%slot-refs340347%_)
                                             (_%methods341727%_
                                              _%methods341720%_)
                                             (_%slots341738%_ _%slots341723%_))
                                        (gxc#__apply-collect-object-refs__%
                                         '#f
                                         _%receiver341717%_
                                         _%methods341727%_
                                         _%slots341738%_
                                         _%stx341714%_)))
                                    _%$%tl341650341676%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g341640341658%_ _%$%g341641341661%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g341640341658%_ _%$%g341641341661%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341640341658%_
                                                        _%$%g341641341661%_))))))
                                         (declare (not safe))
                                         (_%$%g341639341742%_
                                          _%$%hd341544341601%_))
                                       (let* ((_%$%g341745341764%_
                                               (lambda (_%$%g341746341761%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g341746341761%_))))
                                              (_%$%g341744341914%_
                                               (lambda (_%$%g341746341767%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g341746341767%_))
                                                     (let ((_%$%e341748341769%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g341746341767%_))))
                                                       (let ((_%$%hd341749341772%_
                                                              (##car _%$%e341748341769%_))
                                                             (_%$%tl341750341774%_
                                                              (##cdr _%$%e341748341769%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl341750341774%_))
                                                             (let ((_g346428_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice
                               _%$%tl341750341774%_
                               '0))))
                       (begin
                         #!void
                         (let ((_%$%target341751341777%_
                                (##values-ref _g346428_ 0))
                               (_%$%tl341753341779%_
                                (##values-ref _g346428_ 1)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl341753341779%_))
                               (letrec ((_%$%loop341754341782%_
                                         (lambda (_%$%hd341752341785%_
                                                  _%$%clause341758341787%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd341752341785%_))
                                               (let ((_%$%e341755341789%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd341752341785%_))))
                                                 (let ((_%$%lp-hd341756341792%_
                                                        (##car _%$%e341755341789%_))
                                                       (_%$%lp-tl341757341794%_
                                                        (##cdr _%$%e341755341789%_)))
                                                   (let ((__tmp346429
                                                          (cons _%$%lp-hd341756341792%_
                                                                _%$%clause341758341787%_)))
                                                     (declare (not safe))
                                                     (_%$%loop341754341782%_
                                                      _%$%lp-tl341757341794%_
                                                      __tmp346429))))
                                               (let ((_%$%clause341759341797%_
                                                      (reverse _%$%clause341758341787%_)))
                                                 (for-each
                                                  (lambda (_%clause341812%_)
                                                    (let* ((_%$%g341814341829%_
                                                            (lambda (_%$%g341815341826%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g341815341826%_))))
                   (_%$%g341813341904%_
                    (lambda (_%$%g341815341832%_)
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%g341815341832%_))
                          (let ((_%$%e341819341834%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%g341815341832%_))))
                            (let ((_%$%hd341820341837%_
                                   (##car _%$%e341819341834%_))
                                  (_%$%tl341821341839%_
                                   (##cdr _%$%e341819341834%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd341820341837%_))
                                  (let ((_%$%e341822341842%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd341820341837%_))))
                                    (let ((_%$%hd341823341845%_
                                           (##car _%$%e341822341842%_))
                                          (_%$%tl341824341847%_
                                           (##cdr _%$%e341822341842%_)))
                                      (let ((_%receiver341870%_
                                             (let ((_%$e341867%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%tl341821341839%_))))
                                               (if _%$e341867%_
                                                   _%$e341867%_
                                                   _%$%hd341823341845%_))))
                                        (for-each
                                         (lambda (_%$%g341871341873%_)
                                           (let* ((_%stx341876%_
                                                   _%$%g341871341873%_)
                                                  (_%receiver341879%_
                                                   _%receiver341870%_)
                                                  (_%methods341882%_
                                                   _%method-calls340346%_)
                                                  (_%slots341885%_
                                                   _%slot-refs340347%_)
                                                  (_%methods341889%_
                                                   _%methods341882%_)
                                                  (_%slots341900%_
                                                   _%slots341885%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver341879%_
                                              _%methods341889%_
                                              _%slots341900%_
                                              _%stx341876%_)))
                                         _%$%tl341821341839%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g341814341829%_
                                     _%$%g341815341832%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g341814341829%_ _%$%g341815341832%_))))))
              (declare (not safe))
              (_%$%g341813341904%_ _%clause341812%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp346430
                                                         (lambda (_%$%g341906341909%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g341907341911%_)
                   (cons _%$%g341906341909%_ _%$%g341907341911%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp346430
                                                     '()
                                                     _%$%clause341759341797%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop341754341782%_
                                    _%$%target341751341777%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g341745341764%_ _%$%g341746341767%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g341745341764%_ _%$%g341746341767%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341745341764%_
                                                        _%$%g341746341767%_))))))
                                         (declare (not safe))
                                         (_%$%g341744341914%_
                                          _%$%hd341547341609%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (_%no-specializer?340352%_))
                                           _%stx340252%_
                                           (let* ((_%specializer-id341923%_
                                                   (let* ((_%id341917%_
                                                           (let ((__tmp346431
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let () (##fast-call gx#stx-e _%$%g340264340326%_))))
                     (declare (not safe))
                     (make-symbol__1 __tmp346431 '"::specialize")))
                  (_%specializer-id341920%_
                   (let ((__tmp346432
                          (let () (##fast-call gx#stx-source _%stx340252%_))))
                     (##fast-call
                      gx#core-quote-syntax__1
                      _%id341917%_
                      __tmp346432))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-bind-runtime!
                                                        _%specializer-id341920%_))
                                                     _%specializer-id341920%_))
                                                  (_%$klass341925%_
                                                   (let ((__tmp346433
                                                          (##gensym '__klass)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp346433)))
                                                  (_%$method-table341927%_
                                                   (let ((__tmp346434
                                                          (##gensym
                                                           '__method-table)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp346434)))
                                                  (_%methods341949%_
                                                   (let ((_%h341937%_
                                                          _%method-calls340346%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h341937%_)))
                                                  (_%$methods341953%_
                                                   (map (lambda (_%id341951%_)
                                                          (let ((__tmp346435
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id341951%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp346435)))
                _%methods341949%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_342010%_
                                                   (for-each
                                                    (lambda (_%$%g341954341957%_
                                                             _%$%g341955341959%_)
                                                      (let* ((_%h341970%_
                                                              _%method-calls340346%_)
                                                             (_%key341973%_
                                                              _%$%g341954341957%_)
                                                             (_%value341976%_
                                                              _%$%g341955341959%_)
                                                             (_%key341998%_
                                                              (let ((_%owner341990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h341970%_)
                            (_%candidate341992%_ _%key341973%_))
                        _%candidate341992%_))
                     (_%value342008%_
                      (let ((_%owner342000%_ _%h341970%_)
                            (_%candidate342002%_ _%value341976%_))
                        _%candidate342002%_)))
                (##fast-call
                 __hash-put!
                 _%h341970%_
                 _%key341998%_
                 _%value342008%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%methods341949%_
                                                    _%$methods341953%_))
                                                  (_%methods-bind342021%_
                                                   (map (lambda (_%$%g342013342016%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g342014342018%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-method-bind340256%_
                     _%$klass341925%_
                     _%$method-table341927%_
                     _%$%g342013342016%_
                     _%$%g342014342018%_)))
                _%methods341949%_
                _%$methods341953%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%slots342041%_
                                                   (let ((_%h342029%_
                                                          _%slot-refs340347%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h342029%_)))
                                                  (_%$slots342045%_
                                                   (map (lambda (_%id342043%_)
                                                          (let ((__tmp346436
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id342043%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp346436)))
                _%slots342041%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_342102%_
                                                   (for-each
                                                    (lambda (_%$%g342046342049%_
                                                             _%$%g342047342051%_)
                                                      (let* ((_%h342062%_
                                                              _%slot-refs340347%_)
                                                             (_%key342065%_
                                                              _%$%g342046342049%_)
                                                             (_%value342068%_
                                                              _%$%g342047342051%_)
                                                             (_%key342090%_
                                                              (let ((_%owner342082%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h342062%_)
                            (_%candidate342084%_ _%key342065%_))
                        _%candidate342084%_))
                     (_%value342100%_
                      (let ((_%owner342092%_ _%h342062%_)
                            (_%candidate342094%_ _%value342068%_))
                        _%candidate342094%_)))
                (##fast-call
                 __hash-put!
                 _%h342062%_
                 _%key342090%_
                 _%value342100%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%slots342041%_
                                                    _%$slots342045%_))
                                                  (_%slots-bind342112%_
                                                   (map (lambda (_%$%g342104342107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g342105342109%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-slot-bind340257%_
                     _%$klass341925%_
                     _%$%g342104342107%_
                     _%$%g342105342109%_)))
                _%slots342041%_
                _%$slots342045%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%specializer-lambda-expr342190%_
                                                   (let* ((_%$%g342114342132%_
                                                           (lambda (_%$%g342115342129%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g342115342129%_))))
                  (_%$%g342113342187%_
                   (lambda (_%$%g342115342135%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g342115342135%_))
                         (let ((_%$%e342119342137%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g342115342135%_))))
                           (let ((_%$%hd342120342140%_
                                  (##car _%$%e342119342137%_))
                                 (_%$%tl342121342142%_
                                  (##cdr _%$%e342119342137%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl342121342142%_))
                                 (let ((_%$%e342122342145%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl342121342142%_))))
                                   (let ((_%$%hd342123342148%_
                                          (##car _%$%e342122342145%_))
                                         (_%$%tl342124342150%_
                                          (##cdr _%$%e342122342145%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd342123342148%_))
                                         (let ((_%$%e342125342153%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd342123342148%_))))
                                           (let ((_%$%hd342126342156%_
                                                  (##car _%$%e342125342153%_))
                                                 (_%$%tl342127342158%_
                                                  (##cdr _%$%e342125342153%_)))
                                             (let* ((_%receiver342182%_
                                                     (let ((_%$e342179%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%tl342124342150%_))))
               (if _%$e342179%_ _%$e342179%_ _%$%hd342126342156%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body342184%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body340350%_
                                                        _%$%tl342124342150%_
                                                        _%receiver342182%_
                                                        _%$klass341925%_)))
                                                    (__tmp346437
                                                     (cons '%#lambda
                                                           (cons (cons _%$%hd342126342156%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tl342127342158%_)
                         _%body342184%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#xform-wrap-source
                                                __tmp346437
                                                _%$%hd341544341601%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342114342132%_
                                            _%$%g342115342135%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342114342132%_
                                    _%$%g342115342135%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342114342132%_ _%$%g342115342135%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g342113342187%_
                                                      _%$%hd341544341601%_)))
                                                  (_%specializer-case-lambda-expr342347%_
                                                   (let* ((_%$%g342192342211%_
                                                           (lambda (_%$%g342193342208%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g342193342208%_))))
                  (_%$%g342191342344%_
                   (lambda (_%$%g342193342214%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g342193342214%_))
                         (let ((_%$%e342195342216%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g342193342214%_))))
                           (let ((_%$%hd342196342219%_
                                  (##car _%$%e342195342216%_))
                                 (_%$%tl342197342221%_
                                  (##cdr _%$%e342195342216%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair/null?
                                    _%$%tl342197342221%_))
                                 (let ((_g346438_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-split-splice
                                           _%$%tl342197342221%_
                                           '0))))
                                   (begin
                                     #!void
                                     (let ((_%$%target342198342224%_
                                            (##values-ref _g346438_ 0))
                                           (_%$%tl342200342226%_
                                            (##values-ref _g346438_ 1)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl342200342226%_))
                                           (letrec ((_%$%loop342201342229%_
                                                     (lambda (_%$%hd342199342232%_
                                                              _%$%clause342205342234%_)
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd342199342232%_))
                                                           (let ((_%$%e342202342236%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd342199342232%_))))
                     (let ((_%$%lp-hd342203342239%_
                            (##car _%$%e342202342236%_))
                           (_%$%lp-tl342204342241%_
                            (##cdr _%$%e342202342236%_)))
                       (let ((__tmp346439
                              (cons _%$%lp-hd342203342239%_
                                    _%$%clause342205342234%_)))
                         (declare (not safe))
                         (_%$%loop342201342229%_
                          _%$%lp-tl342204342241%_
                          __tmp346439))))
                   (let* ((_%$%clause342206342244%_
                           (reverse _%$%clause342205342234%_))
                          (_%clauses342342%_
                           (map (lambda (_%clause342260%_)
                                  (let* ((_%__stx345122345123%_
                                          _%clause342260%_)
                                         (_%$%g342263342278%_
                                          (lambda ()
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx345122345123%_)))))
                                    (let ((_%__kont345124345125%_
                                           (lambda (_%$%g342265342306%_
                                                    _%$%g342266342307%_
                                                    _%$%g342267342308%_)
                                             (let* ((_%receiver342327%_
                                                     (let ((_%$e342324%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%g342265342306%_))))
               (if _%$e342324%_ _%$e342324%_ _%$%g342267342308%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body342329%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body340350%_
                                                        _%$%g342265342306%_
                                                        _%receiver342327%_
                                                        _%$klass341925%_))))
                                               (cons (cons _%$%g342267342308%_
                                                           _%$%g342266342307%_)
                                                     _%body342329%_))))
                                          (_%__kont345126345127%_
                                           (lambda () _%clause342260%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%__stx345122345123%_))
                                          (let ((_%$%e342268342290%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%__stx345122345123%_))))
                                            (let ((_%$%tl342270342295%_
                                                   (##cdr _%$%e342268342290%_))
                                                  (_%$%hd342269342293%_
                                                   (##car _%$%e342268342290%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd342269342293%_))
                                                  (let ((_%$%e342271342298%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd342269342293%_))))
                                                    (let ((_%$%tl342273342303%_
                                                           (##cdr _%$%e342271342298%_))
                                                          (_%$%hd342272342301%_
                                                           (##car _%$%e342271342298%_)))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont345124345125%_
                                                         _%$%tl342270342295%_
                                                         _%$%tl342273342303%_
                                                         _%$%hd342272342301%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont345126345127%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont345126345127%_))))))
                                (let ((__tmp346440
                                       (lambda (_%$%g342334342337%_
                                                _%$%g342335342339%_)
                                         (cons _%$%g342334342337%_
                                               _%$%g342335342339%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp346440
                                   '()
                                   _%$%clause342206342244%_))))
                          (__tmp346441
                           (cons '%#case-lambda _%clauses342342%_)))
                     (##fast-call
                      gxc#xform-wrap-source
                      __tmp346441
                      _%$%hd341547341609%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop342201342229%_
                                                _%$%target342198342224%_
                                                '())))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342192342211%_
                                              _%$%g342193342214%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342192342211%_
                                    _%$%g342193342214%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342192342211%_ _%$%g342193342214%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g342191342344%_
                                                      _%$%hd341547341609%_)))
                                                  (_%specializer-impl342349%_
                                                   (let ((__tmp346442
                                                          (cons '%#let-values
                                                                (cons (cons (cons (cons _%$%hd341541341593%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                '())
                                          (cons _%specializer-lambda-expr342190%_
                                                '()))
                                    '())
                              (cons _%specializer-case-lambda-expr342347%_
                                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      gxc#xform-wrap-source
                                                      __tmp346442
                                                      _%stx340252%_)))
                                                  (_%specializer-impl342351%_
                                                   (let ((__tmp346443
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%wrap-rich-lambda340255%_
                                                             _%specializer-impl342349%_))))
                                                     (declare (not safe))
                                                     (_%generate-specializer-impl340351%_
                                                      _%$klass341925%_
                                                      _%$method-table341927%_
                                                      _%methods-bind342021%_
                                                      _%slots-bind342112%_
                                                      __tmp346443))))
                                             (let ((__tmp346445
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g340264340326%_)))
                                                   (__tmp346444
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%specializer-id341923%_))))
                                               (declare (not safe))
                                               (gxc#verbose
                                                '"generate method specializer "
                                                __tmp346445
                                                '" => "
                                                __tmp346444))
                                             (let ()
                                               (declare (not safe))
                                               (_%generate-specializer-def340258%_
                                                _%$%g340264340326%_
                                                _%specializer-id341923%_
                                                _%specializer-impl342351%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g341523341553%_
                                        _%$%g341524341556%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g341523341553%_ _%$%g341524341556%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g341523341553%_ _%$%g341524341556%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g341523341553%_ _%$%g341524341556%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g341523341553%_
                                                        _%$%g341524341556%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g341523341553%_
                                                    _%$%g341524341556%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g341523341553%_
                                            _%$%g341524341556%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g341523341553%_
                                    _%$%g341524341556%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g341523341553%_ _%$%g341524341556%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g341523341553%_ _%$%g341524341556%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g341523341553%_
                                                    _%$%g341524341556%_))))))
                                     (declare (not safe))
                                     (_%$%g341522342354%_ _%rich-body340345%_))
                                   (if (and _%rich-body340345%_
                                            (let ()
                                              (##fast-call
                                               gxc#kw-lambda-expr?
                                               _%rich-body340345%_)))
                                       (let* ((_%$%g342358342411%_
                                               (lambda (_%$%g342359342408%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g342359342408%_))))
                                              (_%$%g342357343919%_
                                               (lambda (_%$%g342359342414%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g342359342414%_))
                                                     (let ((_%$%e342365342416%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g342359342414%_))))
                                                       (let ((_%$%hd342366342419%_
                                                              (##car _%$%e342365342416%_))
                                                             (_%$%tl342367342421%_
                                                              (##cdr _%$%e342365342416%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd342366342419%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#let-values
                            _%$%hd342366342419%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl342367342421%_))
                             (let ((_%$%e342368342424%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl342367342421%_))))
                               (let ((_%$%hd342369342427%_
                                      (##car _%$%e342368342424%_))
                                     (_%$%tl342370342429%_
                                      (##cdr _%$%e342368342424%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd342369342427%_))
                                     (let ((_%$%e342371342432%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd342369342427%_))))
                                       (let ((_%$%hd342372342435%_
                                              (##car _%$%e342371342432%_))
                                             (_%$%tl342373342437%_
                                              (##cdr _%$%e342371342432%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd342372342435%_))
                                             (let ((_%$%e342374342440%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd342372342435%_))))
                                               (let ((_%$%hd342375342443%_
                                                      (##car _%$%e342374342440%_))
                                                     (_%$%tl342376342445%_
                                                      (##cdr _%$%e342374342440%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd342375342443%_))
                                                     (let ((_%$%e342377342448%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd342375342443%_))))
                                                       (let ((_%$%hd342378342451%_
                                                              (##car _%$%e342377342448%_))
                                                             (_%$%tl342379342453%_
                                                              (##cdr _%$%e342377342448%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl342379342453%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl342376342445%_))
                         (let ((_%$%e342380342456%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl342376342445%_))))
                           (let ((_%$%hd342381342459%_
                                  (##car _%$%e342380342456%_))
                                 (_%$%tl342382342461%_
                                  (##cdr _%$%e342380342456%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd342381342459%_))
                                 (let ((_%$%e342383342464%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd342381342459%_))))
                                   (let ((_%$%hd342384342467%_
                                          (##car _%$%e342383342464%_))
                                         (_%$%tl342385342469%_
                                          (##cdr _%$%e342383342464%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd342384342467%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#let-values
                                                _%$%hd342384342467%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl342385342469%_))
                                                 (let ((_%$%e342386342472%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl342385342469%_))))
                                                   (let ((_%$%hd342387342475%_
                                                          (##car _%$%e342386342472%_))
                                                         (_%$%tl342388342477%_
                                                          (##cdr _%$%e342386342472%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd342387342475%_))
                                                         (let ((_%$%e342389342480%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd342387342475%_))))
                   (let ((_%$%hd342390342483%_ (##car _%$%e342389342480%_))
                         (_%$%tl342391342485%_ (##cdr _%$%e342389342480%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd342390342483%_))
                         (let ((_%$%e342392342488%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd342390342483%_))))
                           (let ((_%$%hd342393342491%_
                                  (##car _%$%e342392342488%_))
                                 (_%$%tl342394342493%_
                                  (##cdr _%$%e342392342488%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd342393342491%_))
                                 (let ((_%$%e342395342496%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd342393342491%_))))
                                   (let ((_%$%hd342396342499%_
                                          (##car _%$%e342395342496%_))
                                         (_%$%tl342397342501%_
                                          (##cdr _%$%e342395342496%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl342397342501%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl342394342493%_))
                                             (let ((_%$%e342398342504%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl342394342493%_))))
                                               (let ((_%$%hd342399342507%_
                                                      (##car _%$%e342398342504%_))
                                                     (_%$%tl342400342509%_
                                                      (##cdr _%$%e342398342504%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl342400342509%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl342391342485%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl342388342477%_))
                                                             (let ((_%$%e342401342512%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl342388342477%_))))
                       (let ((_%$%hd342402342515%_ (##car _%$%e342401342512%_))
                             (_%$%tl342403342517%_
                              (##cdr _%$%e342401342512%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl342403342517%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl342382342461%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl342373342437%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl342370342429%_))
                                         (let ((_%$%e342404342520%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl342370342429%_))))
                                           (let ((_%$%hd342405342523%_
                                                  (##car _%$%e342404342520%_))
                                                 (_%$%tl342406342525%_
                                                  (##cdr _%$%e342404342520%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl342406342525%_))
                                                 (let* ((_%$%g342572342634%_
                                                         (lambda (_%$%g342573342631%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g342573342631%_))))
                                                        (_%$%g342571343916%_
                                                         (lambda (_%$%g342573342637%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g342573342637%_))
                       (let ((_%$%e342579342639%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g342573342637%_))))
                         (let ((_%$%hd342580342642%_
                                (##car _%$%e342579342639%_))
                               (_%$%tl342581342644%_
                                (##cdr _%$%e342579342639%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd342580342642%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#lambda
                                      _%$%hd342580342642%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl342581342644%_))
                                       (let ((_%$%e342582342647%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl342581342644%_))))
                                         (let ((_%$%hd342583342650%_
                                                (##car _%$%e342582342647%_))
                                               (_%$%tl342584342652%_
                                                (##cdr _%$%e342582342647%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl342584342652%_))
                                               (let ((_%$%e342585342655%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl342584342652%_))))
                                                 (let ((_%$%hd342586342658%_
                                                        (##car _%$%e342585342655%_))
                                                       (_%$%tl342587342660%_
                                                        (##cdr _%$%e342585342655%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd342586342658%_))
                                                       (let ((_%$%e342588342663%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd342586342658%_))))
                 (let ((_%$%hd342589342666%_ (##car _%$%e342588342663%_))
                       (_%$%tl342590342668%_ (##cdr _%$%e342588342663%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd342589342666%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#call
                              _%$%hd342589342666%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl342590342668%_))
                               (let ((_%$%e342591342671%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl342590342668%_))))
                                 (let ((_%$%hd342592342674%_
                                        (##car _%$%e342591342671%_))
                                       (_%$%tl342593342676%_
                                        (##cdr _%$%e342591342671%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd342592342674%_))
                                       (let ((_%$%e342594342679%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd342592342674%_))))
                                         (let ((_%$%hd342595342682%_
                                                (##car _%$%e342594342679%_))
                                               (_%$%tl342596342684%_
                                                (##cdr _%$%e342594342679%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd342595342682%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#ref
                                                      _%$%hd342595342682%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl342596342684%_))
                                                       (let ((_%$%e342597342687%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl342596342684%_))))
                 (let ((_%$%hd342598342690%_ (##car _%$%e342597342687%_))
                       (_%$%tl342599342692%_ (##cdr _%$%e342597342687%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl342599342692%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl342593342676%_))
                           (let ((_%$%e342600342695%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl342593342676%_))))
                             (let ((_%$%hd342601342698%_
                                    (##car _%$%e342600342695%_))
                                   (_%$%tl342602342700%_
                                    (##cdr _%$%e342600342695%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd342601342698%_))
                                   (let ((_%$%e342603342703%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd342601342698%_))))
                                     (let ((_%$%hd342604342706%_
                                            (##car _%$%e342603342703%_))
                                           (_%$%tl342605342708%_
                                            (##cdr _%$%e342603342703%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd342604342706%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#ref
                                                  _%$%hd342604342706%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl342605342708%_))
                                                   (let ((_%$%e342606342711%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl342605342708%_))))
                                                     (let ((_%$%hd342607342714%_
                                                            (##car _%$%e342606342711%_))
                                                           (_%$%tl342608342716%_
                                                            (##cdr _%$%e342606342711%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl342608342716%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl342602342700%_))
                       (let ((_%$%e342609342719%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl342602342700%_))))
                         (let ((_%$%hd342610342722%_
                                (##car _%$%e342609342719%_))
                               (_%$%tl342611342724%_
                                (##cdr _%$%e342609342719%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd342610342722%_))
                               (let ((_%$%e342612342727%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd342610342722%_))))
                                 (let ((_%$%hd342613342730%_
                                        (##car _%$%e342612342727%_))
                                       (_%$%tl342614342732%_
                                        (##cdr _%$%e342612342727%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd342613342730%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd342613342730%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl342614342732%_))
                                               (let ((_%$%e342615342735%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl342614342732%_))))
                                                 (let ((_%$%hd342616342738%_
                                                        (##car _%$%e342615342735%_))
                                                       (_%$%tl342617342740%_
                                                        (##cdr _%$%e342615342735%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl342617342740%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl342611342724%_))
                                                           (if (fx>= (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gx#stx-length
                                _%$%tl342611342724%_))
                             '1)
                       (let ((_g346446_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice
                                 _%$%tl342611342724%_
                                 '1))))
                         (begin
                           #!void
                           (let ((_%$%target342618342743%_
                                  (##values-ref _g346446_ 0))
                                 (_%$%tl342620342745%_
                                  (##values-ref _g346446_ 1)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl342620342745%_))
                                 (let ((_%$%e342627342748%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl342620342745%_))))
                                   (let ((_%$%hd342628342751%_
                                          (##car _%$%e342627342748%_))
                                         (_%$%tl342629342753%_
                                          (##cdr _%$%e342627342748%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl342629342753%_))
                                         (letrec ((_%$%loop342621342756%_
                                                   (lambda (_%$%hd342619342759%_
                                                            _%$%kw-ref342625342761%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd342619342759%_))
                                                         (let ((_%$%e342622342763%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd342619342759%_))))
                   (let ((_%$%lp-hd342623342766%_ (##car _%$%e342622342763%_))
                         (_%$%lp-tl342624342768%_ (##cdr _%$%e342622342763%_)))
                     (let ((__tmp346447
                            (cons _%$%lp-hd342623342766%_
                                  _%$%kw-ref342625342761%_)))
                       (declare (not safe))
                       (_%$%loop342621342756%_
                        _%$%lp-tl342624342768%_
                        __tmp346447))))
                 (let ((_%$%kw-ref342626342771%_
                        (reverse _%$%kw-ref342625342761%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl342587342660%_))
                       (let* ((_%kw-count342828%_
                               (length (let ((__tmp346448
                                              (lambda (_%$%g342820342823%_
                                                       _%$%g342821342825%_)
                                                (cons _%$%g342820342823%_
                                                      _%$%g342821342825%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp346448
                                          '()
                                          _%$%kw-ref342626342771%_))))
                              (_%self-index342830%_
                               (fx+ _%kw-count342828%_ '1))
                              (_%rich-main342832%_
                               (let ()
                                 (declare (not safe))
                                 (_%rich-lambda-body340254%_
                                  _%$%hd342399342507%_))))
                         (if (let ()
                               (##fast-call
                                gxc#lambda-expr?
                                _%$%hd342399342507%_))
                             (let* ((_%$%g342836342850%_
                                     (lambda (_%$%g342837342847%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g342837342847%_))))
                                    (_%$%g342835343136%_
                                     (lambda (_%$%g342837342853%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g342837342853%_))
                                           (let ((_%$%e342840342855%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g342837342853%_))))
                                             (let ((_%$%hd342841342858%_
                                                    (##car _%$%e342840342855%_))
                                                   (_%$%tl342842342860%_
                                                    (##cdr _%$%e342840342855%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl342842342860%_))
                                                   (let ((_%$%e342843342863%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl342842342860%_))))
                                                     (let ((_%$%hd342844342866%_
                                                            (##car _%$%e342843342863%_))
                                                           (_%$%tl342845342868%_
                                                            (##cdr _%$%e342843342863%_)))
                                                       (let* ((_%self342890%_
                                                               (list-ref
                                                                _%$%hd342844342866%_
                                                                _%self-index342830%_))
                                                              (_%receiver342895%_
                                                               (let ((_%$e342892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gxc#apply-extract-receiver
                               (cons (let ()
                                       (##fast-call
                                        gx#datum->syntax__0
                                        '#f
                                        '%#begin))
                                     _%$%tl342845342868%_))))
                         (if _%$e342892%_ _%$e342892%_ _%self342890%_))))
                 (for-each
                  (lambda (_%$%g342897342899%_)
                    (let* ((_%stx342902%_ _%$%g342897342899%_)
                           (_%receiver342905%_ _%receiver342895%_)
                           (_%methods342908%_ _%method-calls340346%_)
                           (_%slots342911%_ _%slot-refs340347%_)
                           (_%methods342915%_ _%methods342908%_)
                           (_%slots342928%_ _%slots342911%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver342905%_
                       _%methods342915%_
                       _%slots342928%_
                       _%stx342902%_)))
                  _%$%tl342845342868%_)
                 (if (let () (declare (not safe)) (_%no-specializer?340352%_))
                     _%stx340252%_
                     (let* ((_%specializer-id342938%_
                             (let* ((_%id342932%_
                                     (let ((__tmp346449
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%g340264340326%_))))
                                       (declare (not safe))
                                       (make-symbol__1
                                        __tmp346449
                                        '"::specialize")))
                                    (_%specializer-id342935%_
                                     (let ((__tmp346450
                                            (let ()
                                              (##fast-call
                                               gx#stx-source
                                               _%stx340252%_))))
                                       (##fast-call
                                        gx#core-quote-syntax__1
                                        _%id342932%_
                                        __tmp346450))))
                               (let ()
                                 (##fast-call
                                  gxc#compile-bind-runtime!
                                  _%specializer-id342935%_))
                               _%specializer-id342935%_))
                            (_%$klass342940%_
                             (let ((__tmp346451 (##gensym '__klass)))
                               (##fast-call make-symbol__0 __tmp346451)))
                            (_%$method-table342942%_
                             (let ((__tmp346452 (##gensym '__method-table)))
                               (##fast-call make-symbol__0 __tmp346452)))
                            (_%methods342964%_
                             (let ((_%h342952%_ _%method-calls340346%_))
                               (##fast-call __hash-keys _%h342952%_)))
                            (_%$methods342968%_
                             (map (lambda (_%id342966%_)
                                    (let ((__tmp346453 (gensym _%id342966%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp346453)))
                                  _%methods342964%_))
                            (_%_343025%_
                             (for-each
                              (lambda (_%$%g342969342972%_ _%$%g342970342974%_)
                                (let* ((_%h342985%_ _%method-calls340346%_)
                                       (_%key342988%_ _%$%g342969342972%_)
                                       (_%value342991%_ _%$%g342970342974%_)
                                       (_%key343013%_
                                        (let ((_%owner343005%_ _%h342985%_)
                                              (_%candidate343007%_
                                               _%key342988%_))
                                          _%candidate343007%_))
                                       (_%value343023%_
                                        (let ((_%owner343015%_ _%h342985%_)
                                              (_%candidate343017%_
                                               _%value342991%_))
                                          _%candidate343017%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h342985%_
                                   _%key343013%_
                                   _%value343023%_)))
                              _%methods342964%_
                              _%$methods342968%_))
                            (_%methods-bind343036%_
                             (map (lambda (_%$%g343028343031%_
                                           _%$%g343029343033%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-method-bind340256%_
                                       _%$klass342940%_
                                       _%$method-table342942%_
                                       _%$%g343028343031%_
                                       _%$%g343029343033%_)))
                                  _%methods342964%_
                                  _%$methods342968%_))
                            (_%slots343056%_
                             (let ((_%h343044%_ _%slot-refs340347%_))
                               (##fast-call __hash-keys _%h343044%_)))
                            (_%$slots343060%_
                             (map (lambda (_%id343058%_)
                                    (let ((__tmp346454 (gensym _%id343058%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp346454)))
                                  _%slots343056%_))
                            (_%_343117%_
                             (for-each
                              (lambda (_%$%g343061343064%_ _%$%g343062343066%_)
                                (let* ((_%h343077%_ _%slot-refs340347%_)
                                       (_%key343080%_ _%$%g343061343064%_)
                                       (_%value343083%_ _%$%g343062343066%_)
                                       (_%key343105%_
                                        (let ((_%owner343097%_ _%h343077%_)
                                              (_%candidate343099%_
                                               _%key343080%_))
                                          _%candidate343099%_))
                                       (_%value343115%_
                                        (let ((_%owner343107%_ _%h343077%_)
                                              (_%candidate343109%_
                                               _%value343083%_))
                                          _%candidate343109%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h343077%_
                                   _%key343105%_
                                   _%value343115%_)))
                              _%slots343056%_
                              _%$slots343060%_))
                            (_%slots-bind343127%_
                             (map (lambda (_%$%g343119343122%_
                                           _%$%g343120343124%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-slot-bind340257%_
                                       _%$klass342940%_
                                       _%$%g343119343122%_
                                       _%$%g343120343124%_)))
                                  _%slots343056%_
                                  _%$slots343060%_))
                            (_%specializer-impl343131%_
                             (let* ((_%specializer-body343129%_
                                     (let ()
                                       (declare (not safe))
                                       (_%specialize-body340350%_
                                        _%$%tl342845342868%_
                                        _%receiver342895%_
                                        _%$klass342940%_)))
                                    (__tmp346455
                                     (cons '%#let-values
                                           (cons (cons (cons (cons _%$%hd342378342451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     (cons (cons '%#let-values
                                 (cons (cons (cons (cons _%$%hd342396342499%_
                                                         '())
                                                   (cons (let ((__tmp346456
                                                                (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd342844342866%_
                                    _%specializer-body343129%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp346456
                    _%$%hd342399342507%_))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd342402342515%_ '())))
                           '()))
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%hd342405342523%_
                                                       '())))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp346455
                                _%stx340252%_)))
                            (_%specializer-impl343133%_
                             (let ((__tmp346457
                                    (let ()
                                      (declare (not safe))
                                      (_%wrap-rich-lambda340255%_
                                       _%specializer-impl343131%_))))
                               (declare (not safe))
                               (_%generate-specializer-impl340351%_
                                _%$klass342940%_
                                _%$method-table342942%_
                                _%methods-bind343036%_
                                _%slots-bind343127%_
                                __tmp346457))))
                       (let ((__tmp346459
                              (let ()
                                (##fast-call gx#stx-e _%$%g340264340326%_)))
                             (__tmp346458
                              (let ()
                                (##fast-call
                                 gx#stx-e
                                 _%specializer-id342938%_))))
                         (declare (not safe))
                         (gxc#verbose
                          '"generate method specializer "
                          __tmp346459
                          '" => "
                          __tmp346458))
                       (let ()
                         (declare (not safe))
                         (_%generate-specializer-def340258%_
                          _%$%g340264340326%_
                          _%specializer-id342938%_
                          _%specializer-impl343133%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342836342850%_
                                                      _%$%g342837342853%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342836342850%_
                                              _%$%g342837342853%_))))))
                               (declare (not safe))
                               (_%$%g342835343136%_ _%$%hd342399342507%_))
                             (if (and _%rich-main342832%_
                                      (let ()
                                        (##fast-call
                                         gxc#opt-lambda-expr?
                                         _%rich-main342832%_)))
                                 (let* ((_%$%g343140343170%_
                                         (lambda (_%$%g343141343167%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g343141343167%_))))
                                        (_%$%g343139343912%_
                                         (lambda (_%$%g343141343173%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%g343141343173%_))
                                               (let ((_%$%e343145343175%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g343141343173%_))))
                                                 (let ((_%$%hd343146343178%_
                                                        (##car _%$%e343145343175%_))
                                                       (_%$%tl343147343180%_
                                                        (##cdr _%$%e343145343175%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl343147343180%_))
                                                       (let ((_%$%e343148343183%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl343147343180%_))))
                 (let ((_%$%hd343149343186%_ (##car _%$%e343148343183%_))
                       (_%$%tl343150343188%_ (##cdr _%$%e343148343183%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd343149343186%_))
                       (let ((_%$%e343151343191%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd343149343186%_))))
                         (let ((_%$%hd343152343194%_
                                (##car _%$%e343151343191%_))
                               (_%$%tl343153343196%_
                                (##cdr _%$%e343151343191%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd343152343194%_))
                               (let ((_%$%e343154343199%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd343152343194%_))))
                                 (let ((_%$%hd343155343202%_
                                        (##car _%$%e343154343199%_))
                                       (_%$%tl343156343204%_
                                        (##cdr _%$%e343154343199%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd343155343202%_))
                                       (let ((_%$%e343157343207%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd343155343202%_))))
                                         (let ((_%$%hd343158343210%_
                                                (##car _%$%e343157343207%_))
                                               (_%$%tl343159343212%_
                                                (##cdr _%$%e343157343207%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl343159343212%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl343156343204%_))
                                                   (let ((_%$%e343160343215%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl343156343204%_))))
                                                     (let ((_%$%hd343161343218%_
                                                            (##car _%$%e343160343215%_))
                                                           (_%$%tl343162343220%_
                                                            (##cdr _%$%e343160343215%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl343162343220%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl343153343196%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl343150343188%_))
                           (let ((_%$%e343163343223%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl343150343188%_))))
                             (let ((_%$%hd343164343226%_
                                    (##car _%$%e343163343223%_))
                                   (_%$%tl343165343228%_
                                    (##cdr _%$%e343163343223%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl343165343228%_))
                                   (let ()
                                     (let* ((_%$%g343257343271%_
                                             (lambda (_%$%g343258343268%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g343258343268%_))))
                                            (_%$%g343256343348%_
                                             (lambda (_%$%g343258343274%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g343258343274%_))
                                                   (let ((_%$%e343261343276%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g343258343274%_))))
                                                     (let ((_%$%hd343262343279%_
                                                            (##car _%$%e343261343276%_))
                                                           (_%$%tl343263343281%_
                                                            (##cdr _%$%e343261343276%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl343263343281%_))
                                                           (let ((_%$%e343264343284%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl343263343281%_))))
                     (let ((_%$%hd343265343287%_ (##car _%$%e343264343284%_))
                           (_%$%tl343266343289%_ (##cdr _%$%e343264343284%_)))
                       (let* ((_%self343306%_
                               (list-ref
                                _%$%hd343265343287%_
                                _%self-index342830%_))
                              (_%receiver343311%_
                               (let ((_%$e343308%_
                                      (gxc#apply-extract-receiver
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '%#begin))
                                             _%$%tl343266343289%_))))
                                 (if _%$e343308%_
                                     _%$e343308%_
                                     _%self343306%_))))
                         (for-each
                          (lambda (_%$%g343313343315%_)
                            (let* ((_%stx343318%_ _%$%g343313343315%_)
                                   (_%receiver343321%_ _%receiver343311%_)
                                   (_%methods343324%_ _%method-calls340346%_)
                                   (_%slots343327%_ _%slot-refs340347%_)
                                   (_%methods343331%_ _%methods343324%_)
                                   (_%slots343344%_ _%slots343327%_))
                              (gxc#__apply-collect-object-refs__%
                               '#f
                               _%receiver343321%_
                               _%methods343331%_
                               _%slots343344%_
                               _%stx343318%_)))
                          _%$%tl343266343289%_))))
                   (let ()
                     (declare (not safe))
                     (_%$%g343257343271%_ _%$%g343258343274%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343257343271%_
                                                      _%$%g343258343274%_))))))
                                       (declare (not safe))
                                       (_%$%g343256343348%_
                                        _%$%hd343161343218%_))
                                     (let* ((_%$%g343351343370%_
                                             (lambda (_%$%g343352343367%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g343352343367%_))))
                                            (_%$%g343350343509%_
                                             (lambda (_%$%g343352343373%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g343352343373%_))
                                                   (let ((_%$%e343354343375%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g343352343373%_))))
                                                     (let ((_%$%hd343355343378%_
                                                            (##car _%$%e343354343375%_))
                                                           (_%$%tl343356343380%_
                                                            (##cdr _%$%e343354343375%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl343356343380%_))
                                                           (let ((_g346460_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%tl343356343380%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target343357343383%_
                              (##values-ref _g346460_ 0))
                             (_%$%tl343359343385%_ (##values-ref _g346460_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl343359343385%_))
                             (letrec ((_%$%loop343360343388%_
                                       (lambda (_%$%hd343358343391%_
                                                _%$%clause343364343393%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd343358343391%_))
                                             (let ((_%$%e343361343395%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd343358343391%_))))
                                               (let ((_%$%lp-hd343362343398%_
                                                      (##car _%$%e343361343395%_))
                                                     (_%$%lp-tl343363343400%_
                                                      (##cdr _%$%e343361343395%_)))
                                                 (let ((__tmp346461
                                                        (cons _%$%lp-hd343362343398%_
                                                              _%$%clause343364343393%_)))
                                                   (declare (not safe))
                                                   (_%$%loop343360343388%_
                                                    _%$%lp-tl343363343400%_
                                                    __tmp346461))))
                                             (let ((_%$%clause343365343403%_
                                                    (reverse _%$%clause343364343393%_)))
                                               (for-each
                                                (lambda (_%clause343418%_)
                                                  (let* ((_%$%g343420343431%_
                                                          (lambda (_%$%g343421343428%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g343421343428%_))))
                                                         (_%$%g343419343499%_
                                                          (lambda (_%$%g343421343434%_)
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%g343421343434%_))
                        (let ((_%$%e343424343436%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%g343421343434%_))))
                          (let ((_%$%hd343425343439%_
                                 (##car _%$%e343424343436%_))
                                (_%$%tl343426343441%_
                                 (##cdr _%$%e343424343436%_)))
                            (let* ((_%self343457%_
                                    (list-ref
                                     _%$%hd343425343439%_
                                     _%self-index342830%_))
                                   (_%receiver343462%_
                                    (let ((_%$e343459%_
                                           (gxc#apply-extract-receiver
                                            (cons (let ()
                                                    (##fast-call
                                                     gx#datum->syntax__0
                                                     '#f
                                                     '%#begin))
                                                  _%$%tl343426343441%_))))
                                      (if _%$e343459%_
                                          _%$e343459%_
                                          _%self343457%_))))
                              (for-each
                               (lambda (_%$%g343464343466%_)
                                 (let* ((_%stx343469%_ _%$%g343464343466%_)
                                        (_%receiver343472%_ _%receiver343462%_)
                                        (_%methods343475%_
                                         _%method-calls340346%_)
                                        (_%slots343478%_ _%slot-refs340347%_)
                                        (_%methods343482%_ _%methods343475%_)
                                        (_%slots343495%_ _%slots343478%_))
                                   (gxc#__apply-collect-object-refs__%
                                    '#f
                                    _%receiver343472%_
                                    _%methods343482%_
                                    _%slots343495%_
                                    _%stx343469%_)))
                               _%$%tl343426343441%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%g343420343431%_ _%$%g343421343434%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g343419343499%_
                                                     _%clause343418%_)))
                                                (let ((__tmp346462
                                                       (lambda (_%$%g343501343504%_
                                                                _%$%g343502343506%_)
                                                         (cons _%$%g343501343504%_
                                                               _%$%g343502343506%_))))
                                                  (##fast-call
                                                   foldr__0
                                                   __tmp346462
                                                   '()
                                                   _%$%clause343365343403%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop343360343388%_
                                  _%$%target343357343383%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g343351343370%_ _%$%g343352343373%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g343351343370%_ _%$%g343352343373%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343351343370%_
                                                      _%$%g343352343373%_))))))
                                       (declare (not safe))
                                       (_%$%g343350343509%_
                                        _%$%hd343164343226%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (_%no-specializer?340352%_))
                                         _%stx340252%_
                                         (let* ((_%specializer-id343518%_
                                                 (let* ((_%id343512%_
                                                         (let ((__tmp346463
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%g340264340326%_))))
                   (declare (not safe))
                   (make-symbol__1 __tmp346463 '"::specialize")))
                (_%specializer-id343515%_
                 (let ((__tmp346464
                        (let () (##fast-call gx#stx-source _%stx340252%_))))
                   (##fast-call
                    gx#core-quote-syntax__1
                    _%id343512%_
                    __tmp346464))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-bind-runtime!
                                                      _%specializer-id343515%_))
                                                   _%specializer-id343515%_))
                                                (_%$klass343520%_
                                                 (let ((__tmp346465
                                                        (##gensym '__klass)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp346465)))
                                                (_%$method-table343522%_
                                                 (let ((__tmp346466
                                                        (##gensym
                                                         '__method-table)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp346466)))
                                                (_%methods343544%_
                                                 (let ((_%h343532%_
                                                        _%method-calls340346%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h343532%_)))
                                                (_%$methods343548%_
                                                 (map (lambda (_%id343546%_)
                                                        (let ((__tmp346467
                                                               (gensym _%id343546%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp346467)))
                                                      _%methods343544%_))
                                                (_%_343605%_
                                                 (for-each
                                                  (lambda (_%$%g343549343552%_
                                                           _%$%g343550343554%_)
                                                    (let* ((_%h343565%_
                                                            _%method-calls340346%_)
                                                           (_%key343568%_
                                                            _%$%g343549343552%_)
                                                           (_%value343571%_
                                                            _%$%g343550343554%_)
                                                           (_%key343593%_
                                                            (let ((_%owner343585%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h343565%_)
                          (_%candidate343587%_ _%key343568%_))
                      _%candidate343587%_))
                   (_%value343603%_
                    (let ((_%owner343595%_ _%h343565%_)
                          (_%candidate343597%_ _%value343571%_))
                      _%candidate343597%_)))
              (##fast-call
               __hash-put!
               _%h343565%_
               _%key343593%_
               _%value343603%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%methods343544%_
                                                  _%$methods343548%_))
                                                (_%methods-bind343616%_
                                                 (map (lambda (_%$%g343608343611%_
                                                               _%$%g343609343613%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-method-bind340256%_
                                                           _%$klass343520%_
                                                           _%$method-table343522%_
                                                           _%$%g343608343611%_
                                                           _%$%g343609343613%_)))
                                                      _%methods343544%_
                                                      _%$methods343548%_))
                                                (_%slots343636%_
                                                 (let ((_%h343624%_
                                                        _%slot-refs340347%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h343624%_)))
                                                (_%$slots343640%_
                                                 (map (lambda (_%id343638%_)
                                                        (let ((__tmp346468
                                                               (gensym _%id343638%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp346468)))
                                                      _%slots343636%_))
                                                (_%_343697%_
                                                 (for-each
                                                  (lambda (_%$%g343641343644%_
                                                           _%$%g343642343646%_)
                                                    (let* ((_%h343657%_
                                                            _%slot-refs340347%_)
                                                           (_%key343660%_
                                                            _%$%g343641343644%_)
                                                           (_%value343663%_
                                                            _%$%g343642343646%_)
                                                           (_%key343685%_
                                                            (let ((_%owner343677%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h343657%_)
                          (_%candidate343679%_ _%key343660%_))
                      _%candidate343679%_))
                   (_%value343695%_
                    (let ((_%owner343687%_ _%h343657%_)
                          (_%candidate343689%_ _%value343663%_))
                      _%candidate343689%_)))
              (##fast-call
               __hash-put!
               _%h343657%_
               _%key343685%_
               _%value343695%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%slots343636%_
                                                  _%$slots343640%_))
                                                (_%slots-bind343707%_
                                                 (map (lambda (_%$%g343699343702%_
                                                               _%$%g343700343704%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-slot-bind340257%_
                                                           _%$klass343520%_
                                                           _%$%g343699343702%_
                                                           _%$%g343700343704%_)))
                                                      _%slots343636%_
                                                      _%$slots343640%_))
                                                (_%specializer-lambda-expr343771%_
                                                 (let* ((_%$%g343709343723%_
                                                         (lambda (_%$%g343710343720%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g343710343720%_))))
                                                        (_%$%g343708343768%_
                                                         (lambda (_%$%g343710343726%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g343710343726%_))
                       (let ((_%$%e343713343728%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g343710343726%_))))
                         (let ((_%$%hd343714343731%_
                                (##car _%$%e343713343728%_))
                               (_%$%tl343715343733%_
                                (##cdr _%$%e343713343728%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl343715343733%_))
                               (let ((_%$%e343716343736%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl343715343733%_))))
                                 (let ((_%$%hd343717343739%_
                                        (##car _%$%e343716343736%_))
                                       (_%$%tl343718343741%_
                                        (##cdr _%$%e343716343736%_)))
                                   (let* ((_%self343758%_
                                           (list-ref
                                            _%$%hd343717343739%_
                                            _%self-index342830%_))
                                          (_%receiver343763%_
                                           (let ((_%$e343760%_
                                                  (gxc#apply-extract-receiver
                                                   (cons (let ()
                                                           (##fast-call
                                                            gx#datum->syntax__0
                                                            '#f
                                                            '%#begin))
                                                         _%$%tl343718343741%_))))
                                             (if _%$e343760%_
                                                 _%$e343760%_
                                                 _%self343758%_)))
                                          (_%body343765%_
                                           (let ()
                                             (declare (not safe))
                                             (_%specialize-body340350%_
                                              _%$%tl343718343741%_
                                              _%receiver343763%_
                                              _%$klass343520%_)))
                                          (__tmp346469
                                           (cons '%#lambda
                                                 (cons _%$%hd343717343739%_
                                                       _%body343765%_))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp346469
                                      _%$%hd343161343218%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343709343723%_ _%$%g343710343726%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343709343723%_ _%$%g343710343726%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g343708343768%_
                                                    _%$%hd343161343218%_)))
                                                (_%specializer-case-lambda-expr343905%_
                                                 (let* ((_%$%g343773343792%_
                                                         (lambda (_%$%g343774343789%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g343774343789%_))))
                                                        (_%$%g343772343902%_
                                                         (lambda (_%$%g343774343795%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g343774343795%_))
                       (let ((_%$%e343776343797%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g343774343795%_))))
                         (let ((_%$%hd343777343800%_
                                (##car _%$%e343776343797%_))
                               (_%$%tl343778343802%_
                                (##cdr _%$%e343776343797%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl343778343802%_))
                               (let ((_g346470_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice
                                         _%$%tl343778343802%_
                                         '0))))
                                 (begin
                                   #!void
                                   (let ((_%$%target343779343805%_
                                          (##values-ref _g346470_ 0))
                                         (_%$%tl343781343807%_
                                          (##values-ref _g346470_ 1)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl343781343807%_))
                                         (letrec ((_%$%loop343782343810%_
                                                   (lambda (_%$%hd343780343813%_
                                                            _%$%clause343786343815%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd343780343813%_))
                                                         (let ((_%$%e343783343817%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd343780343813%_))))
                   (let ((_%$%lp-hd343784343820%_ (##car _%$%e343783343817%_))
                         (_%$%lp-tl343785343822%_ (##cdr _%$%e343783343817%_)))
                     (let ((__tmp346471
                            (cons _%$%lp-hd343784343820%_
                                  _%$%clause343786343815%_)))
                       (declare (not safe))
                       (_%$%loop343782343810%_
                        _%$%lp-tl343785343822%_
                        __tmp346471))))
                 (let* ((_%$%clause343787343825%_
                         (reverse _%$%clause343786343815%_))
                        (_%clauses343900%_
                         (map (lambda (_%clause343841%_)
                                (let* ((_%$%g343843343854%_
                                        (lambda (_%$%g343844343851%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g343844343851%_))))
                                       (_%$%g343842343890%_
                                        (lambda (_%$%g343844343857%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%g343844343857%_))
                                              (let ((_%$%e343847343859%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g343844343857%_))))
                                                (let ((_%$%hd343848343862%_
                                                       (##car _%$%e343847343859%_))
                                                      (_%$%tl343849343864%_
                                                       (##cdr _%$%e343847343859%_)))
                                                  (let* ((_%self343880%_
                                                          (list-ref
                                                           _%$%hd343848343862%_
                                                           _%self-index342830%_))
                                                         (_%receiver343885%_
                                                          (let ((_%$e343882%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#apply-extract-receiver
                          (cons (let ()
                                  (##fast-call
                                   gx#datum->syntax__0
                                   '#f
                                   '%#begin))
                                _%$%tl343849343864%_))))
                    (if _%$e343882%_ _%$e343882%_ _%self343880%_)))
                 (_%body343887%_
                  (let ()
                    (declare (not safe))
                    (_%specialize-body340350%_
                     _%$%tl343849343864%_
                     _%receiver343885%_
                     _%$klass343520%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd343848343862%_
                                                          _%body343887%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g343843343854%_
                                                 _%$%g343844343857%_))))))
                                  (declare (not safe))
                                  (_%$%g343842343890%_ _%clause343841%_)))
                              (let ((__tmp346472
                                     (lambda (_%$%g343892343895%_
                                              _%$%g343893343897%_)
                                       (cons _%$%g343892343895%_
                                             _%$%g343893343897%_))))
                                (##fast-call
                                 foldr__0
                                 __tmp346472
                                 '()
                                 _%$%clause343787343825%_))))
                        (__tmp346473 (cons '%#case-lambda _%clauses343900%_)))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp346473
                    _%$%hd343164343226%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop343782343810%_
                                              _%$%target343779343805%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g343773343792%_
                                            _%$%g343774343795%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343773343792%_ _%$%g343774343795%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343773343792%_ _%$%g343774343795%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g343772343902%_
                                                    _%$%hd343164343226%_)))
                                                (_%specializer-impl343907%_
                                                 (let ((__tmp346474
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd342378342451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons (cons '%#let-values
                                                    (cons (cons (cons (cons _%$%hd342396342499%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '())
                              (cons (let ((__tmp346475
                                           (cons '%#let-values
                                                 (cons (cons (cons (cons _%$%hd343158343210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons _%specializer-lambda-expr343771%_ '()))
                     '())
               (cons _%specializer-case-lambda-expr343905%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%wrap-rich-lambda340255%_ __tmp346475))
                                    '()))
                        '())
                  (cons _%$%hd342402342515%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())
                            (cons _%$%hd342405342523%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp346474
                                                    _%stx340252%_)))
                                                (_%specializer-impl343909%_
                                                 (let ((__tmp346476
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%wrap-rich-lambda340255%_
                                                           _%specializer-impl343907%_))))
                                                   (declare (not safe))
                                                   (_%generate-specializer-impl340351%_
                                                    _%$klass343520%_
                                                    _%$method-table343522%_
                                                    _%methods-bind343616%_
                                                    _%slots-bind343707%_
                                                    __tmp346476))))
                                           (let ((__tmp346478
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g340264340326%_)))
                                                 (__tmp346477
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%specializer-id343518%_))))
                                             (declare (not safe))
                                             (gxc#verbose
                                              '"generate method specializer "
                                              __tmp346478
                                              '" => "
                                              __tmp346477))
                                           (let ()
                                             (declare (not safe))
                                             (_%generate-specializer-def340258%_
                                              _%$%g340264340326%_
                                              _%specializer-id343518%_
                                              _%specializer-impl343909%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g343140343170%_
                                      _%$%g343141343173%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g343140343170%_ _%$%g343141343173%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g343140343170%_ _%$%g343141343173%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g343140343170%_ _%$%g343141343173%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g343140343170%_
                                                      _%$%g343141343173%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343140343170%_
                                                  _%$%g343141343173%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g343140343170%_
                                          _%$%g343141343173%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g343140343170%_ _%$%g343141343173%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g343140343170%_ _%$%g343141343173%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g343140343170%_ _%$%g343141343173%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g343140343170%_
                                                  _%$%g343141343173%_))))))
                                   (declare (not safe))
                                   (_%$%g343139343912%_ _%rich-main342832%_))
                                 _%stx340252%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop342621342756%_
                                              _%$%target342618342743%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342572342634%_
                                            _%$%g342573342637%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342572342634%_
                                    _%$%g342573342637%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g342572342634%_ _%$%g342573342637%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g342572342634%_ _%$%g342573342637%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342572342634%_
                                                  _%$%g342573342637%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342572342634%_
                                              _%$%g342573342637%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342572342634%_
                                          _%$%g342573342637%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342572342634%_ _%$%g342573342637%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g342572342634%_ _%$%g342573342637%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342572342634%_
                                                      _%$%g342573342637%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342572342634%_
                                                  _%$%g342573342637%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g342572342634%_
                                              _%$%g342573342637%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g342572342634%_
                                      _%$%g342573342637%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g342572342634%_ _%$%g342573342637%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g342572342634%_ _%$%g342573342637%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g342572342634%_
                                                      _%$%g342573342637%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342572342634%_
                                                  _%$%g342573342637%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342572342634%_
                                          _%$%g342573342637%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342572342634%_ _%$%g342573342637%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g342572342634%_ _%$%g342573342637%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g342572342634%_ _%$%g342573342637%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g342572342634%_
                                                  _%$%g342573342637%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g342572342634%_
                                          _%$%g342573342637%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g342572342634%_
                                      _%$%g342573342637%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g342572342634%_ _%$%g342573342637%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g342572342634%_ _%$%g342573342637%_)))))
                (__tmp346479
                 (let ()
                   (##fast-call gxc#keyword-entry-body _%$%hd342402342515%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g342571343916%_
                                                    __tmp346479))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342358342411%_
                                                    _%$%g342359342414%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342358342411%_
                                            _%$%g342359342414%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g342358342411%_
                                        _%$%g342359342414%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342358342411%_ _%$%g342359342414%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g342358342411%_ _%$%g342359342414%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g342358342411%_ _%$%g342359342414%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g342358342411%_ _%$%g342359342414%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342358342411%_
                                                        _%$%g342359342414%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342358342411%_
                                                _%$%g342359342414%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342358342411%_
                                            _%$%g342359342414%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342358342411%_
                                    _%$%g342359342414%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342358342411%_ _%$%g342359342414%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g342358342411%_ _%$%g342359342414%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g342358342411%_
                                                    _%$%g342359342414%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342358342411%_
                                                _%$%g342359342414%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g342358342411%_
                                            _%$%g342359342414%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g342358342411%_
                                    _%$%g342359342414%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g342358342411%_ _%$%g342359342414%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g342358342411%_ _%$%g342359342414%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342358342411%_
                                                        _%$%g342359342414%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g342358342411%_
                                                _%$%g342359342414%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g342358342411%_
                                        _%$%g342359342414%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g342358342411%_ _%$%g342359342414%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g342358342411%_ _%$%g342359342414%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g342358342411%_ _%$%g342359342414%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g342358342411%_
                                                        _%$%g342359342414%_))))))
                                         (declare (not safe))
                                         (_%$%g342357343919%_
                                          _%rich-body340345%_))
                                       _%stx340252%_))))))))
                (_%__kont345146345147%_ (lambda () _%stx340252%_)))
            (let ((_%__match345175345176%_
                   (lambda (_%$%e340265340293%_
                            _%$%hd340266340296%_
                            _%$%tl340267340298%_
                            _%$%e340268340301%_
                            _%$%hd340269340304%_
                            _%$%tl340270340306%_
                            _%$%e340271340309%_
                            _%$%hd340272340312%_
                            _%$%tl340273340314%_
                            _%$%e340274340317%_
                            _%$%hd340275340320%_
                            _%$%tl340276340322%_)
                     (let ((_%$%g340263340325%_ _%$%hd340275340320%_)
                           (_%$%g340264340326%_ _%$%hd340272340312%_))
                       (if (let ((__tmp346480
                                  (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%$%g340264340326%_))))
                             (##fast-call
                              gxc#optimizer-top-level-method?
                              __tmp346480))
                           (_%__kont345144345145%_
                            _%$%g340263340325%_
                            _%$%g340264340326%_)
                           (_%__kont345146345147%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx345142345143%_))
                  (let ((_%$%e340265340293%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx345142345143%_))))
                    (let ((_%$%tl340267340298%_ (##cdr _%$%e340265340293%_))
                          (_%$%hd340266340296%_ (##car _%$%e340265340293%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl340267340298%_))
                          (let ((_%$%e340268340301%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl340267340298%_))))
                            (let ((_%$%tl340270340306%_
                                   (##cdr _%$%e340268340301%_))
                                  (_%$%hd340269340304%_
                                   (##car _%$%e340268340301%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd340269340304%_))
                                  (let ((_%$%e340271340309%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd340269340304%_))))
                                    (let ((_%$%tl340273340314%_
                                           (##cdr _%$%e340271340309%_))
                                          (_%$%hd340272340312%_
                                           (##car _%$%e340271340309%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl340273340314%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl340270340306%_))
                                              (let ((_%$%e340274340317%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl340270340306%_))))
                                                (let ((_%$%tl340276340322%_
                                                       (##cdr _%$%e340274340317%_))
                                                      (_%$%hd340275340320%_
                                                       (##car _%$%e340274340317%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl340276340322%_))
                                                      (_%__match345175345176%_
                                                       _%$%e340265340293%_
                                                       _%$%hd340266340296%_
                                                       _%$%tl340267340298%_
                                                       _%$%e340268340301%_
                                                       _%$%hd340269340304%_
                                                       _%$%tl340270340306%_
                                                       _%$%e340271340309%_
                                                       _%$%hd340272340312%_
                                                       _%$%tl340273340314%_
                                                       _%$%e340274340317%_
                                                       _%$%hd340275340320%_
                                                       _%$%tl340276340322%_)
                                                      (_%__kont345146345147%_))))
                                              (_%__kont345146345147%_))
                                          (_%__kont345146345147%_))))
                                  (_%__kont345146345147%_))))
                          (_%__kont345146345147%_))))
                  (_%__kont345146345147%_))))))))
  (define gxc#extract-receiver-begin-annotation%
    (lambda (_%self340104%_ _%stx340105%_)
      (let* ((_%__stx345178345179%_ _%stx340105%_)
             (_%$%g340108340141%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx345178345179%_)))))
        (let ((_%__kont345180345181%_
               (lambda (_%$%g340110340231%_) _%$%g340110340231%_))
              (_%__kont345182345183%_
               (lambda (_%$%g340126340170%_ _%$%g340127340171%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self340104%_
                    _%$%g340126340170%_)))))
          (let ((_%__match345233345234%_
                 (lambda (_%$%e340128340146%_
                          _%$%hd340129340149%_
                          _%$%tl340130340151%_
                          _%$%e340131340154%_
                          _%$%hd340132340157%_
                          _%$%tl340133340159%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl340133340159%_))
                       (let ((_%$%e340134340162%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl340133340159%_))))
                         (let ((_%$%tl340136340167%_
                                (##cdr _%$%e340134340162%_))
                               (_%$%hd340135340165%_
                                (##car _%$%e340134340162%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl340136340167%_))
                               (_%__kont345182345183%_
                                _%$%hd340135340165%_
                                _%$%hd340132340157%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g340108340141%_)))))
                       (let () (declare (not safe)) (_%$%g340108340141%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx345178345179%_))
                (let ((_%$%e340111340191%_
                       (let () (##fast-call gx#stx-e _%__stx345178345179%_))))
                  (let ((_%$%tl340113340196%_ (##cdr _%$%e340111340191%_))
                        (_%$%hd340112340194%_ (##car _%$%e340111340191%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl340113340196%_))
                        (let ((_%$%e340114340199%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl340113340196%_))))
                          (let ((_%$%tl340116340204%_
                                 (##cdr _%$%e340114340199%_))
                                (_%$%hd340115340202%_
                                 (##car _%$%e340114340199%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd340115340202%_))
                                (let ((_%$%e340117340207%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd340115340202%_))))
                                  (let ((_%$%tl340119340212%_
                                         (##cdr _%$%e340117340207%_))
                                        (_%$%hd340118340210%_
                                         (##car _%$%e340117340207%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd340118340210%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@receiver
                                               _%$%hd340118340210%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl340119340212%_))
                                                (let ((_%$%e340120340215%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl340119340212%_))))
                                                  (let ((_%$%tl340122340220%_
                                                         (##cdr _%$%e340120340215%_))
                                                        (_%$%hd340121340218%_
                                                         (##car _%$%e340120340215%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl340122340220%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl340116340204%_))
                                                            (let ((_%$%e340123340223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl340116340204%_))))
                      (let ((_%$%tl340125340228%_ (##cdr _%$%e340123340223%_))
                            (_%$%hd340124340226%_ (##car _%$%e340123340223%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl340125340228%_))
                            (_%__kont345180345181%_ _%$%hd340121340218%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g340108340141%_)))))
                    (let () (declare (not safe)) (_%$%g340108340141%_)))
                (_%__match345233345234%_
                 _%$%e340111340191%_
                 _%$%hd340112340194%_
                 _%$%tl340113340196%_
                 _%$%e340114340199%_
                 _%$%hd340115340202%_
                 _%$%tl340116340204%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match345233345234%_
                                                 _%$%e340111340191%_
                                                 _%$%hd340112340194%_
                                                 _%$%tl340113340196%_
                                                 _%$%e340114340199%_
                                                 _%$%hd340115340202%_
                                                 _%$%tl340116340204%_))
                                            (_%__match345233345234%_
                                             _%$%e340111340191%_
                                             _%$%hd340112340194%_
                                             _%$%tl340113340196%_
                                             _%$%e340114340199%_
                                             _%$%hd340115340202%_
                                             _%$%tl340116340204%_))
                                        (_%__match345233345234%_
                                         _%$%e340111340191%_
                                         _%$%hd340112340194%_
                                         _%$%tl340113340196%_
                                         _%$%e340114340199%_
                                         _%$%hd340115340202%_
                                         _%$%tl340116340204%_))))
                                (_%__match345233345234%_
                                 _%$%e340111340191%_
                                 _%$%hd340112340194%_
                                 _%$%tl340113340196%_
                                 _%$%e340114340199%_
                                 _%$%hd340115340202%_
                                 _%$%tl340116340204%_))))
                        (let () (declare (not safe)) (_%$%g340108340141%_)))))
                (let () (declare (not safe)) (_%$%g340108340141%_))))))))
  (define gxc#extract-receiver-if%
    (lambda (_%self340020%_ _%stx340021%_)
      (let* ((_%$%g340023340044%_
              (lambda (_%$%g340024340041%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g340024340041%_))))
             (_%$%g340022340101%_
              (lambda (_%$%g340024340047%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g340024340047%_))
                    (let ((_%$%e340028340049%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g340024340047%_))))
                      (let ((_%$%hd340029340052%_ (##car _%$%e340028340049%_))
                            (_%$%tl340030340054%_ (##cdr _%$%e340028340049%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl340030340054%_))
                            (let ((_%$%e340031340057%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl340030340054%_))))
                              (let ((_%$%hd340032340060%_
                                     (##car _%$%e340031340057%_))
                                    (_%$%tl340033340062%_
                                     (##cdr _%$%e340031340057%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl340033340062%_))
                                    (let ((_%$%e340034340065%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl340033340062%_))))
                                      (let ((_%$%hd340035340068%_
                                             (##car _%$%e340034340065%_))
                                            (_%$%tl340036340070%_
                                             (##cdr _%$%e340034340065%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl340036340070%_))
                                            (let ((_%$%e340037340073%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl340036340070%_))))
                                              (let ((_%$%hd340038340076%_
                                                     (##car _%$%e340037340073%_))
                                                    (_%$%tl340039340078%_
                                                     (##cdr _%$%e340037340073%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl340039340078%_))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self340020%_
                                                       _%$%hd340035340068%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g340023340044%_
                                                       _%$%g340024340047%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g340023340044%_
                                               _%$%g340024340047%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g340023340044%_
                                       _%$%g340024340047%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g340023340044%_ _%$%g340024340047%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g340023340044%_ _%$%g340024340047%_))))))
        (declare (not safe))
        (_%$%g340022340101%_ _%stx340021%_))))
  (define gxc#__collect-object-refs-call%
    (lambda (_%self338682%_ _%stx338683%_)
      (let* ((_%self338692%_ _%self338682%_)
             (_%__stx345244345245%_ _%stx338683%_)
             (_%$%g338710338932%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx345244345245%_)))))
        (let ((_%__kont345246345247%_
               (lambda (_%$%g338712339923%_
                        _%$%g338713339924%_
                        _%$%g338714339925%_
                        _%$%g338715339926%_)
                 (let* ((_%h339966%_
                         (##unchecked-structure-ref _%self338692%_ '2 '#f '#f))
                        (_%key339969%_
                         (let () (##fast-call gx#stx-e _%$%g338713339924%_)))
                        (_%value339972%_ '#t)
                        (_%key339994%_
                         (let ((_%owner339986%_ _%h339966%_)
                               (_%candidate339988%_ _%key339969%_))
                           _%candidate339988%_))
                        (_%value340004%_
                         (let ((_%owner339996%_ _%h339966%_)
                               (_%candidate339998%_ _%value339972%_))
                           _%candidate339998%_)))
                   (##fast-call
                    __hash-put!
                    _%h339966%_
                    _%key339994%_
                    _%value340004%_))
                 (for-each
                  (lambda (_%$%g340005340007%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self338692%_
                       _%$%g340005340007%_)))
                  (let ((__tmp346481
                         (lambda (_%$%g340009340012%_ _%$%g340010340014%_)
                           (cons _%$%g340009340012%_ _%$%g340010340014%_))))
                    (##fast-call
                     foldr__0
                     __tmp346481
                     '()
                     _%$%g338712339923%_)))))
              (_%__kont345250345251%_
               (lambda (_%$%g338755339714%_
                        _%$%g338756339715%_
                        _%$%g338757339716%_
                        _%$%g338758339717%_
                        _%$%g338759339718%_)
                 (let* ((_%h339765%_
                         (##unchecked-structure-ref _%self338692%_ '2 '#f '#f))
                        (_%key339768%_
                         (let () (##fast-call gx#stx-e _%$%g338756339715%_)))
                        (_%value339771%_ '#t)
                        (_%key339793%_
                         (let ((_%owner339785%_ _%h339765%_)
                               (_%candidate339787%_ _%key339768%_))
                           _%candidate339787%_))
                        (_%value339803%_
                         (let ((_%owner339795%_ _%h339765%_)
                               (_%candidate339797%_ _%value339771%_))
                           _%candidate339797%_)))
                   (##fast-call
                    __hash-put!
                    _%h339765%_
                    _%key339793%_
                    _%value339803%_))
                 (for-each
                  (lambda (_%$%g339804339806%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self338692%_
                       _%$%g339804339806%_)))
                  (let ((__tmp346482
                         (lambda (_%$%g339808339811%_ _%$%g339809339813%_)
                           (cons _%$%g339808339811%_ _%$%g339809339813%_))))
                    (##fast-call
                     foldr__0
                     __tmp346482
                     '()
                     _%$%g338755339714%_)))))
              (_%__kont345254345255%_
               (lambda (_%$%g338808339503%_
                        _%$%g338809339504%_
                        _%$%g338810339505%_)
                 (let* ((_%h339543%_
                         (##unchecked-structure-ref _%self338692%_ '3 '#f '#f))
                        (_%key339546%_
                         (let () (##fast-call gx#stx-e _%$%g338808339503%_)))
                        (_%value339549%_ '#t)
                        (_%key339571%_
                         (let ((_%owner339563%_ _%h339543%_)
                               (_%candidate339565%_ _%key339546%_))
                           _%candidate339565%_))
                        (_%value339581%_
                         (let ((_%owner339573%_ _%h339543%_)
                               (_%candidate339575%_ _%value339549%_))
                           _%candidate339575%_)))
                   (##fast-call
                    __hash-put!
                    _%h339543%_
                    _%key339571%_
                    _%value339581%_))))
              (_%__kont345256345257%_
               (lambda (_%$%g338841339334%_
                        _%$%g338842339335%_
                        _%$%g338843339336%_
                        _%$%g338844339337%_)
                 (let* ((_%h339378%_
                         (##unchecked-structure-ref _%self338692%_ '3 '#f '#f))
                        (_%key339381%_
                         (let () (##fast-call gx#stx-e _%$%g338842339335%_)))
                        (_%value339384%_ '#t)
                        (_%key339406%_
                         (let ((_%owner339398%_ _%h339378%_)
                               (_%candidate339400%_ _%key339381%_))
                           _%candidate339400%_))
                        (_%value339416%_
                         (let ((_%owner339408%_ _%h339378%_)
                               (_%candidate339410%_ _%value339384%_))
                           _%candidate339410%_)))
                   (##fast-call
                    __hash-put!
                    _%h339378%_
                    _%key339406%_
                    _%value339416%_))
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self338692%_
                    _%$%g338841339334%_))))
              (_%__kont345258345259%_
               (lambda (_%$%g338878339158%_ _%$%g338879339159%_)
                 (let* ((_%accessor339181%_
                         (let ((__tmp346483
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g338879339159%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp346483)))
                        (_%klass339183%_
                         (let ((__tmp346484
                                (##structure-ref
                                 _%accessor339181%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx338683%_
                            __tmp346484)))
                        (_%slot339188%_
                         (##structure-ref
                          _%accessor339181%_
                          '3
                          gxc#!accessor::t
                          '#f)))
                   (if (if (##structure-ref
                            _%accessor339181%_
                            '4
                            gxc#!accessor::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass339183%_
                                  _%slot339188%_))
                               (##unchecked-structure-ref
                                _%klass339183%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h339201%_
                               (##unchecked-structure-ref
                                _%self338692%_
                                '3
                                '#f
                                '#f))
                              (_%key339204%_
                               (##structure-ref
                                _%accessor339181%_
                                '3
                                gxc#!accessor::t
                                '#f))
                              (_%value339207%_ '#t)
                              (_%key339229%_
                               (let ((_%owner339221%_ _%h339201%_)
                                     (_%candidate339223%_ _%key339204%_))
                                 _%candidate339223%_))
                              (_%value339239%_
                               (let ((_%owner339231%_ _%h339201%_)
                                     (_%candidate339233%_ _%value339207%_))
                                 _%candidate339233%_)))
                         (##fast-call
                          __hash-put!
                          _%h339201%_
                          _%key339229%_
                          _%value339239%_))))))
              (_%__kont345260345261%_
               (lambda (_%$%g338901339008%_
                        _%$%g338902339009%_
                        _%$%g338903339010%_)
                 (let* ((_%mutator339037%_
                         (let ((__tmp346485
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g338903339010%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp346485)))
                        (_%klass339039%_
                         (let ((__tmp346486
                                (##structure-ref
                                 _%mutator339037%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx338683%_
                            __tmp346486)))
                        (_%slot339044%_
                         (##structure-ref
                          _%mutator339037%_
                          '3
                          gxc#!mutator::t
                          '#f)))
                   (if (if (##structure-ref
                            _%mutator339037%_
                            '4
                            gxc#!mutator::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass339039%_
                                  _%slot339044%_))
                               (##unchecked-structure-ref
                                _%klass339039%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h339057%_
                               (##unchecked-structure-ref
                                _%self338692%_
                                '3
                                '#f
                                '#f))
                              (_%key339060%_ _%slot339044%_)
                              (_%value339063%_ '#t)
                              (_%key339085%_
                               (let ((_%owner339077%_ _%h339057%_)
                                     (_%candidate339079%_ _%key339060%_))
                                 _%candidate339079%_))
                              (_%value339095%_
                               (let ((_%owner339087%_ _%h339057%_)
                                     (_%candidate339089%_ _%value339063%_))
                                 _%candidate339089%_)))
                         (##fast-call
                          __hash-put!
                          _%h339057%_
                          _%key339085%_
                          _%value339095%_)))
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self338692%_
                      _%$%g338901339008%_)))))
              (_%__kont345262345263%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-operands
                    _%self338692%_
                    _%stx338683%_)))))
          (let* ((_%__match345743345744%_
                  (lambda (_%$%e338904338944%_
                           _%$%hd338905338947%_
                           _%$%tl338906338949%_
                           _%$%e338907338952%_
                           _%$%hd338908338955%_
                           _%$%tl338909338957%_
                           _%$%e338910338960%_
                           _%$%hd338911338963%_
                           _%$%tl338912338965%_
                           _%$%e338913338968%_
                           _%$%hd338914338971%_
                           _%$%tl338915338973%_
                           _%$%e338916338976%_
                           _%$%hd338917338979%_
                           _%$%tl338918338981%_
                           _%$%e338919338984%_
                           _%$%hd338920338987%_
                           _%$%tl338921338989%_
                           _%$%e338922338992%_
                           _%$%hd338923338995%_
                           _%$%tl338924338997%_
                           _%$%e338925339000%_
                           _%$%hd338926339003%_
                           _%$%tl338927339005%_)
                    (let ((_%$%g338901339008%_ _%$%hd338926339003%_)
                          (_%$%g338902339009%_ _%$%hd338923338995%_)
                          (_%$%g338903339010%_ _%$%hd338914338971%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp346487
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g338903339010%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp346487))
                                'gxc#!mutator::t)
                               (let ((__tmp346488
                                      (##unchecked-structure-ref
                                       _%self338692%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338902339009%_
                                  __tmp346488)))
                          (_%__kont345260345261%_
                           _%$%g338901339008%_
                           _%$%g338902339009%_
                           _%$%g338903339010%_)
                          (_%__kont345262345263%_)))))
                 (_%__match345741345742%_
                  (lambda (_%$%e338904338944%_
                           _%$%hd338905338947%_
                           _%$%tl338906338949%_
                           _%$%e338907338952%_
                           _%$%hd338908338955%_
                           _%$%tl338909338957%_
                           _%$%e338910338960%_
                           _%$%hd338911338963%_
                           _%$%tl338912338965%_
                           _%$%e338913338968%_
                           _%$%hd338914338971%_
                           _%$%tl338915338973%_
                           _%$%e338916338976%_
                           _%$%hd338917338979%_
                           _%$%tl338918338981%_
                           _%$%e338919338984%_
                           _%$%hd338920338987%_
                           _%$%tl338921338989%_
                           _%$%e338922338992%_
                           _%$%hd338923338995%_
                           _%$%tl338924338997%_
                           _%$%e338925339000%_
                           _%$%hd338926339003%_
                           _%$%tl338927339005%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338927339005%_))
                        (_%__match345743345744%_
                         _%$%e338904338944%_
                         _%$%hd338905338947%_
                         _%$%tl338906338949%_
                         _%$%e338907338952%_
                         _%$%hd338908338955%_
                         _%$%tl338909338957%_
                         _%$%e338910338960%_
                         _%$%hd338911338963%_
                         _%$%tl338912338965%_
                         _%$%e338913338968%_
                         _%$%hd338914338971%_
                         _%$%tl338915338973%_
                         _%$%e338916338976%_
                         _%$%hd338917338979%_
                         _%$%tl338918338981%_
                         _%$%e338919338984%_
                         _%$%hd338920338987%_
                         _%$%tl338921338989%_
                         _%$%e338922338992%_
                         _%$%hd338923338995%_
                         _%$%tl338924338997%_
                         _%$%e338925339000%_
                         _%$%hd338926339003%_
                         _%$%tl338927339005%_)
                        (_%__kont345262345263%_))))
                 (_%__match345735345736%_
                  (lambda (_%$%e338904338944%_
                           _%$%hd338905338947%_
                           _%$%tl338906338949%_
                           _%$%e338907338952%_
                           _%$%hd338908338955%_
                           _%$%tl338909338957%_
                           _%$%e338910338960%_
                           _%$%hd338911338963%_
                           _%$%tl338912338965%_
                           _%$%e338913338968%_
                           _%$%hd338914338971%_
                           _%$%tl338915338973%_
                           _%$%e338916338976%_
                           _%$%hd338917338979%_
                           _%$%tl338918338981%_
                           _%$%e338919338984%_
                           _%$%hd338920338987%_
                           _%$%tl338921338989%_
                           _%$%e338922338992%_
                           _%$%hd338923338995%_
                           _%$%tl338924338997%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338918338981%_))
                        (let ((_%$%e338925339000%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338918338981%_))))
                          (let ((_%$%tl338927339005%_
                                 (##cdr _%$%e338925339000%_))
                                (_%$%hd338926339003%_
                                 (##car _%$%e338925339000%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338927339005%_))
                                (_%__match345743345744%_
                                 _%$%e338904338944%_
                                 _%$%hd338905338947%_
                                 _%$%tl338906338949%_
                                 _%$%e338907338952%_
                                 _%$%hd338908338955%_
                                 _%$%tl338909338957%_
                                 _%$%e338910338960%_
                                 _%$%hd338911338963%_
                                 _%$%tl338912338965%_
                                 _%$%e338913338968%_
                                 _%$%hd338914338971%_
                                 _%$%tl338915338973%_
                                 _%$%e338916338976%_
                                 _%$%hd338917338979%_
                                 _%$%tl338918338981%_
                                 _%$%e338919338984%_
                                 _%$%hd338920338987%_
                                 _%$%tl338921338989%_
                                 _%$%e338922338992%_
                                 _%$%hd338923338995%_
                                 _%$%tl338924338997%_
                                 _%$%e338925339000%_
                                 _%$%hd338926339003%_
                                 _%$%tl338927339005%_)
                                (_%__kont345262345263%_))))
                        (_%__kont345262345263%_))))
                 (_%__match345681345682%_
                  (lambda (_%$%e338880339102%_
                           _%$%hd338881339105%_
                           _%$%tl338882339107%_
                           _%$%e338883339110%_
                           _%$%hd338884339113%_
                           _%$%tl338885339115%_
                           _%$%e338886339118%_
                           _%$%hd338887339121%_
                           _%$%tl338888339123%_
                           _%$%e338889339126%_
                           _%$%hd338890339129%_
                           _%$%tl338891339131%_
                           _%$%e338892339134%_
                           _%$%hd338893339137%_
                           _%$%tl338894339139%_
                           _%$%e338895339142%_
                           _%$%hd338896339145%_
                           _%$%tl338897339147%_
                           _%$%e338898339150%_
                           _%$%hd338899339153%_
                           _%$%tl338900339155%_)
                    (let ((_%$%g338878339158%_ _%$%hd338899339153%_)
                          (_%$%g338879339159%_ _%$%hd338890339129%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp346489
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g338879339159%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp346489))
                                'gxc#!accessor::t)
                               (let ((__tmp346490
                                      (##unchecked-structure-ref
                                       _%self338692%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338878339158%_
                                  __tmp346490)))
                          (_%__kont345258345259%_
                           _%$%g338878339158%_
                           _%$%g338879339159%_)
                          (_%__kont345262345263%_)))))
                 (_%__match345679345680%_
                  (lambda (_%$%e338880339102%_
                           _%$%hd338881339105%_
                           _%$%tl338882339107%_
                           _%$%e338883339110%_
                           _%$%hd338884339113%_
                           _%$%tl338885339115%_
                           _%$%e338886339118%_
                           _%$%hd338887339121%_
                           _%$%tl338888339123%_
                           _%$%e338889339126%_
                           _%$%hd338890339129%_
                           _%$%tl338891339131%_
                           _%$%e338892339134%_
                           _%$%hd338893339137%_
                           _%$%tl338894339139%_
                           _%$%e338895339142%_
                           _%$%hd338896339145%_
                           _%$%tl338897339147%_
                           _%$%e338898339150%_
                           _%$%hd338899339153%_
                           _%$%tl338900339155%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338894339139%_))
                        (_%__match345681345682%_
                         _%$%e338880339102%_
                         _%$%hd338881339105%_
                         _%$%tl338882339107%_
                         _%$%e338883339110%_
                         _%$%hd338884339113%_
                         _%$%tl338885339115%_
                         _%$%e338886339118%_
                         _%$%hd338887339121%_
                         _%$%tl338888339123%_
                         _%$%e338889339126%_
                         _%$%hd338890339129%_
                         _%$%tl338891339131%_
                         _%$%e338892339134%_
                         _%$%hd338893339137%_
                         _%$%tl338894339139%_
                         _%$%e338895339142%_
                         _%$%hd338896339145%_
                         _%$%tl338897339147%_
                         _%$%e338898339150%_
                         _%$%hd338899339153%_
                         _%$%tl338900339155%_)
                        (_%__match345735345736%_
                         _%$%e338880339102%_
                         _%$%hd338881339105%_
                         _%$%tl338882339107%_
                         _%$%e338883339110%_
                         _%$%hd338884339113%_
                         _%$%tl338885339115%_
                         _%$%e338886339118%_
                         _%$%hd338887339121%_
                         _%$%tl338888339123%_
                         _%$%e338889339126%_
                         _%$%hd338890339129%_
                         _%$%tl338891339131%_
                         _%$%e338892339134%_
                         _%$%hd338893339137%_
                         _%$%tl338894339139%_
                         _%$%e338895339142%_
                         _%$%hd338896339145%_
                         _%$%tl338897339147%_
                         _%$%e338898339150%_
                         _%$%hd338899339153%_
                         _%$%tl338900339155%_))))
                 (_%__match345625345626%_
                  (lambda (_%$%e338845339246%_
                           _%$%hd338846339249%_
                           _%$%tl338847339251%_
                           _%$%e338848339254%_
                           _%$%hd338849339257%_
                           _%$%tl338850339259%_
                           _%$%e338851339262%_
                           _%$%hd338852339265%_
                           _%$%tl338853339267%_
                           _%$%e338854339270%_
                           _%$%hd338855339273%_
                           _%$%tl338856339275%_
                           _%$%e338857339278%_
                           _%$%hd338858339281%_
                           _%$%tl338859339283%_
                           _%$%e338860339286%_
                           _%$%hd338861339289%_
                           _%$%tl338862339291%_
                           _%$%e338863339294%_
                           _%$%hd338864339297%_
                           _%$%tl338865339299%_
                           _%$%e338866339302%_
                           _%$%hd338867339305%_
                           _%$%tl338868339307%_
                           _%$%e338869339310%_
                           _%$%hd338870339313%_
                           _%$%tl338871339315%_
                           _%$%e338872339318%_
                           _%$%hd338873339321%_
                           _%$%tl338874339323%_
                           _%$%e338875339326%_
                           _%$%hd338876339329%_
                           _%$%tl338877339331%_)
                    (let ((_%$%g338841339334%_ _%$%hd338876339329%_)
                          (_%$%g338842339335%_ _%$%hd338873339321%_)
                          (_%$%g338843339336%_ _%$%hd338864339297%_)
                          (_%$%g338844339337%_ _%$%hd338855339273%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338844339337%_
                                      'slot-set!))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338844339337%_
                                      'unchecked-slot-set!)))
                               (let ((__tmp346491
                                      (##unchecked-structure-ref
                                       _%self338692%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338843339336%_
                                  __tmp346491)))
                          (_%__kont345256345257%_
                           _%$%g338841339334%_
                           _%$%g338842339335%_
                           _%$%g338843339336%_
                           _%$%g338844339337%_)
                          (_%__kont345262345263%_)))))
                 (_%__match345617345618%_
                  (lambda (_%$%e338845339246%_
                           _%$%hd338846339249%_
                           _%$%tl338847339251%_
                           _%$%e338848339254%_
                           _%$%hd338849339257%_
                           _%$%tl338850339259%_
                           _%$%e338851339262%_
                           _%$%hd338852339265%_
                           _%$%tl338853339267%_
                           _%$%e338854339270%_
                           _%$%hd338855339273%_
                           _%$%tl338856339275%_
                           _%$%e338857339278%_
                           _%$%hd338858339281%_
                           _%$%tl338859339283%_
                           _%$%e338860339286%_
                           _%$%hd338861339289%_
                           _%$%tl338862339291%_
                           _%$%e338863339294%_
                           _%$%hd338864339297%_
                           _%$%tl338865339299%_
                           _%$%e338866339302%_
                           _%$%hd338867339305%_
                           _%$%tl338868339307%_
                           _%$%e338869339310%_
                           _%$%hd338870339313%_
                           _%$%tl338871339315%_
                           _%$%e338872339318%_
                           _%$%hd338873339321%_
                           _%$%tl338874339323%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338868339307%_))
                        (let ((_%$%e338875339326%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338868339307%_))))
                          (let ((_%$%tl338877339331%_
                                 (##cdr _%$%e338875339326%_))
                                (_%$%hd338876339329%_
                                 (##car _%$%e338875339326%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338877339331%_))
                                (_%__match345625345626%_
                                 _%$%e338845339246%_
                                 _%$%hd338846339249%_
                                 _%$%tl338847339251%_
                                 _%$%e338848339254%_
                                 _%$%hd338849339257%_
                                 _%$%tl338850339259%_
                                 _%$%e338851339262%_
                                 _%$%hd338852339265%_
                                 _%$%tl338853339267%_
                                 _%$%e338854339270%_
                                 _%$%hd338855339273%_
                                 _%$%tl338856339275%_
                                 _%$%e338857339278%_
                                 _%$%hd338858339281%_
                                 _%$%tl338859339283%_
                                 _%$%e338860339286%_
                                 _%$%hd338861339289%_
                                 _%$%tl338862339291%_
                                 _%$%e338863339294%_
                                 _%$%hd338864339297%_
                                 _%$%tl338865339299%_
                                 _%$%e338866339302%_
                                 _%$%hd338867339305%_
                                 _%$%tl338868339307%_
                                 _%$%e338869339310%_
                                 _%$%hd338870339313%_
                                 _%$%tl338871339315%_
                                 _%$%e338872339318%_
                                 _%$%hd338873339321%_
                                 _%$%tl338874339323%_
                                 _%$%e338875339326%_
                                 _%$%hd338876339329%_
                                 _%$%tl338877339331%_)
                                (_%__kont345262345263%_))))
                        (_%__match345741345742%_
                         _%$%e338845339246%_
                         _%$%hd338846339249%_
                         _%$%tl338847339251%_
                         _%$%e338848339254%_
                         _%$%hd338849339257%_
                         _%$%tl338850339259%_
                         _%$%e338851339262%_
                         _%$%hd338852339265%_
                         _%$%tl338853339267%_
                         _%$%e338854339270%_
                         _%$%hd338855339273%_
                         _%$%tl338856339275%_
                         _%$%e338857339278%_
                         _%$%hd338858339281%_
                         _%$%tl338859339283%_
                         _%$%e338860339286%_
                         _%$%hd338861339289%_
                         _%$%tl338862339291%_
                         _%$%e338863339294%_
                         _%$%hd338864339297%_
                         _%$%tl338865339299%_
                         _%$%e338866339302%_
                         _%$%hd338867339305%_
                         _%$%tl338868339307%_))))
                 (_%__match345539345540%_
                  (lambda (_%$%e338811339423%_
                           _%$%hd338812339426%_
                           _%$%tl338813339428%_
                           _%$%e338814339431%_
                           _%$%hd338815339434%_
                           _%$%tl338816339436%_
                           _%$%e338817339439%_
                           _%$%hd338818339442%_
                           _%$%tl338819339444%_
                           _%$%e338820339447%_
                           _%$%hd338821339450%_
                           _%$%tl338822339452%_
                           _%$%e338823339455%_
                           _%$%hd338824339458%_
                           _%$%tl338825339460%_
                           _%$%e338826339463%_
                           _%$%hd338827339466%_
                           _%$%tl338828339468%_
                           _%$%e338829339471%_
                           _%$%hd338830339474%_
                           _%$%tl338831339476%_
                           _%$%e338832339479%_
                           _%$%hd338833339482%_
                           _%$%tl338834339484%_
                           _%$%e338835339487%_
                           _%$%hd338836339490%_
                           _%$%tl338837339492%_
                           _%$%e338838339495%_
                           _%$%hd338839339498%_
                           _%$%tl338840339500%_)
                    (let ((_%$%g338808339503%_ _%$%hd338839339498%_)
                          (_%$%g338809339504%_ _%$%hd338830339474%_)
                          (_%$%g338810339505%_ _%$%hd338821339450%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338810339505%_
                                      'slot-ref))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g338810339505%_
                                      'unchecked-slot-ref)))
                               (let ((__tmp346492
                                      (##unchecked-structure-ref
                                       _%self338692%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g338809339504%_
                                  __tmp346492)))
                          (_%__kont345254345255%_
                           _%$%g338808339503%_
                           _%$%g338809339504%_
                           _%$%g338810339505%_)
                          (_%__match345743345744%_
                           _%$%e338811339423%_
                           _%$%hd338812339426%_
                           _%$%tl338813339428%_
                           _%$%e338814339431%_
                           _%$%hd338815339434%_
                           _%$%tl338816339436%_
                           _%$%e338817339439%_
                           _%$%hd338818339442%_
                           _%$%tl338819339444%_
                           _%$%e338820339447%_
                           _%$%hd338821339450%_
                           _%$%tl338822339452%_
                           _%$%e338823339455%_
                           _%$%hd338824339458%_
                           _%$%tl338825339460%_
                           _%$%e338826339463%_
                           _%$%hd338827339466%_
                           _%$%tl338828339468%_
                           _%$%e338829339471%_
                           _%$%hd338830339474%_
                           _%$%tl338831339476%_
                           _%$%e338832339479%_
                           _%$%hd338833339482%_
                           _%$%tl338834339484%_)))))
                 (_%__match345537345538%_
                  (lambda (_%$%e338811339423%_
                           _%$%hd338812339426%_
                           _%$%tl338813339428%_
                           _%$%e338814339431%_
                           _%$%hd338815339434%_
                           _%$%tl338816339436%_
                           _%$%e338817339439%_
                           _%$%hd338818339442%_
                           _%$%tl338819339444%_
                           _%$%e338820339447%_
                           _%$%hd338821339450%_
                           _%$%tl338822339452%_
                           _%$%e338823339455%_
                           _%$%hd338824339458%_
                           _%$%tl338825339460%_
                           _%$%e338826339463%_
                           _%$%hd338827339466%_
                           _%$%tl338828339468%_
                           _%$%e338829339471%_
                           _%$%hd338830339474%_
                           _%$%tl338831339476%_
                           _%$%e338832339479%_
                           _%$%hd338833339482%_
                           _%$%tl338834339484%_
                           _%$%e338835339487%_
                           _%$%hd338836339490%_
                           _%$%tl338837339492%_
                           _%$%e338838339495%_
                           _%$%hd338839339498%_
                           _%$%tl338840339500%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl338834339484%_))
                        (_%__match345539345540%_
                         _%$%e338811339423%_
                         _%$%hd338812339426%_
                         _%$%tl338813339428%_
                         _%$%e338814339431%_
                         _%$%hd338815339434%_
                         _%$%tl338816339436%_
                         _%$%e338817339439%_
                         _%$%hd338818339442%_
                         _%$%tl338819339444%_
                         _%$%e338820339447%_
                         _%$%hd338821339450%_
                         _%$%tl338822339452%_
                         _%$%e338823339455%_
                         _%$%hd338824339458%_
                         _%$%tl338825339460%_
                         _%$%e338826339463%_
                         _%$%hd338827339466%_
                         _%$%tl338828339468%_
                         _%$%e338829339471%_
                         _%$%hd338830339474%_
                         _%$%tl338831339476%_
                         _%$%e338832339479%_
                         _%$%hd338833339482%_
                         _%$%tl338834339484%_
                         _%$%e338835339487%_
                         _%$%hd338836339490%_
                         _%$%tl338837339492%_
                         _%$%e338838339495%_
                         _%$%hd338839339498%_
                         _%$%tl338840339500%_)
                        (_%__match345617345618%_
                         _%$%e338811339423%_
                         _%$%hd338812339426%_
                         _%$%tl338813339428%_
                         _%$%e338814339431%_
                         _%$%hd338815339434%_
                         _%$%tl338816339436%_
                         _%$%e338817339439%_
                         _%$%hd338818339442%_
                         _%$%tl338819339444%_
                         _%$%e338820339447%_
                         _%$%hd338821339450%_
                         _%$%tl338822339452%_
                         _%$%e338823339455%_
                         _%$%hd338824339458%_
                         _%$%tl338825339460%_
                         _%$%e338826339463%_
                         _%$%hd338827339466%_
                         _%$%tl338828339468%_
                         _%$%e338829339471%_
                         _%$%hd338830339474%_
                         _%$%tl338831339476%_
                         _%$%e338832339479%_
                         _%$%hd338833339482%_
                         _%$%tl338834339484%_
                         _%$%e338835339487%_
                         _%$%hd338836339490%_
                         _%$%tl338837339492%_
                         _%$%e338838339495%_
                         _%$%hd338839339498%_
                         _%$%tl338840339500%_))))
                 (_%__match345527345528%_
                  (lambda (_%$%e338811339423%_
                           _%$%hd338812339426%_
                           _%$%tl338813339428%_
                           _%$%e338814339431%_
                           _%$%hd338815339434%_
                           _%$%tl338816339436%_
                           _%$%e338817339439%_
                           _%$%hd338818339442%_
                           _%$%tl338819339444%_
                           _%$%e338820339447%_
                           _%$%hd338821339450%_
                           _%$%tl338822339452%_
                           _%$%e338823339455%_
                           _%$%hd338824339458%_
                           _%$%tl338825339460%_
                           _%$%e338826339463%_
                           _%$%hd338827339466%_
                           _%$%tl338828339468%_
                           _%$%e338829339471%_
                           _%$%hd338830339474%_
                           _%$%tl338831339476%_
                           _%$%e338832339479%_
                           _%$%hd338833339482%_
                           _%$%tl338834339484%_
                           _%$%e338835339487%_
                           _%$%hd338836339490%_
                           _%$%tl338837339492%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd338836339490%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338837339492%_))
                            (let ((_%$%e338838339495%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338837339492%_))))
                              (let ((_%$%tl338840339500%_
                                     (##cdr _%$%e338838339495%_))
                                    (_%$%hd338839339498%_
                                     (##car _%$%e338838339495%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338840339500%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl338834339484%_))
                                        (_%__match345539345540%_
                                         _%$%e338811339423%_
                                         _%$%hd338812339426%_
                                         _%$%tl338813339428%_
                                         _%$%e338814339431%_
                                         _%$%hd338815339434%_
                                         _%$%tl338816339436%_
                                         _%$%e338817339439%_
                                         _%$%hd338818339442%_
                                         _%$%tl338819339444%_
                                         _%$%e338820339447%_
                                         _%$%hd338821339450%_
                                         _%$%tl338822339452%_
                                         _%$%e338823339455%_
                                         _%$%hd338824339458%_
                                         _%$%tl338825339460%_
                                         _%$%e338826339463%_
                                         _%$%hd338827339466%_
                                         _%$%tl338828339468%_
                                         _%$%e338829339471%_
                                         _%$%hd338830339474%_
                                         _%$%tl338831339476%_
                                         _%$%e338832339479%_
                                         _%$%hd338833339482%_
                                         _%$%tl338834339484%_
                                         _%$%e338835339487%_
                                         _%$%hd338836339490%_
                                         _%$%tl338837339492%_
                                         _%$%e338838339495%_
                                         _%$%hd338839339498%_
                                         _%$%tl338840339500%_)
                                        (_%__match345617345618%_
                                         _%$%e338811339423%_
                                         _%$%hd338812339426%_
                                         _%$%tl338813339428%_
                                         _%$%e338814339431%_
                                         _%$%hd338815339434%_
                                         _%$%tl338816339436%_
                                         _%$%e338817339439%_
                                         _%$%hd338818339442%_
                                         _%$%tl338819339444%_
                                         _%$%e338820339447%_
                                         _%$%hd338821339450%_
                                         _%$%tl338822339452%_
                                         _%$%e338823339455%_
                                         _%$%hd338824339458%_
                                         _%$%tl338825339460%_
                                         _%$%e338826339463%_
                                         _%$%hd338827339466%_
                                         _%$%tl338828339468%_
                                         _%$%e338829339471%_
                                         _%$%hd338830339474%_
                                         _%$%tl338831339476%_
                                         _%$%e338832339479%_
                                         _%$%hd338833339482%_
                                         _%$%tl338834339484%_
                                         _%$%e338835339487%_
                                         _%$%hd338836339490%_
                                         _%$%tl338837339492%_
                                         _%$%e338838339495%_
                                         _%$%hd338839339498%_
                                         _%$%tl338840339500%_))
                                    (_%__match345741345742%_
                                     _%$%e338811339423%_
                                     _%$%hd338812339426%_
                                     _%$%tl338813339428%_
                                     _%$%e338814339431%_
                                     _%$%hd338815339434%_
                                     _%$%tl338816339436%_
                                     _%$%e338817339439%_
                                     _%$%hd338818339442%_
                                     _%$%tl338819339444%_
                                     _%$%e338820339447%_
                                     _%$%hd338821339450%_
                                     _%$%tl338822339452%_
                                     _%$%e338823339455%_
                                     _%$%hd338824339458%_
                                     _%$%tl338825339460%_
                                     _%$%e338826339463%_
                                     _%$%hd338827339466%_
                                     _%$%tl338828339468%_
                                     _%$%e338829339471%_
                                     _%$%hd338830339474%_
                                     _%$%tl338831339476%_
                                     _%$%e338832339479%_
                                     _%$%hd338833339482%_
                                     _%$%tl338834339484%_))))
                            (_%__match345741345742%_
                             _%$%e338811339423%_
                             _%$%hd338812339426%_
                             _%$%tl338813339428%_
                             _%$%e338814339431%_
                             _%$%hd338815339434%_
                             _%$%tl338816339436%_
                             _%$%e338817339439%_
                             _%$%hd338818339442%_
                             _%$%tl338819339444%_
                             _%$%e338820339447%_
                             _%$%hd338821339450%_
                             _%$%tl338822339452%_
                             _%$%e338823339455%_
                             _%$%hd338824339458%_
                             _%$%tl338825339460%_
                             _%$%e338826339463%_
                             _%$%hd338827339466%_
                             _%$%tl338828339468%_
                             _%$%e338829339471%_
                             _%$%hd338830339474%_
                             _%$%tl338831339476%_
                             _%$%e338832339479%_
                             _%$%hd338833339482%_
                             _%$%tl338834339484%_))
                        (_%__match345741345742%_
                         _%$%e338811339423%_
                         _%$%hd338812339426%_
                         _%$%tl338813339428%_
                         _%$%e338814339431%_
                         _%$%hd338815339434%_
                         _%$%tl338816339436%_
                         _%$%e338817339439%_
                         _%$%hd338818339442%_
                         _%$%tl338819339444%_
                         _%$%e338820339447%_
                         _%$%hd338821339450%_
                         _%$%tl338822339452%_
                         _%$%e338823339455%_
                         _%$%hd338824339458%_
                         _%$%tl338825339460%_
                         _%$%e338826339463%_
                         _%$%hd338827339466%_
                         _%$%tl338828339468%_
                         _%$%e338829339471%_
                         _%$%hd338830339474%_
                         _%$%tl338831339476%_
                         _%$%e338832339479%_
                         _%$%hd338833339482%_
                         _%$%tl338834339484%_))))
                 (_%__match345459345460%_
                  (lambda (_%$%e338760339588%_
                           _%$%hd338761339591%_
                           _%$%tl338762339593%_
                           _%$%e338763339596%_
                           _%$%hd338764339599%_
                           _%$%tl338765339601%_
                           _%$%e338766339604%_
                           _%$%hd338767339607%_
                           _%$%tl338768339609%_
                           _%$%e338769339612%_
                           _%$%hd338770339615%_
                           _%$%tl338771339617%_
                           _%$%e338772339620%_
                           _%$%hd338773339623%_
                           _%$%tl338774339625%_
                           _%$%e338775339628%_
                           _%$%hd338776339631%_
                           _%$%tl338777339633%_
                           _%$%e338778339636%_
                           _%$%hd338779339639%_
                           _%$%tl338780339641%_
                           _%$%e338781339644%_
                           _%$%hd338782339647%_
                           _%$%tl338783339649%_
                           _%$%e338784339652%_
                           _%$%hd338785339655%_
                           _%$%tl338786339657%_
                           _%$%e338787339660%_
                           _%$%hd338788339663%_
                           _%$%tl338789339665%_
                           _%$%e338790339668%_
                           _%$%hd338791339671%_
                           _%$%tl338792339673%_
                           _%$%e338793339676%_
                           _%$%hd338794339679%_
                           _%$%tl338795339681%_
                           _%$%e338796339684%_
                           _%$%hd338797339687%_
                           _%$%tl338798339689%_
                           _%__splice345252345253%_
                           _%$%target338799339692%_
                           _%$%tl338801339694%_)
                    (letrec ((_%$%loop338802339697%_
                              (lambda (_%$%hd338800339700%_
                                       _%$%args338806339702%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd338800339700%_))
                                    (let ((_%$%e338803339704%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd338800339700%_))))
                                      (let ((_%$%lp-tl338805339709%_
                                             (##cdr _%$%e338803339704%_))
                                            (_%$%lp-hd338804339707%_
                                             (##car _%$%e338803339704%_)))
                                        (let ((__tmp346493
                                               (cons _%$%lp-hd338804339707%_
                                                     _%$%args338806339702%_)))
                                          (declare (not safe))
                                          (_%$%loop338802339697%_
                                           _%$%lp-tl338805339709%_
                                           __tmp346493))))
                                    (let ((_%$%args338807339712%_
                                           (reverse _%$%args338806339702%_)))
                                      (let ((_%$%g338755339714%_
                                             _%$%args338807339712%_)
                                            (_%$%g338756339715%_
                                             _%$%hd338797339687%_)
                                            (_%$%g338757339716%_
                                             _%$%hd338788339663%_)
                                            (_%$%g338758339717%_
                                             _%$%hd338779339639%_)
                                            (_%$%g338759339718%_
                                             _%$%hd338770339615%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338759339718%_
                                                    'apply))
                                                 (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338758339717%_
                                                    'call-method))
                                                 (let ((__tmp346494
                                                        (##unchecked-structure-ref
                                                         _%self338692%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g338757339716%_
                                                    __tmp346494)))
                                            (_%__kont345250345251%_
                                             _%$%g338755339714%_
                                             _%$%g338756339715%_
                                             _%$%g338757339716%_
                                             _%$%g338758339717%_
                                             _%$%g338759339718%_)
                                            (_%__kont345262345263%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop338802339697%_
                         _%$%target338799339692%_
                         '())))))
                 (_%__match345417345418%_
                  (lambda (_%$%e338760339588%_
                           _%$%hd338761339591%_
                           _%$%tl338762339593%_
                           _%$%e338763339596%_
                           _%$%hd338764339599%_
                           _%$%tl338765339601%_
                           _%$%e338766339604%_
                           _%$%hd338767339607%_
                           _%$%tl338768339609%_
                           _%$%e338769339612%_
                           _%$%hd338770339615%_
                           _%$%tl338771339617%_
                           _%$%e338772339620%_
                           _%$%hd338773339623%_
                           _%$%tl338774339625%_
                           _%$%e338775339628%_
                           _%$%hd338776339631%_
                           _%$%tl338777339633%_
                           _%$%e338778339636%_
                           _%$%hd338779339639%_
                           _%$%tl338780339641%_
                           _%$%e338781339644%_
                           _%$%hd338782339647%_
                           _%$%tl338783339649%_
                           _%$%e338784339652%_
                           _%$%hd338785339655%_
                           _%$%tl338786339657%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd338785339655%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl338786339657%_))
                            (let ((_%$%e338787339660%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl338786339657%_))))
                              (let ((_%$%tl338789339665%_
                                     (##cdr _%$%e338787339660%_))
                                    (_%$%hd338788339663%_
                                     (##car _%$%e338787339660%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl338789339665%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl338783339649%_))
                                        (let ((_%$%e338790339668%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl338783339649%_))))
                                          (let ((_%$%tl338792339673%_
                                                 (##cdr _%$%e338790339668%_))
                                                (_%$%hd338791339671%_
                                                 (##car _%$%e338790339668%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd338791339671%_))
                                                (let ((_%$%e338793339676%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd338791339671%_))))
                                                  (let ((_%$%tl338795339681%_
                                                         (##cdr _%$%e338793339676%_))
                                                        (_%$%hd338794339679%_
                                                         (##car _%$%e338793339676%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd338794339679%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd338794339679%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl338795339681%_))
                        (let ((_%$%e338796339684%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338795339681%_))))
                          (let ((_%$%tl338798339689%_
                                 (##cdr _%$%e338796339684%_))
                                (_%$%hd338797339687%_
                                 (##car _%$%e338796339684%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl338798339689%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl338792339673%_))
                                    (let ((_%__splice345252345253%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl338792339673%_
                                              '0))))
                                      (let ((_%$%tl338801339694%_
                                             (##vector-ref
                                              _%__splice345252345253%_
                                              '1))
                                            (_%$%target338799339692%_
                                             (##vector-ref
                                              _%__splice345252345253%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl338801339694%_))
                                            (_%__match345459345460%_
                                             _%$%e338760339588%_
                                             _%$%hd338761339591%_
                                             _%$%tl338762339593%_
                                             _%$%e338763339596%_
                                             _%$%hd338764339599%_
                                             _%$%tl338765339601%_
                                             _%$%e338766339604%_
                                             _%$%hd338767339607%_
                                             _%$%tl338768339609%_
                                             _%$%e338769339612%_
                                             _%$%hd338770339615%_
                                             _%$%tl338771339617%_
                                             _%$%e338772339620%_
                                             _%$%hd338773339623%_
                                             _%$%tl338774339625%_
                                             _%$%e338775339628%_
                                             _%$%hd338776339631%_
                                             _%$%tl338777339633%_
                                             _%$%e338778339636%_
                                             _%$%hd338779339639%_
                                             _%$%tl338780339641%_
                                             _%$%e338781339644%_
                                             _%$%hd338782339647%_
                                             _%$%tl338783339649%_
                                             _%$%e338784339652%_
                                             _%$%hd338785339655%_
                                             _%$%tl338786339657%_
                                             _%$%e338787339660%_
                                             _%$%hd338788339663%_
                                             _%$%tl338789339665%_
                                             _%$%e338790339668%_
                                             _%$%hd338791339671%_
                                             _%$%tl338792339673%_
                                             _%$%e338793339676%_
                                             _%$%hd338794339679%_
                                             _%$%tl338795339681%_
                                             _%$%e338796339684%_
                                             _%$%hd338797339687%_
                                             _%$%tl338798339689%_
                                             _%__splice345252345253%_
                                             _%$%target338799339692%_
                                             _%$%tl338801339694%_)
                                            (_%__kont345262345263%_))))
                                    (_%__kont345262345263%_))
                                (_%__kont345262345263%_))))
                        (_%__kont345262345263%_))
                    (_%__kont345262345263%_))
                (_%__kont345262345263%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345262345263%_))))
                                        (_%__match345741345742%_
                                         _%$%e338760339588%_
                                         _%$%hd338761339591%_
                                         _%$%tl338762339593%_
                                         _%$%e338763339596%_
                                         _%$%hd338764339599%_
                                         _%$%tl338765339601%_
                                         _%$%e338766339604%_
                                         _%$%hd338767339607%_
                                         _%$%tl338768339609%_
                                         _%$%e338769339612%_
                                         _%$%hd338770339615%_
                                         _%$%tl338771339617%_
                                         _%$%e338772339620%_
                                         _%$%hd338773339623%_
                                         _%$%tl338774339625%_
                                         _%$%e338775339628%_
                                         _%$%hd338776339631%_
                                         _%$%tl338777339633%_
                                         _%$%e338778339636%_
                                         _%$%hd338779339639%_
                                         _%$%tl338780339641%_
                                         _%$%e338781339644%_
                                         _%$%hd338782339647%_
                                         _%$%tl338783339649%_))
                                    (_%__match345741345742%_
                                     _%$%e338760339588%_
                                     _%$%hd338761339591%_
                                     _%$%tl338762339593%_
                                     _%$%e338763339596%_
                                     _%$%hd338764339599%_
                                     _%$%tl338765339601%_
                                     _%$%e338766339604%_
                                     _%$%hd338767339607%_
                                     _%$%tl338768339609%_
                                     _%$%e338769339612%_
                                     _%$%hd338770339615%_
                                     _%$%tl338771339617%_
                                     _%$%e338772339620%_
                                     _%$%hd338773339623%_
                                     _%$%tl338774339625%_
                                     _%$%e338775339628%_
                                     _%$%hd338776339631%_
                                     _%$%tl338777339633%_
                                     _%$%e338778339636%_
                                     _%$%hd338779339639%_
                                     _%$%tl338780339641%_
                                     _%$%e338781339644%_
                                     _%$%hd338782339647%_
                                     _%$%tl338783339649%_))))
                            (_%__match345741345742%_
                             _%$%e338760339588%_
                             _%$%hd338761339591%_
                             _%$%tl338762339593%_
                             _%$%e338763339596%_
                             _%$%hd338764339599%_
                             _%$%tl338765339601%_
                             _%$%e338766339604%_
                             _%$%hd338767339607%_
                             _%$%tl338768339609%_
                             _%$%e338769339612%_
                             _%$%hd338770339615%_
                             _%$%tl338771339617%_
                             _%$%e338772339620%_
                             _%$%hd338773339623%_
                             _%$%tl338774339625%_
                             _%$%e338775339628%_
                             _%$%hd338776339631%_
                             _%$%tl338777339633%_
                             _%$%e338778339636%_
                             _%$%hd338779339639%_
                             _%$%tl338780339641%_
                             _%$%e338781339644%_
                             _%$%hd338782339647%_
                             _%$%tl338783339649%_))
                        (_%__match345527345528%_
                         _%$%e338760339588%_
                         _%$%hd338761339591%_
                         _%$%tl338762339593%_
                         _%$%e338763339596%_
                         _%$%hd338764339599%_
                         _%$%tl338765339601%_
                         _%$%e338766339604%_
                         _%$%hd338767339607%_
                         _%$%tl338768339609%_
                         _%$%e338769339612%_
                         _%$%hd338770339615%_
                         _%$%tl338771339617%_
                         _%$%e338772339620%_
                         _%$%hd338773339623%_
                         _%$%tl338774339625%_
                         _%$%e338775339628%_
                         _%$%hd338776339631%_
                         _%$%tl338777339633%_
                         _%$%e338778339636%_
                         _%$%hd338779339639%_
                         _%$%tl338780339641%_
                         _%$%e338781339644%_
                         _%$%hd338782339647%_
                         _%$%tl338783339649%_
                         _%$%e338784339652%_
                         _%$%hd338785339655%_
                         _%$%tl338786339657%_))))
                 (_%__match345349345350%_
                  (lambda (_%$%e338716339821%_
                           _%$%hd338717339824%_
                           _%$%tl338718339826%_
                           _%$%e338719339829%_
                           _%$%hd338720339832%_
                           _%$%tl338721339834%_
                           _%$%e338722339837%_
                           _%$%hd338723339840%_
                           _%$%tl338724339842%_
                           _%$%e338725339845%_
                           _%$%hd338726339848%_
                           _%$%tl338727339850%_
                           _%$%e338728339853%_
                           _%$%hd338729339856%_
                           _%$%tl338730339858%_
                           _%$%e338731339861%_
                           _%$%hd338732339864%_
                           _%$%tl338733339866%_
                           _%$%e338734339869%_
                           _%$%hd338735339872%_
                           _%$%tl338736339874%_
                           _%$%e338737339877%_
                           _%$%hd338738339880%_
                           _%$%tl338739339882%_
                           _%$%e338740339885%_
                           _%$%hd338741339888%_
                           _%$%tl338742339890%_
                           _%$%e338743339893%_
                           _%$%hd338744339896%_
                           _%$%tl338745339898%_
                           _%__splice345248345249%_
                           _%$%target338746339901%_
                           _%$%tl338748339903%_)
                    (letrec ((_%$%loop338749339906%_
                              (lambda (_%$%hd338747339909%_
                                       _%$%args338753339911%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd338747339909%_))
                                    (let ((_%$%e338750339913%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd338747339909%_))))
                                      (let ((_%$%lp-tl338752339918%_
                                             (##cdr _%$%e338750339913%_))
                                            (_%$%lp-hd338751339916%_
                                             (##car _%$%e338750339913%_)))
                                        (let ((__tmp346495
                                               (cons _%$%lp-hd338751339916%_
                                                     _%$%args338753339911%_)))
                                          (declare (not safe))
                                          (_%$%loop338749339906%_
                                           _%$%lp-tl338752339918%_
                                           __tmp346495))))
                                    (let ((_%$%args338754339921%_
                                           (reverse _%$%args338753339911%_)))
                                      (let ((_%$%g338712339923%_
                                             _%$%args338754339921%_)
                                            (_%$%g338713339924%_
                                             _%$%hd338744339896%_)
                                            (_%$%g338714339925%_
                                             _%$%hd338735339872%_)
                                            (_%$%g338715339926%_
                                             _%$%hd338726339848%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g338715339926%_
                                                    'call-method))
                                                 (let ((__tmp346496
                                                        (##unchecked-structure-ref
                                                         _%self338692%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g338714339925%_
                                                    __tmp346496)))
                                            (_%__kont345246345247%_
                                             _%$%g338712339923%_
                                             _%$%g338713339924%_
                                             _%$%g338714339925%_
                                             _%$%g338715339926%_)
                                            (_%__match345537345538%_
                                             _%$%e338716339821%_
                                             _%$%hd338717339824%_
                                             _%$%tl338718339826%_
                                             _%$%e338719339829%_
                                             _%$%hd338720339832%_
                                             _%$%tl338721339834%_
                                             _%$%e338722339837%_
                                             _%$%hd338723339840%_
                                             _%$%tl338724339842%_
                                             _%$%e338725339845%_
                                             _%$%hd338726339848%_
                                             _%$%tl338727339850%_
                                             _%$%e338728339853%_
                                             _%$%hd338729339856%_
                                             _%$%tl338730339858%_
                                             _%$%e338731339861%_
                                             _%$%hd338732339864%_
                                             _%$%tl338733339866%_
                                             _%$%e338734339869%_
                                             _%$%hd338735339872%_
                                             _%$%tl338736339874%_
                                             _%$%e338737339877%_
                                             _%$%hd338738339880%_
                                             _%$%tl338739339882%_
                                             _%$%e338740339885%_
                                             _%$%hd338741339888%_
                                             _%$%tl338742339890%_
                                             _%$%e338743339893%_
                                             _%$%hd338744339896%_
                                             _%$%tl338745339898%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop338749339906%_
                         _%$%target338746339901%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx345244345245%_))
                (let ((_%$%e338716339821%_
                       (let () (##fast-call gx#stx-e _%__stx345244345245%_))))
                  (let ((_%$%tl338718339826%_ (##cdr _%$%e338716339821%_))
                        (_%$%hd338717339824%_ (##car _%$%e338716339821%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl338718339826%_))
                        (let ((_%$%e338719339829%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl338718339826%_))))
                          (let ((_%$%tl338721339834%_
                                 (##cdr _%$%e338719339829%_))
                                (_%$%hd338720339832%_
                                 (##car _%$%e338719339829%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd338720339832%_))
                                (let ((_%$%e338722339837%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd338720339832%_))))
                                  (let ((_%$%tl338724339842%_
                                         (##cdr _%$%e338722339837%_))
                                        (_%$%hd338723339840%_
                                         (##car _%$%e338722339837%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd338723339840%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd338723339840%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl338724339842%_))
                                                (let ((_%$%e338725339845%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl338724339842%_))))
                                                  (let ((_%$%tl338727339850%_
                                                         (##cdr _%$%e338725339845%_))
                                                        (_%$%hd338726339848%_
                                                         (##car _%$%e338725339845%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl338727339850%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl338721339834%_))
                                                            (let ((_%$%e338728339853%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl338721339834%_))))
                      (let ((_%$%tl338730339858%_ (##cdr _%$%e338728339853%_))
                            (_%$%hd338729339856%_ (##car _%$%e338728339853%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd338729339856%_))
                            (let ((_%$%e338731339861%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd338729339856%_))))
                              (let ((_%$%tl338733339866%_
                                     (##cdr _%$%e338731339861%_))
                                    (_%$%hd338732339864%_
                                     (##car _%$%e338731339861%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd338732339864%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd338732339864%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl338733339866%_))
                                            (let ((_%$%e338734339869%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl338733339866%_))))
                                              (let ((_%$%tl338736339874%_
                                                     (##cdr _%$%e338734339869%_))
                                                    (_%$%hd338735339872%_
                                                     (##car _%$%e338734339869%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl338736339874%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl338730339858%_))
                                                        (let ((_%$%e338737339877%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl338730339858%_))))
                  (let ((_%$%tl338739339882%_ (##cdr _%$%e338737339877%_))
                        (_%$%hd338738339880%_ (##car _%$%e338737339877%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd338738339880%_))
                        (let ((_%$%e338740339885%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd338738339880%_))))
                          (let ((_%$%tl338742339890%_
                                 (##cdr _%$%e338740339885%_))
                                (_%$%hd338741339888%_
                                 (##car _%$%e338740339885%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd338741339888%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#quote
                                       _%$%hd338741339888%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl338742339890%_))
                                        (let ((_%$%e338743339893%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl338742339890%_))))
                                          (let ((_%$%tl338745339898%_
                                                 (##cdr _%$%e338743339893%_))
                                                (_%$%hd338744339896%_
                                                 (##car _%$%e338743339893%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl338745339898%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair/null?
                                                       _%$%tl338739339882%_))
                                                    (let ((_%__splice345248345249%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#syntax-split-splice->vector
                                                              _%$%tl338739339882%_
                                                              '0))))
                                                      (let ((_%$%tl338748339903%_
                                                             (##vector-ref
                                                              _%__splice345248345249%_
                                                              '1))
                                                            (_%$%target338746339901%_
                                                             (##vector-ref
                                                              _%__splice345248345249%_
                                                              '0)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl338748339903%_))
                                                            (_%__match345349345350%_
                                                             _%$%e338716339821%_
                                                             _%$%hd338717339824%_
                                                             _%$%tl338718339826%_
                                                             _%$%e338719339829%_
                                                             _%$%hd338720339832%_
                                                             _%$%tl338721339834%_
                                                             _%$%e338722339837%_
                                                             _%$%hd338723339840%_
                                                             _%$%tl338724339842%_
                                                             _%$%e338725339845%_
                                                             _%$%hd338726339848%_
                                                             _%$%tl338727339850%_
                                                             _%$%e338728339853%_
                                                             _%$%hd338729339856%_
                                                             _%$%tl338730339858%_
                                                             _%$%e338731339861%_
                                                             _%$%hd338732339864%_
                                                             _%$%tl338733339866%_
                                                             _%$%e338734339869%_
                                                             _%$%hd338735339872%_
                                                             _%$%tl338736339874%_
                                                             _%$%e338737339877%_
                                                             _%$%hd338738339880%_
                                                             _%$%tl338739339882%_
                                                             _%$%e338740339885%_
                                                             _%$%hd338741339888%_
                                                             _%$%tl338742339890%_
                                                             _%$%e338743339893%_
                                                             _%$%hd338744339896%_
                                                             _%$%tl338745339898%_
                                                             _%__splice345248345249%_
                                                             _%$%target338746339901%_
                                                             _%$%tl338748339903%_)
                                                            (_%__match345537345538%_
                                                             _%$%e338716339821%_
                                                             _%$%hd338717339824%_
                                                             _%$%tl338718339826%_
                                                             _%$%e338719339829%_
                                                             _%$%hd338720339832%_
                                                             _%$%tl338721339834%_
                                                             _%$%e338722339837%_
                                                             _%$%hd338723339840%_
                                                             _%$%tl338724339842%_
                                                             _%$%e338725339845%_
                                                             _%$%hd338726339848%_
                                                             _%$%tl338727339850%_
                                                             _%$%e338728339853%_
                                                             _%$%hd338729339856%_
                                                             _%$%tl338730339858%_
                                                             _%$%e338731339861%_
                                                             _%$%hd338732339864%_
                                                             _%$%tl338733339866%_
                                                             _%$%e338734339869%_
                                                             _%$%hd338735339872%_
                                                             _%$%tl338736339874%_
                                                             _%$%e338737339877%_
                                                             _%$%hd338738339880%_
                                                             _%$%tl338739339882%_
                                                             _%$%e338740339885%_
                                                             _%$%hd338741339888%_
                                                             _%$%tl338742339890%_
                                                             _%$%e338743339893%_
                                                             _%$%hd338744339896%_
                                                             _%$%tl338745339898%_))))
                                                    (_%__match345537345538%_
                                                     _%$%e338716339821%_
                                                     _%$%hd338717339824%_
                                                     _%$%tl338718339826%_
                                                     _%$%e338719339829%_
                                                     _%$%hd338720339832%_
                                                     _%$%tl338721339834%_
                                                     _%$%e338722339837%_
                                                     _%$%hd338723339840%_
                                                     _%$%tl338724339842%_
                                                     _%$%e338725339845%_
                                                     _%$%hd338726339848%_
                                                     _%$%tl338727339850%_
                                                     _%$%e338728339853%_
                                                     _%$%hd338729339856%_
                                                     _%$%tl338730339858%_
                                                     _%$%e338731339861%_
                                                     _%$%hd338732339864%_
                                                     _%$%tl338733339866%_
                                                     _%$%e338734339869%_
                                                     _%$%hd338735339872%_
                                                     _%$%tl338736339874%_
                                                     _%$%e338737339877%_
                                                     _%$%hd338738339880%_
                                                     _%$%tl338739339882%_
                                                     _%$%e338740339885%_
                                                     _%$%hd338741339888%_
                                                     _%$%tl338742339890%_
                                                     _%$%e338743339893%_
                                                     _%$%hd338744339896%_
                                                     _%$%tl338745339898%_))
                                                (_%__match345741345742%_
                                                 _%$%e338716339821%_
                                                 _%$%hd338717339824%_
                                                 _%$%tl338718339826%_
                                                 _%$%e338719339829%_
                                                 _%$%hd338720339832%_
                                                 _%$%tl338721339834%_
                                                 _%$%e338722339837%_
                                                 _%$%hd338723339840%_
                                                 _%$%tl338724339842%_
                                                 _%$%e338725339845%_
                                                 _%$%hd338726339848%_
                                                 _%$%tl338727339850%_
                                                 _%$%e338728339853%_
                                                 _%$%hd338729339856%_
                                                 _%$%tl338730339858%_
                                                 _%$%e338731339861%_
                                                 _%$%hd338732339864%_
                                                 _%$%tl338733339866%_
                                                 _%$%e338734339869%_
                                                 _%$%hd338735339872%_
                                                 _%$%tl338736339874%_
                                                 _%$%e338737339877%_
                                                 _%$%hd338738339880%_
                                                 _%$%tl338739339882%_))))
                                        (_%__match345741345742%_
                                         _%$%e338716339821%_
                                         _%$%hd338717339824%_
                                         _%$%tl338718339826%_
                                         _%$%e338719339829%_
                                         _%$%hd338720339832%_
                                         _%$%tl338721339834%_
                                         _%$%e338722339837%_
                                         _%$%hd338723339840%_
                                         _%$%tl338724339842%_
                                         _%$%e338725339845%_
                                         _%$%hd338726339848%_
                                         _%$%tl338727339850%_
                                         _%$%e338728339853%_
                                         _%$%hd338729339856%_
                                         _%$%tl338730339858%_
                                         _%$%e338731339861%_
                                         _%$%hd338732339864%_
                                         _%$%tl338733339866%_
                                         _%$%e338734339869%_
                                         _%$%hd338735339872%_
                                         _%$%tl338736339874%_
                                         _%$%e338737339877%_
                                         _%$%hd338738339880%_
                                         _%$%tl338739339882%_))
                                    (_%__match345417345418%_
                                     _%$%e338716339821%_
                                     _%$%hd338717339824%_
                                     _%$%tl338718339826%_
                                     _%$%e338719339829%_
                                     _%$%hd338720339832%_
                                     _%$%tl338721339834%_
                                     _%$%e338722339837%_
                                     _%$%hd338723339840%_
                                     _%$%tl338724339842%_
                                     _%$%e338725339845%_
                                     _%$%hd338726339848%_
                                     _%$%tl338727339850%_
                                     _%$%e338728339853%_
                                     _%$%hd338729339856%_
                                     _%$%tl338730339858%_
                                     _%$%e338731339861%_
                                     _%$%hd338732339864%_
                                     _%$%tl338733339866%_
                                     _%$%e338734339869%_
                                     _%$%hd338735339872%_
                                     _%$%tl338736339874%_
                                     _%$%e338737339877%_
                                     _%$%hd338738339880%_
                                     _%$%tl338739339882%_
                                     _%$%e338740339885%_
                                     _%$%hd338741339888%_
                                     _%$%tl338742339890%_))
                                (_%__match345741345742%_
                                 _%$%e338716339821%_
                                 _%$%hd338717339824%_
                                 _%$%tl338718339826%_
                                 _%$%e338719339829%_
                                 _%$%hd338720339832%_
                                 _%$%tl338721339834%_
                                 _%$%e338722339837%_
                                 _%$%hd338723339840%_
                                 _%$%tl338724339842%_
                                 _%$%e338725339845%_
                                 _%$%hd338726339848%_
                                 _%$%tl338727339850%_
                                 _%$%e338728339853%_
                                 _%$%hd338729339856%_
                                 _%$%tl338730339858%_
                                 _%$%e338731339861%_
                                 _%$%hd338732339864%_
                                 _%$%tl338733339866%_
                                 _%$%e338734339869%_
                                 _%$%hd338735339872%_
                                 _%$%tl338736339874%_
                                 _%$%e338737339877%_
                                 _%$%hd338738339880%_
                                 _%$%tl338739339882%_))))
                        (_%__match345741345742%_
                         _%$%e338716339821%_
                         _%$%hd338717339824%_
                         _%$%tl338718339826%_
                         _%$%e338719339829%_
                         _%$%hd338720339832%_
                         _%$%tl338721339834%_
                         _%$%e338722339837%_
                         _%$%hd338723339840%_
                         _%$%tl338724339842%_
                         _%$%e338725339845%_
                         _%$%hd338726339848%_
                         _%$%tl338727339850%_
                         _%$%e338728339853%_
                         _%$%hd338729339856%_
                         _%$%tl338730339858%_
                         _%$%e338731339861%_
                         _%$%hd338732339864%_
                         _%$%tl338733339866%_
                         _%$%e338734339869%_
                         _%$%hd338735339872%_
                         _%$%tl338736339874%_
                         _%$%e338737339877%_
                         _%$%hd338738339880%_
                         _%$%tl338739339882%_))))
                (_%__match345679345680%_
                 _%$%e338716339821%_
                 _%$%hd338717339824%_
                 _%$%tl338718339826%_
                 _%$%e338719339829%_
                 _%$%hd338720339832%_
                 _%$%tl338721339834%_
                 _%$%e338722339837%_
                 _%$%hd338723339840%_
                 _%$%tl338724339842%_
                 _%$%e338725339845%_
                 _%$%hd338726339848%_
                 _%$%tl338727339850%_
                 _%$%e338728339853%_
                 _%$%hd338729339856%_
                 _%$%tl338730339858%_
                 _%$%e338731339861%_
                 _%$%hd338732339864%_
                 _%$%tl338733339866%_
                 _%$%e338734339869%_
                 _%$%hd338735339872%_
                 _%$%tl338736339874%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345262345263%_))))
                                            (_%__kont345262345263%_))
                                        (_%__kont345262345263%_))
                                    (_%__kont345262345263%_))))
                            (_%__kont345262345263%_))))
                    (_%__kont345262345263%_))
                (_%__kont345262345263%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345262345263%_))
                                            (_%__kont345262345263%_))
                                        (_%__kont345262345263%_))))
                                (_%__kont345262345263%_))))
                        (_%__kont345262345263%_))))
                (_%__kont345262345263%_)))))))
  (define gxc#collect-object-refs-call%
    (lambda (_%self338660%_ _%stx338661%_)
      (let ((_%self338670%_ _%self338660%_))
        (gxc#__collect-object-refs-call% _%self338670%_ _%stx338661%_))))
  (define gxc#__subst-object-refs-call%
    (lambda (_%self337354%_ _%stx337355%_)
      (let ((_%self337364%_ _%self337354%_))
        (letrec ((_%field-for-slot337376%_
                  (lambda (_%slot338577%_ _%owner338578%_ _%checked?338579%_)
                    (if _%checked?338579%_
                        (let* ((_%h338587%_
                                (##unchecked-structure-ref
                                 _%self337364%_
                                 '5
                                 '#f
                                 '#f))
                               (_%key338590%_ _%owner338578%_)
                               (_%value338593%_ '#t)
                               (_%key338615%_
                                (let ((_%owner338607%_ _%h338587%_)
                                      (_%candidate338609%_ _%key338590%_))
                                  _%candidate338609%_))
                               (_%value338625%_
                                (let ((_%owner338617%_ _%h338587%_)
                                      (_%candidate338619%_ _%value338593%_))
                                  _%candidate338619%_)))
                          (##fast-call
                           __hash-put!
                           _%h338587%_
                           _%key338615%_
                           _%value338625%_))
                        '#!void)
                    (let* ((_%h338634%_
                            (##unchecked-structure-ref
                             _%self337364%_
                             '4
                             '#f
                             '#f))
                           (_%key338637%_ _%slot338577%_)
                           (_%key338658%_
                            (let ((_%owner338650%_ _%h338634%_)
                                  (_%candidate338652%_ _%key338637%_))
                              _%candidate338652%_)))
                      (##fast-call
                       __hash-ref__case0
                       _%h338634%_
                       _%key338658%_))))
                 (_%force-e337377%_
                  (lambda (_%target338575%_)
                    (cons '%#call
                          (cons (cons '%#ref (cons 'force '()))
                                (cons (cons '%#ref (cons _%target338575%_ '()))
                                      '()))))))
          (let* ((_%__stx345746345747%_ _%stx337355%_)
                 (_%$%g337385337607%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx345746345747%_)))))
            (let ((_%__kont345748345749%_
                   (lambda (_%$%g337387338486%_
                            _%$%g337388338487%_
                            _%$%g337389338488%_
                            _%$%g337390338489%_)
                     (let ((_%$method338568%_
                            (let* ((_%h338531%_
                                    (##unchecked-structure-ref
                                     _%self337364%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key338534%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337388338487%_)))
                                   (_%key338555%_
                                    (let ((_%owner338547%_ _%h338531%_)
                                          (_%candidate338549%_ _%key338534%_))
                                      _%candidate338549%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h338531%_
                               _%key338555%_)))
                           (_%args338570%_
                            (map (lambda (_%$%g338556338558%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self337364%_
                                      _%$%g338556338558%_)))
                                 (let ((__tmp346497
                                        (lambda (_%$%g338560338563%_
                                                 _%$%g338561338565%_)
                                          (cons _%$%g338560338563%_
                                                _%$%g338561338565%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp346497
                                    '()
                                    _%$%g337387338486%_)))))
                       (let ((__tmp346498
                              (cons '%#call
                                    (cons (let ()
                                            (declare (not safe))
                                            (_%force-e337377%_
                                             _%$method338568%_))
                                          (cons (cons '%#ref
                                                      (cons (##unchecked-structure-ref
                                                             _%self337364%_
                                                             '1
                                                             '#f
                                                             '#f)
                                                            '()))
                                                _%args338570%_)))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346498
                          _%stx337355%_)))))
                  (_%__kont345752345753%_
                   (lambda (_%$%g337430338285%_
                            _%$%g337431338286%_
                            _%$%g337432338287%_
                            _%$%g337433338288%_
                            _%$%g337434338289%_)
                     (let ((_%$method338375%_
                            (let* ((_%h338338%_
                                    (##unchecked-structure-ref
                                     _%self337364%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key338341%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337431338286%_)))
                                   (_%key338362%_
                                    (let ((_%owner338354%_ _%h338338%_)
                                          (_%candidate338356%_ _%key338341%_))
                                      _%candidate338356%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h338338%_
                               _%key338362%_)))
                           (_%args338377%_
                            (map (lambda (_%$%g338363338365%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self337364%_
                                      _%$%g338363338365%_)))
                                 (let ((__tmp346499
                                        (lambda (_%$%g338367338370%_
                                                 _%$%g338368338372%_)
                                          (cons _%$%g338367338370%_
                                                _%$%g338368338372%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp346499
                                    '()
                                    _%$%g337430338285%_)))))
                       (let ((__tmp346500
                              (cons '%#call
                                    (cons (cons '%#ref (cons 'apply '()))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (_%force-e337377%_
                                                   _%$method338375%_))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self337364%_
                           '1
                           '#f
                           '#f)
                          '()))
              _%args338377%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346500
                          _%stx337355%_)))))
                  (_%__kont345756345757%_
                   (lambda (_%$%g337483338083%_
                            _%$%g337484338084%_
                            _%$%g337485338085%_)
                     (let* ((_%$field338151%_
                             (let* ((_%h338125%_
                                     (##unchecked-structure-ref
                                      _%self337364%_
                                      '4
                                      '#f
                                      '#f))
                                    (_%key338128%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g337483338083%_)))
                                    (_%key338149%_
                                     (let ((_%owner338141%_ _%h338125%_)
                                           (_%candidate338143%_ _%key338128%_))
                                       _%candidate338143%_)))
                               (##fast-call
                                __hash-ref__case0
                                _%h338125%_
                                _%key338149%_)))
                            (__tmp346501
                             (cons '%#struct-unchecked-ref
                                   (cons (cons '%#ref
                                               (cons (##unchecked-structure-ref
                                                      _%self337364%_
                                                      '2
                                                      '#f
                                                      '#f)
                                                     '()))
                                         (cons (cons '%#ref
                                                     (cons _%$field338151%_
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self337364%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))))
                       (##fast-call
                        gxc#xform-wrap-source
                        __tmp346501
                        _%stx337355%_))))
                  (_%__kont345758345759%_
                   (lambda (_%$%g337516337922%_
                            _%$%g337517337923%_
                            _%$%g337518337924%_
                            _%$%g337519337925%_)
                     (let ((_%$field337994%_
                            (let* ((_%h337968%_
                                    (##unchecked-structure-ref
                                     _%self337364%_
                                     '4
                                     '#f
                                     '#f))
                                   (_%key337971%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g337517337923%_)))
                                   (_%key337992%_
                                    (let ((_%owner337984%_ _%h337968%_)
                                          (_%candidate337986%_ _%key337971%_))
                                      _%candidate337986%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h337968%_
                               _%key337992%_)))
                           (_%expr337996%_
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self337364%_
                               _%$%g337516337922%_))))
                       (let ((__tmp346502
                              (cons '%#struct-unchecked-set!
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%self337364%_
                                                       '2
                                                       '#f
                                                       '#f)
                                                      '()))
                                          (cons (cons '%#ref
                                                      (cons _%$field337994%_
                                                            '()))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self337364%_
                           '1
                           '#f
                           '#f)
                          '()))
              (cons _%expr337996%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp346502
                          _%stx337355%_)))))
                  (_%__kont345760345761%_
                   (lambda (_%$%g337553337791%_ _%$%g337554337792%_)
                     (let* ((_%accessor337814%_
                             (let ((__tmp346503
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g337554337792%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp346503)))
                            (_%klass337816%_
                             (let ((__tmp346504
                                    (##structure-ref
                                     _%accessor337814%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx337355%_
                                __tmp346504)))
                            (_%slot337821%_
                             (##structure-ref
                              _%accessor337814%_
                              '3
                              gxc#!accessor::t
                              '#f)))
                       (if (if (##structure-ref
                                _%accessor337814%_
                                '4
                                gxc#!accessor::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass337816%_
                                      _%slot337821%_))
                                   (##unchecked-structure-ref
                                    _%klass337816%_
                                    '8
                                    '#f
                                    '#f)))
                           _%stx337355%_
                           (let* ((_%$field337827%_
                                   (let ((__tmp346506
                                          (##structure-ref
                                           _%accessor337814%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp346505
                                          (##structure-ref
                                           _%accessor337814%_
                                           '4
                                           gxc#!accessor::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot337376%_
                                      _%slot337821%_
                                      __tmp346506
                                      __tmp346505)))
                                  (__tmp346507
                                   (cons '%#struct-unchecked-ref
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self337364%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field337827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self337364%_
                                '1
                                '#f
                                '#f)
                               '()))
                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346507
                              _%stx337355%_))))))
                  (_%__kont345762345763%_
                   (lambda (_%$%g337576337683%_
                            _%$%g337577337684%_
                            _%$%g337578337685%_)
                     (let* ((_%mutator337713%_
                             (let ((__tmp346508
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g337578337685%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp346508)))
                            (_%klass337715%_
                             (let ((__tmp346509
                                    (##structure-ref
                                     _%mutator337713%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx337355%_
                                __tmp346509)))
                            (_%slot337720%_
                             (##structure-ref
                              _%mutator337713%_
                              '3
                              gxc#!mutator::t
                              '#f))
                            (_%expr337722%_
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self337364%_
                                _%$%g337576337683%_))))
                       (if (if (##structure-ref
                                _%mutator337713%_
                                '4
                                gxc#!mutator::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass337715%_
                                      _%slot337720%_))
                                   (##unchecked-structure-ref
                                    _%klass337715%_
                                    '8
                                    '#f
                                    '#f)))
                           (let ((__tmp346510
                                  (cons '%#call
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g337578337685%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g337577337684%_
                                                                '()))
                                                    (cons _%expr337722%_
                                                          '()))))))
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346510
                              _%stx337355%_))
                           (let* ((_%$field337728%_
                                   (let ((__tmp346512
                                          (##structure-ref
                                           _%mutator337713%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp346511
                                          (##structure-ref
                                           _%mutator337713%_
                                           '4
                                           gxc#!mutator::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot337376%_
                                      _%slot337720%_
                                      __tmp346512
                                      __tmp346511)))
                                  (__tmp346513
                                   (cons '%#struct-unchecked-set!
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self337364%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field337728%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self337364%_
                                '1
                                '#f
                                '#f)
                               '()))
                   (cons _%expr337722%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp346513
                              _%stx337355%_))))))
                  (_%__kont345764345765%_
                   (lambda ()
                     (let ()
                       (##fast-call
                        gxc#xform-operands
                        _%self337364%_
                        _%stx337355%_)))))
              (let* ((_%__match346245346246%_
                      (lambda (_%$%e337579337619%_
                               _%$%hd337580337622%_
                               _%$%tl337581337624%_
                               _%$%e337582337627%_
                               _%$%hd337583337630%_
                               _%$%tl337584337632%_
                               _%$%e337585337635%_
                               _%$%hd337586337638%_
                               _%$%tl337587337640%_
                               _%$%e337588337643%_
                               _%$%hd337589337646%_
                               _%$%tl337590337648%_
                               _%$%e337591337651%_
                               _%$%hd337592337654%_
                               _%$%tl337593337656%_
                               _%$%e337594337659%_
                               _%$%hd337595337662%_
                               _%$%tl337596337664%_
                               _%$%e337597337667%_
                               _%$%hd337598337670%_
                               _%$%tl337599337672%_
                               _%$%e337600337675%_
                               _%$%hd337601337678%_
                               _%$%tl337602337680%_)
                        (let ((_%$%g337576337683%_ _%$%hd337601337678%_)
                              (_%$%g337577337684%_ _%$%hd337598337670%_)
                              (_%$%g337578337685%_ _%$%hd337589337646%_))
                          (if (and (let ((__tmp346514
                                          (##unchecked-structure-ref
                                           _%self337364%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337577337684%_
                                      __tmp346514))
                                   (##structure-instance-of?
                                    (let ((__tmp346515
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g337578337685%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp346515))
                                    'gxc#!mutator::t))
                              (_%__kont345762345763%_
                               _%$%g337576337683%_
                               _%$%g337577337684%_
                               _%$%g337578337685%_)
                              (_%__kont345764345765%_)))))
                     (_%__match346243346244%_
                      (lambda (_%$%e337579337619%_
                               _%$%hd337580337622%_
                               _%$%tl337581337624%_
                               _%$%e337582337627%_
                               _%$%hd337583337630%_
                               _%$%tl337584337632%_
                               _%$%e337585337635%_
                               _%$%hd337586337638%_
                               _%$%tl337587337640%_
                               _%$%e337588337643%_
                               _%$%hd337589337646%_
                               _%$%tl337590337648%_
                               _%$%e337591337651%_
                               _%$%hd337592337654%_
                               _%$%tl337593337656%_
                               _%$%e337594337659%_
                               _%$%hd337595337662%_
                               _%$%tl337596337664%_
                               _%$%e337597337667%_
                               _%$%hd337598337670%_
                               _%$%tl337599337672%_
                               _%$%e337600337675%_
                               _%$%hd337601337678%_
                               _%$%tl337602337680%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337602337680%_))
                            (_%__match346245346246%_
                             _%$%e337579337619%_
                             _%$%hd337580337622%_
                             _%$%tl337581337624%_
                             _%$%e337582337627%_
                             _%$%hd337583337630%_
                             _%$%tl337584337632%_
                             _%$%e337585337635%_
                             _%$%hd337586337638%_
                             _%$%tl337587337640%_
                             _%$%e337588337643%_
                             _%$%hd337589337646%_
                             _%$%tl337590337648%_
                             _%$%e337591337651%_
                             _%$%hd337592337654%_
                             _%$%tl337593337656%_
                             _%$%e337594337659%_
                             _%$%hd337595337662%_
                             _%$%tl337596337664%_
                             _%$%e337597337667%_
                             _%$%hd337598337670%_
                             _%$%tl337599337672%_
                             _%$%e337600337675%_
                             _%$%hd337601337678%_
                             _%$%tl337602337680%_)
                            (_%__kont345764345765%_))))
                     (_%__match346237346238%_
                      (lambda (_%$%e337579337619%_
                               _%$%hd337580337622%_
                               _%$%tl337581337624%_
                               _%$%e337582337627%_
                               _%$%hd337583337630%_
                               _%$%tl337584337632%_
                               _%$%e337585337635%_
                               _%$%hd337586337638%_
                               _%$%tl337587337640%_
                               _%$%e337588337643%_
                               _%$%hd337589337646%_
                               _%$%tl337590337648%_
                               _%$%e337591337651%_
                               _%$%hd337592337654%_
                               _%$%tl337593337656%_
                               _%$%e337594337659%_
                               _%$%hd337595337662%_
                               _%$%tl337596337664%_
                               _%$%e337597337667%_
                               _%$%hd337598337670%_
                               _%$%tl337599337672%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337593337656%_))
                            (let ((_%$%e337600337675%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337593337656%_))))
                              (let ((_%$%tl337602337680%_
                                     (##cdr _%$%e337600337675%_))
                                    (_%$%hd337601337678%_
                                     (##car _%$%e337600337675%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337602337680%_))
                                    (_%__match346245346246%_
                                     _%$%e337579337619%_
                                     _%$%hd337580337622%_
                                     _%$%tl337581337624%_
                                     _%$%e337582337627%_
                                     _%$%hd337583337630%_
                                     _%$%tl337584337632%_
                                     _%$%e337585337635%_
                                     _%$%hd337586337638%_
                                     _%$%tl337587337640%_
                                     _%$%e337588337643%_
                                     _%$%hd337589337646%_
                                     _%$%tl337590337648%_
                                     _%$%e337591337651%_
                                     _%$%hd337592337654%_
                                     _%$%tl337593337656%_
                                     _%$%e337594337659%_
                                     _%$%hd337595337662%_
                                     _%$%tl337596337664%_
                                     _%$%e337597337667%_
                                     _%$%hd337598337670%_
                                     _%$%tl337599337672%_
                                     _%$%e337600337675%_
                                     _%$%hd337601337678%_
                                     _%$%tl337602337680%_)
                                    (_%__kont345764345765%_))))
                            (_%__kont345764345765%_))))
                     (_%__match346183346184%_
                      (lambda (_%$%e337555337735%_
                               _%$%hd337556337738%_
                               _%$%tl337557337740%_
                               _%$%e337558337743%_
                               _%$%hd337559337746%_
                               _%$%tl337560337748%_
                               _%$%e337561337751%_
                               _%$%hd337562337754%_
                               _%$%tl337563337756%_
                               _%$%e337564337759%_
                               _%$%hd337565337762%_
                               _%$%tl337566337764%_
                               _%$%e337567337767%_
                               _%$%hd337568337770%_
                               _%$%tl337569337772%_
                               _%$%e337570337775%_
                               _%$%hd337571337778%_
                               _%$%tl337572337780%_
                               _%$%e337573337783%_
                               _%$%hd337574337786%_
                               _%$%tl337575337788%_)
                        (let ((_%$%g337553337791%_ _%$%hd337574337786%_)
                              (_%$%g337554337792%_ _%$%hd337565337762%_))
                          (if (and (let ((__tmp346516
                                          (##unchecked-structure-ref
                                           _%self337364%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337553337791%_
                                      __tmp346516))
                                   (##structure-instance-of?
                                    (let ((__tmp346517
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g337554337792%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp346517))
                                    'gxc#!accessor::t))
                              (_%__kont345760345761%_
                               _%$%g337553337791%_
                               _%$%g337554337792%_)
                              (_%__kont345764345765%_)))))
                     (_%__match346181346182%_
                      (lambda (_%$%e337555337735%_
                               _%$%hd337556337738%_
                               _%$%tl337557337740%_
                               _%$%e337558337743%_
                               _%$%hd337559337746%_
                               _%$%tl337560337748%_
                               _%$%e337561337751%_
                               _%$%hd337562337754%_
                               _%$%tl337563337756%_
                               _%$%e337564337759%_
                               _%$%hd337565337762%_
                               _%$%tl337566337764%_
                               _%$%e337567337767%_
                               _%$%hd337568337770%_
                               _%$%tl337569337772%_
                               _%$%e337570337775%_
                               _%$%hd337571337778%_
                               _%$%tl337572337780%_
                               _%$%e337573337783%_
                               _%$%hd337574337786%_
                               _%$%tl337575337788%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337569337772%_))
                            (_%__match346183346184%_
                             _%$%e337555337735%_
                             _%$%hd337556337738%_
                             _%$%tl337557337740%_
                             _%$%e337558337743%_
                             _%$%hd337559337746%_
                             _%$%tl337560337748%_
                             _%$%e337561337751%_
                             _%$%hd337562337754%_
                             _%$%tl337563337756%_
                             _%$%e337564337759%_
                             _%$%hd337565337762%_
                             _%$%tl337566337764%_
                             _%$%e337567337767%_
                             _%$%hd337568337770%_
                             _%$%tl337569337772%_
                             _%$%e337570337775%_
                             _%$%hd337571337778%_
                             _%$%tl337572337780%_
                             _%$%e337573337783%_
                             _%$%hd337574337786%_
                             _%$%tl337575337788%_)
                            (_%__match346237346238%_
                             _%$%e337555337735%_
                             _%$%hd337556337738%_
                             _%$%tl337557337740%_
                             _%$%e337558337743%_
                             _%$%hd337559337746%_
                             _%$%tl337560337748%_
                             _%$%e337561337751%_
                             _%$%hd337562337754%_
                             _%$%tl337563337756%_
                             _%$%e337564337759%_
                             _%$%hd337565337762%_
                             _%$%tl337566337764%_
                             _%$%e337567337767%_
                             _%$%hd337568337770%_
                             _%$%tl337569337772%_
                             _%$%e337570337775%_
                             _%$%hd337571337778%_
                             _%$%tl337572337780%_
                             _%$%e337573337783%_
                             _%$%hd337574337786%_
                             _%$%tl337575337788%_))))
                     (_%__match346127346128%_
                      (lambda (_%$%e337520337834%_
                               _%$%hd337521337837%_
                               _%$%tl337522337839%_
                               _%$%e337523337842%_
                               _%$%hd337524337845%_
                               _%$%tl337525337847%_
                               _%$%e337526337850%_
                               _%$%hd337527337853%_
                               _%$%tl337528337855%_
                               _%$%e337529337858%_
                               _%$%hd337530337861%_
                               _%$%tl337531337863%_
                               _%$%e337532337866%_
                               _%$%hd337533337869%_
                               _%$%tl337534337871%_
                               _%$%e337535337874%_
                               _%$%hd337536337877%_
                               _%$%tl337537337879%_
                               _%$%e337538337882%_
                               _%$%hd337539337885%_
                               _%$%tl337540337887%_
                               _%$%e337541337890%_
                               _%$%hd337542337893%_
                               _%$%tl337543337895%_
                               _%$%e337544337898%_
                               _%$%hd337545337901%_
                               _%$%tl337546337903%_
                               _%$%e337547337906%_
                               _%$%hd337548337909%_
                               _%$%tl337549337911%_
                               _%$%e337550337914%_
                               _%$%hd337551337917%_
                               _%$%tl337552337919%_)
                        (let ((_%$%g337516337922%_ _%$%hd337551337917%_)
                              (_%$%g337517337923%_ _%$%hd337548337909%_)
                              (_%$%g337518337924%_ _%$%hd337539337885%_)
                              (_%$%g337519337925%_ _%$%hd337530337861%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337519337925%_
                                          'slot-set!))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337519337925%_
                                          'unchecked-slot-set!)))
                                   (let ((__tmp346518
                                          (##unchecked-structure-ref
                                           _%self337364%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337518337924%_
                                      __tmp346518)))
                              (_%__kont345758345759%_
                               _%$%g337516337922%_
                               _%$%g337517337923%_
                               _%$%g337518337924%_
                               _%$%g337519337925%_)
                              (_%__kont345764345765%_)))))
                     (_%__match346119346120%_
                      (lambda (_%$%e337520337834%_
                               _%$%hd337521337837%_
                               _%$%tl337522337839%_
                               _%$%e337523337842%_
                               _%$%hd337524337845%_
                               _%$%tl337525337847%_
                               _%$%e337526337850%_
                               _%$%hd337527337853%_
                               _%$%tl337528337855%_
                               _%$%e337529337858%_
                               _%$%hd337530337861%_
                               _%$%tl337531337863%_
                               _%$%e337532337866%_
                               _%$%hd337533337869%_
                               _%$%tl337534337871%_
                               _%$%e337535337874%_
                               _%$%hd337536337877%_
                               _%$%tl337537337879%_
                               _%$%e337538337882%_
                               _%$%hd337539337885%_
                               _%$%tl337540337887%_
                               _%$%e337541337890%_
                               _%$%hd337542337893%_
                               _%$%tl337543337895%_
                               _%$%e337544337898%_
                               _%$%hd337545337901%_
                               _%$%tl337546337903%_
                               _%$%e337547337906%_
                               _%$%hd337548337909%_
                               _%$%tl337549337911%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337543337895%_))
                            (let ((_%$%e337550337914%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337543337895%_))))
                              (let ((_%$%tl337552337919%_
                                     (##cdr _%$%e337550337914%_))
                                    (_%$%hd337551337917%_
                                     (##car _%$%e337550337914%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337552337919%_))
                                    (_%__match346127346128%_
                                     _%$%e337520337834%_
                                     _%$%hd337521337837%_
                                     _%$%tl337522337839%_
                                     _%$%e337523337842%_
                                     _%$%hd337524337845%_
                                     _%$%tl337525337847%_
                                     _%$%e337526337850%_
                                     _%$%hd337527337853%_
                                     _%$%tl337528337855%_
                                     _%$%e337529337858%_
                                     _%$%hd337530337861%_
                                     _%$%tl337531337863%_
                                     _%$%e337532337866%_
                                     _%$%hd337533337869%_
                                     _%$%tl337534337871%_
                                     _%$%e337535337874%_
                                     _%$%hd337536337877%_
                                     _%$%tl337537337879%_
                                     _%$%e337538337882%_
                                     _%$%hd337539337885%_
                                     _%$%tl337540337887%_
                                     _%$%e337541337890%_
                                     _%$%hd337542337893%_
                                     _%$%tl337543337895%_
                                     _%$%e337544337898%_
                                     _%$%hd337545337901%_
                                     _%$%tl337546337903%_
                                     _%$%e337547337906%_
                                     _%$%hd337548337909%_
                                     _%$%tl337549337911%_
                                     _%$%e337550337914%_
                                     _%$%hd337551337917%_
                                     _%$%tl337552337919%_)
                                    (_%__kont345764345765%_))))
                            (_%__match346243346244%_
                             _%$%e337520337834%_
                             _%$%hd337521337837%_
                             _%$%tl337522337839%_
                             _%$%e337523337842%_
                             _%$%hd337524337845%_
                             _%$%tl337525337847%_
                             _%$%e337526337850%_
                             _%$%hd337527337853%_
                             _%$%tl337528337855%_
                             _%$%e337529337858%_
                             _%$%hd337530337861%_
                             _%$%tl337531337863%_
                             _%$%e337532337866%_
                             _%$%hd337533337869%_
                             _%$%tl337534337871%_
                             _%$%e337535337874%_
                             _%$%hd337536337877%_
                             _%$%tl337537337879%_
                             _%$%e337538337882%_
                             _%$%hd337539337885%_
                             _%$%tl337540337887%_
                             _%$%e337541337890%_
                             _%$%hd337542337893%_
                             _%$%tl337543337895%_))))
                     (_%__match346041346042%_
                      (lambda (_%$%e337486338003%_
                               _%$%hd337487338006%_
                               _%$%tl337488338008%_
                               _%$%e337489338011%_
                               _%$%hd337490338014%_
                               _%$%tl337491338016%_
                               _%$%e337492338019%_
                               _%$%hd337493338022%_
                               _%$%tl337494338024%_
                               _%$%e337495338027%_
                               _%$%hd337496338030%_
                               _%$%tl337497338032%_
                               _%$%e337498338035%_
                               _%$%hd337499338038%_
                               _%$%tl337500338040%_
                               _%$%e337501338043%_
                               _%$%hd337502338046%_
                               _%$%tl337503338048%_
                               _%$%e337504338051%_
                               _%$%hd337505338054%_
                               _%$%tl337506338056%_
                               _%$%e337507338059%_
                               _%$%hd337508338062%_
                               _%$%tl337509338064%_
                               _%$%e337510338067%_
                               _%$%hd337511338070%_
                               _%$%tl337512338072%_
                               _%$%e337513338075%_
                               _%$%hd337514338078%_
                               _%$%tl337515338080%_)
                        (let ((_%$%g337483338083%_ _%$%hd337514338078%_)
                              (_%$%g337484338084%_ _%$%hd337505338054%_)
                              (_%$%g337485338085%_ _%$%hd337496338030%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337485338085%_
                                          'slot-ref))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g337485338085%_
                                          'unchecked-slot-ref)))
                                   (let ((__tmp346519
                                          (##unchecked-structure-ref
                                           _%self337364%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g337484338084%_
                                      __tmp346519)))
                              (_%__kont345756345757%_
                               _%$%g337483338083%_
                               _%$%g337484338084%_
                               _%$%g337485338085%_)
                              (_%__match346245346246%_
                               _%$%e337486338003%_
                               _%$%hd337487338006%_
                               _%$%tl337488338008%_
                               _%$%e337489338011%_
                               _%$%hd337490338014%_
                               _%$%tl337491338016%_
                               _%$%e337492338019%_
                               _%$%hd337493338022%_
                               _%$%tl337494338024%_
                               _%$%e337495338027%_
                               _%$%hd337496338030%_
                               _%$%tl337497338032%_
                               _%$%e337498338035%_
                               _%$%hd337499338038%_
                               _%$%tl337500338040%_
                               _%$%e337501338043%_
                               _%$%hd337502338046%_
                               _%$%tl337503338048%_
                               _%$%e337504338051%_
                               _%$%hd337505338054%_
                               _%$%tl337506338056%_
                               _%$%e337507338059%_
                               _%$%hd337508338062%_
                               _%$%tl337509338064%_)))))
                     (_%__match346039346040%_
                      (lambda (_%$%e337486338003%_
                               _%$%hd337487338006%_
                               _%$%tl337488338008%_
                               _%$%e337489338011%_
                               _%$%hd337490338014%_
                               _%$%tl337491338016%_
                               _%$%e337492338019%_
                               _%$%hd337493338022%_
                               _%$%tl337494338024%_
                               _%$%e337495338027%_
                               _%$%hd337496338030%_
                               _%$%tl337497338032%_
                               _%$%e337498338035%_
                               _%$%hd337499338038%_
                               _%$%tl337500338040%_
                               _%$%e337501338043%_
                               _%$%hd337502338046%_
                               _%$%tl337503338048%_
                               _%$%e337504338051%_
                               _%$%hd337505338054%_
                               _%$%tl337506338056%_
                               _%$%e337507338059%_
                               _%$%hd337508338062%_
                               _%$%tl337509338064%_
                               _%$%e337510338067%_
                               _%$%hd337511338070%_
                               _%$%tl337512338072%_
                               _%$%e337513338075%_
                               _%$%hd337514338078%_
                               _%$%tl337515338080%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl337509338064%_))
                            (_%__match346041346042%_
                             _%$%e337486338003%_
                             _%$%hd337487338006%_
                             _%$%tl337488338008%_
                             _%$%e337489338011%_
                             _%$%hd337490338014%_
                             _%$%tl337491338016%_
                             _%$%e337492338019%_
                             _%$%hd337493338022%_
                             _%$%tl337494338024%_
                             _%$%e337495338027%_
                             _%$%hd337496338030%_
                             _%$%tl337497338032%_
                             _%$%e337498338035%_
                             _%$%hd337499338038%_
                             _%$%tl337500338040%_
                             _%$%e337501338043%_
                             _%$%hd337502338046%_
                             _%$%tl337503338048%_
                             _%$%e337504338051%_
                             _%$%hd337505338054%_
                             _%$%tl337506338056%_
                             _%$%e337507338059%_
                             _%$%hd337508338062%_
                             _%$%tl337509338064%_
                             _%$%e337510338067%_
                             _%$%hd337511338070%_
                             _%$%tl337512338072%_
                             _%$%e337513338075%_
                             _%$%hd337514338078%_
                             _%$%tl337515338080%_)
                            (_%__match346119346120%_
                             _%$%e337486338003%_
                             _%$%hd337487338006%_
                             _%$%tl337488338008%_
                             _%$%e337489338011%_
                             _%$%hd337490338014%_
                             _%$%tl337491338016%_
                             _%$%e337492338019%_
                             _%$%hd337493338022%_
                             _%$%tl337494338024%_
                             _%$%e337495338027%_
                             _%$%hd337496338030%_
                             _%$%tl337497338032%_
                             _%$%e337498338035%_
                             _%$%hd337499338038%_
                             _%$%tl337500338040%_
                             _%$%e337501338043%_
                             _%$%hd337502338046%_
                             _%$%tl337503338048%_
                             _%$%e337504338051%_
                             _%$%hd337505338054%_
                             _%$%tl337506338056%_
                             _%$%e337507338059%_
                             _%$%hd337508338062%_
                             _%$%tl337509338064%_
                             _%$%e337510338067%_
                             _%$%hd337511338070%_
                             _%$%tl337512338072%_
                             _%$%e337513338075%_
                             _%$%hd337514338078%_
                             _%$%tl337515338080%_))))
                     (_%__match346029346030%_
                      (lambda (_%$%e337486338003%_
                               _%$%hd337487338006%_
                               _%$%tl337488338008%_
                               _%$%e337489338011%_
                               _%$%hd337490338014%_
                               _%$%tl337491338016%_
                               _%$%e337492338019%_
                               _%$%hd337493338022%_
                               _%$%tl337494338024%_
                               _%$%e337495338027%_
                               _%$%hd337496338030%_
                               _%$%tl337497338032%_
                               _%$%e337498338035%_
                               _%$%hd337499338038%_
                               _%$%tl337500338040%_
                               _%$%e337501338043%_
                               _%$%hd337502338046%_
                               _%$%tl337503338048%_
                               _%$%e337504338051%_
                               _%$%hd337505338054%_
                               _%$%tl337506338056%_
                               _%$%e337507338059%_
                               _%$%hd337508338062%_
                               _%$%tl337509338064%_
                               _%$%e337510338067%_
                               _%$%hd337511338070%_
                               _%$%tl337512338072%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#quote
                               _%$%hd337511338070%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl337512338072%_))
                                (let ((_%$%e337513338075%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl337512338072%_))))
                                  (let ((_%$%tl337515338080%_
                                         (##cdr _%$%e337513338075%_))
                                        (_%$%hd337514338078%_
                                         (##car _%$%e337513338075%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl337515338080%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl337509338064%_))
                                            (_%__match346041346042%_
                                             _%$%e337486338003%_
                                             _%$%hd337487338006%_
                                             _%$%tl337488338008%_
                                             _%$%e337489338011%_
                                             _%$%hd337490338014%_
                                             _%$%tl337491338016%_
                                             _%$%e337492338019%_
                                             _%$%hd337493338022%_
                                             _%$%tl337494338024%_
                                             _%$%e337495338027%_
                                             _%$%hd337496338030%_
                                             _%$%tl337497338032%_
                                             _%$%e337498338035%_
                                             _%$%hd337499338038%_
                                             _%$%tl337500338040%_
                                             _%$%e337501338043%_
                                             _%$%hd337502338046%_
                                             _%$%tl337503338048%_
                                             _%$%e337504338051%_
                                             _%$%hd337505338054%_
                                             _%$%tl337506338056%_
                                             _%$%e337507338059%_
                                             _%$%hd337508338062%_
                                             _%$%tl337509338064%_
                                             _%$%e337510338067%_
                                             _%$%hd337511338070%_
                                             _%$%tl337512338072%_
                                             _%$%e337513338075%_
                                             _%$%hd337514338078%_
                                             _%$%tl337515338080%_)
                                            (_%__match346119346120%_
                                             _%$%e337486338003%_
                                             _%$%hd337487338006%_
                                             _%$%tl337488338008%_
                                             _%$%e337489338011%_
                                             _%$%hd337490338014%_
                                             _%$%tl337491338016%_
                                             _%$%e337492338019%_
                                             _%$%hd337493338022%_
                                             _%$%tl337494338024%_
                                             _%$%e337495338027%_
                                             _%$%hd337496338030%_
                                             _%$%tl337497338032%_
                                             _%$%e337498338035%_
                                             _%$%hd337499338038%_
                                             _%$%tl337500338040%_
                                             _%$%e337501338043%_
                                             _%$%hd337502338046%_
                                             _%$%tl337503338048%_
                                             _%$%e337504338051%_
                                             _%$%hd337505338054%_
                                             _%$%tl337506338056%_
                                             _%$%e337507338059%_
                                             _%$%hd337508338062%_
                                             _%$%tl337509338064%_
                                             _%$%e337510338067%_
                                             _%$%hd337511338070%_
                                             _%$%tl337512338072%_
                                             _%$%e337513338075%_
                                             _%$%hd337514338078%_
                                             _%$%tl337515338080%_))
                                        (_%__match346243346244%_
                                         _%$%e337486338003%_
                                         _%$%hd337487338006%_
                                         _%$%tl337488338008%_
                                         _%$%e337489338011%_
                                         _%$%hd337490338014%_
                                         _%$%tl337491338016%_
                                         _%$%e337492338019%_
                                         _%$%hd337493338022%_
                                         _%$%tl337494338024%_
                                         _%$%e337495338027%_
                                         _%$%hd337496338030%_
                                         _%$%tl337497338032%_
                                         _%$%e337498338035%_
                                         _%$%hd337499338038%_
                                         _%$%tl337500338040%_
                                         _%$%e337501338043%_
                                         _%$%hd337502338046%_
                                         _%$%tl337503338048%_
                                         _%$%e337504338051%_
                                         _%$%hd337505338054%_
                                         _%$%tl337506338056%_
                                         _%$%e337507338059%_
                                         _%$%hd337508338062%_
                                         _%$%tl337509338064%_))))
                                (_%__match346243346244%_
                                 _%$%e337486338003%_
                                 _%$%hd337487338006%_
                                 _%$%tl337488338008%_
                                 _%$%e337489338011%_
                                 _%$%hd337490338014%_
                                 _%$%tl337491338016%_
                                 _%$%e337492338019%_
                                 _%$%hd337493338022%_
                                 _%$%tl337494338024%_
                                 _%$%e337495338027%_
                                 _%$%hd337496338030%_
                                 _%$%tl337497338032%_
                                 _%$%e337498338035%_
                                 _%$%hd337499338038%_
                                 _%$%tl337500338040%_
                                 _%$%e337501338043%_
                                 _%$%hd337502338046%_
                                 _%$%tl337503338048%_
                                 _%$%e337504338051%_
                                 _%$%hd337505338054%_
                                 _%$%tl337506338056%_
                                 _%$%e337507338059%_
                                 _%$%hd337508338062%_
                                 _%$%tl337509338064%_))
                            (_%__match346243346244%_
                             _%$%e337486338003%_
                             _%$%hd337487338006%_
                             _%$%tl337488338008%_
                             _%$%e337489338011%_
                             _%$%hd337490338014%_
                             _%$%tl337491338016%_
                             _%$%e337492338019%_
                             _%$%hd337493338022%_
                             _%$%tl337494338024%_
                             _%$%e337495338027%_
                             _%$%hd337496338030%_
                             _%$%tl337497338032%_
                             _%$%e337498338035%_
                             _%$%hd337499338038%_
                             _%$%tl337500338040%_
                             _%$%e337501338043%_
                             _%$%hd337502338046%_
                             _%$%tl337503338048%_
                             _%$%e337504338051%_
                             _%$%hd337505338054%_
                             _%$%tl337506338056%_
                             _%$%e337507338059%_
                             _%$%hd337508338062%_
                             _%$%tl337509338064%_))))
                     (_%__match345961345962%_
                      (lambda (_%$%e337435338159%_
                               _%$%hd337436338162%_
                               _%$%tl337437338164%_
                               _%$%e337438338167%_
                               _%$%hd337439338170%_
                               _%$%tl337440338172%_
                               _%$%e337441338175%_
                               _%$%hd337442338178%_
                               _%$%tl337443338180%_
                               _%$%e337444338183%_
                               _%$%hd337445338186%_
                               _%$%tl337446338188%_
                               _%$%e337447338191%_
                               _%$%hd337448338194%_
                               _%$%tl337449338196%_
                               _%$%e337450338199%_
                               _%$%hd337451338202%_
                               _%$%tl337452338204%_
                               _%$%e337453338207%_
                               _%$%hd337454338210%_
                               _%$%tl337455338212%_
                               _%$%e337456338215%_
                               _%$%hd337457338218%_
                               _%$%tl337458338220%_
                               _%$%e337459338223%_
                               _%$%hd337460338226%_
                               _%$%tl337461338228%_
                               _%$%e337462338231%_
                               _%$%hd337463338234%_
                               _%$%tl337464338236%_
                               _%$%e337465338239%_
                               _%$%hd337466338242%_
                               _%$%tl337467338244%_
                               _%$%e337468338247%_
                               _%$%hd337469338250%_
                               _%$%tl337470338252%_
                               _%$%e337471338255%_
                               _%$%hd337472338258%_
                               _%$%tl337473338260%_
                               _%__splice345754345755%_
                               _%$%target337474338263%_
                               _%$%tl337476338265%_)
                        (letrec ((_%$%loop337477338268%_
                                  (lambda (_%$%hd337475338271%_
                                           _%$%args337481338273%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd337475338271%_))
                                        (let ((_%$%e337478338275%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd337475338271%_))))
                                          (let ((_%$%lp-tl337480338280%_
                                                 (##cdr _%$%e337478338275%_))
                                                (_%$%lp-hd337479338278%_
                                                 (##car _%$%e337478338275%_)))
                                            (let ((__tmp346520
                                                   (cons _%$%lp-hd337479338278%_
                                                         _%$%args337481338273%_)))
                                              (declare (not safe))
                                              (_%$%loop337477338268%_
                                               _%$%lp-tl337480338280%_
                                               __tmp346520))))
                                        (let ((_%$%args337482338283%_
                                               (reverse _%$%args337481338273%_)))
                                          (let ((_%$%g337430338285%_
                                                 _%$%args337482338283%_)
                                                (_%$%g337431338286%_
                                                 _%$%hd337472338258%_)
                                                (_%$%g337432338287%_
                                                 _%$%hd337463338234%_)
                                                (_%$%g337433338288%_
                                                 _%$%hd337454338210%_)
                                                (_%$%g337434338289%_
                                                 _%$%hd337445338186%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337434338289%_
                                                        'apply))
                                                     (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337433338288%_
                                                        'call-method))
                                                     (let ((__tmp346521
                                                            (##unchecked-structure-ref
                                                             _%self337364%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g337432338287%_
                                                        __tmp346521)))
                                                (_%__kont345752345753%_
                                                 _%$%g337430338285%_
                                                 _%$%g337431338286%_
                                                 _%$%g337432338287%_
                                                 _%$%g337433338288%_
                                                 _%$%g337434338289%_)
                                                (_%__kont345764345765%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop337477338268%_
                             _%$%target337474338263%_
                             '())))))
                     (_%__match345919345920%_
                      (lambda (_%$%e337435338159%_
                               _%$%hd337436338162%_
                               _%$%tl337437338164%_
                               _%$%e337438338167%_
                               _%$%hd337439338170%_
                               _%$%tl337440338172%_
                               _%$%e337441338175%_
                               _%$%hd337442338178%_
                               _%$%tl337443338180%_
                               _%$%e337444338183%_
                               _%$%hd337445338186%_
                               _%$%tl337446338188%_
                               _%$%e337447338191%_
                               _%$%hd337448338194%_
                               _%$%tl337449338196%_
                               _%$%e337450338199%_
                               _%$%hd337451338202%_
                               _%$%tl337452338204%_
                               _%$%e337453338207%_
                               _%$%hd337454338210%_
                               _%$%tl337455338212%_
                               _%$%e337456338215%_
                               _%$%hd337457338218%_
                               _%$%tl337458338220%_
                               _%$%e337459338223%_
                               _%$%hd337460338226%_
                               _%$%tl337461338228%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd337460338226%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl337461338228%_))
                                (let ((_%$%e337462338231%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl337461338228%_))))
                                  (let ((_%$%tl337464338236%_
                                         (##cdr _%$%e337462338231%_))
                                        (_%$%hd337463338234%_
                                         (##car _%$%e337462338231%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl337464338236%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl337458338220%_))
                                            (let ((_%$%e337465338239%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl337458338220%_))))
                                              (let ((_%$%tl337467338244%_
                                                     (##cdr _%$%e337465338239%_))
                                                    (_%$%hd337466338242%_
                                                     (##car _%$%e337465338239%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd337466338242%_))
                                                    (let ((_%$%e337468338247%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd337466338242%_))))
                                                      (let ((_%$%tl337470338252%_
                                                             (##cdr _%$%e337468338247%_))
                                                            (_%$%hd337469338250%_
                                                             (##car _%$%e337468338247%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd337469338250%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd337469338250%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337470338252%_))
                            (let ((_%$%e337471338255%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337470338252%_))))
                              (let ((_%$%tl337473338260%_
                                     (##cdr _%$%e337471338255%_))
                                    (_%$%hd337472338258%_
                                     (##car _%$%e337471338255%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl337473338260%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl337467338244%_))
                                        (let ((_%__splice345754345755%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl337467338244%_
                                                  '0))))
                                          (let ((_%$%tl337476338265%_
                                                 (##vector-ref
                                                  _%__splice345754345755%_
                                                  '1))
                                                (_%$%target337474338263%_
                                                 (##vector-ref
                                                  _%__splice345754345755%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl337476338265%_))
                                                (_%__match345961345962%_
                                                 _%$%e337435338159%_
                                                 _%$%hd337436338162%_
                                                 _%$%tl337437338164%_
                                                 _%$%e337438338167%_
                                                 _%$%hd337439338170%_
                                                 _%$%tl337440338172%_
                                                 _%$%e337441338175%_
                                                 _%$%hd337442338178%_
                                                 _%$%tl337443338180%_
                                                 _%$%e337444338183%_
                                                 _%$%hd337445338186%_
                                                 _%$%tl337446338188%_
                                                 _%$%e337447338191%_
                                                 _%$%hd337448338194%_
                                                 _%$%tl337449338196%_
                                                 _%$%e337450338199%_
                                                 _%$%hd337451338202%_
                                                 _%$%tl337452338204%_
                                                 _%$%e337453338207%_
                                                 _%$%hd337454338210%_
                                                 _%$%tl337455338212%_
                                                 _%$%e337456338215%_
                                                 _%$%hd337457338218%_
                                                 _%$%tl337458338220%_
                                                 _%$%e337459338223%_
                                                 _%$%hd337460338226%_
                                                 _%$%tl337461338228%_
                                                 _%$%e337462338231%_
                                                 _%$%hd337463338234%_
                                                 _%$%tl337464338236%_
                                                 _%$%e337465338239%_
                                                 _%$%hd337466338242%_
                                                 _%$%tl337467338244%_
                                                 _%$%e337468338247%_
                                                 _%$%hd337469338250%_
                                                 _%$%tl337470338252%_
                                                 _%$%e337471338255%_
                                                 _%$%hd337472338258%_
                                                 _%$%tl337473338260%_
                                                 _%__splice345754345755%_
                                                 _%$%target337474338263%_
                                                 _%$%tl337476338265%_)
                                                (_%__kont345764345765%_))))
                                        (_%__kont345764345765%_))
                                    (_%__kont345764345765%_))))
                            (_%__kont345764345765%_))
                        (_%__kont345764345765%_))
                    (_%__kont345764345765%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345764345765%_))))
                                            (_%__match346243346244%_
                                             _%$%e337435338159%_
                                             _%$%hd337436338162%_
                                             _%$%tl337437338164%_
                                             _%$%e337438338167%_
                                             _%$%hd337439338170%_
                                             _%$%tl337440338172%_
                                             _%$%e337441338175%_
                                             _%$%hd337442338178%_
                                             _%$%tl337443338180%_
                                             _%$%e337444338183%_
                                             _%$%hd337445338186%_
                                             _%$%tl337446338188%_
                                             _%$%e337447338191%_
                                             _%$%hd337448338194%_
                                             _%$%tl337449338196%_
                                             _%$%e337450338199%_
                                             _%$%hd337451338202%_
                                             _%$%tl337452338204%_
                                             _%$%e337453338207%_
                                             _%$%hd337454338210%_
                                             _%$%tl337455338212%_
                                             _%$%e337456338215%_
                                             _%$%hd337457338218%_
                                             _%$%tl337458338220%_))
                                        (_%__match346243346244%_
                                         _%$%e337435338159%_
                                         _%$%hd337436338162%_
                                         _%$%tl337437338164%_
                                         _%$%e337438338167%_
                                         _%$%hd337439338170%_
                                         _%$%tl337440338172%_
                                         _%$%e337441338175%_
                                         _%$%hd337442338178%_
                                         _%$%tl337443338180%_
                                         _%$%e337444338183%_
                                         _%$%hd337445338186%_
                                         _%$%tl337446338188%_
                                         _%$%e337447338191%_
                                         _%$%hd337448338194%_
                                         _%$%tl337449338196%_
                                         _%$%e337450338199%_
                                         _%$%hd337451338202%_
                                         _%$%tl337452338204%_
                                         _%$%e337453338207%_
                                         _%$%hd337454338210%_
                                         _%$%tl337455338212%_
                                         _%$%e337456338215%_
                                         _%$%hd337457338218%_
                                         _%$%tl337458338220%_))))
                                (_%__match346243346244%_
                                 _%$%e337435338159%_
                                 _%$%hd337436338162%_
                                 _%$%tl337437338164%_
                                 _%$%e337438338167%_
                                 _%$%hd337439338170%_
                                 _%$%tl337440338172%_
                                 _%$%e337441338175%_
                                 _%$%hd337442338178%_
                                 _%$%tl337443338180%_
                                 _%$%e337444338183%_
                                 _%$%hd337445338186%_
                                 _%$%tl337446338188%_
                                 _%$%e337447338191%_
                                 _%$%hd337448338194%_
                                 _%$%tl337449338196%_
                                 _%$%e337450338199%_
                                 _%$%hd337451338202%_
                                 _%$%tl337452338204%_
                                 _%$%e337453338207%_
                                 _%$%hd337454338210%_
                                 _%$%tl337455338212%_
                                 _%$%e337456338215%_
                                 _%$%hd337457338218%_
                                 _%$%tl337458338220%_))
                            (_%__match346029346030%_
                             _%$%e337435338159%_
                             _%$%hd337436338162%_
                             _%$%tl337437338164%_
                             _%$%e337438338167%_
                             _%$%hd337439338170%_
                             _%$%tl337440338172%_
                             _%$%e337441338175%_
                             _%$%hd337442338178%_
                             _%$%tl337443338180%_
                             _%$%e337444338183%_
                             _%$%hd337445338186%_
                             _%$%tl337446338188%_
                             _%$%e337447338191%_
                             _%$%hd337448338194%_
                             _%$%tl337449338196%_
                             _%$%e337450338199%_
                             _%$%hd337451338202%_
                             _%$%tl337452338204%_
                             _%$%e337453338207%_
                             _%$%hd337454338210%_
                             _%$%tl337455338212%_
                             _%$%e337456338215%_
                             _%$%hd337457338218%_
                             _%$%tl337458338220%_
                             _%$%e337459338223%_
                             _%$%hd337460338226%_
                             _%$%tl337461338228%_))))
                     (_%__match345851345852%_
                      (lambda (_%$%e337391338384%_
                               _%$%hd337392338387%_
                               _%$%tl337393338389%_
                               _%$%e337394338392%_
                               _%$%hd337395338395%_
                               _%$%tl337396338397%_
                               _%$%e337397338400%_
                               _%$%hd337398338403%_
                               _%$%tl337399338405%_
                               _%$%e337400338408%_
                               _%$%hd337401338411%_
                               _%$%tl337402338413%_
                               _%$%e337403338416%_
                               _%$%hd337404338419%_
                               _%$%tl337405338421%_
                               _%$%e337406338424%_
                               _%$%hd337407338427%_
                               _%$%tl337408338429%_
                               _%$%e337409338432%_
                               _%$%hd337410338435%_
                               _%$%tl337411338437%_
                               _%$%e337412338440%_
                               _%$%hd337413338443%_
                               _%$%tl337414338445%_
                               _%$%e337415338448%_
                               _%$%hd337416338451%_
                               _%$%tl337417338453%_
                               _%$%e337418338456%_
                               _%$%hd337419338459%_
                               _%$%tl337420338461%_
                               _%__splice345750345751%_
                               _%$%target337421338464%_
                               _%$%tl337423338466%_)
                        (letrec ((_%$%loop337424338469%_
                                  (lambda (_%$%hd337422338472%_
                                           _%$%args337428338474%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd337422338472%_))
                                        (let ((_%$%e337425338476%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd337422338472%_))))
                                          (let ((_%$%lp-tl337427338481%_
                                                 (##cdr _%$%e337425338476%_))
                                                (_%$%lp-hd337426338479%_
                                                 (##car _%$%e337425338476%_)))
                                            (let ((__tmp346522
                                                   (cons _%$%lp-hd337426338479%_
                                                         _%$%args337428338474%_)))
                                              (declare (not safe))
                                              (_%$%loop337424338469%_
                                               _%$%lp-tl337427338481%_
                                               __tmp346522))))
                                        (let ((_%$%args337429338484%_
                                               (reverse _%$%args337428338474%_)))
                                          (let ((_%$%g337387338486%_
                                                 _%$%args337429338484%_)
                                                (_%$%g337388338487%_
                                                 _%$%hd337419338459%_)
                                                (_%$%g337389338488%_
                                                 _%$%hd337410338435%_)
                                                (_%$%g337390338489%_
                                                 _%$%hd337401338411%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g337390338489%_
                                                        'call-method))
                                                     (let ((__tmp346523
                                                            (##unchecked-structure-ref
                                                             _%self337364%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g337389338488%_
                                                        __tmp346523)))
                                                (_%__kont345748345749%_
                                                 _%$%g337387338486%_
                                                 _%$%g337388338487%_
                                                 _%$%g337389338488%_
                                                 _%$%g337390338489%_)
                                                (_%__match346039346040%_
                                                 _%$%e337391338384%_
                                                 _%$%hd337392338387%_
                                                 _%$%tl337393338389%_
                                                 _%$%e337394338392%_
                                                 _%$%hd337395338395%_
                                                 _%$%tl337396338397%_
                                                 _%$%e337397338400%_
                                                 _%$%hd337398338403%_
                                                 _%$%tl337399338405%_
                                                 _%$%e337400338408%_
                                                 _%$%hd337401338411%_
                                                 _%$%tl337402338413%_
                                                 _%$%e337403338416%_
                                                 _%$%hd337404338419%_
                                                 _%$%tl337405338421%_
                                                 _%$%e337406338424%_
                                                 _%$%hd337407338427%_
                                                 _%$%tl337408338429%_
                                                 _%$%e337409338432%_
                                                 _%$%hd337410338435%_
                                                 _%$%tl337411338437%_
                                                 _%$%e337412338440%_
                                                 _%$%hd337413338443%_
                                                 _%$%tl337414338445%_
                                                 _%$%e337415338448%_
                                                 _%$%hd337416338451%_
                                                 _%$%tl337417338453%_
                                                 _%$%e337418338456%_
                                                 _%$%hd337419338459%_
                                                 _%$%tl337420338461%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop337424338469%_
                             _%$%target337421338464%_
                             '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx345746345747%_))
                    (let ((_%$%e337391338384%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx345746345747%_))))
                      (let ((_%$%tl337393338389%_ (##cdr _%$%e337391338384%_))
                            (_%$%hd337392338387%_ (##car _%$%e337391338384%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl337393338389%_))
                            (let ((_%$%e337394338392%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl337393338389%_))))
                              (let ((_%$%tl337396338397%_
                                     (##cdr _%$%e337394338392%_))
                                    (_%$%hd337395338395%_
                                     (##car _%$%e337394338392%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd337395338395%_))
                                    (let ((_%$%e337397338400%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd337395338395%_))))
                                      (let ((_%$%tl337399338405%_
                                             (##cdr _%$%e337397338400%_))
                                            (_%$%hd337398338403%_
                                             (##car _%$%e337397338400%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd337398338403%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd337398338403%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl337399338405%_))
                                                    (let ((_%$%e337400338408%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl337399338405%_))))
                                                      (let ((_%$%tl337402338413%_
                                                             (##cdr _%$%e337400338408%_))
                                                            (_%$%hd337401338411%_
                                                             (##car _%$%e337400338408%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl337402338413%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl337396338397%_))
                        (let ((_%$%e337403338416%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl337396338397%_))))
                          (let ((_%$%tl337405338421%_
                                 (##cdr _%$%e337403338416%_))
                                (_%$%hd337404338419%_
                                 (##car _%$%e337403338416%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd337404338419%_))
                                (let ((_%$%e337406338424%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd337404338419%_))))
                                  (let ((_%$%tl337408338429%_
                                         (##cdr _%$%e337406338424%_))
                                        (_%$%hd337407338427%_
                                         (##car _%$%e337406338424%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd337407338427%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd337407338427%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl337408338429%_))
                                                (let ((_%$%e337409338432%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl337408338429%_))))
                                                  (let ((_%$%tl337411338437%_
                                                         (##cdr _%$%e337409338432%_))
                                                        (_%$%hd337410338435%_
                                                         (##car _%$%e337409338432%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl337411338437%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl337405338421%_))
                                                            (let ((_%$%e337412338440%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl337405338421%_))))
                      (let ((_%$%tl337414338445%_ (##cdr _%$%e337412338440%_))
                            (_%$%hd337413338443%_ (##car _%$%e337412338440%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd337413338443%_))
                            (let ((_%$%e337415338448%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd337413338443%_))))
                              (let ((_%$%tl337417338453%_
                                     (##cdr _%$%e337415338448%_))
                                    (_%$%hd337416338451%_
                                     (##car _%$%e337415338448%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd337416338451%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#quote
                                           _%$%hd337416338451%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl337417338453%_))
                                            (let ((_%$%e337418338456%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl337417338453%_))))
                                              (let ((_%$%tl337420338461%_
                                                     (##cdr _%$%e337418338456%_))
                                                    (_%$%hd337419338459%_
                                                     (##car _%$%e337418338456%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl337420338461%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%tl337414338445%_))
                                                        (let ((_%__splice345750345751%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice->vector
                          _%$%tl337414338445%_
                          '0))))
                  (let ((_%$%tl337423338466%_
                         (##vector-ref _%__splice345750345751%_ '1))
                        (_%$%target337421338464%_
                         (##vector-ref _%__splice345750345751%_ '0)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl337423338466%_))
                        (_%__match345851345852%_
                         _%$%e337391338384%_
                         _%$%hd337392338387%_
                         _%$%tl337393338389%_
                         _%$%e337394338392%_
                         _%$%hd337395338395%_
                         _%$%tl337396338397%_
                         _%$%e337397338400%_
                         _%$%hd337398338403%_
                         _%$%tl337399338405%_
                         _%$%e337400338408%_
                         _%$%hd337401338411%_
                         _%$%tl337402338413%_
                         _%$%e337403338416%_
                         _%$%hd337404338419%_
                         _%$%tl337405338421%_
                         _%$%e337406338424%_
                         _%$%hd337407338427%_
                         _%$%tl337408338429%_
                         _%$%e337409338432%_
                         _%$%hd337410338435%_
                         _%$%tl337411338437%_
                         _%$%e337412338440%_
                         _%$%hd337413338443%_
                         _%$%tl337414338445%_
                         _%$%e337415338448%_
                         _%$%hd337416338451%_
                         _%$%tl337417338453%_
                         _%$%e337418338456%_
                         _%$%hd337419338459%_
                         _%$%tl337420338461%_
                         _%__splice345750345751%_
                         _%$%target337421338464%_
                         _%$%tl337423338466%_)
                        (_%__match346039346040%_
                         _%$%e337391338384%_
                         _%$%hd337392338387%_
                         _%$%tl337393338389%_
                         _%$%e337394338392%_
                         _%$%hd337395338395%_
                         _%$%tl337396338397%_
                         _%$%e337397338400%_
                         _%$%hd337398338403%_
                         _%$%tl337399338405%_
                         _%$%e337400338408%_
                         _%$%hd337401338411%_
                         _%$%tl337402338413%_
                         _%$%e337403338416%_
                         _%$%hd337404338419%_
                         _%$%tl337405338421%_
                         _%$%e337406338424%_
                         _%$%hd337407338427%_
                         _%$%tl337408338429%_
                         _%$%e337409338432%_
                         _%$%hd337410338435%_
                         _%$%tl337411338437%_
                         _%$%e337412338440%_
                         _%$%hd337413338443%_
                         _%$%tl337414338445%_
                         _%$%e337415338448%_
                         _%$%hd337416338451%_
                         _%$%tl337417338453%_
                         _%$%e337418338456%_
                         _%$%hd337419338459%_
                         _%$%tl337420338461%_))))
                (_%__match346039346040%_
                 _%$%e337391338384%_
                 _%$%hd337392338387%_
                 _%$%tl337393338389%_
                 _%$%e337394338392%_
                 _%$%hd337395338395%_
                 _%$%tl337396338397%_
                 _%$%e337397338400%_
                 _%$%hd337398338403%_
                 _%$%tl337399338405%_
                 _%$%e337400338408%_
                 _%$%hd337401338411%_
                 _%$%tl337402338413%_
                 _%$%e337403338416%_
                 _%$%hd337404338419%_
                 _%$%tl337405338421%_
                 _%$%e337406338424%_
                 _%$%hd337407338427%_
                 _%$%tl337408338429%_
                 _%$%e337409338432%_
                 _%$%hd337410338435%_
                 _%$%tl337411338437%_
                 _%$%e337412338440%_
                 _%$%hd337413338443%_
                 _%$%tl337414338445%_
                 _%$%e337415338448%_
                 _%$%hd337416338451%_
                 _%$%tl337417338453%_
                 _%$%e337418338456%_
                 _%$%hd337419338459%_
                 _%$%tl337420338461%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match346243346244%_
                                                     _%$%e337391338384%_
                                                     _%$%hd337392338387%_
                                                     _%$%tl337393338389%_
                                                     _%$%e337394338392%_
                                                     _%$%hd337395338395%_
                                                     _%$%tl337396338397%_
                                                     _%$%e337397338400%_
                                                     _%$%hd337398338403%_
                                                     _%$%tl337399338405%_
                                                     _%$%e337400338408%_
                                                     _%$%hd337401338411%_
                                                     _%$%tl337402338413%_
                                                     _%$%e337403338416%_
                                                     _%$%hd337404338419%_
                                                     _%$%tl337405338421%_
                                                     _%$%e337406338424%_
                                                     _%$%hd337407338427%_
                                                     _%$%tl337408338429%_
                                                     _%$%e337409338432%_
                                                     _%$%hd337410338435%_
                                                     _%$%tl337411338437%_
                                                     _%$%e337412338440%_
                                                     _%$%hd337413338443%_
                                                     _%$%tl337414338445%_))))
                                            (_%__match346243346244%_
                                             _%$%e337391338384%_
                                             _%$%hd337392338387%_
                                             _%$%tl337393338389%_
                                             _%$%e337394338392%_
                                             _%$%hd337395338395%_
                                             _%$%tl337396338397%_
                                             _%$%e337397338400%_
                                             _%$%hd337398338403%_
                                             _%$%tl337399338405%_
                                             _%$%e337400338408%_
                                             _%$%hd337401338411%_
                                             _%$%tl337402338413%_
                                             _%$%e337403338416%_
                                             _%$%hd337404338419%_
                                             _%$%tl337405338421%_
                                             _%$%e337406338424%_
                                             _%$%hd337407338427%_
                                             _%$%tl337408338429%_
                                             _%$%e337409338432%_
                                             _%$%hd337410338435%_
                                             _%$%tl337411338437%_
                                             _%$%e337412338440%_
                                             _%$%hd337413338443%_
                                             _%$%tl337414338445%_))
                                        (_%__match345919345920%_
                                         _%$%e337391338384%_
                                         _%$%hd337392338387%_
                                         _%$%tl337393338389%_
                                         _%$%e337394338392%_
                                         _%$%hd337395338395%_
                                         _%$%tl337396338397%_
                                         _%$%e337397338400%_
                                         _%$%hd337398338403%_
                                         _%$%tl337399338405%_
                                         _%$%e337400338408%_
                                         _%$%hd337401338411%_
                                         _%$%tl337402338413%_
                                         _%$%e337403338416%_
                                         _%$%hd337404338419%_
                                         _%$%tl337405338421%_
                                         _%$%e337406338424%_
                                         _%$%hd337407338427%_
                                         _%$%tl337408338429%_
                                         _%$%e337409338432%_
                                         _%$%hd337410338435%_
                                         _%$%tl337411338437%_
                                         _%$%e337412338440%_
                                         _%$%hd337413338443%_
                                         _%$%tl337414338445%_
                                         _%$%e337415338448%_
                                         _%$%hd337416338451%_
                                         _%$%tl337417338453%_))
                                    (_%__match346243346244%_
                                     _%$%e337391338384%_
                                     _%$%hd337392338387%_
                                     _%$%tl337393338389%_
                                     _%$%e337394338392%_
                                     _%$%hd337395338395%_
                                     _%$%tl337396338397%_
                                     _%$%e337397338400%_
                                     _%$%hd337398338403%_
                                     _%$%tl337399338405%_
                                     _%$%e337400338408%_
                                     _%$%hd337401338411%_
                                     _%$%tl337402338413%_
                                     _%$%e337403338416%_
                                     _%$%hd337404338419%_
                                     _%$%tl337405338421%_
                                     _%$%e337406338424%_
                                     _%$%hd337407338427%_
                                     _%$%tl337408338429%_
                                     _%$%e337409338432%_
                                     _%$%hd337410338435%_
                                     _%$%tl337411338437%_
                                     _%$%e337412338440%_
                                     _%$%hd337413338443%_
                                     _%$%tl337414338445%_))))
                            (_%__match346243346244%_
                             _%$%e337391338384%_
                             _%$%hd337392338387%_
                             _%$%tl337393338389%_
                             _%$%e337394338392%_
                             _%$%hd337395338395%_
                             _%$%tl337396338397%_
                             _%$%e337397338400%_
                             _%$%hd337398338403%_
                             _%$%tl337399338405%_
                             _%$%e337400338408%_
                             _%$%hd337401338411%_
                             _%$%tl337402338413%_
                             _%$%e337403338416%_
                             _%$%hd337404338419%_
                             _%$%tl337405338421%_
                             _%$%e337406338424%_
                             _%$%hd337407338427%_
                             _%$%tl337408338429%_
                             _%$%e337409338432%_
                             _%$%hd337410338435%_
                             _%$%tl337411338437%_
                             _%$%e337412338440%_
                             _%$%hd337413338443%_
                             _%$%tl337414338445%_))))
                    (_%__match346181346182%_
                     _%$%e337391338384%_
                     _%$%hd337392338387%_
                     _%$%tl337393338389%_
                     _%$%e337394338392%_
                     _%$%hd337395338395%_
                     _%$%tl337396338397%_
                     _%$%e337397338400%_
                     _%$%hd337398338403%_
                     _%$%tl337399338405%_
                     _%$%e337400338408%_
                     _%$%hd337401338411%_
                     _%$%tl337402338413%_
                     _%$%e337403338416%_
                     _%$%hd337404338419%_
                     _%$%tl337405338421%_
                     _%$%e337406338424%_
                     _%$%hd337407338427%_
                     _%$%tl337408338429%_
                     _%$%e337409338432%_
                     _%$%hd337410338435%_
                     _%$%tl337411338437%_))
                (_%__kont345764345765%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont345764345765%_))
                                            (_%__kont345764345765%_))
                                        (_%__kont345764345765%_))))
                                (_%__kont345764345765%_))))
                        (_%__kont345764345765%_))
                    (_%__kont345764345765%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont345764345765%_))
                                                (_%__kont345764345765%_))
                                            (_%__kont345764345765%_))))
                                    (_%__kont345764345765%_))))
                            (_%__kont345764345765%_))))
                    (_%__kont345764345765%_)))))))))
  (define gxc#subst-object-refs-call%
    (lambda (_%self337332%_ _%stx337333%_)
      (let ((_%self337342%_ _%self337332%_))
        (gxc#__subst-object-refs-call% _%self337342%_ _%stx337333%_)))))
