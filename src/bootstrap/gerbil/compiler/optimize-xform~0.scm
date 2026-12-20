(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::expression-subst::t
    (let ((__tmp295355 (list gxc#::basic-xform-expression::t))
          (__tmp295354 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst::t
       '::expression-subst
       __tmp295355
       '(id new-id)
       __tmp295354
       '#f)))
  (define gxc#::expression-subst?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst::t)))
  (define gxc#make-::expression-subst
    (lambda _%$args295328%_
      (##apply make-instance gxc#::expression-subst::t _%$args295328%_)))
  (define gxc#::expression-subst-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-bind-methods!
    (let ((__tmp295356
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#ref
                gxc#expression-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#set!
                gxc#expression-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst::t)))))
      (##fast-call make-atomic-promise __tmp295356)))
  (define gxc#apply-expression-subst__%
    (lambda (_%@@keywords295296%_
             _%$%id295292295297%_
             _%$%new-id295293295298%_
             _%stx295299%_)
      (let* ((_%id295302%_
              (if (eq? _%$%id295292295297%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id295292295297%_))
             (_%new-id295304%_
              (if (eq? _%$%new-id295293295298%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'new-id:))
                  _%$%new-id295293295298%_)))
        (force gxc#::expression-subst-bind-methods!)
        (let* ((_%self295306%_
                (let ((__obj295338
                       (##structure gxc#::expression-subst::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj295338
                   _%id295302%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj295338
                   _%new-id295304%_
                   '2
                   '#f
                   '#f)
                  __obj295338))
               (__tmp295357
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295306%_
                     _%stx295299%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp295357
           gxc#current-compile-method
           _%self295306%_)))))
  (define gxc#apply-expression-subst__@
    (letrec ((_g295360_
              (lambda (_g295361_
                       #!optional
                       (_g295363_ '#!missing-argument)
                       #!rest
                       _g295362_)
                (if (##vector? _g295361_)
                    (let _g295364_ ((_g295366_ _g295363_) (_g295367_ #f))
                      (cond ((##not (##pair? _g295366_))
                             (##apply gxc#apply-expression-subst__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g295363_))
                            ((##keyword? (##car _g295366_))
                             (let _g295365_ ((_g295366_ _g295366_)
                                             (_g295358_ absent-value)
                                             (_g295359_ absent-value))
                               (if (##pair? _g295366_)
                                   (let ((_g295368_ (##car _g295366_))
                                         (_g295369_ (##cdr _g295366_)))
                                     (cond ((##not (##pair? _g295369_))
                                            (##apply keyword-dispatch
                                                     _g295361_
                                                     _g295360_
                                                     _g295363_))
                                           ((and (##eq? _g295368_ 'id:)
                                                 (##eq? _g295358_
                                                        absent-value))
                                            (_g295365_
                                             (##cdr _g295369_)
                                             (##car _g295369_)
                                             _g295359_))
                                           ((and (##eq? _g295368_ 'new-id:)
                                                 (##eq? _g295359_
                                                        absent-value))
                                            (_g295365_
                                             (##cdr _g295369_)
                                             _g295358_
                                             (##car _g295369_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295361_
                                                     _g295360_
                                                     _g295363_))))
                                   (if _g295367_
                                       (begin
                                         (##set-cdr! _g295367_ '())
                                         (##apply gxc#apply-expression-subst__%
                                                  #f
                                                  _g295358_
                                                  _g295359_
                                                  _g295363_))
                                       (gxc#apply-expression-subst__%
                                        #f
                                        _g295358_
                                        _g295359_)))))
                            ((or (##eq? (##car _g295366_) '#!key)
                                 (##eq? (##car _g295366_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295361_
                                      _g295360_
                                      _g295363_))
                            (else (_g295364_ (##cdr _g295366_) _g295366_))))
                    (##apply gxc#apply-expression-subst__%
                             _g295361_
                             (symbolic-table-ref _g295361_ 'id: absent-value)
                             (symbolic-table-ref
                              _g295361_
                              'new-id:
                              absent-value)
                             (if (##eq? _g295363_ '#!missing-argument)
                                 _g295362_
                                 (##cons _g295363_ _g295362_)))))))
      _g295360_))
  (define gxc#apply-expression-subst
    (lambda _%$%args295294295324%_
      (gxc#apply-expression-subst__@ '#(id: new-id:) _%$%args295294295324%_)))
  (define gxc#::expression-subst*::t
    (let ((__tmp295371 (list gxc#::basic-xform-expression::t))
          (__tmp295370 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst*::t
       '::expression-subst*
       __tmp295371
       '(subst)
       __tmp295370
       '#f)))
  (define gxc#::expression-subst*?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst*::t)))
  (define gxc#make-::expression-subst*
    (lambda _%$args295288%_
      (##apply make-instance gxc#::expression-subst*::t _%$args295288%_)))
  (define gxc#::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-bind-methods!
    (let ((__tmp295372
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#ref
                gxc#expression-subst*-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#set!
                gxc#expression-subst*-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst*::t)))))
      (##fast-call make-atomic-promise __tmp295372)))
  (define gxc#apply-expression-subst*__%
    (lambda (_%@@keywords295260%_ _%$%subst295257295261%_ _%stx295262%_)
      (let ((_%subst295265%_
             (if (eq? _%$%subst295257295261%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst295257295261%_)))
        (force gxc#::expression-subst*-bind-methods!)
        (let* ((_%self295267%_
                (let ((__obj295340
                       (##structure gxc#::expression-subst*::t '#f)))
                  (##unchecked-structure-set!
                   __obj295340
                   _%subst295265%_
                   '1
                   '#f
                   '#f)
                  __obj295340))
               (__tmp295373
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295267%_
                     _%stx295262%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp295373
           gxc#current-compile-method
           _%self295267%_)))))
  (define gxc#apply-expression-subst*__@
    (letrec ((_g295375_
              (lambda (_g295376_
                       #!optional
                       (_g295378_ '#!missing-argument)
                       #!rest
                       _g295377_)
                (if (##vector? _g295376_)
                    (let _g295379_ ((_g295381_ _g295378_) (_g295382_ #f))
                      (cond ((##not (##pair? _g295381_))
                             (##apply gxc#apply-expression-subst*__%
                                      #f
                                      absent-value
                                      _g295378_))
                            ((##keyword? (##car _g295381_))
                             (let _g295380_ ((_g295381_ _g295381_)
                                             (_g295374_ absent-value))
                               (if (##pair? _g295381_)
                                   (let ((_g295383_ (##car _g295381_))
                                         (_g295384_ (##cdr _g295381_)))
                                     (cond ((##not (##pair? _g295384_))
                                            (##apply keyword-dispatch
                                                     _g295376_
                                                     _g295375_
                                                     _g295378_))
                                           ((and (##eq? _g295383_ 'subst:)
                                                 (##eq? _g295374_
                                                        absent-value))
                                            (_g295380_
                                             (##cdr _g295384_)
                                             (##car _g295384_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295376_
                                                     _g295375_
                                                     _g295378_))))
                                   (if _g295382_
                                       (begin
                                         (##set-cdr! _g295382_ '())
                                         (##apply gxc#apply-expression-subst*__%
                                                  #f
                                                  _g295374_
                                                  _g295378_))
                                       (gxc#apply-expression-subst*__%
                                        #f
                                        _g295374_)))))
                            ((or (##eq? (##car _g295381_) '#!key)
                                 (##eq? (##car _g295381_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295376_
                                      _g295375_
                                      _g295378_))
                            (else (_g295379_ (##cdr _g295381_) _g295381_))))
                    (##apply gxc#apply-expression-subst*__%
                             _g295376_
                             (symbolic-table-ref
                              _g295376_
                              'subst:
                              absent-value)
                             (if (##eq? _g295378_ '#!missing-argument)
                                 _g295377_
                                 (##cons _g295378_ _g295377_)))))))
      _g295375_))
  (define gxc#apply-expression-subst*
    (lambda _%$%args295258295284%_
      (gxc#apply-expression-subst*__@ '#(subst:) _%$%args295258295284%_)))
  (define gxc#::inline-subst::t
    (let ((__tmp295386 (list gxc#::basic-xform-expression::t))
          (__tmp295385 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::inline-subst::t
       '::inline-subst
       __tmp295386
       '(subst)
       __tmp295385
       '#f)))
  (define gxc#::inline-subst?
    (let () (##fast-call __make-class-predicate gxc#::inline-subst::t)))
  (define gxc#make-::inline-subst
    (lambda _%$args295253%_
      (##apply make-instance gxc#::inline-subst::t _%$args295253%_)))
  (define gxc#::inline-subst-subst
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::inline-subst::t 'subst)))
  (define gxc#::inline-subst-subst-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::inline-subst::t 'subst)))
  (define gxc#&::inline-subst-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::inline-subst::t
       'subst)))
  (define gxc#&::inline-subst-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::inline-subst::t
       'subst)))
  (define gxc#::inline-subst-bind-methods!
    (let ((__tmp295387
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#ref
                gxc#inline-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#set!
                gxc#inline-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::inline-subst::t)))))
      (##fast-call make-atomic-promise __tmp295387)))
  (define gxc#apply-inline-subst__%
    (lambda (_%@@keywords295225%_ _%$%subst295222295226%_ _%stx295227%_)
      (let ((_%subst295230%_
             (if (eq? _%$%subst295222295226%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst295222295226%_)))
        (force gxc#::inline-subst-bind-methods!)
        (let* ((_%self295232%_
                (let ((__obj295342 (##structure gxc#::inline-subst::t '#f)))
                  (##unchecked-structure-set!
                   __obj295342
                   _%subst295230%_
                   '1
                   '#f
                   '#f)
                  __obj295342))
               (__tmp295388
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295232%_
                     _%stx295227%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp295388
           gxc#current-compile-method
           _%self295232%_)))))
  (define gxc#apply-inline-subst__@
    (letrec ((_g295390_
              (lambda (_g295391_
                       #!optional
                       (_g295393_ '#!missing-argument)
                       #!rest
                       _g295392_)
                (if (##vector? _g295391_)
                    (let _g295394_ ((_g295396_ _g295393_) (_g295397_ #f))
                      (cond ((##not (##pair? _g295396_))
                             (##apply gxc#apply-inline-subst__%
                                      #f
                                      absent-value
                                      _g295393_))
                            ((##keyword? (##car _g295396_))
                             (let _g295395_ ((_g295396_ _g295396_)
                                             (_g295389_ absent-value))
                               (if (##pair? _g295396_)
                                   (let ((_g295398_ (##car _g295396_))
                                         (_g295399_ (##cdr _g295396_)))
                                     (cond ((##not (##pair? _g295399_))
                                            (##apply keyword-dispatch
                                                     _g295391_
                                                     _g295390_
                                                     _g295393_))
                                           ((and (##eq? _g295398_ 'subst:)
                                                 (##eq? _g295389_
                                                        absent-value))
                                            (_g295395_
                                             (##cdr _g295399_)
                                             (##car _g295399_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295391_
                                                     _g295390_
                                                     _g295393_))))
                                   (if _g295397_
                                       (begin
                                         (##set-cdr! _g295397_ '())
                                         (##apply gxc#apply-inline-subst__%
                                                  #f
                                                  _g295389_
                                                  _g295393_))
                                       (gxc#apply-inline-subst__%
                                        #f
                                        _g295389_)))))
                            ((or (##eq? (##car _g295396_) '#!key)
                                 (##eq? (##car _g295396_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295391_
                                      _g295390_
                                      _g295393_))
                            (else (_g295394_ (##cdr _g295396_) _g295396_))))
                    (##apply gxc#apply-inline-subst__%
                             _g295391_
                             (symbolic-table-ref
                              _g295391_
                              'subst:
                              absent-value)
                             (if (##eq? _g295393_ '#!missing-argument)
                                 _g295392_
                                 (##cons _g295393_ _g295392_)))))))
      _g295390_))
  (define gxc#apply-inline-subst
    (lambda _%$%args295223295249%_
      (gxc#apply-inline-subst__@ '#(subst:) _%$%args295223295249%_)))
  (define gxc#::find-expression::t
    (let ((__tmp295400 (list gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::find-expression::t
       '::find-expression
       __tmp295400
       '()
       '()
       '#f)))
  (define gxc#::find-expression?
    (let () (##fast-call __make-class-predicate gxc#::find-expression::t)))
  (define gxc#make-::find-expression
    (lambda _%$args295218%_
      (##apply make-instance gxc#::find-expression::t _%$args295218%_)))
  (define gxc#::find-expression-bind-methods!
    (let ((__tmp295401
           (lambda ()
             (force gxc#::false-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#case-lambda
                gxc#find-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#let-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec*-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call-unchecked
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#if
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-set!
                gxc#find-body%))
             (let () (##fast-call __seal-class! gxc#::find-expression::t)))))
      (##fast-call make-atomic-promise __tmp295401)))
  (define gxc#::find-code::t
    (let ((__tmp295402
           (list gxc#::find-expression::t gxc#::false-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::find-code::t
       '::find-code
       __tmp295402
       '()
       '()
       '#f)))
  (define gxc#::find-code?
    (let () (##fast-call __make-class-predicate gxc#::find-code::t)))
  (define gxc#make-::find-code
    (lambda _%$args295214%_
      (##apply make-instance gxc#::find-code::t _%$args295214%_)))
  (define gxc#::find-code-bind-methods!
    (let ((__tmp295403
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (force gxc#::false-special-form-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#begin-syntax
                gxc#find-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-values
                gxc#apply-define-values%))
             (let () (##fast-call __seal-class! gxc#::find-code::t)))))
      (##fast-call make-atomic-promise __tmp295403)))
  (define gxc#::find-var-refs::t
    (let ((__tmp295405 (list gxc#::find-code::t))
          (__tmp295404 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-var-refs::t
       '::find-var-refs
       __tmp295405
       '(ids)
       __tmp295404
       '#f)))
  (define gxc#::find-var-refs?
    (let () (##fast-call __make-class-predicate gxc#::find-var-refs::t)))
  (define gxc#make-::find-var-refs
    (lambda _%$args295210%_
      (##apply make-instance gxc#::find-var-refs::t _%$args295210%_)))
  (define gxc#::find-var-refs-ids
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::find-var-refs::t 'ids)))
  (define gxc#::find-var-refs-ids-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::find-var-refs::t 'ids)))
  (define gxc#&::find-var-refs-ids
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#&::find-var-refs-ids-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#::find-var-refs-bind-methods!
    (let ((__tmp295406
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#ref
                gxc#find-var-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#set!
                gxc#find-var-refs-setq%))
             (let () (##fast-call __seal-class! gxc#::find-var-refs::t)))))
      (##fast-call make-atomic-promise __tmp295406)))
  (define gxc#apply-find-var-refs__%
    (lambda (_%@@keywords295182%_ _%$%ids295179295183%_ _%stx295184%_)
      (let ((_%ids295187%_
             (if (eq? _%$%ids295179295183%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'ids:))
                 _%$%ids295179295183%_)))
        (force gxc#::find-var-refs-bind-methods!)
        (let* ((_%self295189%_
                (let ((__obj295346 (##structure gxc#::find-var-refs::t '#f)))
                  (##unchecked-structure-set!
                   __obj295346
                   _%ids295187%_
                   '1
                   '#f
                   '#f)
                  __obj295346))
               (__tmp295407
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295189%_
                     _%stx295184%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp295407
           gxc#current-compile-method
           _%self295189%_)))))
  (define gxc#apply-find-var-refs__@
    (letrec ((_g295409_
              (lambda (_g295410_
                       #!optional
                       (_g295412_ '#!missing-argument)
                       #!rest
                       _g295411_)
                (if (##vector? _g295410_)
                    (let _g295413_ ((_g295415_ _g295412_) (_g295416_ #f))
                      (cond ((##not (##pair? _g295415_))
                             (##apply gxc#apply-find-var-refs__%
                                      #f
                                      absent-value
                                      _g295412_))
                            ((##keyword? (##car _g295415_))
                             (let _g295414_ ((_g295415_ _g295415_)
                                             (_g295408_ absent-value))
                               (if (##pair? _g295415_)
                                   (let ((_g295417_ (##car _g295415_))
                                         (_g295418_ (##cdr _g295415_)))
                                     (cond ((##not (##pair? _g295418_))
                                            (##apply keyword-dispatch
                                                     _g295410_
                                                     _g295409_
                                                     _g295412_))
                                           ((and (##eq? _g295417_ 'ids:)
                                                 (##eq? _g295408_
                                                        absent-value))
                                            (_g295414_
                                             (##cdr _g295418_)
                                             (##car _g295418_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295410_
                                                     _g295409_
                                                     _g295412_))))
                                   (if _g295416_
                                       (begin
                                         (##set-cdr! _g295416_ '())
                                         (##apply gxc#apply-find-var-refs__%
                                                  #f
                                                  _g295408_
                                                  _g295412_))
                                       (gxc#apply-find-var-refs__%
                                        #f
                                        _g295408_)))))
                            ((or (##eq? (##car _g295415_) '#!key)
                                 (##eq? (##car _g295415_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295410_
                                      _g295409_
                                      _g295412_))
                            (else (_g295413_ (##cdr _g295415_) _g295415_))))
                    (##apply gxc#apply-find-var-refs__%
                             _g295410_
                             (symbolic-table-ref _g295410_ 'ids: absent-value)
                             (if (##eq? _g295412_ '#!missing-argument)
                                 _g295411_
                                 (##cons _g295412_ _g295411_)))))))
      _g295409_))
  (define gxc#apply-find-var-refs
    (lambda _%$%args295180295206%_
      (gxc#apply-find-var-refs__@ '#(ids:) _%$%args295180295206%_)))
  (define gxc#::collect-runtime-refs::t
    (let ((__tmp295420 (list gxc#::collect-expression-refs::t))
          (__tmp295419 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-runtime-refs::t
       '::collect-runtime-refs
       __tmp295420
       '()
       __tmp295419
       '#f)))
  (define gxc#::collect-runtime-refs?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-runtime-refs::t)))
  (define gxc#::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#__make-::collect-runtime-refs__%
    (lambda (_%@@keywords295139%_ _%$%table295136295140%_)
      (let* ((_%table295143%_
              (if (eq? _%$%table295136295140%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295136295140%_))
             (_%table295153%_ _%table295143%_))
        (##structure gxc#::collect-runtime-refs::t _%table295153%_))))
  (define gxc#__make-::collect-runtime-refs__@
    (letrec ((_g295422_
              (lambda (_g295423_
                       #!optional
                       (_g295425_ '#!missing-argument)
                       #!rest
                       _g295424_)
                (if (##vector? _g295423_)
                    (let _g295426_ ((_g295428_ _g295425_) (_g295429_ #f))
                      (cond ((##not (##pair? _g295428_))
                             (##apply gxc#__make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g295425_))
                            ((##keyword? (##car _g295428_))
                             (let _g295427_ ((_g295428_ _g295428_)
                                             (_g295421_ absent-value))
                               (if (##pair? _g295428_)
                                   (let ((_g295430_ (##car _g295428_))
                                         (_g295431_ (##cdr _g295428_)))
                                     (cond ((##not (##pair? _g295431_))
                                            (##apply keyword-dispatch
                                                     _g295423_
                                                     _g295422_
                                                     _g295425_))
                                           ((and (##eq? _g295430_ 'table:)
                                                 (##eq? _g295421_
                                                        absent-value))
                                            (_g295427_
                                             (##cdr _g295431_)
                                             (##car _g295431_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295423_
                                                     _g295422_
                                                     _g295425_))))
                                   (if _g295429_
                                       (begin
                                         (##set-cdr! _g295429_ '())
                                         (##apply gxc#__make-::collect-runtime-refs__%
                                                  #f
                                                  _g295421_
                                                  _g295425_))
                                       (gxc#__make-::collect-runtime-refs__%
                                        #f
                                        _g295421_)))))
                            ((or (##eq? (##car _g295428_) '#!key)
                                 (##eq? (##car _g295428_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295423_
                                      _g295422_
                                      _g295425_))
                            (else (_g295426_ (##cdr _g295428_) _g295428_))))
                    (##apply gxc#__make-::collect-runtime-refs__%
                             _g295423_
                             (symbolic-table-ref
                              _g295423_
                              'table:
                              absent-value)
                             (if (##eq? _g295425_ '#!missing-argument)
                                 _g295424_
                                 (##cons _g295425_ _g295424_)))))))
      _g295422_))
  (define gxc#__make-::collect-runtime-refs
    (lambda _%$%args295137295175%_
      (gxc#__make-::collect-runtime-refs__@
       '#(table:)
       _%$%args295137295175%_)))
  (define gxc#make-::collect-runtime-refs__%
    (lambda (_%@@keywords295096%_ _%$%table295093295097%_)
      (let* ((_%table295100%_
              (if (eq? _%$%table295093295097%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295093295097%_))
             (_%table295110%_
              (let ((_g295348_ _%table295100%_))
                (if (##structure-direct-instance-of? _g295348_ 'HashTable::t)
                    _g295348_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g295348_))))))
        (gxc#__make-::collect-runtime-refs__% '#f _%table295110%_))))
  (define gxc#make-::collect-runtime-refs__@
    (letrec ((_g295433_
              (lambda (_g295434_
                       #!optional
                       (_g295436_ '#!missing-argument)
                       #!rest
                       _g295435_)
                (if (##vector? _g295434_)
                    (let _g295437_ ((_g295439_ _g295436_) (_g295440_ #f))
                      (cond ((##not (##pair? _g295439_))
                             (##apply gxc#make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g295436_))
                            ((##keyword? (##car _g295439_))
                             (let _g295438_ ((_g295439_ _g295439_)
                                             (_g295432_ absent-value))
                               (if (##pair? _g295439_)
                                   (let ((_g295441_ (##car _g295439_))
                                         (_g295442_ (##cdr _g295439_)))
                                     (cond ((##not (##pair? _g295442_))
                                            (##apply keyword-dispatch
                                                     _g295434_
                                                     _g295433_
                                                     _g295436_))
                                           ((and (##eq? _g295441_ 'table:)
                                                 (##eq? _g295432_
                                                        absent-value))
                                            (_g295438_
                                             (##cdr _g295442_)
                                             (##car _g295442_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295434_
                                                     _g295433_
                                                     _g295436_))))
                                   (if _g295440_
                                       (begin
                                         (##set-cdr! _g295440_ '())
                                         (##apply gxc#make-::collect-runtime-refs__%
                                                  #f
                                                  _g295432_
                                                  _g295436_))
                                       (gxc#make-::collect-runtime-refs__%
                                        #f
                                        _g295432_)))))
                            ((or (##eq? (##car _g295439_) '#!key)
                                 (##eq? (##car _g295439_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295434_
                                      _g295433_
                                      _g295436_))
                            (else (_g295437_ (##cdr _g295439_) _g295439_))))
                    (##apply gxc#make-::collect-runtime-refs__%
                             _g295434_
                             (symbolic-table-ref
                              _g295434_
                              'table:
                              absent-value)
                             (if (##eq? _g295436_ '#!missing-argument)
                                 _g295435_
                                 (##cons _g295436_ _g295435_)))))))
      _g295433_))
  (define gxc#make-::collect-runtime-refs
    (lambda _%$%args295094295132%_
      (gxc#make-::collect-runtime-refs__@ '#(table:) _%$%args295094295132%_)))
  (define gxc#__::collect-runtime-refs-table-set!
    (lambda (_%$obj295067%_ _%table295068%_)
      (let* ((_%$obj295077%_ _%$obj295067%_) (_%table295082%_ _%table295068%_))
        (##unchecked-structure-set!
         _%$obj295077%_
         _%table295082%_
         '1
         '#f
         '#f))))
  (define gxc#::collect-runtime-refs-table-set!
    (lambda (_%$obj295037%_ _%table295039%_)
      (let* ((_%$obj295052%_
              (let ((_%val295049%_ _%$obj295037%_))
                (if (##structure-direct-instance-of?
                     _%val295049%_
                     'gxc#::collect-runtime-refs::t)
                    _%val295049%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-xform
                         'contract:
                         '(::collect-runtime-refs? val)
                         'value:
                         _%val295049%_))
                      '#!void))))
             (_%table295057%_
              (let ((_g295349_ _%table295039%_))
                (if (##structure-direct-instance-of? _g295349_ 'HashTable::t)
                    _g295349_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g295349_))))))
        (gxc#__::collect-runtime-refs-table-set!
         _%$obj295052%_
         _%table295057%_))))
  (define gxc#::collect-runtime-refs-bind-methods!
    (let ((__tmp295443
           (lambda ()
             (force gxc#::collect-expression-refs-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#ref
                gxc#collect-runtime-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#set!
                gxc#collect-runtime-refs-setq%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-runtime-refs::t)))))
      (##fast-call make-atomic-promise __tmp295443)))
  (define gxc#__apply-collect-runtime-refs__%
    (lambda (_%@@keywords294981%_ _%$%table294978294982%_ _%stx294983%_)
      (let* ((_%table294985%_
              (if (eq? _%$%table294978294982%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table294978294982%_))
             (_%table294995%_ _%table294985%_))
        (force gxc#::collect-runtime-refs-bind-methods!)
        (let* ((_%self295018%_
                (let* ((_%table295007%_ _%table294995%_)
                       (_%table295011%_ _%table295007%_))
                  (gxc#__make-::collect-runtime-refs__% '#f _%table295011%_)))
               (__tmp295444
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295018%_
                     _%stx294983%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp295444
           gxc#current-compile-method
           _%self295018%_)))))
  (define gxc#__apply-collect-runtime-refs__@
    (letrec ((_g295446_
              (lambda (_g295447_
                       #!optional
                       (_g295449_ '#!missing-argument)
                       #!rest
                       _g295448_)
                (if (##vector? _g295447_)
                    (let _g295450_ ((_g295452_ _g295449_) (_g295453_ #f))
                      (cond ((##not (##pair? _g295452_))
                             (##apply gxc#__apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g295449_))
                            ((##keyword? (##car _g295452_))
                             (let _g295451_ ((_g295452_ _g295452_)
                                             (_g295445_ absent-value))
                               (if (##pair? _g295452_)
                                   (let ((_g295454_ (##car _g295452_))
                                         (_g295455_ (##cdr _g295452_)))
                                     (cond ((##not (##pair? _g295455_))
                                            (##apply keyword-dispatch
                                                     _g295447_
                                                     _g295446_
                                                     _g295449_))
                                           ((and (##eq? _g295454_ 'table:)
                                                 (##eq? _g295445_
                                                        absent-value))
                                            (_g295451_
                                             (##cdr _g295455_)
                                             (##car _g295455_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295447_
                                                     _g295446_
                                                     _g295449_))))
                                   (if _g295453_
                                       (begin
                                         (##set-cdr! _g295453_ '())
                                         (##apply gxc#__apply-collect-runtime-refs__%
                                                  #f
                                                  _g295445_
                                                  _g295449_))
                                       (gxc#__apply-collect-runtime-refs__%
                                        #f
                                        _g295445_)))))
                            ((or (##eq? (##car _g295452_) '#!key)
                                 (##eq? (##car _g295452_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295447_
                                      _g295446_
                                      _g295449_))
                            (else (_g295450_ (##cdr _g295452_) _g295452_))))
                    (##apply gxc#__apply-collect-runtime-refs__%
                             _g295447_
                             (symbolic-table-ref
                              _g295447_
                              'table:
                              absent-value)
                             (if (##eq? _g295449_ '#!missing-argument)
                                 _g295448_
                                 (##cons _g295449_ _g295448_)))))))
      _g295446_))
  (define gxc#__apply-collect-runtime-refs
    (lambda _%$%args294979295033%_
      (gxc#__apply-collect-runtime-refs__@ '#(table:) _%$%args294979295033%_)))
  (define gxc#apply-collect-runtime-refs__%
    (lambda (_%@@keywords294937%_ _%$%table294934294938%_ _%stx294939%_)
      (let* ((_%table294942%_
              (if (eq? _%$%table294934294938%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table294934294938%_))
             (_%table294952%_
              (let ((_g295350_ _%table294942%_))
                (if (##structure-direct-instance-of? _g295350_ 'HashTable::t)
                    _g295350_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g295350_))))))
        (gxc#__apply-collect-runtime-refs__%
         '#f
         _%table294952%_
         _%stx294939%_))))
  (define gxc#apply-collect-runtime-refs__@
    (letrec ((_g295457_
              (lambda (_g295458_
                       #!optional
                       (_g295460_ '#!missing-argument)
                       #!rest
                       _g295459_)
                (if (##vector? _g295458_)
                    (let _g295461_ ((_g295463_ _g295460_) (_g295464_ #f))
                      (cond ((##not (##pair? _g295463_))
                             (##apply gxc#apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g295460_))
                            ((##keyword? (##car _g295463_))
                             (let _g295462_ ((_g295463_ _g295463_)
                                             (_g295456_ absent-value))
                               (if (##pair? _g295463_)
                                   (let ((_g295465_ (##car _g295463_))
                                         (_g295466_ (##cdr _g295463_)))
                                     (cond ((##not (##pair? _g295466_))
                                            (##apply keyword-dispatch
                                                     _g295458_
                                                     _g295457_
                                                     _g295460_))
                                           ((and (##eq? _g295465_ 'table:)
                                                 (##eq? _g295456_
                                                        absent-value))
                                            (_g295462_
                                             (##cdr _g295466_)
                                             (##car _g295466_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g295458_
                                                     _g295457_
                                                     _g295460_))))
                                   (if _g295464_
                                       (begin
                                         (##set-cdr! _g295464_ '())
                                         (##apply gxc#apply-collect-runtime-refs__%
                                                  #f
                                                  _g295456_
                                                  _g295460_))
                                       (gxc#apply-collect-runtime-refs__%
                                        #f
                                        _g295456_)))))
                            ((or (##eq? (##car _g295463_) '#!key)
                                 (##eq? (##car _g295463_) '#!rest))
                             (##apply keyword-dispatch
                                      _g295458_
                                      _g295457_
                                      _g295460_))
                            (else (_g295461_ (##cdr _g295463_) _g295463_))))
                    (##apply gxc#apply-collect-runtime-refs__%
                             _g295458_
                             (symbolic-table-ref
                              _g295458_
                              'table:
                              absent-value)
                             (if (##eq? _g295460_ '#!missing-argument)
                                 _g295459_
                                 (##cons _g295460_ _g295459_)))))))
      _g295457_))
  (define gxc#apply-collect-runtime-refs
    (lambda _%$%args294935294974%_
      (gxc#apply-collect-runtime-refs__@ '#(table:) _%$%args294935294974%_)))
  (define gxc#collect-declared-type!
    (lambda (_%id294815%_ _%bind294816%_)
      (let ((_%$%_294817294819%_
             (##structure-instance-of? _%bind294816%_ 'gx#runtime-binding::t)))
        (if _%$%_294817294819%_
            (let* ((_%_294821%_ _%$%_294817294819%_)
                   (_%$%_294822294824%_
                    (not (if (##structure-ref
                              _%bind294816%_
                              '4
                              gx#binding::t
                              '#f)
                             (let ((__tmp295467
                                    (##structure-ref
                                     _%bind294816%_
                                     '4
                                     gx#binding::t
                                     '#f)))
                               (##fast-call pgetq__0 'formal: __tmp295467))
                             '#f))))
              (if _%$%_294822294824%_
                  (let* ((_%_294826%_ _%$%_294822294824%_)
                         (_%$%meta294827294829%_
                          (##structure-ref
                           _%bind294816%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%meta294827294829%_
                        (let* ((_%meta294831%_ _%$%meta294827294829%_)
                               (_%$%_294832294834%_
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%meta294831%_
                                   ':type))))
                          (if _%$%_294832294834%_
                              (let* ((_%_294836%_ _%$%_294832294834%_)
                                     (_%key294839%_
                                      (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id294815%_)))
                                     (_%table294841%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#current-compile-local-type))))
                                (if (let* ((_%h294862%_ _%table294841%_)
                                           (_%key294865%_ _%key294839%_))
                                      (if (##structure-instance-of?
                                           _%h294862%_
                                           'Table::template::t)
                                          (let ((_%key294886%_
                                                 (let ((_%owner294878%_
                                                        _%h294862%_)
                                                       (_%candidate294880%_
                                                        _%key294865%_))
                                                   ((let* ((_%obj294883%_
                                                            _%owner294878%_)
                                                           (__method295351
                                                            (let ()
                                                              (##fast-call
                                                               method-ref
                                                               _%obj294883%_
                                                               '|[:0:]#Table::check-argument-0|))))
                                                      (if __method295351
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (__method295351
                                                             _%obj294883%_))
                                                          (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%obj294883%_
                             '|[:0:]#Table::check-argument-0|))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%candidate294880%_))))
                                            (##fast-call
                                             __hash-get
                                             _%h294862%_
                                             _%key294886%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/compiler/optimize-xform
                                               'contract:
                                               '(Table::template? h)
                                               'value:
                                               _%h294862%_))
                                            '#!void)))
                                    '#!void
                                    (let* ((_%h294893%_ _%table294841%_)
                                           (_%key294896%_ _%key294839%_)
                                           (_%value294899%_
                                            (let ()
                                              (##fast-call
                                               gxc#optimizer-admit-type
                                               _%id294815%_
                                               _%meta294831%_))))
                                      (if (##structure-instance-of?
                                           _%h294893%_
                                           'Table::template::t)
                                          (let* ((_%key294921%_
                                                  (let ((_%owner294913%_
                                                         _%h294893%_)
                                                        (_%candidate294915%_
                                                         _%key294896%_))
                                                    ((let* ((_%obj294918%_
                                                             _%owner294913%_)
                                                            (__method295352
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj294918%_
                                                                '|[:0:]#Table::check-argument-0|))))
                                                       (if __method295352
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method295352
                                                              _%obj294918%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj294918%_
                              '|[:0:]#Table::check-argument-0|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate294915%_)))
                                                 (_%value294931%_
                                                  (let ((_%owner294923%_
                                                         _%h294893%_)
                                                        (_%candidate294925%_
                                                         _%value294899%_))
                                                    ((let* ((_%obj294928%_
                                                             _%owner294923%_)
                                                            (__method295353
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj294928%_
                                                                '|[:0:]#Table::check-argument-1|))))
                                                       (if __method295353
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method295353
                                                              _%obj294928%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj294928%_
                              '|[:0:]#Table::check-argument-1|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate294925%_))))
                                            (##fast-call
                                             __hash-put!
                                             _%h294893%_
                                             _%key294921%_
                                             _%value294931%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/compiler/optimize-xform
                                               'contract:
                                               '(Table::template? h)
                                               'value:
                                               _%h294893%_))
                                            '#!void)))))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#collect-declared-reference%
    (lambda (_%self294763%_ _%stx294764%_)
      (let* ((_%$%g294766294779%_
              (lambda (_%$%g294767294776%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294767294776%_))))
             (_%$%g294765294812%_
              (lambda (_%$%g294767294782%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294767294782%_))
                    (let ((_%$%e294769294784%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294767294782%_))))
                      (let ((_%$%hd294770294787%_ (##car _%$%e294769294784%_))
                            (_%$%tl294771294789%_ (##cdr _%$%e294769294784%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294771294789%_))
                            (let ((_%$%e294772294792%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294771294789%_))))
                              (let ((_%$%hd294773294795%_
                                     (##car _%$%e294772294792%_))
                                    (_%$%tl294774294797%_
                                     (##cdr _%$%e294772294792%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294774294797%_))
                                    (gxc#collect-declared-type!
                                     _%$%hd294773294795%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-resolve-identifier
                                        _%$%hd294773294795%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294766294779%_
                                       _%$%g294767294782%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294766294779%_ _%$%g294767294782%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294766294779%_ _%$%g294767294782%_))))))
        (declare (not safe))
        (_%$%g294765294812%_ _%stx294764%_))))
  (define gxc#__expression-subst-ref%
    (lambda (_%self294692%_ _%stx294693%_)
      (let* ((_%self294702%_ _%self294692%_)
             (_%$%g294714294727%_
              (lambda (_%$%g294715294724%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294715294724%_))))
             (_%$%g294713294760%_
              (lambda (_%$%g294715294730%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294715294730%_))
                    (let ((_%$%e294717294732%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294715294730%_))))
                      (let ((_%$%hd294718294735%_ (##car _%$%e294717294732%_))
                            (_%$%tl294719294737%_ (##cdr _%$%e294717294732%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294719294737%_))
                            (let ((_%$%e294720294740%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294719294737%_))))
                              (let ((_%$%hd294721294743%_
                                     (##car _%$%e294720294740%_))
                                    (_%$%tl294722294745%_
                                     (##cdr _%$%e294720294740%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294722294745%_))
                                    (if (let ((__tmp295468
                                               (##unchecked-structure-ref
                                                _%self294702%_
                                                '1
                                                '#f
                                                '#f)))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%hd294721294743%_
                                           __tmp295468))
                                        (let ((__tmp295469
                                               (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self294702%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))))
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp295469
                                           _%stx294693%_))
                                        _%stx294693%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294714294727%_
                                       _%$%g294715294730%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294714294727%_ _%$%g294715294730%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294714294727%_ _%$%g294715294730%_))))))
        (declare (not safe))
        (_%$%g294713294760%_ _%stx294693%_))))
  (define gxc#expression-subst-ref%
    (lambda (_%self294670%_ _%stx294671%_)
      (let ((_%self294680%_ _%self294670%_))
        (gxc#__expression-subst-ref% _%self294680%_ _%stx294671%_))))
  (define gxc#__expression-subst*-ref%
    (lambda (_%self294591%_ _%stx294592%_)
      (let* ((_%self294601%_ _%self294591%_)
             (_%$%g294613294626%_
              (lambda (_%$%g294614294623%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294614294623%_))))
             (_%$%g294612294667%_
              (lambda (_%$%g294614294629%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294614294629%_))
                    (let ((_%$%e294616294631%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294614294629%_))))
                      (let ((_%$%hd294617294634%_ (##car _%$%e294616294631%_))
                            (_%$%tl294618294636%_ (##cdr _%$%e294616294631%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294618294636%_))
                            (let ((_%$%e294619294639%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294618294636%_))))
                              (let ((_%$%hd294620294642%_
                                     (##car _%$%e294619294639%_))
                                    (_%$%tl294621294644%_
                                     (##cdr _%$%e294619294639%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294621294644%_))
                                    (let ((_%$e294661%_
                                           (let ((__tmp295471
                                                  (lambda (_%sub294659%_)
                                                    (let ((__tmp295472
                                                           (car _%sub294659%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd294620294642%_
                                                       __tmp295472))))
                                                 (__tmp295470
                                                  (##unchecked-structure-ref
                                                   _%self294601%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp295471
                                              __tmp295470))))
                                      (if _%$e294661%_
                                          (let* ((_%sub294664%_ _%$e294661%_)
                                                 (__tmp295473
                                                  (cons '%#ref
                                                        (cons (cdr _%sub294664%_)
                                                              '()))))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp295473
                                             _%stx294592%_))
                                          _%stx294592%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294613294626%_
                                       _%$%g294614294629%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294613294626%_ _%$%g294614294629%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294613294626%_ _%$%g294614294629%_))))))
        (declare (not safe))
        (_%$%g294612294667%_ _%stx294592%_))))
  (define gxc#expression-subst*-ref%
    (lambda (_%self294569%_ _%stx294570%_)
      (let ((_%self294579%_ _%self294569%_))
        (gxc#__expression-subst*-ref% _%self294579%_ _%stx294570%_))))
  (define gxc#__expression-subst-setq%
    (lambda (_%self294479%_ _%stx294480%_)
      (let* ((_%self294489%_ _%self294479%_)
             (_%$%g294501294518%_
              (lambda (_%$%g294502294515%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294502294515%_))))
             (_%$%g294500294566%_
              (lambda (_%$%g294502294521%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294502294521%_))
                    (let ((_%$%e294505294523%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294502294521%_))))
                      (let ((_%$%hd294506294526%_ (##car _%$%e294505294523%_))
                            (_%$%tl294507294528%_ (##cdr _%$%e294505294523%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294507294528%_))
                            (let ((_%$%e294508294531%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294507294528%_))))
                              (let ((_%$%hd294509294534%_
                                     (##car _%$%e294508294531%_))
                                    (_%$%tl294510294536%_
                                     (##cdr _%$%e294508294531%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294510294536%_))
                                    (let ((_%$%e294511294539%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294510294536%_))))
                                      (let ((_%$%hd294512294542%_
                                             (##car _%$%e294511294539%_))
                                            (_%$%tl294513294544%_
                                             (##cdr _%$%e294511294539%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294513294544%_))
                                            (let ((_%new-expr294563%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self294489%_
                                                      _%$%hd294512294542%_)))
                                                  (_%new-xid294564%_
                                                   (if (let ((__tmp295474
                                                              (##unchecked-structure-ref
                                                               _%self294489%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (##fast-call
                                                          gxc#compile-free-identifier=?
                                                          _%$%hd294509294534%_
                                                          __tmp295474))
                                                       (##unchecked-structure-ref
                                                        _%self294489%_
                                                        '2
                                                        '#f
                                                        '#f)
                                                       _%$%hd294509294534%_)))
                                              (let ((__tmp295475
                                                     (cons '%#set!
                                                           (cons _%new-xid294564%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr294563%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp295475
                                                 _%stx294480%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294501294518%_
                                               _%$%g294502294521%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294501294518%_
                                       _%$%g294502294521%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294501294518%_ _%$%g294502294521%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294501294518%_ _%$%g294502294521%_))))))
        (declare (not safe))
        (_%$%g294500294566%_ _%stx294480%_))))
  (define gxc#expression-subst-setq%
    (lambda (_%self294457%_ _%stx294458%_)
      (let ((_%self294467%_ _%self294457%_))
        (gxc#__expression-subst-setq% _%self294467%_ _%stx294458%_))))
  (define gxc#__expression-subst*-setq%
    (lambda (_%self294361%_ _%stx294362%_)
      (let* ((_%self294371%_ _%self294361%_)
             (_%$%g294383294400%_
              (lambda (_%$%g294384294397%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294384294397%_))))
             (_%$%g294382294454%_
              (lambda (_%$%g294384294403%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294384294403%_))
                    (let ((_%$%e294387294405%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294384294403%_))))
                      (let ((_%$%hd294388294408%_ (##car _%$%e294387294405%_))
                            (_%$%tl294389294410%_ (##cdr _%$%e294387294405%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294389294410%_))
                            (let ((_%$%e294390294413%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294389294410%_))))
                              (let ((_%$%hd294391294416%_
                                     (##car _%$%e294390294413%_))
                                    (_%$%tl294392294418%_
                                     (##cdr _%$%e294390294413%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294392294418%_))
                                    (let ((_%$%e294393294421%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294392294418%_))))
                                      (let ((_%$%hd294394294424%_
                                             (##car _%$%e294393294421%_))
                                            (_%$%tl294395294426%_
                                             (##cdr _%$%e294393294421%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294395294426%_))
                                            (let ((_%new-expr294451%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self294371%_
                                                      _%$%hd294394294424%_)))
                                                  (_%new-xid294452%_
                                                   (let ((_%$e294447%_
                                                          (let ((__tmp295477
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%sub294445%_)
                           (let ((__tmp295478 (car _%sub294445%_)))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%hd294391294416%_
                              __tmp295478))))
                        (__tmp295476
                         (##unchecked-structure-ref
                          _%self294371%_
                          '1
                          '#f
                          '#f)))
                    (##fast-call find __tmp295477 __tmp295476))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e294447%_
                                                         (cdr _%$e294447%_)
                                                         _%$%hd294391294416%_))))
                                              (let ((__tmp295479
                                                     (cons '%#set!
                                                           (cons _%new-xid294452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr294451%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp295479
                                                 _%stx294362%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294383294400%_
                                               _%$%g294384294403%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294383294400%_
                                       _%$%g294384294403%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294383294400%_ _%$%g294384294403%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294383294400%_ _%$%g294384294403%_))))))
        (declare (not safe))
        (_%$%g294382294454%_ _%stx294362%_))))
  (define gxc#expression-subst*-setq%
    (lambda (_%self294339%_ _%stx294340%_)
      (let ((_%self294349%_ _%self294339%_))
        (gxc#__expression-subst*-setq% _%self294349%_ _%stx294340%_))))
  (define gxc#__inline-subst-ref%
    (lambda (_%self294260%_ _%stx294261%_)
      (let* ((_%self294270%_ _%self294260%_)
             (_%$%g294282294295%_
              (lambda (_%$%g294283294292%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294283294292%_))))
             (_%$%g294281294336%_
              (lambda (_%$%g294283294298%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294283294298%_))
                    (let ((_%$%e294285294300%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294283294298%_))))
                      (let ((_%$%hd294286294303%_ (##car _%$%e294285294300%_))
                            (_%$%tl294287294305%_ (##cdr _%$%e294285294300%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294287294305%_))
                            (let ((_%$%e294288294308%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294287294305%_))))
                              (let ((_%$%hd294289294311%_
                                     (##car _%$%e294288294308%_))
                                    (_%$%tl294290294313%_
                                     (##cdr _%$%e294288294308%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294290294313%_))
                                    (let ((_%$e294330%_
                                           (let ((__tmp295481
                                                  (lambda (_%sub294328%_)
                                                    (let ((__tmp295482
                                                           (car _%sub294328%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd294289294311%_
                                                       __tmp295482))))
                                                 (__tmp295480
                                                  (##unchecked-structure-ref
                                                   _%self294270%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp295481
                                              __tmp295480))))
                                      (if _%$e294330%_
                                          (let* ((_%sub294333%_ _%$e294330%_)
                                                 (__tmp295483
                                                  (cdr _%sub294333%_)))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp295483
                                             _%stx294261%_))
                                          _%stx294261%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294282294295%_
                                       _%$%g294283294298%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294282294295%_ _%$%g294283294298%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294282294295%_ _%$%g294283294298%_))))))
        (declare (not safe))
        (_%$%g294281294336%_ _%stx294261%_))))
  (define gxc#inline-subst-ref%
    (lambda (_%self294238%_ _%stx294239%_)
      (let ((_%self294248%_ _%self294238%_))
        (gxc#__inline-subst-ref% _%self294248%_ _%stx294239%_))))
  (define gxc#__inline-subst-setq%
    (lambda (_%self294149%_ _%stx294150%_)
      (let* ((_%self294159%_ _%self294149%_)
             (_%$%g294171294188%_
              (lambda (_%$%g294172294185%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294172294185%_))))
             (_%$%g294170294235%_
              (lambda (_%$%g294172294191%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294172294191%_))
                    (let ((_%$%e294175294193%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294172294191%_))))
                      (let ((_%$%hd294176294196%_ (##car _%$%e294175294193%_))
                            (_%$%tl294177294198%_ (##cdr _%$%e294175294193%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294177294198%_))
                            (let ((_%$%e294178294201%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294177294198%_))))
                              (let ((_%$%hd294179294204%_
                                     (##car _%$%e294178294201%_))
                                    (_%$%tl294180294206%_
                                     (##cdr _%$%e294178294201%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294180294206%_))
                                    (let ((_%$%e294181294209%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294180294206%_))))
                                      (let ((_%$%hd294182294212%_
                                             (##car _%$%e294181294209%_))
                                            (_%$%tl294183294214%_
                                             (##cdr _%$%e294181294209%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294183294214%_))
                                            (if (let ((__tmp295485
                                                       (lambda (_%sub294233%_)
                                                         (let ((__tmp295486
                                                                (car _%sub294233%_)))
                                                           (##fast-call
                                                            gxc#compile-free-identifier=?
                                                            _%$%hd294179294204%_
                                                            __tmp295486))))
                                                      (__tmp295484
                                                       (##unchecked-structure-ref
                                                        _%self294159%_
                                                        '1
                                                        '#f
                                                        '#f)))
                                                  (##fast-call
                                                   find
                                                   __tmp295485
                                                   __tmp295484))
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#raise-compile-error
                                                   '"mutating inline substitution"
                                                   _%stx294150%_
                                                   _%$%hd294179294204%_))
                                                (let ((__tmp295487
                                                       (cons '%#set!
                                                             (cons _%$%hd294179294204%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self294159%_
                                    _%$%hd294182294212%_))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#xform-wrap-source
                                                   __tmp295487
                                                   _%stx294150%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294171294188%_
                                               _%$%g294172294191%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294171294188%_
                                       _%$%g294172294191%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294171294188%_ _%$%g294172294191%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294171294188%_ _%$%g294172294191%_))))))
        (declare (not safe))
        (_%$%g294170294235%_ _%stx294150%_))))
  (define gxc#inline-subst-setq%
    (lambda (_%self294127%_ _%stx294128%_)
      (let ((_%self294137%_ _%self294127%_))
        (gxc#__inline-subst-setq% _%self294137%_ _%stx294128%_))))
  (define gxc#__collect-runtime-refs-ref%
    (lambda (_%self293993%_ _%stx293994%_)
      (let* ((_%self294003%_ _%self293993%_)
             (_%$%g294015294028%_
              (lambda (_%$%g294016294025%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294016294025%_))))
             (_%$%g294014294124%_
              (lambda (_%$%g294016294031%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294016294031%_))
                    (let ((_%$%e294018294033%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294016294031%_))))
                      (let ((_%$%hd294019294036%_ (##car _%$%e294018294033%_))
                            (_%$%tl294020294038%_ (##cdr _%$%e294018294033%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294020294038%_))
                            (let ((_%$%e294021294041%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294020294038%_))))
                              (let ((_%$%hd294022294044%_
                                     (##car _%$%e294021294041%_))
                                    (_%$%tl294023294046%_
                                     (##cdr _%$%e294021294041%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294023294046%_))
                                    (let* ((_%eid294061%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%$%hd294022294044%_)))
                                           (_%h294072%_
                                            (##unchecked-structure-ref
                                             _%self294003%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%key294075%_ _%eid294061%_)
                                           (_%update294078%_ 1+)
                                           (_%default294081%_ '0)
                                           (_%key294106%_
                                            (let ((_%owner294098%_ _%h294072%_)
                                                  (_%candidate294100%_
                                                   _%key294075%_))
                                              _%candidate294100%_))
                                           (_%update294122%_
                                            (let ((_%owner294108%_ _%h294072%_)
                                                  (_%candidate294110%_
                                                   _%update294078%_))
                                              _%candidate294110%_)))
                                      (##fast-call
                                       __hash-update!__case1
                                       _%h294072%_
                                       _%key294106%_
                                       _%update294122%_
                                       _%default294081%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294015294028%_
                                       _%$%g294016294031%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294015294028%_ _%$%g294016294031%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294015294028%_ _%$%g294016294031%_))))))
        (declare (not safe))
        (_%$%g294014294124%_ _%stx293994%_))))
  (define gxc#collect-runtime-refs-ref%
    (lambda (_%self293971%_ _%stx293972%_)
      (let ((_%self293981%_ _%self293971%_))
        (gxc#__collect-runtime-refs-ref% _%self293981%_ _%stx293972%_))))
  (define gxc#__collect-runtime-refs-setq%
    (lambda (_%self293821%_ _%stx293822%_)
      (let* ((_%self293831%_ _%self293821%_)
             (_%$%g293843293860%_
              (lambda (_%$%g293844293857%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293844293857%_))))
             (_%$%g293842293968%_
              (lambda (_%$%g293844293863%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293844293863%_))
                    (let ((_%$%e293847293865%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293844293863%_))))
                      (let ((_%$%hd293848293868%_ (##car _%$%e293847293865%_))
                            (_%$%tl293849293870%_ (##cdr _%$%e293847293865%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl293849293870%_))
                            (let ((_%$%e293850293873%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl293849293870%_))))
                              (let ((_%$%hd293851293876%_
                                     (##car _%$%e293850293873%_))
                                    (_%$%tl293852293878%_
                                     (##cdr _%$%e293850293873%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl293852293878%_))
                                    (let ((_%$%e293853293881%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl293852293878%_))))
                                      (let ((_%$%hd293854293884%_
                                             (##car _%$%e293853293881%_))
                                            (_%$%tl293855293886%_
                                             (##cdr _%$%e293853293881%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl293855293886%_))
                                            (let ((_%eid293905%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#identifier-symbol
                                                      _%$%hd293851293876%_))))
                                              (let* ((_%h293916%_
                                                      (##unchecked-structure-ref
                                                       _%self293831%_
                                                       '1
                                                       '#f
                                                       '#f))
                                                     (_%key293919%_
                                                      _%eid293905%_)
                                                     (_%update293922%_ 1+)
                                                     (_%default293925%_ '0)
                                                     (_%key293950%_
                                                      (let ((_%owner293942%_
                                                             _%h293916%_)
                                                            (_%candidate293944%_
                                                             _%key293919%_))
                                                        _%candidate293944%_))
                                                     (_%update293966%_
                                                      (let ((_%owner293952%_
                                                             _%h293916%_)
                                                            (_%candidate293954%_
                                                             _%update293922%_))
                                                        _%candidate293954%_)))
                                                (##fast-call
                                                 __hash-update!__case1
                                                 _%h293916%_
                                                 _%key293950%_
                                                 _%update293966%_
                                                 _%default293925%_))
                                              (let ()
                                                (##fast-call
                                                 gxc#compile-e__1
                                                 _%self293831%_
                                                 _%$%hd293854293884%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g293843293860%_
                                               _%$%g293844293863%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g293843293860%_
                                       _%$%g293844293863%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293843293860%_ _%$%g293844293863%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293843293860%_ _%$%g293844293863%_))))))
        (declare (not safe))
        (_%$%g293842293968%_ _%stx293822%_))))
  (define gxc#collect-runtime-refs-setq%
    (lambda (_%self293799%_ _%stx293800%_)
      (let ((_%self293809%_ _%self293799%_))
        (gxc#__collect-runtime-refs-setq% _%self293809%_ _%stx293800%_))))
  (define gxc#find-body%
    (lambda (_%self293714%_ _%stx293715%_)
      (let* ((_%$%g293717293736%_
              (lambda (_%$%g293718293733%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293718293733%_))))
             (_%$%g293716293796%_
              (lambda (_%$%g293718293739%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293718293739%_))
                    (let ((_%$%e293720293741%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293718293739%_))))
                      (let ((_%$%hd293721293744%_ (##car _%$%e293720293741%_))
                            (_%$%tl293722293746%_ (##cdr _%$%e293720293741%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl293722293746%_))
                            (let ((_g295488_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl293722293746%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target293723293749%_
                                       (##values-ref _g295488_ 0))
                                      (_%$%tl293725293751%_
                                       (##values-ref _g295488_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl293725293751%_))
                                      (letrec ((_%$%loop293726293754%_
                                                (lambda (_%$%hd293724293757%_
                                                         _%$%expr293730293759%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd293724293757%_))
                                                      (let ((_%$%e293727293761%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd293724293757%_))))
                                                        (let ((_%$%lp-hd293728293764%_
                                                               (##car _%$%e293727293761%_))
                                                              (_%$%lp-tl293729293766%_
                                                               (##cdr _%$%e293727293761%_)))
                                                          (let ((__tmp295489
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd293728293764%_
                               _%$%expr293730293759%_)))
                    (declare (not safe))
                    (_%$%loop293726293754%_
                     _%$%lp-tl293729293766%_
                     __tmp295489))))
              (let ((_%$%expr293731293769%_ (reverse _%$%expr293730293759%_)))
                (let ((__tmp295492
                       (lambda (_%$%g293784293786%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self293714%_
                            _%$%g293784293786%_))))
                      (__tmp295490
                       (let ((__tmp295491
                              (lambda (_%$%g293788293791%_ _%$%g293789293793%_)
                                (cons _%$%g293788293791%_
                                      _%$%g293789293793%_))))
                         (##fast-call
                          foldr__0
                          __tmp295491
                          '()
                          _%$%expr293731293769%_))))
                  (##fast-call ormap__0 __tmp295492 __tmp295490)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop293726293754%_
                                           _%$%target293723293749%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g293717293736%_
                                         _%$%g293718293739%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293717293736%_ _%$%g293718293739%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293717293736%_ _%$%g293718293739%_))))))
        (declare (not safe))
        (_%$%g293716293796%_ _%stx293715%_))))
  (define gxc#find-begin-syntax%
    (lambda (_%self293710%_ _%stx293711%_)
      (let ((__tmp295494
             (lambda () (gxc#find-body% _%self293710%_ _%stx293711%_)))
            (__tmp295493
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp295494
         gx#current-expander-phi
         __tmp295493))))
  (define gxc#find-case-lambda%
    (lambda (_%self293603%_ _%stx293604%_)
      (let* ((_%$%g293606293631%_
              (lambda (_%$%g293607293628%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293607293628%_))))
             (_%$%g293605293707%_
              (lambda (_%$%g293607293634%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293607293634%_))
                    (let ((_%$%e293609293636%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293607293634%_))))
                      (let ((_%$%hd293610293639%_ (##car _%$%e293609293636%_))
                            (_%$%tl293611293641%_ (##cdr _%$%e293609293636%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl293611293641%_))
                            (let ((_g295495_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl293611293641%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target293612293644%_
                                       (##values-ref _g295495_ 0))
                                      (_%$%tl293614293646%_
                                       (##values-ref _g295495_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl293614293646%_))
                                      (letrec ((_%$%loop293615293649%_
                                                (lambda (_%$%hd293613293652%_
                                                         _%$%body293619293654%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd293613293652%_))
                                                      (let ((_%$%e293616293656%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd293613293652%_))))
                                                        (let ((_%$%lp-hd293617293659%_
                                                               (##car _%$%e293616293656%_))
                                                              (_%$%lp-tl293618293661%_
                                                               (##cdr _%$%e293616293656%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd293617293659%_))
                      (let ((_%$%e293621293664%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd293617293659%_))))
                        (let ((_%$%hd293622293667%_
                               (##car _%$%e293621293664%_))
                              (_%$%tl293623293669%_
                               (##cdr _%$%e293621293664%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl293623293669%_))
                              (let ((_%$%e293624293672%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl293623293669%_))))
                                (let ((_%$%hd293625293675%_
                                       (##car _%$%e293624293672%_))
                                      (_%$%tl293626293677%_
                                       (##cdr _%$%e293624293672%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl293626293677%_))
                                      (let ((__tmp295496
                                             (cons _%$%hd293625293675%_
                                                   _%$%body293619293654%_)))
                                        (declare (not safe))
                                        (_%$%loop293615293649%_
                                         _%$%lp-tl293618293661%_
                                         __tmp295496))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g293606293631%_
                                         _%$%g293607293634%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g293606293631%_ _%$%g293607293634%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g293606293631%_ _%$%g293607293634%_)))))
              (let ((_%$%body293620293680%_ (reverse _%$%body293619293654%_)))
                (let ((__tmp295499
                       (lambda (_%$%g293695293697%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self293603%_
                            _%$%g293695293697%_))))
                      (__tmp295497
                       (let ((__tmp295498
                              (lambda (_%$%g293699293702%_ _%$%g293700293704%_)
                                (cons _%$%g293699293702%_
                                      _%$%g293700293704%_))))
                         (##fast-call
                          foldr__0
                          __tmp295498
                          '()
                          _%$%body293620293680%_))))
                  (##fast-call ormap__0 __tmp295499 __tmp295497)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop293615293649%_
                                           _%$%target293612293644%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g293606293631%_
                                         _%$%g293607293634%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293606293631%_ _%$%g293607293634%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293606293631%_ _%$%g293607293634%_))))))
        (declare (not safe))
        (_%$%g293605293707%_ _%stx293604%_))))
  (define gxc#find-let-values%
    (lambda (_%self293457%_ _%stx293458%_)
      (let* ((_%$%g293460293495%_
              (lambda (_%$%g293461293492%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293461293492%_))))
             (_%$%g293459293600%_
              (lambda (_%$%g293461293498%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293461293498%_))
                    (let ((_%$%e293465293500%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293461293498%_))))
                      (let ((_%$%hd293466293503%_ (##car _%$%e293465293500%_))
                            (_%$%tl293467293505%_ (##cdr _%$%e293465293500%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl293467293505%_))
                            (let ((_%$%e293468293508%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl293467293505%_))))
                              (let ((_%$%hd293469293511%_
                                     (##car _%$%e293468293508%_))
                                    (_%$%tl293470293513%_
                                     (##cdr _%$%e293468293508%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd293469293511%_))
                                    (let ((_g295500_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd293469293511%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target293471293516%_
                                               (##values-ref _g295500_ 0))
                                              (_%$%tl293473293518%_
                                               (##values-ref _g295500_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl293473293518%_))
                                              (letrec ((_%$%loop293474293521%_
                                                        (lambda (_%$%hd293472293524%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr293478293526%_
                         _%$%bind293479293527%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd293472293524%_))
                      (let ((_%$%e293475293529%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd293472293524%_))))
                        (let ((_%$%lp-hd293476293532%_
                               (##car _%$%e293475293529%_))
                              (_%$%lp-tl293477293534%_
                               (##cdr _%$%e293475293529%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd293476293532%_))
                              (let ((_%$%e293482293537%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd293476293532%_))))
                                (let ((_%$%hd293483293540%_
                                       (##car _%$%e293482293537%_))
                                      (_%$%tl293484293542%_
                                       (##cdr _%$%e293482293537%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl293484293542%_))
                                      (let ((_%$%e293485293545%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl293484293542%_))))
                                        (let ((_%$%hd293486293548%_
                                               (##car _%$%e293485293545%_))
                                              (_%$%tl293487293550%_
                                               (##cdr _%$%e293485293545%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl293487293550%_))
                                              (let ((__tmp295502
                                                     (cons _%$%hd293486293548%_
                                                           _%$%expr293478293526%_))
                                                    (__tmp295501
                                                     (cons _%$%hd293483293540%_
                                                           _%$%bind293479293527%_)))
                                                (declare (not safe))
                                                (_%$%loop293474293521%_
                                                 _%$%lp-tl293477293534%_
                                                 __tmp295502
                                                 __tmp295501))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g293460293495%_
                                                 _%$%g293461293498%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g293460293495%_
                                         _%$%g293461293498%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g293460293495%_ _%$%g293461293498%_)))))
                      (let ((_%$%expr293480293553%_
                             (reverse _%$%expr293478293526%_))
                            (_%$%bind293481293554%_
                             (reverse _%$%bind293479293527%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl293470293513%_))
                            (let ((_%$%e293488293556%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl293470293513%_))))
                              (let ((_%$%hd293489293559%_
                                     (##car _%$%e293488293556%_))
                                    (_%$%tl293490293561%_
                                     (##cdr _%$%e293488293556%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl293490293561%_))
                                    (let ((_%$e293597%_
                                           (let ((__tmp295505
                                                  (lambda (_%$%g293585293587%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self293457%_
                                                       _%$%g293585293587%_))))
                                                 (__tmp295503
                                                  (let ((__tmp295504
                                                         (lambda (_%$%g293589293592%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g293590293594%_)
                   (cons _%$%g293589293592%_ _%$%g293590293594%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp295504
                                                     '()
                                                     _%$%expr293480293553%_))))
                                             (##fast-call
                                              ormap__0
                                              __tmp295505
                                              __tmp295503))))
                                      (if _%$e293597%_
                                          _%$e293597%_
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self293457%_
                                             _%$%hd293489293559%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g293460293495%_
                                       _%$%g293461293498%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293460293495%_ _%$%g293461293498%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop293474293521%_
                                                   _%$%target293471293516%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g293460293495%_
                                                 _%$%g293461293498%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g293460293495%_
                                       _%$%g293461293498%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293460293495%_ _%$%g293461293498%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293460293495%_ _%$%g293461293498%_))))))
        (declare (not safe))
        (_%$%g293459293600%_ _%stx293458%_))))
  (define gxc#__find-var-refs-ref%
    (lambda (_%self293382%_ _%stx293383%_)
      (let* ((_%self293392%_ _%self293382%_)
             (_%$%g293404293417%_
              (lambda (_%$%g293405293414%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293405293414%_))))
             (_%$%g293403293454%_
              (lambda (_%$%g293405293420%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293405293420%_))
                    (let ((_%$%e293407293422%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293405293420%_))))
                      (let ((_%$%hd293408293425%_ (##car _%$%e293407293422%_))
                            (_%$%tl293409293427%_ (##cdr _%$%e293407293422%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl293409293427%_))
                            (let ((_%$%e293410293430%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl293409293427%_))))
                              (let ((_%$%hd293411293433%_
                                     (##car _%$%e293410293430%_))
                                    (_%$%tl293412293435%_
                                     (##cdr _%$%e293410293430%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl293412293435%_))
                                    (let ((__tmp295507
                                           (lambda (_%$%g293449293451%_)
                                             (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%$%hd293411293433%_
                                                _%$%g293449293451%_))))
                                          (__tmp295506
                                           (##unchecked-structure-ref
                                            _%self293392%_
                                            '1
                                            '#f
                                            '#f)))
                                      (##fast-call
                                       find
                                       __tmp295507
                                       __tmp295506))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g293404293417%_
                                       _%$%g293405293420%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293404293417%_ _%$%g293405293420%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293404293417%_ _%$%g293405293420%_))))))
        (declare (not safe))
        (_%$%g293403293454%_ _%stx293383%_))))
  (define gxc#find-var-refs-ref%
    (lambda (_%self293360%_ _%stx293361%_)
      (let ((_%self293370%_ _%self293360%_))
        (gxc#__find-var-refs-ref% _%self293370%_ _%stx293361%_))))
  (define gxc#__find-var-refs-setq%
    (lambda (_%self293266%_ _%stx293267%_)
      (let* ((_%self293276%_ _%self293266%_)
             (_%$%g293288293305%_
              (lambda (_%$%g293289293302%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g293289293302%_))))
             (_%$%g293287293357%_
              (lambda (_%$%g293289293308%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g293289293308%_))
                    (let ((_%$%e293292293310%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g293289293308%_))))
                      (let ((_%$%hd293293293313%_ (##car _%$%e293292293310%_))
                            (_%$%tl293294293315%_ (##cdr _%$%e293292293310%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl293294293315%_))
                            (let ((_%$%e293295293318%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl293294293315%_))))
                              (let ((_%$%hd293296293321%_
                                     (##car _%$%e293295293318%_))
                                    (_%$%tl293297293323%_
                                     (##cdr _%$%e293295293318%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl293297293323%_))
                                    (let ((_%$%e293298293326%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl293297293323%_))))
                                      (let ((_%$%hd293299293329%_
                                             (##car _%$%e293298293326%_))
                                            (_%$%tl293300293331%_
                                             (##cdr _%$%e293298293326%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl293300293331%_))
                                            (let ((_%$e293354%_
                                                   (let ((__tmp295509
                                                          (lambda (_%$%g293349293351%_)
                                                            (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%hd293296293321%_
                                                               _%$%g293349293351%_))))
                                                         (__tmp295508
                                                          (##unchecked-structure-ref
                                                           _%self293276%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      find
                                                      __tmp295509
                                                      __tmp295508))))
                                              (if _%$e293354%_
                                                  _%$e293354%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self293276%_
                                                     _%$%hd293299293329%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g293288293305%_
                                               _%$%g293289293308%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g293288293305%_
                                       _%$%g293289293308%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g293288293305%_ _%$%g293289293308%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g293288293305%_ _%$%g293289293308%_))))))
        (declare (not safe))
        (_%$%g293287293357%_ _%stx293267%_))))
  (define gxc#find-var-refs-setq%
    (lambda (_%self293244%_ _%stx293245%_)
      (let ((_%self293254%_ _%self293244%_))
        (gxc#__find-var-refs-setq% _%self293254%_ _%stx293245%_)))))
