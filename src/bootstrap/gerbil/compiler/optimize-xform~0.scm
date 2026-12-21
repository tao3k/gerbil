(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::expression-subst::t
    (let ((__tmp296142 (list gxc#::basic-xform-expression::t))
          (__tmp296141 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst::t
       '::expression-subst
       __tmp296142
       '(id new-id)
       __tmp296141
       '#f)))
  (define gxc#::expression-subst?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst::t)))
  (define gxc#make-::expression-subst
    (lambda _%$args296115%_
      (##apply make-instance gxc#::expression-subst::t _%$args296115%_)))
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
    (let ((__tmp296143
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
      (##fast-call make-atomic-promise __tmp296143)))
  (define gxc#apply-expression-subst__%
    (lambda (_%@@keywords296083%_
             _%$%id296079296084%_
             _%$%new-id296080296085%_
             _%stx296086%_)
      (let* ((_%id296089%_
              (if (eq? _%$%id296079296084%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id296079296084%_))
             (_%new-id296091%_
              (if (eq? _%$%new-id296080296085%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'new-id:))
                  _%$%new-id296080296085%_)))
        (force gxc#::expression-subst-bind-methods!)
        (let* ((_%self296093%_
                (let ((__obj296125
                       (##structure gxc#::expression-subst::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj296125
                   _%id296089%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj296125
                   _%new-id296091%_
                   '2
                   '#f
                   '#f)
                  __obj296125))
               (__tmp296144
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self296093%_
                     _%stx296086%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp296144
           gxc#current-compile-method
           _%self296093%_)))))
  (define gxc#apply-expression-subst__@
    (letrec ((_g296147_
              (lambda (_g296148_
                       #!optional
                       (_g296150_ '#!missing-argument)
                       #!rest
                       _g296149_)
                (if (##vector? _g296148_)
                    (let _g296151_ ((_g296153_ _g296150_) (_g296154_ #f))
                      (cond ((##not (##pair? _g296153_))
                             (##apply gxc#apply-expression-subst__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g296150_))
                            ((##keyword? (##car _g296153_))
                             (let _g296152_ ((_g296153_ _g296153_)
                                             (_g296145_ absent-value)
                                             (_g296146_ absent-value))
                               (if (##pair? _g296153_)
                                   (let ((_g296155_ (##car _g296153_))
                                         (_g296156_ (##cdr _g296153_)))
                                     (cond ((##not (##pair? _g296156_))
                                            (##apply keyword-dispatch
                                                     _g296148_
                                                     _g296147_
                                                     _g296150_))
                                           ((and (##eq? _g296155_ 'id:)
                                                 (##eq? _g296145_
                                                        absent-value))
                                            (_g296152_
                                             (##cdr _g296156_)
                                             (##car _g296156_)
                                             _g296146_))
                                           ((and (##eq? _g296155_ 'new-id:)
                                                 (##eq? _g296146_
                                                        absent-value))
                                            (_g296152_
                                             (##cdr _g296156_)
                                             _g296145_
                                             (##car _g296156_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296148_
                                                     _g296147_
                                                     _g296150_))))
                                   (if _g296154_
                                       (begin
                                         (##set-cdr! _g296154_ '())
                                         (##apply gxc#apply-expression-subst__%
                                                  #f
                                                  _g296145_
                                                  _g296146_
                                                  _g296150_))
                                       (gxc#apply-expression-subst__%
                                        #f
                                        _g296145_
                                        _g296146_)))))
                            ((or (##eq? (##car _g296153_) '#!key)
                                 (##eq? (##car _g296153_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296148_
                                      _g296147_
                                      _g296150_))
                            (else (_g296151_ (##cdr _g296153_) _g296153_))))
                    (##apply gxc#apply-expression-subst__%
                             _g296148_
                             (symbolic-table-ref _g296148_ 'id: absent-value)
                             (symbolic-table-ref
                              _g296148_
                              'new-id:
                              absent-value)
                             (if (##eq? _g296150_ '#!missing-argument)
                                 _g296149_
                                 (##cons _g296150_ _g296149_)))))))
      _g296147_))
  (define gxc#apply-expression-subst
    (lambda _%$%args296081296111%_
      (gxc#apply-expression-subst__@ '#(id: new-id:) _%$%args296081296111%_)))
  (define gxc#::expression-subst*::t
    (let ((__tmp296158 (list gxc#::basic-xform-expression::t))
          (__tmp296157 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst*::t
       '::expression-subst*
       __tmp296158
       '(subst)
       __tmp296157
       '#f)))
  (define gxc#::expression-subst*?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst*::t)))
  (define gxc#make-::expression-subst*
    (lambda _%$args296075%_
      (##apply make-instance gxc#::expression-subst*::t _%$args296075%_)))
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
    (let ((__tmp296159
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
      (##fast-call make-atomic-promise __tmp296159)))
  (define gxc#apply-expression-subst*__%
    (lambda (_%@@keywords296047%_ _%$%subst296044296048%_ _%stx296049%_)
      (let ((_%subst296052%_
             (if (eq? _%$%subst296044296048%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst296044296048%_)))
        (force gxc#::expression-subst*-bind-methods!)
        (let* ((_%self296054%_
                (let ((__obj296127
                       (##structure gxc#::expression-subst*::t '#f)))
                  (##unchecked-structure-set!
                   __obj296127
                   _%subst296052%_
                   '1
                   '#f
                   '#f)
                  __obj296127))
               (__tmp296160
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self296054%_
                     _%stx296049%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp296160
           gxc#current-compile-method
           _%self296054%_)))))
  (define gxc#apply-expression-subst*__@
    (letrec ((_g296162_
              (lambda (_g296163_
                       #!optional
                       (_g296165_ '#!missing-argument)
                       #!rest
                       _g296164_)
                (if (##vector? _g296163_)
                    (let _g296166_ ((_g296168_ _g296165_) (_g296169_ #f))
                      (cond ((##not (##pair? _g296168_))
                             (##apply gxc#apply-expression-subst*__%
                                      #f
                                      absent-value
                                      _g296165_))
                            ((##keyword? (##car _g296168_))
                             (let _g296167_ ((_g296168_ _g296168_)
                                             (_g296161_ absent-value))
                               (if (##pair? _g296168_)
                                   (let ((_g296170_ (##car _g296168_))
                                         (_g296171_ (##cdr _g296168_)))
                                     (cond ((##not (##pair? _g296171_))
                                            (##apply keyword-dispatch
                                                     _g296163_
                                                     _g296162_
                                                     _g296165_))
                                           ((and (##eq? _g296170_ 'subst:)
                                                 (##eq? _g296161_
                                                        absent-value))
                                            (_g296167_
                                             (##cdr _g296171_)
                                             (##car _g296171_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296163_
                                                     _g296162_
                                                     _g296165_))))
                                   (if _g296169_
                                       (begin
                                         (##set-cdr! _g296169_ '())
                                         (##apply gxc#apply-expression-subst*__%
                                                  #f
                                                  _g296161_
                                                  _g296165_))
                                       (gxc#apply-expression-subst*__%
                                        #f
                                        _g296161_)))))
                            ((or (##eq? (##car _g296168_) '#!key)
                                 (##eq? (##car _g296168_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296163_
                                      _g296162_
                                      _g296165_))
                            (else (_g296166_ (##cdr _g296168_) _g296168_))))
                    (##apply gxc#apply-expression-subst*__%
                             _g296163_
                             (symbolic-table-ref
                              _g296163_
                              'subst:
                              absent-value)
                             (if (##eq? _g296165_ '#!missing-argument)
                                 _g296164_
                                 (##cons _g296165_ _g296164_)))))))
      _g296162_))
  (define gxc#apply-expression-subst*
    (lambda _%$%args296045296071%_
      (gxc#apply-expression-subst*__@ '#(subst:) _%$%args296045296071%_)))
  (define gxc#::inline-subst::t
    (let ((__tmp296173 (list gxc#::basic-xform-expression::t))
          (__tmp296172 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::inline-subst::t
       '::inline-subst
       __tmp296173
       '(subst)
       __tmp296172
       '#f)))
  (define gxc#::inline-subst?
    (let () (##fast-call __make-class-predicate gxc#::inline-subst::t)))
  (define gxc#make-::inline-subst
    (lambda _%$args296040%_
      (##apply make-instance gxc#::inline-subst::t _%$args296040%_)))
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
    (let ((__tmp296174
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
      (##fast-call make-atomic-promise __tmp296174)))
  (define gxc#apply-inline-subst__%
    (lambda (_%@@keywords296012%_ _%$%subst296009296013%_ _%stx296014%_)
      (let ((_%subst296017%_
             (if (eq? _%$%subst296009296013%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst296009296013%_)))
        (force gxc#::inline-subst-bind-methods!)
        (let* ((_%self296019%_
                (let ((__obj296129 (##structure gxc#::inline-subst::t '#f)))
                  (##unchecked-structure-set!
                   __obj296129
                   _%subst296017%_
                   '1
                   '#f
                   '#f)
                  __obj296129))
               (__tmp296175
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self296019%_
                     _%stx296014%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp296175
           gxc#current-compile-method
           _%self296019%_)))))
  (define gxc#apply-inline-subst__@
    (letrec ((_g296177_
              (lambda (_g296178_
                       #!optional
                       (_g296180_ '#!missing-argument)
                       #!rest
                       _g296179_)
                (if (##vector? _g296178_)
                    (let _g296181_ ((_g296183_ _g296180_) (_g296184_ #f))
                      (cond ((##not (##pair? _g296183_))
                             (##apply gxc#apply-inline-subst__%
                                      #f
                                      absent-value
                                      _g296180_))
                            ((##keyword? (##car _g296183_))
                             (let _g296182_ ((_g296183_ _g296183_)
                                             (_g296176_ absent-value))
                               (if (##pair? _g296183_)
                                   (let ((_g296185_ (##car _g296183_))
                                         (_g296186_ (##cdr _g296183_)))
                                     (cond ((##not (##pair? _g296186_))
                                            (##apply keyword-dispatch
                                                     _g296178_
                                                     _g296177_
                                                     _g296180_))
                                           ((and (##eq? _g296185_ 'subst:)
                                                 (##eq? _g296176_
                                                        absent-value))
                                            (_g296182_
                                             (##cdr _g296186_)
                                             (##car _g296186_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296178_
                                                     _g296177_
                                                     _g296180_))))
                                   (if _g296184_
                                       (begin
                                         (##set-cdr! _g296184_ '())
                                         (##apply gxc#apply-inline-subst__%
                                                  #f
                                                  _g296176_
                                                  _g296180_))
                                       (gxc#apply-inline-subst__%
                                        #f
                                        _g296176_)))))
                            ((or (##eq? (##car _g296183_) '#!key)
                                 (##eq? (##car _g296183_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296178_
                                      _g296177_
                                      _g296180_))
                            (else (_g296181_ (##cdr _g296183_) _g296183_))))
                    (##apply gxc#apply-inline-subst__%
                             _g296178_
                             (symbolic-table-ref
                              _g296178_
                              'subst:
                              absent-value)
                             (if (##eq? _g296180_ '#!missing-argument)
                                 _g296179_
                                 (##cons _g296180_ _g296179_)))))))
      _g296177_))
  (define gxc#apply-inline-subst
    (lambda _%$%args296010296036%_
      (gxc#apply-inline-subst__@ '#(subst:) _%$%args296010296036%_)))
  (define gxc#::find-expression::t
    (let ((__tmp296187 (list gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::find-expression::t
       '::find-expression
       __tmp296187
       '()
       '()
       '#f)))
  (define gxc#::find-expression?
    (let () (##fast-call __make-class-predicate gxc#::find-expression::t)))
  (define gxc#make-::find-expression
    (lambda _%$args296005%_
      (##apply make-instance gxc#::find-expression::t _%$args296005%_)))
  (define gxc#::find-expression-bind-methods!
    (let ((__tmp296188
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
      (##fast-call make-atomic-promise __tmp296188)))
  (define gxc#::find-code::t
    (let ((__tmp296189
           (list gxc#::find-expression::t gxc#::false-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::find-code::t
       '::find-code
       __tmp296189
       '()
       '()
       '#f)))
  (define gxc#::find-code?
    (let () (##fast-call __make-class-predicate gxc#::find-code::t)))
  (define gxc#make-::find-code
    (lambda _%$args296001%_
      (##apply make-instance gxc#::find-code::t _%$args296001%_)))
  (define gxc#::find-code-bind-methods!
    (let ((__tmp296190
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
      (##fast-call make-atomic-promise __tmp296190)))
  (define gxc#::find-var-refs::t
    (let ((__tmp296192 (list gxc#::find-code::t))
          (__tmp296191 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-var-refs::t
       '::find-var-refs
       __tmp296192
       '(ids)
       __tmp296191
       '#f)))
  (define gxc#::find-var-refs?
    (let () (##fast-call __make-class-predicate gxc#::find-var-refs::t)))
  (define gxc#make-::find-var-refs
    (lambda _%$args295997%_
      (##apply make-instance gxc#::find-var-refs::t _%$args295997%_)))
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
    (let ((__tmp296193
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
      (##fast-call make-atomic-promise __tmp296193)))
  (define gxc#apply-find-var-refs__%
    (lambda (_%@@keywords295969%_ _%$%ids295966295970%_ _%stx295971%_)
      (let ((_%ids295974%_
             (if (eq? _%$%ids295966295970%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'ids:))
                 _%$%ids295966295970%_)))
        (force gxc#::find-var-refs-bind-methods!)
        (let* ((_%self295976%_
                (let ((__obj296133 (##structure gxc#::find-var-refs::t '#f)))
                  (##unchecked-structure-set!
                   __obj296133
                   _%ids295974%_
                   '1
                   '#f
                   '#f)
                  __obj296133))
               (__tmp296194
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295976%_
                     _%stx295971%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp296194
           gxc#current-compile-method
           _%self295976%_)))))
  (define gxc#apply-find-var-refs__@
    (letrec ((_g296196_
              (lambda (_g296197_
                       #!optional
                       (_g296199_ '#!missing-argument)
                       #!rest
                       _g296198_)
                (if (##vector? _g296197_)
                    (let _g296200_ ((_g296202_ _g296199_) (_g296203_ #f))
                      (cond ((##not (##pair? _g296202_))
                             (##apply gxc#apply-find-var-refs__%
                                      #f
                                      absent-value
                                      _g296199_))
                            ((##keyword? (##car _g296202_))
                             (let _g296201_ ((_g296202_ _g296202_)
                                             (_g296195_ absent-value))
                               (if (##pair? _g296202_)
                                   (let ((_g296204_ (##car _g296202_))
                                         (_g296205_ (##cdr _g296202_)))
                                     (cond ((##not (##pair? _g296205_))
                                            (##apply keyword-dispatch
                                                     _g296197_
                                                     _g296196_
                                                     _g296199_))
                                           ((and (##eq? _g296204_ 'ids:)
                                                 (##eq? _g296195_
                                                        absent-value))
                                            (_g296201_
                                             (##cdr _g296205_)
                                             (##car _g296205_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296197_
                                                     _g296196_
                                                     _g296199_))))
                                   (if _g296203_
                                       (begin
                                         (##set-cdr! _g296203_ '())
                                         (##apply gxc#apply-find-var-refs__%
                                                  #f
                                                  _g296195_
                                                  _g296199_))
                                       (gxc#apply-find-var-refs__%
                                        #f
                                        _g296195_)))))
                            ((or (##eq? (##car _g296202_) '#!key)
                                 (##eq? (##car _g296202_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296197_
                                      _g296196_
                                      _g296199_))
                            (else (_g296200_ (##cdr _g296202_) _g296202_))))
                    (##apply gxc#apply-find-var-refs__%
                             _g296197_
                             (symbolic-table-ref _g296197_ 'ids: absent-value)
                             (if (##eq? _g296199_ '#!missing-argument)
                                 _g296198_
                                 (##cons _g296199_ _g296198_)))))))
      _g296196_))
  (define gxc#apply-find-var-refs
    (lambda _%$%args295967295993%_
      (gxc#apply-find-var-refs__@ '#(ids:) _%$%args295967295993%_)))
  (define gxc#::collect-runtime-refs::t
    (let ((__tmp296207 (list gxc#::collect-expression-refs::t))
          (__tmp296206 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-runtime-refs::t
       '::collect-runtime-refs
       __tmp296207
       '()
       __tmp296206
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
    (lambda (_%@@keywords295926%_ _%$%table295923295927%_)
      (let* ((_%table295930%_
              (if (eq? _%$%table295923295927%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295923295927%_))
             (_%table295940%_ _%table295930%_))
        (##structure gxc#::collect-runtime-refs::t _%table295940%_))))
  (define gxc#__make-::collect-runtime-refs__@
    (letrec ((_g296209_
              (lambda (_g296210_
                       #!optional
                       (_g296212_ '#!missing-argument)
                       #!rest
                       _g296211_)
                (if (##vector? _g296210_)
                    (let _g296213_ ((_g296215_ _g296212_) (_g296216_ #f))
                      (cond ((##not (##pair? _g296215_))
                             (##apply gxc#__make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g296212_))
                            ((##keyword? (##car _g296215_))
                             (let _g296214_ ((_g296215_ _g296215_)
                                             (_g296208_ absent-value))
                               (if (##pair? _g296215_)
                                   (let ((_g296217_ (##car _g296215_))
                                         (_g296218_ (##cdr _g296215_)))
                                     (cond ((##not (##pair? _g296218_))
                                            (##apply keyword-dispatch
                                                     _g296210_
                                                     _g296209_
                                                     _g296212_))
                                           ((and (##eq? _g296217_ 'table:)
                                                 (##eq? _g296208_
                                                        absent-value))
                                            (_g296214_
                                             (##cdr _g296218_)
                                             (##car _g296218_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296210_
                                                     _g296209_
                                                     _g296212_))))
                                   (if _g296216_
                                       (begin
                                         (##set-cdr! _g296216_ '())
                                         (##apply gxc#__make-::collect-runtime-refs__%
                                                  #f
                                                  _g296208_
                                                  _g296212_))
                                       (gxc#__make-::collect-runtime-refs__%
                                        #f
                                        _g296208_)))))
                            ((or (##eq? (##car _g296215_) '#!key)
                                 (##eq? (##car _g296215_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296210_
                                      _g296209_
                                      _g296212_))
                            (else (_g296213_ (##cdr _g296215_) _g296215_))))
                    (##apply gxc#__make-::collect-runtime-refs__%
                             _g296210_
                             (symbolic-table-ref
                              _g296210_
                              'table:
                              absent-value)
                             (if (##eq? _g296212_ '#!missing-argument)
                                 _g296211_
                                 (##cons _g296212_ _g296211_)))))))
      _g296209_))
  (define gxc#__make-::collect-runtime-refs
    (lambda _%$%args295924295962%_
      (gxc#__make-::collect-runtime-refs__@
       '#(table:)
       _%$%args295924295962%_)))
  (define gxc#make-::collect-runtime-refs__%
    (lambda (_%@@keywords295883%_ _%$%table295880295884%_)
      (let* ((_%table295887%_
              (if (eq? _%$%table295880295884%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295880295884%_))
             (_%table295897%_
              (let ((_g296135_ _%table295887%_))
                (if (##structure-direct-instance-of? _g296135_ 'HashTable::t)
                    _g296135_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296135_))))))
        (gxc#__make-::collect-runtime-refs__% '#f _%table295897%_))))
  (define gxc#make-::collect-runtime-refs__@
    (letrec ((_g296220_
              (lambda (_g296221_
                       #!optional
                       (_g296223_ '#!missing-argument)
                       #!rest
                       _g296222_)
                (if (##vector? _g296221_)
                    (let _g296224_ ((_g296226_ _g296223_) (_g296227_ #f))
                      (cond ((##not (##pair? _g296226_))
                             (##apply gxc#make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g296223_))
                            ((##keyword? (##car _g296226_))
                             (let _g296225_ ((_g296226_ _g296226_)
                                             (_g296219_ absent-value))
                               (if (##pair? _g296226_)
                                   (let ((_g296228_ (##car _g296226_))
                                         (_g296229_ (##cdr _g296226_)))
                                     (cond ((##not (##pair? _g296229_))
                                            (##apply keyword-dispatch
                                                     _g296221_
                                                     _g296220_
                                                     _g296223_))
                                           ((and (##eq? _g296228_ 'table:)
                                                 (##eq? _g296219_
                                                        absent-value))
                                            (_g296225_
                                             (##cdr _g296229_)
                                             (##car _g296229_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296221_
                                                     _g296220_
                                                     _g296223_))))
                                   (if _g296227_
                                       (begin
                                         (##set-cdr! _g296227_ '())
                                         (##apply gxc#make-::collect-runtime-refs__%
                                                  #f
                                                  _g296219_
                                                  _g296223_))
                                       (gxc#make-::collect-runtime-refs__%
                                        #f
                                        _g296219_)))))
                            ((or (##eq? (##car _g296226_) '#!key)
                                 (##eq? (##car _g296226_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296221_
                                      _g296220_
                                      _g296223_))
                            (else (_g296224_ (##cdr _g296226_) _g296226_))))
                    (##apply gxc#make-::collect-runtime-refs__%
                             _g296221_
                             (symbolic-table-ref
                              _g296221_
                              'table:
                              absent-value)
                             (if (##eq? _g296223_ '#!missing-argument)
                                 _g296222_
                                 (##cons _g296223_ _g296222_)))))))
      _g296220_))
  (define gxc#make-::collect-runtime-refs
    (lambda _%$%args295881295919%_
      (gxc#make-::collect-runtime-refs__@ '#(table:) _%$%args295881295919%_)))
  (define gxc#__::collect-runtime-refs-table-set!
    (lambda (_%$obj295854%_ _%table295855%_)
      (let* ((_%$obj295864%_ _%$obj295854%_) (_%table295869%_ _%table295855%_))
        (##unchecked-structure-set!
         _%$obj295864%_
         _%table295869%_
         '1
         '#f
         '#f))))
  (define gxc#::collect-runtime-refs-table-set!
    (lambda (_%$obj295824%_ _%table295826%_)
      (let* ((_%$obj295839%_
              (let ((_%val295836%_ _%$obj295824%_))
                (if (##structure-direct-instance-of?
                     _%val295836%_
                     'gxc#::collect-runtime-refs::t)
                    _%val295836%_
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
                         _%val295836%_))
                      '#!void))))
             (_%table295844%_
              (let ((_g296136_ _%table295826%_))
                (if (##structure-direct-instance-of? _g296136_ 'HashTable::t)
                    _g296136_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296136_))))))
        (gxc#__::collect-runtime-refs-table-set!
         _%$obj295839%_
         _%table295844%_))))
  (define gxc#::collect-runtime-refs-bind-methods!
    (let ((__tmp296230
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
      (##fast-call make-atomic-promise __tmp296230)))
  (define gxc#__apply-collect-runtime-refs__%
    (lambda (_%@@keywords295768%_ _%$%table295765295769%_ _%stx295770%_)
      (let* ((_%table295772%_
              (if (eq? _%$%table295765295769%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295765295769%_))
             (_%table295782%_ _%table295772%_))
        (force gxc#::collect-runtime-refs-bind-methods!)
        (let* ((_%self295805%_
                (let* ((_%table295794%_ _%table295782%_)
                       (_%table295798%_ _%table295794%_))
                  (gxc#__make-::collect-runtime-refs__% '#f _%table295798%_)))
               (__tmp296231
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self295805%_
                     _%stx295770%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp296231
           gxc#current-compile-method
           _%self295805%_)))))
  (define gxc#__apply-collect-runtime-refs__@
    (letrec ((_g296233_
              (lambda (_g296234_
                       #!optional
                       (_g296236_ '#!missing-argument)
                       #!rest
                       _g296235_)
                (if (##vector? _g296234_)
                    (let _g296237_ ((_g296239_ _g296236_) (_g296240_ #f))
                      (cond ((##not (##pair? _g296239_))
                             (##apply gxc#__apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g296236_))
                            ((##keyword? (##car _g296239_))
                             (let _g296238_ ((_g296239_ _g296239_)
                                             (_g296232_ absent-value))
                               (if (##pair? _g296239_)
                                   (let ((_g296241_ (##car _g296239_))
                                         (_g296242_ (##cdr _g296239_)))
                                     (cond ((##not (##pair? _g296242_))
                                            (##apply keyword-dispatch
                                                     _g296234_
                                                     _g296233_
                                                     _g296236_))
                                           ((and (##eq? _g296241_ 'table:)
                                                 (##eq? _g296232_
                                                        absent-value))
                                            (_g296238_
                                             (##cdr _g296242_)
                                             (##car _g296242_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296234_
                                                     _g296233_
                                                     _g296236_))))
                                   (if _g296240_
                                       (begin
                                         (##set-cdr! _g296240_ '())
                                         (##apply gxc#__apply-collect-runtime-refs__%
                                                  #f
                                                  _g296232_
                                                  _g296236_))
                                       (gxc#__apply-collect-runtime-refs__%
                                        #f
                                        _g296232_)))))
                            ((or (##eq? (##car _g296239_) '#!key)
                                 (##eq? (##car _g296239_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296234_
                                      _g296233_
                                      _g296236_))
                            (else (_g296237_ (##cdr _g296239_) _g296239_))))
                    (##apply gxc#__apply-collect-runtime-refs__%
                             _g296234_
                             (symbolic-table-ref
                              _g296234_
                              'table:
                              absent-value)
                             (if (##eq? _g296236_ '#!missing-argument)
                                 _g296235_
                                 (##cons _g296236_ _g296235_)))))))
      _g296233_))
  (define gxc#__apply-collect-runtime-refs
    (lambda _%$%args295766295820%_
      (gxc#__apply-collect-runtime-refs__@ '#(table:) _%$%args295766295820%_)))
  (define gxc#apply-collect-runtime-refs__%
    (lambda (_%@@keywords295724%_ _%$%table295721295725%_ _%stx295726%_)
      (let* ((_%table295729%_
              (if (eq? _%$%table295721295725%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table295721295725%_))
             (_%table295739%_
              (let ((_g296137_ _%table295729%_))
                (if (##structure-direct-instance-of? _g296137_ 'HashTable::t)
                    _g296137_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296137_))))))
        (gxc#__apply-collect-runtime-refs__%
         '#f
         _%table295739%_
         _%stx295726%_))))
  (define gxc#apply-collect-runtime-refs__@
    (letrec ((_g296244_
              (lambda (_g296245_
                       #!optional
                       (_g296247_ '#!missing-argument)
                       #!rest
                       _g296246_)
                (if (##vector? _g296245_)
                    (let _g296248_ ((_g296250_ _g296247_) (_g296251_ #f))
                      (cond ((##not (##pair? _g296250_))
                             (##apply gxc#apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g296247_))
                            ((##keyword? (##car _g296250_))
                             (let _g296249_ ((_g296250_ _g296250_)
                                             (_g296243_ absent-value))
                               (if (##pair? _g296250_)
                                   (let ((_g296252_ (##car _g296250_))
                                         (_g296253_ (##cdr _g296250_)))
                                     (cond ((##not (##pair? _g296253_))
                                            (##apply keyword-dispatch
                                                     _g296245_
                                                     _g296244_
                                                     _g296247_))
                                           ((and (##eq? _g296252_ 'table:)
                                                 (##eq? _g296243_
                                                        absent-value))
                                            (_g296249_
                                             (##cdr _g296253_)
                                             (##car _g296253_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296245_
                                                     _g296244_
                                                     _g296247_))))
                                   (if _g296251_
                                       (begin
                                         (##set-cdr! _g296251_ '())
                                         (##apply gxc#apply-collect-runtime-refs__%
                                                  #f
                                                  _g296243_
                                                  _g296247_))
                                       (gxc#apply-collect-runtime-refs__%
                                        #f
                                        _g296243_)))))
                            ((or (##eq? (##car _g296250_) '#!key)
                                 (##eq? (##car _g296250_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296245_
                                      _g296244_
                                      _g296247_))
                            (else (_g296248_ (##cdr _g296250_) _g296250_))))
                    (##apply gxc#apply-collect-runtime-refs__%
                             _g296245_
                             (symbolic-table-ref
                              _g296245_
                              'table:
                              absent-value)
                             (if (##eq? _g296247_ '#!missing-argument)
                                 _g296246_
                                 (##cons _g296247_ _g296246_)))))))
      _g296244_))
  (define gxc#apply-collect-runtime-refs
    (lambda _%$%args295722295761%_
      (gxc#apply-collect-runtime-refs__@ '#(table:) _%$%args295722295761%_)))
  (define gxc#collect-declared-type!
    (lambda (_%id295602%_ _%bind295603%_)
      (let ((_%$%_295604295606%_
             (##structure-instance-of? _%bind295603%_ 'gx#runtime-binding::t)))
        (if _%$%_295604295606%_
            (let* ((_%_295608%_ _%$%_295604295606%_)
                   (_%$%_295609295611%_
                    (not (if (##structure-ref
                              _%bind295603%_
                              '4
                              gx#binding::t
                              '#f)
                             (let ((__tmp296254
                                    (##structure-ref
                                     _%bind295603%_
                                     '4
                                     gx#binding::t
                                     '#f)))
                               (##fast-call pgetq__0 'formal: __tmp296254))
                             '#f))))
              (if _%$%_295609295611%_
                  (let* ((_%_295613%_ _%$%_295609295611%_)
                         (_%$%meta295614295616%_
                          (##structure-ref
                           _%bind295603%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%meta295614295616%_
                        (let* ((_%meta295618%_ _%$%meta295614295616%_)
                               (_%$%_295619295621%_
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%meta295618%_
                                   ':type))))
                          (if _%$%_295619295621%_
                              (let* ((_%_295623%_ _%$%_295619295621%_)
                                     (_%key295626%_
                                      (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id295602%_)))
                                     (_%table295628%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#current-compile-local-type))))
                                (if (let* ((_%h295649%_ _%table295628%_)
                                           (_%key295652%_ _%key295626%_))
                                      (if (##structure-instance-of?
                                           _%h295649%_
                                           'Table::template::t)
                                          (let ((_%key295673%_
                                                 (let ((_%owner295665%_
                                                        _%h295649%_)
                                                       (_%candidate295667%_
                                                        _%key295652%_))
                                                   ((let* ((_%obj295670%_
                                                            _%owner295665%_)
                                                           (__method296138
                                                            (let ()
                                                              (##fast-call
                                                               method-ref
                                                               _%obj295670%_
                                                               '|[:0:]#Table::check-argument-0|))))
                                                      (if __method296138
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (__method296138
                                                             _%obj295670%_))
                                                          (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%obj295670%_
                             '|[:0:]#Table::check-argument-0|))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%candidate295667%_))))
                                            (##fast-call
                                             __hash-get
                                             _%h295649%_
                                             _%key295673%_))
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
                                               _%h295649%_))
                                            '#!void)))
                                    '#!void
                                    (let* ((_%h295680%_ _%table295628%_)
                                           (_%key295683%_ _%key295626%_)
                                           (_%value295686%_
                                            (let ()
                                              (##fast-call
                                               gxc#optimizer-admit-type
                                               _%id295602%_
                                               _%meta295618%_))))
                                      (if (##structure-instance-of?
                                           _%h295680%_
                                           'Table::template::t)
                                          (let* ((_%key295708%_
                                                  (let ((_%owner295700%_
                                                         _%h295680%_)
                                                        (_%candidate295702%_
                                                         _%key295683%_))
                                                    ((let* ((_%obj295705%_
                                                             _%owner295700%_)
                                                            (__method296139
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj295705%_
                                                                '|[:0:]#Table::check-argument-0|))))
                                                       (if __method296139
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method296139
                                                              _%obj295705%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj295705%_
                              '|[:0:]#Table::check-argument-0|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate295702%_)))
                                                 (_%value295718%_
                                                  (let ((_%owner295710%_
                                                         _%h295680%_)
                                                        (_%candidate295712%_
                                                         _%value295686%_))
                                                    ((let* ((_%obj295715%_
                                                             _%owner295710%_)
                                                            (__method296140
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj295715%_
                                                                '|[:0:]#Table::check-argument-1|))))
                                                       (if __method296140
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method296140
                                                              _%obj295715%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj295715%_
                              '|[:0:]#Table::check-argument-1|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate295712%_))))
                                            (##fast-call
                                             __hash-put!
                                             _%h295680%_
                                             _%key295708%_
                                             _%value295718%_))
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
                                               _%h295680%_))
                                            '#!void)))))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#collect-declared-reference%
    (lambda (_%self295550%_ _%stx295551%_)
      (let* ((_%$%g295553295566%_
              (lambda (_%$%g295554295563%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295554295563%_))))
             (_%$%g295552295599%_
              (lambda (_%$%g295554295569%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295554295569%_))
                    (let ((_%$%e295556295571%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295554295569%_))))
                      (let ((_%$%hd295557295574%_ (##car _%$%e295556295571%_))
                            (_%$%tl295558295576%_ (##cdr _%$%e295556295571%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295558295576%_))
                            (let ((_%$%e295559295579%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295558295576%_))))
                              (let ((_%$%hd295560295582%_
                                     (##car _%$%e295559295579%_))
                                    (_%$%tl295561295584%_
                                     (##cdr _%$%e295559295579%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl295561295584%_))
                                    (gxc#collect-declared-type!
                                     _%$%hd295560295582%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-resolve-identifier
                                        _%$%hd295560295582%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295553295566%_
                                       _%$%g295554295569%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295553295566%_ _%$%g295554295569%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295553295566%_ _%$%g295554295569%_))))))
        (declare (not safe))
        (_%$%g295552295599%_ _%stx295551%_))))
  (define gxc#__expression-subst-ref%
    (lambda (_%self295479%_ _%stx295480%_)
      (let* ((_%self295489%_ _%self295479%_)
             (_%$%g295501295514%_
              (lambda (_%$%g295502295511%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295502295511%_))))
             (_%$%g295500295547%_
              (lambda (_%$%g295502295517%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295502295517%_))
                    (let ((_%$%e295504295519%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295502295517%_))))
                      (let ((_%$%hd295505295522%_ (##car _%$%e295504295519%_))
                            (_%$%tl295506295524%_ (##cdr _%$%e295504295519%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295506295524%_))
                            (let ((_%$%e295507295527%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295506295524%_))))
                              (let ((_%$%hd295508295530%_
                                     (##car _%$%e295507295527%_))
                                    (_%$%tl295509295532%_
                                     (##cdr _%$%e295507295527%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl295509295532%_))
                                    (if (let ((__tmp296255
                                               (##unchecked-structure-ref
                                                _%self295489%_
                                                '1
                                                '#f
                                                '#f)))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%hd295508295530%_
                                           __tmp296255))
                                        (let ((__tmp296256
                                               (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self295489%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))))
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp296256
                                           _%stx295480%_))
                                        _%stx295480%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295501295514%_
                                       _%$%g295502295517%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295501295514%_ _%$%g295502295517%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295501295514%_ _%$%g295502295517%_))))))
        (declare (not safe))
        (_%$%g295500295547%_ _%stx295480%_))))
  (define gxc#expression-subst-ref%
    (lambda (_%self295457%_ _%stx295458%_)
      (let ((_%self295467%_ _%self295457%_))
        (gxc#__expression-subst-ref% _%self295467%_ _%stx295458%_))))
  (define gxc#__expression-subst*-ref%
    (lambda (_%self295378%_ _%stx295379%_)
      (let* ((_%self295388%_ _%self295378%_)
             (_%$%g295400295413%_
              (lambda (_%$%g295401295410%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295401295410%_))))
             (_%$%g295399295454%_
              (lambda (_%$%g295401295416%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295401295416%_))
                    (let ((_%$%e295403295418%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295401295416%_))))
                      (let ((_%$%hd295404295421%_ (##car _%$%e295403295418%_))
                            (_%$%tl295405295423%_ (##cdr _%$%e295403295418%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295405295423%_))
                            (let ((_%$%e295406295426%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295405295423%_))))
                              (let ((_%$%hd295407295429%_
                                     (##car _%$%e295406295426%_))
                                    (_%$%tl295408295431%_
                                     (##cdr _%$%e295406295426%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl295408295431%_))
                                    (let ((_%$e295448%_
                                           (let ((__tmp296258
                                                  (lambda (_%sub295446%_)
                                                    (let ((__tmp296259
                                                           (car _%sub295446%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd295407295429%_
                                                       __tmp296259))))
                                                 (__tmp296257
                                                  (##unchecked-structure-ref
                                                   _%self295388%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp296258
                                              __tmp296257))))
                                      (if _%$e295448%_
                                          (let* ((_%sub295451%_ _%$e295448%_)
                                                 (__tmp296260
                                                  (cons '%#ref
                                                        (cons (cdr _%sub295451%_)
                                                              '()))))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp296260
                                             _%stx295379%_))
                                          _%stx295379%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295400295413%_
                                       _%$%g295401295416%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295400295413%_ _%$%g295401295416%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295400295413%_ _%$%g295401295416%_))))))
        (declare (not safe))
        (_%$%g295399295454%_ _%stx295379%_))))
  (define gxc#expression-subst*-ref%
    (lambda (_%self295356%_ _%stx295357%_)
      (let ((_%self295366%_ _%self295356%_))
        (gxc#__expression-subst*-ref% _%self295366%_ _%stx295357%_))))
  (define gxc#__expression-subst-setq%
    (lambda (_%self295266%_ _%stx295267%_)
      (let* ((_%self295276%_ _%self295266%_)
             (_%$%g295288295305%_
              (lambda (_%$%g295289295302%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295289295302%_))))
             (_%$%g295287295353%_
              (lambda (_%$%g295289295308%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295289295308%_))
                    (let ((_%$%e295292295310%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295289295308%_))))
                      (let ((_%$%hd295293295313%_ (##car _%$%e295292295310%_))
                            (_%$%tl295294295315%_ (##cdr _%$%e295292295310%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295294295315%_))
                            (let ((_%$%e295295295318%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295294295315%_))))
                              (let ((_%$%hd295296295321%_
                                     (##car _%$%e295295295318%_))
                                    (_%$%tl295297295323%_
                                     (##cdr _%$%e295295295318%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl295297295323%_))
                                    (let ((_%$%e295298295326%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl295297295323%_))))
                                      (let ((_%$%hd295299295329%_
                                             (##car _%$%e295298295326%_))
                                            (_%$%tl295300295331%_
                                             (##cdr _%$%e295298295326%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl295300295331%_))
                                            (let ((_%new-expr295350%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self295276%_
                                                      _%$%hd295299295329%_)))
                                                  (_%new-xid295351%_
                                                   (if (let ((__tmp296261
                                                              (##unchecked-structure-ref
                                                               _%self295276%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (##fast-call
                                                          gxc#compile-free-identifier=?
                                                          _%$%hd295296295321%_
                                                          __tmp296261))
                                                       (##unchecked-structure-ref
                                                        _%self295276%_
                                                        '2
                                                        '#f
                                                        '#f)
                                                       _%$%hd295296295321%_)))
                                              (let ((__tmp296262
                                                     (cons '%#set!
                                                           (cons _%new-xid295351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr295350%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp296262
                                                 _%stx295267%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g295288295305%_
                                               _%$%g295289295308%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295288295305%_
                                       _%$%g295289295308%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295288295305%_ _%$%g295289295308%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295288295305%_ _%$%g295289295308%_))))))
        (declare (not safe))
        (_%$%g295287295353%_ _%stx295267%_))))
  (define gxc#expression-subst-setq%
    (lambda (_%self295244%_ _%stx295245%_)
      (let ((_%self295254%_ _%self295244%_))
        (gxc#__expression-subst-setq% _%self295254%_ _%stx295245%_))))
  (define gxc#__expression-subst*-setq%
    (lambda (_%self295148%_ _%stx295149%_)
      (let* ((_%self295158%_ _%self295148%_)
             (_%$%g295170295187%_
              (lambda (_%$%g295171295184%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295171295184%_))))
             (_%$%g295169295241%_
              (lambda (_%$%g295171295190%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295171295190%_))
                    (let ((_%$%e295174295192%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295171295190%_))))
                      (let ((_%$%hd295175295195%_ (##car _%$%e295174295192%_))
                            (_%$%tl295176295197%_ (##cdr _%$%e295174295192%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295176295197%_))
                            (let ((_%$%e295177295200%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295176295197%_))))
                              (let ((_%$%hd295178295203%_
                                     (##car _%$%e295177295200%_))
                                    (_%$%tl295179295205%_
                                     (##cdr _%$%e295177295200%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl295179295205%_))
                                    (let ((_%$%e295180295208%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl295179295205%_))))
                                      (let ((_%$%hd295181295211%_
                                             (##car _%$%e295180295208%_))
                                            (_%$%tl295182295213%_
                                             (##cdr _%$%e295180295208%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl295182295213%_))
                                            (let ((_%new-expr295238%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self295158%_
                                                      _%$%hd295181295211%_)))
                                                  (_%new-xid295239%_
                                                   (let ((_%$e295234%_
                                                          (let ((__tmp296264
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%sub295232%_)
                           (let ((__tmp296265 (car _%sub295232%_)))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%hd295178295203%_
                              __tmp296265))))
                        (__tmp296263
                         (##unchecked-structure-ref
                          _%self295158%_
                          '1
                          '#f
                          '#f)))
                    (##fast-call find __tmp296264 __tmp296263))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e295234%_
                                                         (cdr _%$e295234%_)
                                                         _%$%hd295178295203%_))))
                                              (let ((__tmp296266
                                                     (cons '%#set!
                                                           (cons _%new-xid295239%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr295238%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp296266
                                                 _%stx295149%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g295170295187%_
                                               _%$%g295171295190%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295170295187%_
                                       _%$%g295171295190%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295170295187%_ _%$%g295171295190%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295170295187%_ _%$%g295171295190%_))))))
        (declare (not safe))
        (_%$%g295169295241%_ _%stx295149%_))))
  (define gxc#expression-subst*-setq%
    (lambda (_%self295126%_ _%stx295127%_)
      (let ((_%self295136%_ _%self295126%_))
        (gxc#__expression-subst*-setq% _%self295136%_ _%stx295127%_))))
  (define gxc#__inline-subst-ref%
    (lambda (_%self295047%_ _%stx295048%_)
      (let* ((_%self295057%_ _%self295047%_)
             (_%$%g295069295082%_
              (lambda (_%$%g295070295079%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g295070295079%_))))
             (_%$%g295068295123%_
              (lambda (_%$%g295070295085%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g295070295085%_))
                    (let ((_%$%e295072295087%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g295070295085%_))))
                      (let ((_%$%hd295073295090%_ (##car _%$%e295072295087%_))
                            (_%$%tl295074295092%_ (##cdr _%$%e295072295087%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl295074295092%_))
                            (let ((_%$%e295075295095%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl295074295092%_))))
                              (let ((_%$%hd295076295098%_
                                     (##car _%$%e295075295095%_))
                                    (_%$%tl295077295100%_
                                     (##cdr _%$%e295075295095%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl295077295100%_))
                                    (let ((_%$e295117%_
                                           (let ((__tmp296268
                                                  (lambda (_%sub295115%_)
                                                    (let ((__tmp296269
                                                           (car _%sub295115%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd295076295098%_
                                                       __tmp296269))))
                                                 (__tmp296267
                                                  (##unchecked-structure-ref
                                                   _%self295057%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp296268
                                              __tmp296267))))
                                      (if _%$e295117%_
                                          (let* ((_%sub295120%_ _%$e295117%_)
                                                 (__tmp296270
                                                  (cdr _%sub295120%_)))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp296270
                                             _%stx295048%_))
                                          _%stx295048%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g295069295082%_
                                       _%$%g295070295085%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g295069295082%_ _%$%g295070295085%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g295069295082%_ _%$%g295070295085%_))))))
        (declare (not safe))
        (_%$%g295068295123%_ _%stx295048%_))))
  (define gxc#inline-subst-ref%
    (lambda (_%self295025%_ _%stx295026%_)
      (let ((_%self295035%_ _%self295025%_))
        (gxc#__inline-subst-ref% _%self295035%_ _%stx295026%_))))
  (define gxc#__inline-subst-setq%
    (lambda (_%self294936%_ _%stx294937%_)
      (let* ((_%self294946%_ _%self294936%_)
             (_%$%g294958294975%_
              (lambda (_%$%g294959294972%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294959294972%_))))
             (_%$%g294957295022%_
              (lambda (_%$%g294959294978%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294959294978%_))
                    (let ((_%$%e294962294980%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294959294978%_))))
                      (let ((_%$%hd294963294983%_ (##car _%$%e294962294980%_))
                            (_%$%tl294964294985%_ (##cdr _%$%e294962294980%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294964294985%_))
                            (let ((_%$%e294965294988%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294964294985%_))))
                              (let ((_%$%hd294966294991%_
                                     (##car _%$%e294965294988%_))
                                    (_%$%tl294967294993%_
                                     (##cdr _%$%e294965294988%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294967294993%_))
                                    (let ((_%$%e294968294996%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294967294993%_))))
                                      (let ((_%$%hd294969294999%_
                                             (##car _%$%e294968294996%_))
                                            (_%$%tl294970295001%_
                                             (##cdr _%$%e294968294996%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294970295001%_))
                                            (if (let ((__tmp296272
                                                       (lambda (_%sub295020%_)
                                                         (let ((__tmp296273
                                                                (car _%sub295020%_)))
                                                           (##fast-call
                                                            gxc#compile-free-identifier=?
                                                            _%$%hd294966294991%_
                                                            __tmp296273))))
                                                      (__tmp296271
                                                       (##unchecked-structure-ref
                                                        _%self294946%_
                                                        '1
                                                        '#f
                                                        '#f)))
                                                  (##fast-call
                                                   find
                                                   __tmp296272
                                                   __tmp296271))
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#raise-compile-error
                                                   '"mutating inline substitution"
                                                   _%stx294937%_
                                                   _%$%hd294966294991%_))
                                                (let ((__tmp296274
                                                       (cons '%#set!
                                                             (cons _%$%hd294966294991%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self294946%_
                                    _%$%hd294969294999%_))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#xform-wrap-source
                                                   __tmp296274
                                                   _%stx294937%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294958294975%_
                                               _%$%g294959294978%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294958294975%_
                                       _%$%g294959294978%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294958294975%_ _%$%g294959294978%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294958294975%_ _%$%g294959294978%_))))))
        (declare (not safe))
        (_%$%g294957295022%_ _%stx294937%_))))
  (define gxc#inline-subst-setq%
    (lambda (_%self294914%_ _%stx294915%_)
      (let ((_%self294924%_ _%self294914%_))
        (gxc#__inline-subst-setq% _%self294924%_ _%stx294915%_))))
  (define gxc#__collect-runtime-refs-ref%
    (lambda (_%self294780%_ _%stx294781%_)
      (let* ((_%self294790%_ _%self294780%_)
             (_%$%g294802294815%_
              (lambda (_%$%g294803294812%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294803294812%_))))
             (_%$%g294801294911%_
              (lambda (_%$%g294803294818%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294803294818%_))
                    (let ((_%$%e294805294820%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294803294818%_))))
                      (let ((_%$%hd294806294823%_ (##car _%$%e294805294820%_))
                            (_%$%tl294807294825%_ (##cdr _%$%e294805294820%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294807294825%_))
                            (let ((_%$%e294808294828%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294807294825%_))))
                              (let ((_%$%hd294809294831%_
                                     (##car _%$%e294808294828%_))
                                    (_%$%tl294810294833%_
                                     (##cdr _%$%e294808294828%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294810294833%_))
                                    (let* ((_%eid294848%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%$%hd294809294831%_)))
                                           (_%h294859%_
                                            (##unchecked-structure-ref
                                             _%self294790%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%key294862%_ _%eid294848%_)
                                           (_%update294865%_ 1+)
                                           (_%default294868%_ '0)
                                           (_%key294893%_
                                            (let ((_%owner294885%_ _%h294859%_)
                                                  (_%candidate294887%_
                                                   _%key294862%_))
                                              _%candidate294887%_))
                                           (_%update294909%_
                                            (let ((_%owner294895%_ _%h294859%_)
                                                  (_%candidate294897%_
                                                   _%update294865%_))
                                              _%candidate294897%_)))
                                      (##fast-call
                                       __hash-update!__case1
                                       _%h294859%_
                                       _%key294893%_
                                       _%update294909%_
                                       _%default294868%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294802294815%_
                                       _%$%g294803294818%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294802294815%_ _%$%g294803294818%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294802294815%_ _%$%g294803294818%_))))))
        (declare (not safe))
        (_%$%g294801294911%_ _%stx294781%_))))
  (define gxc#collect-runtime-refs-ref%
    (lambda (_%self294758%_ _%stx294759%_)
      (let ((_%self294768%_ _%self294758%_))
        (gxc#__collect-runtime-refs-ref% _%self294768%_ _%stx294759%_))))
  (define gxc#__collect-runtime-refs-setq%
    (lambda (_%self294608%_ _%stx294609%_)
      (let* ((_%self294618%_ _%self294608%_)
             (_%$%g294630294647%_
              (lambda (_%$%g294631294644%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294631294644%_))))
             (_%$%g294629294755%_
              (lambda (_%$%g294631294650%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294631294650%_))
                    (let ((_%$%e294634294652%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294631294650%_))))
                      (let ((_%$%hd294635294655%_ (##car _%$%e294634294652%_))
                            (_%$%tl294636294657%_ (##cdr _%$%e294634294652%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294636294657%_))
                            (let ((_%$%e294637294660%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294636294657%_))))
                              (let ((_%$%hd294638294663%_
                                     (##car _%$%e294637294660%_))
                                    (_%$%tl294639294665%_
                                     (##cdr _%$%e294637294660%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294639294665%_))
                                    (let ((_%$%e294640294668%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294639294665%_))))
                                      (let ((_%$%hd294641294671%_
                                             (##car _%$%e294640294668%_))
                                            (_%$%tl294642294673%_
                                             (##cdr _%$%e294640294668%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294642294673%_))
                                            (let ((_%eid294692%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#identifier-symbol
                                                      _%$%hd294638294663%_))))
                                              (let* ((_%h294703%_
                                                      (##unchecked-structure-ref
                                                       _%self294618%_
                                                       '1
                                                       '#f
                                                       '#f))
                                                     (_%key294706%_
                                                      _%eid294692%_)
                                                     (_%update294709%_ 1+)
                                                     (_%default294712%_ '0)
                                                     (_%key294737%_
                                                      (let ((_%owner294729%_
                                                             _%h294703%_)
                                                            (_%candidate294731%_
                                                             _%key294706%_))
                                                        _%candidate294731%_))
                                                     (_%update294753%_
                                                      (let ((_%owner294739%_
                                                             _%h294703%_)
                                                            (_%candidate294741%_
                                                             _%update294709%_))
                                                        _%candidate294741%_)))
                                                (##fast-call
                                                 __hash-update!__case1
                                                 _%h294703%_
                                                 _%key294737%_
                                                 _%update294753%_
                                                 _%default294712%_))
                                              (let ()
                                                (##fast-call
                                                 gxc#compile-e__1
                                                 _%self294618%_
                                                 _%$%hd294641294671%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294630294647%_
                                               _%$%g294631294650%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294630294647%_
                                       _%$%g294631294650%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294630294647%_ _%$%g294631294650%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294630294647%_ _%$%g294631294650%_))))))
        (declare (not safe))
        (_%$%g294629294755%_ _%stx294609%_))))
  (define gxc#collect-runtime-refs-setq%
    (lambda (_%self294586%_ _%stx294587%_)
      (let ((_%self294596%_ _%self294586%_))
        (gxc#__collect-runtime-refs-setq% _%self294596%_ _%stx294587%_))))
  (define gxc#find-body%
    (lambda (_%self294501%_ _%stx294502%_)
      (let* ((_%$%g294504294523%_
              (lambda (_%$%g294505294520%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294505294520%_))))
             (_%$%g294503294583%_
              (lambda (_%$%g294505294526%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294505294526%_))
                    (let ((_%$%e294507294528%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294505294526%_))))
                      (let ((_%$%hd294508294531%_ (##car _%$%e294507294528%_))
                            (_%$%tl294509294533%_ (##cdr _%$%e294507294528%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl294509294533%_))
                            (let ((_g296275_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl294509294533%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target294510294536%_
                                       (##values-ref _g296275_ 0))
                                      (_%$%tl294512294538%_
                                       (##values-ref _g296275_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl294512294538%_))
                                      (letrec ((_%$%loop294513294541%_
                                                (lambda (_%$%hd294511294544%_
                                                         _%$%expr294517294546%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd294511294544%_))
                                                      (let ((_%$%e294514294548%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd294511294544%_))))
                                                        (let ((_%$%lp-hd294515294551%_
                                                               (##car _%$%e294514294548%_))
                                                              (_%$%lp-tl294516294553%_
                                                               (##cdr _%$%e294514294548%_)))
                                                          (let ((__tmp296276
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd294515294551%_
                               _%$%expr294517294546%_)))
                    (declare (not safe))
                    (_%$%loop294513294541%_
                     _%$%lp-tl294516294553%_
                     __tmp296276))))
              (let ((_%$%expr294518294556%_ (reverse _%$%expr294517294546%_)))
                (let ((__tmp296279
                       (lambda (_%$%g294571294573%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self294501%_
                            _%$%g294571294573%_))))
                      (__tmp296277
                       (let ((__tmp296278
                              (lambda (_%$%g294575294578%_ _%$%g294576294580%_)
                                (cons _%$%g294575294578%_
                                      _%$%g294576294580%_))))
                         (##fast-call
                          foldr__0
                          __tmp296278
                          '()
                          _%$%expr294518294556%_))))
                  (##fast-call ormap__0 __tmp296279 __tmp296277)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop294513294541%_
                                           _%$%target294510294536%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g294504294523%_
                                         _%$%g294505294526%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294504294523%_ _%$%g294505294526%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294504294523%_ _%$%g294505294526%_))))))
        (declare (not safe))
        (_%$%g294503294583%_ _%stx294502%_))))
  (define gxc#find-begin-syntax%
    (lambda (_%self294497%_ _%stx294498%_)
      (let ((__tmp296281
             (lambda () (gxc#find-body% _%self294497%_ _%stx294498%_)))
            (__tmp296280
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp296281
         gx#current-expander-phi
         __tmp296280))))
  (define gxc#find-case-lambda%
    (lambda (_%self294390%_ _%stx294391%_)
      (let* ((_%$%g294393294418%_
              (lambda (_%$%g294394294415%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294394294415%_))))
             (_%$%g294392294494%_
              (lambda (_%$%g294394294421%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294394294421%_))
                    (let ((_%$%e294396294423%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294394294421%_))))
                      (let ((_%$%hd294397294426%_ (##car _%$%e294396294423%_))
                            (_%$%tl294398294428%_ (##cdr _%$%e294396294423%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl294398294428%_))
                            (let ((_g296282_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl294398294428%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target294399294431%_
                                       (##values-ref _g296282_ 0))
                                      (_%$%tl294401294433%_
                                       (##values-ref _g296282_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl294401294433%_))
                                      (letrec ((_%$%loop294402294436%_
                                                (lambda (_%$%hd294400294439%_
                                                         _%$%body294406294441%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd294400294439%_))
                                                      (let ((_%$%e294403294443%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd294400294439%_))))
                                                        (let ((_%$%lp-hd294404294446%_
                                                               (##car _%$%e294403294443%_))
                                                              (_%$%lp-tl294405294448%_
                                                               (##cdr _%$%e294403294443%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd294404294446%_))
                      (let ((_%$%e294408294451%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd294404294446%_))))
                        (let ((_%$%hd294409294454%_
                               (##car _%$%e294408294451%_))
                              (_%$%tl294410294456%_
                               (##cdr _%$%e294408294451%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl294410294456%_))
                              (let ((_%$%e294411294459%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl294410294456%_))))
                                (let ((_%$%hd294412294462%_
                                       (##car _%$%e294411294459%_))
                                      (_%$%tl294413294464%_
                                       (##cdr _%$%e294411294459%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl294413294464%_))
                                      (let ((__tmp296283
                                             (cons _%$%hd294412294462%_
                                                   _%$%body294406294441%_)))
                                        (declare (not safe))
                                        (_%$%loop294402294436%_
                                         _%$%lp-tl294405294448%_
                                         __tmp296283))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g294393294418%_
                                         _%$%g294394294421%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g294393294418%_ _%$%g294394294421%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g294393294418%_ _%$%g294394294421%_)))))
              (let ((_%$%body294407294467%_ (reverse _%$%body294406294441%_)))
                (let ((__tmp296286
                       (lambda (_%$%g294482294484%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self294390%_
                            _%$%g294482294484%_))))
                      (__tmp296284
                       (let ((__tmp296285
                              (lambda (_%$%g294486294489%_ _%$%g294487294491%_)
                                (cons _%$%g294486294489%_
                                      _%$%g294487294491%_))))
                         (##fast-call
                          foldr__0
                          __tmp296285
                          '()
                          _%$%body294407294467%_))))
                  (##fast-call ormap__0 __tmp296286 __tmp296284)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop294402294436%_
                                           _%$%target294399294431%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g294393294418%_
                                         _%$%g294394294421%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294393294418%_ _%$%g294394294421%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294393294418%_ _%$%g294394294421%_))))))
        (declare (not safe))
        (_%$%g294392294494%_ _%stx294391%_))))
  (define gxc#find-let-values%
    (lambda (_%self294244%_ _%stx294245%_)
      (let* ((_%$%g294247294282%_
              (lambda (_%$%g294248294279%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294248294279%_))))
             (_%$%g294246294387%_
              (lambda (_%$%g294248294285%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294248294285%_))
                    (let ((_%$%e294252294287%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294248294285%_))))
                      (let ((_%$%hd294253294290%_ (##car _%$%e294252294287%_))
                            (_%$%tl294254294292%_ (##cdr _%$%e294252294287%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294254294292%_))
                            (let ((_%$%e294255294295%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294254294292%_))))
                              (let ((_%$%hd294256294298%_
                                     (##car _%$%e294255294295%_))
                                    (_%$%tl294257294300%_
                                     (##cdr _%$%e294255294295%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd294256294298%_))
                                    (let ((_g296287_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd294256294298%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target294258294303%_
                                               (##values-ref _g296287_ 0))
                                              (_%$%tl294260294305%_
                                               (##values-ref _g296287_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl294260294305%_))
                                              (letrec ((_%$%loop294261294308%_
                                                        (lambda (_%$%hd294259294311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr294265294313%_
                         _%$%bind294266294314%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd294259294311%_))
                      (let ((_%$%e294262294316%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd294259294311%_))))
                        (let ((_%$%lp-hd294263294319%_
                               (##car _%$%e294262294316%_))
                              (_%$%lp-tl294264294321%_
                               (##cdr _%$%e294262294316%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd294263294319%_))
                              (let ((_%$%e294269294324%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd294263294319%_))))
                                (let ((_%$%hd294270294327%_
                                       (##car _%$%e294269294324%_))
                                      (_%$%tl294271294329%_
                                       (##cdr _%$%e294269294324%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl294271294329%_))
                                      (let ((_%$%e294272294332%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl294271294329%_))))
                                        (let ((_%$%hd294273294335%_
                                               (##car _%$%e294272294332%_))
                                              (_%$%tl294274294337%_
                                               (##cdr _%$%e294272294332%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl294274294337%_))
                                              (let ((__tmp296289
                                                     (cons _%$%hd294273294335%_
                                                           _%$%expr294265294313%_))
                                                    (__tmp296288
                                                     (cons _%$%hd294270294327%_
                                                           _%$%bind294266294314%_)))
                                                (declare (not safe))
                                                (_%$%loop294261294308%_
                                                 _%$%lp-tl294264294321%_
                                                 __tmp296289
                                                 __tmp296288))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g294247294282%_
                                                 _%$%g294248294285%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g294247294282%_
                                         _%$%g294248294285%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g294247294282%_ _%$%g294248294285%_)))))
                      (let ((_%$%expr294267294340%_
                             (reverse _%$%expr294265294313%_))
                            (_%$%bind294268294341%_
                             (reverse _%$%bind294266294314%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294257294300%_))
                            (let ((_%$%e294275294343%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294257294300%_))))
                              (let ((_%$%hd294276294346%_
                                     (##car _%$%e294275294343%_))
                                    (_%$%tl294277294348%_
                                     (##cdr _%$%e294275294343%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294277294348%_))
                                    (let ((_%$e294384%_
                                           (let ((__tmp296292
                                                  (lambda (_%$%g294372294374%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self294244%_
                                                       _%$%g294372294374%_))))
                                                 (__tmp296290
                                                  (let ((__tmp296291
                                                         (lambda (_%$%g294376294379%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g294377294381%_)
                   (cons _%$%g294376294379%_ _%$%g294377294381%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp296291
                                                     '()
                                                     _%$%expr294267294340%_))))
                                             (##fast-call
                                              ormap__0
                                              __tmp296292
                                              __tmp296290))))
                                      (if _%$e294384%_
                                          _%$e294384%_
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self294244%_
                                             _%$%hd294276294346%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294247294282%_
                                       _%$%g294248294285%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294247294282%_ _%$%g294248294285%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop294261294308%_
                                                   _%$%target294258294303%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g294247294282%_
                                                 _%$%g294248294285%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294247294282%_
                                       _%$%g294248294285%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294247294282%_ _%$%g294248294285%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294247294282%_ _%$%g294248294285%_))))))
        (declare (not safe))
        (_%$%g294246294387%_ _%stx294245%_))))
  (define gxc#__find-var-refs-ref%
    (lambda (_%self294169%_ _%stx294170%_)
      (let* ((_%self294179%_ _%self294169%_)
             (_%$%g294191294204%_
              (lambda (_%$%g294192294201%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294192294201%_))))
             (_%$%g294190294241%_
              (lambda (_%$%g294192294207%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294192294207%_))
                    (let ((_%$%e294194294209%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294192294207%_))))
                      (let ((_%$%hd294195294212%_ (##car _%$%e294194294209%_))
                            (_%$%tl294196294214%_ (##cdr _%$%e294194294209%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294196294214%_))
                            (let ((_%$%e294197294217%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294196294214%_))))
                              (let ((_%$%hd294198294220%_
                                     (##car _%$%e294197294217%_))
                                    (_%$%tl294199294222%_
                                     (##cdr _%$%e294197294217%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl294199294222%_))
                                    (let ((__tmp296294
                                           (lambda (_%$%g294236294238%_)
                                             (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%$%hd294198294220%_
                                                _%$%g294236294238%_))))
                                          (__tmp296293
                                           (##unchecked-structure-ref
                                            _%self294179%_
                                            '1
                                            '#f
                                            '#f)))
                                      (##fast-call
                                       find
                                       __tmp296294
                                       __tmp296293))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294191294204%_
                                       _%$%g294192294207%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294191294204%_ _%$%g294192294207%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294191294204%_ _%$%g294192294207%_))))))
        (declare (not safe))
        (_%$%g294190294241%_ _%stx294170%_))))
  (define gxc#find-var-refs-ref%
    (lambda (_%self294147%_ _%stx294148%_)
      (let ((_%self294157%_ _%self294147%_))
        (gxc#__find-var-refs-ref% _%self294157%_ _%stx294148%_))))
  (define gxc#__find-var-refs-setq%
    (lambda (_%self294053%_ _%stx294054%_)
      (let* ((_%self294063%_ _%self294053%_)
             (_%$%g294075294092%_
              (lambda (_%$%g294076294089%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g294076294089%_))))
             (_%$%g294074294144%_
              (lambda (_%$%g294076294095%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g294076294095%_))
                    (let ((_%$%e294079294097%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g294076294095%_))))
                      (let ((_%$%hd294080294100%_ (##car _%$%e294079294097%_))
                            (_%$%tl294081294102%_ (##cdr _%$%e294079294097%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl294081294102%_))
                            (let ((_%$%e294082294105%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl294081294102%_))))
                              (let ((_%$%hd294083294108%_
                                     (##car _%$%e294082294105%_))
                                    (_%$%tl294084294110%_
                                     (##cdr _%$%e294082294105%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl294084294110%_))
                                    (let ((_%$%e294085294113%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl294084294110%_))))
                                      (let ((_%$%hd294086294116%_
                                             (##car _%$%e294085294113%_))
                                            (_%$%tl294087294118%_
                                             (##cdr _%$%e294085294113%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl294087294118%_))
                                            (let ((_%$e294141%_
                                                   (let ((__tmp296296
                                                          (lambda (_%$%g294136294138%_)
                                                            (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%hd294083294108%_
                                                               _%$%g294136294138%_))))
                                                         (__tmp296295
                                                          (##unchecked-structure-ref
                                                           _%self294063%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      find
                                                      __tmp296296
                                                      __tmp296295))))
                                              (if _%$e294141%_
                                                  _%$e294141%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self294063%_
                                                     _%$%hd294086294116%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g294075294092%_
                                               _%$%g294076294095%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g294075294092%_
                                       _%$%g294076294095%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g294075294092%_ _%$%g294076294095%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g294075294092%_ _%$%g294076294095%_))))))
        (declare (not safe))
        (_%$%g294074294144%_ _%stx294054%_))))
  (define gxc#find-var-refs-setq%
    (lambda (_%self294031%_ _%stx294032%_)
      (let ((_%self294041%_ _%self294031%_))
        (gxc#__find-var-refs-setq% _%self294041%_ _%stx294032%_)))))
