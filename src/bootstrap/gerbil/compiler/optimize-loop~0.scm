(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::loop-uses::t
    (let ((__tmp355839 (list gxc#::find-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::loop-uses::t
       '::loop-uses
       __tmp355839
       '(id record tests)
       '()
       '#f)))
  (define gxc#::loop-uses?
    (let () (##fast-call __make-class-predicate gxc#::loop-uses::t)))
  (define gxc#::loop-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'tests)))
  (define gxc#::loop-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'tests)))
  (define gxc#&::loop-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'tests)))
  (define gxc#&::loop-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'tests)))
  (define gxc#__make-::loop-uses__%
    (lambda (_%@@keywords354694%_
             _%$%id354689354695%_
             _%$%record354690354697%_
             _%$%tests354691354699%_)
      (let* ((_%id354702%_
              (if (eq? _%$%id354689354695%_ absent-value)
                  '#f
                  _%$%id354689354695%_))
             (_%record354704%_
              (if (eq? _%$%record354690354697%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record354690354697%_))
             (_%tests354706%_
              (if (eq? _%$%tests354691354699%_ absent-value)
                  '()
                  _%$%tests354691354699%_))
             (_%record354718%_ _%record354704%_))
        (##structure
         gxc#::loop-uses::t
         _%id354702%_
         _%record354718%_
         _%tests354706%_))))
  (define gxc#__make-::loop-uses__@
    (letrec ((_g355843_
              (lambda (_g355844_
                       #!optional
                       (_g355846_ '#!missing-argument)
                       #!rest
                       _g355845_)
                (if (##vector? _g355844_)
                    (let _g355847_ ((_g355849_ _g355846_) (_g355850_ #f))
                      (cond ((##not (##pair? _g355849_))
                             (##apply gxc#__make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355846_))
                            ((##keyword? (##car _g355849_))
                             (let _g355848_ ((_g355849_ _g355849_)
                                             (_g355840_ absent-value)
                                             (_g355841_ absent-value)
                                             (_g355842_ absent-value))
                               (if (##pair? _g355849_)
                                   (let ((_g355851_ (##car _g355849_))
                                         (_g355852_ (##cdr _g355849_)))
                                     (cond ((##not (##pair? _g355852_))
                                            (##apply keyword-dispatch
                                                     _g355844_
                                                     _g355843_
                                                     _g355846_))
                                           ((and (##eq? _g355851_ 'id:)
                                                 (##eq? _g355840_
                                                        absent-value))
                                            (_g355848_
                                             (##cdr _g355852_)
                                             (##car _g355852_)
                                             _g355841_
                                             _g355842_))
                                           ((and (##eq? _g355851_ 'record:)
                                                 (##eq? _g355841_
                                                        absent-value))
                                            (_g355848_
                                             (##cdr _g355852_)
                                             _g355840_
                                             (##car _g355852_)
                                             _g355842_))
                                           ((and (##eq? _g355851_ 'tests:)
                                                 (##eq? _g355842_
                                                        absent-value))
                                            (_g355848_
                                             (##cdr _g355852_)
                                             _g355840_
                                             _g355841_
                                             (##car _g355852_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355844_
                                                     _g355843_
                                                     _g355846_))))
                                   (if _g355850_
                                       (begin
                                         (##set-cdr! _g355850_ '())
                                         (##apply gxc#__make-::loop-uses__%
                                                  #f
                                                  _g355840_
                                                  _g355841_
                                                  _g355842_
                                                  _g355846_))
                                       (gxc#__make-::loop-uses__%
                                        #f
                                        _g355840_
                                        _g355841_
                                        _g355842_)))))
                            ((or (##eq? (##car _g355849_) '#!key)
                                 (##eq? (##car _g355849_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355844_
                                      _g355843_
                                      _g355846_))
                            (else (_g355847_ (##cdr _g355849_) _g355849_))))
                    (##apply gxc#__make-::loop-uses__%
                             _g355844_
                             (symbolic-table-ref _g355844_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355844_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355844_
                              'tests:
                              absent-value)
                             (if (##eq? _g355846_ '#!missing-argument)
                                 _g355845_
                                 (##cons _g355846_ _g355845_)))))))
      _g355843_))
  (define gxc#__make-::loop-uses
    (lambda _%$%args354692354740%_
      (gxc#__make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args354692354740%_)))
  (define gxc#make-::loop-uses__%
    (lambda (_%@@keywords354634%_
             _%$%id354629354635%_
             _%$%record354630354637%_
             _%$%tests354631354639%_)
      (let* ((_%id354642%_
              (if (eq? _%$%id354629354635%_ absent-value)
                  '#f
                  _%$%id354629354635%_))
             (_%record354645%_
              (if (eq? _%$%record354630354637%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record354630354637%_))
             (_%tests354647%_
              (if (eq? _%$%tests354631354639%_ absent-value)
                  '()
                  _%$%tests354631354639%_))
             (_%record354663%_
              (let ((_%val354660%_ _%record354645%_))
                (if (procedure? _%val354660%_)
                    _%val354660%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val354660%_))
                      '#!void)))))
        (gxc#__make-::loop-uses__%
         '#f
         _%id354642%_
         _%record354663%_
         _%tests354647%_))))
  (define gxc#make-::loop-uses__@
    (letrec ((_g355856_
              (lambda (_g355857_
                       #!optional
                       (_g355859_ '#!missing-argument)
                       #!rest
                       _g355858_)
                (if (##vector? _g355857_)
                    (let _g355860_ ((_g355862_ _g355859_) (_g355863_ #f))
                      (cond ((##not (##pair? _g355862_))
                             (##apply gxc#make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355859_))
                            ((##keyword? (##car _g355862_))
                             (let _g355861_ ((_g355862_ _g355862_)
                                             (_g355853_ absent-value)
                                             (_g355854_ absent-value)
                                             (_g355855_ absent-value))
                               (if (##pair? _g355862_)
                                   (let ((_g355864_ (##car _g355862_))
                                         (_g355865_ (##cdr _g355862_)))
                                     (cond ((##not (##pair? _g355865_))
                                            (##apply keyword-dispatch
                                                     _g355857_
                                                     _g355856_
                                                     _g355859_))
                                           ((and (##eq? _g355864_ 'id:)
                                                 (##eq? _g355853_
                                                        absent-value))
                                            (_g355861_
                                             (##cdr _g355865_)
                                             (##car _g355865_)
                                             _g355854_
                                             _g355855_))
                                           ((and (##eq? _g355864_ 'record:)
                                                 (##eq? _g355854_
                                                        absent-value))
                                            (_g355861_
                                             (##cdr _g355865_)
                                             _g355853_
                                             (##car _g355865_)
                                             _g355855_))
                                           ((and (##eq? _g355864_ 'tests:)
                                                 (##eq? _g355855_
                                                        absent-value))
                                            (_g355861_
                                             (##cdr _g355865_)
                                             _g355853_
                                             _g355854_
                                             (##car _g355865_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355857_
                                                     _g355856_
                                                     _g355859_))))
                                   (if _g355863_
                                       (begin
                                         (##set-cdr! _g355863_ '())
                                         (##apply gxc#make-::loop-uses__%
                                                  #f
                                                  _g355853_
                                                  _g355854_
                                                  _g355855_
                                                  _g355859_))
                                       (gxc#make-::loop-uses__%
                                        #f
                                        _g355853_
                                        _g355854_
                                        _g355855_)))))
                            ((or (##eq? (##car _g355862_) '#!key)
                                 (##eq? (##car _g355862_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355857_
                                      _g355856_
                                      _g355859_))
                            (else (_g355860_ (##cdr _g355862_) _g355862_))))
                    (##apply gxc#make-::loop-uses__%
                             _g355857_
                             (symbolic-table-ref _g355857_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355857_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355857_
                              'tests:
                              absent-value)
                             (if (##eq? _g355859_ '#!missing-argument)
                                 _g355858_
                                 (##cons _g355859_ _g355858_)))))))
      _g355856_))
  (define gxc#make-::loop-uses
    (lambda _%$%args354632354685%_
      (gxc#make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args354632354685%_)))
  (define gxc#__::loop-uses-record-set!
    (lambda (_%$obj354603%_ _%record354604%_)
      (let* ((_%$obj354613%_ _%$obj354603%_)
             (_%record354618%_ _%record354604%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj354613%_
         'record
         _%record354618%_))))
  (define gxc#::loop-uses-record-set!
    (lambda (_%$obj354570%_ _%record354572%_)
      (let* ((_%$obj354585%_
              (let ((_%val354582%_ _%$obj354570%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::loop-uses::t
                       _%val354582%_))
                    _%val354582%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::loop-uses? val)
                         'value:
                         _%val354582%_))
                      '#!void))))
             (_%record354593%_
              (let ((_%val354590%_ _%record354572%_))
                (if (procedure? _%val354590%_)
                    _%val354590%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val354590%_))
                      '#!void)))))
        (gxc#__::loop-uses-record-set! _%$obj354585%_ _%record354593%_))))
  (define gxc#::loop-uses-bind-methods!
    (let ((__tmp355866
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#ref
                gxc#loop-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#call
                gxc#loop-use-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#if
                gxc#loop-use-if%))
             (let () (##fast-call __seal-class! gxc#::loop-uses::t)))))
      (##fast-call make-atomic-promise __tmp355866)))
  (define gxc#__find-loop-uses__%
    (lambda (_%@@keywords354499%_
             _%$%id354495354500%_
             _%$%record354496354501%_
             _%stx354502%_)
      (let* ((_%id354504%_
              (if (eq? _%$%id354495354500%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id354495354500%_))
             (_%record354506%_
              (if (eq? _%$%record354496354501%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record354496354501%_))
             (_%record354517%_ _%record354506%_))
        (force gxc#::loop-uses-bind-methods!)
        (let* ((_%self354551%_
                (let* ((_%id354529%_ _%id354504%_)
                       (_%record354532%_ _%record354517%_)
                       (_%tests354535%_ '())
                       (_%record354542%_
                        (let ((_%val354539%_ _%record354532%_))
                          _%val354539%_)))
                  (gxc#__make-::loop-uses__%
                   '#f
                   _%id354529%_
                   _%record354542%_
                   _%tests354535%_)))
               (__tmp355867
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self354551%_
                     _%stx354502%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp355867
           gxc#current-compile-method
           _%self354551%_)))))
  (define gxc#__find-loop-uses__@
    (letrec ((_g355870_
              (lambda (_g355871_
                       #!optional
                       (_g355873_ '#!missing-argument)
                       #!rest
                       _g355872_)
                (if (##vector? _g355871_)
                    (let _g355874_ ((_g355876_ _g355873_) (_g355877_ #f))
                      (cond ((##not (##pair? _g355876_))
                             (##apply gxc#__find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g355873_))
                            ((##keyword? (##car _g355876_))
                             (let _g355875_ ((_g355876_ _g355876_)
                                             (_g355868_ absent-value)
                                             (_g355869_ absent-value))
                               (if (##pair? _g355876_)
                                   (let ((_g355878_ (##car _g355876_))
                                         (_g355879_ (##cdr _g355876_)))
                                     (cond ((##not (##pair? _g355879_))
                                            (##apply keyword-dispatch
                                                     _g355871_
                                                     _g355870_
                                                     _g355873_))
                                           ((and (##eq? _g355878_ 'id:)
                                                 (##eq? _g355868_
                                                        absent-value))
                                            (_g355875_
                                             (##cdr _g355879_)
                                             (##car _g355879_)
                                             _g355869_))
                                           ((and (##eq? _g355878_ 'record:)
                                                 (##eq? _g355869_
                                                        absent-value))
                                            (_g355875_
                                             (##cdr _g355879_)
                                             _g355868_
                                             (##car _g355879_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355871_
                                                     _g355870_
                                                     _g355873_))))
                                   (if _g355877_
                                       (begin
                                         (##set-cdr! _g355877_ '())
                                         (##apply gxc#__find-loop-uses__%
                                                  #f
                                                  _g355868_
                                                  _g355869_
                                                  _g355873_))
                                       (gxc#__find-loop-uses__%
                                        #f
                                        _g355868_
                                        _g355869_)))))
                            ((or (##eq? (##car _g355876_) '#!key)
                                 (##eq? (##car _g355876_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355871_
                                      _g355870_
                                      _g355873_))
                            (else (_g355874_ (##cdr _g355876_) _g355876_))))
                    (##apply gxc#__find-loop-uses__%
                             _g355871_
                             (symbolic-table-ref _g355871_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355871_
                              'record:
                              absent-value)
                             (if (##eq? _g355873_ '#!missing-argument)
                                 _g355872_
                                 (##cons _g355873_ _g355872_)))))))
      _g355870_))
  (define gxc#__find-loop-uses
    (lambda _%$%args354497354566%_
      (gxc#__find-loop-uses__@ '#(#f id: record:) _%$%args354497354566%_)))
  (define gxc#find-loop-uses__%
    (lambda (_%@@keywords354447%_
             _%$%id354443354448%_
             _%$%record354444354449%_
             _%stx354450%_)
      (let* ((_%id354453%_
              (if (eq? _%$%id354443354448%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id354443354448%_))
             (_%record354455%_
              (if (eq? _%$%record354444354449%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record354444354449%_))
             (_%record354469%_
              (let ((_%val354466%_ _%record354455%_))
                (if (procedure? _%val354466%_)
                    _%val354466%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-loop.ss\"@13.51-13.57"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val354466%_))
                      '#!void)))))
        (gxc#__find-loop-uses__%
         '#f
         _%id354453%_
         _%record354469%_
         _%stx354450%_))))
  (define gxc#find-loop-uses__@
    (letrec ((_g355882_
              (lambda (_g355883_
                       #!optional
                       (_g355885_ '#!missing-argument)
                       #!rest
                       _g355884_)
                (if (##vector? _g355883_)
                    (let _g355886_ ((_g355888_ _g355885_) (_g355889_ #f))
                      (cond ((##not (##pair? _g355888_))
                             (##apply gxc#find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g355885_))
                            ((##keyword? (##car _g355888_))
                             (let _g355887_ ((_g355888_ _g355888_)
                                             (_g355880_ absent-value)
                                             (_g355881_ absent-value))
                               (if (##pair? _g355888_)
                                   (let ((_g355890_ (##car _g355888_))
                                         (_g355891_ (##cdr _g355888_)))
                                     (cond ((##not (##pair? _g355891_))
                                            (##apply keyword-dispatch
                                                     _g355883_
                                                     _g355882_
                                                     _g355885_))
                                           ((and (##eq? _g355890_ 'id:)
                                                 (##eq? _g355880_
                                                        absent-value))
                                            (_g355887_
                                             (##cdr _g355891_)
                                             (##car _g355891_)
                                             _g355881_))
                                           ((and (##eq? _g355890_ 'record:)
                                                 (##eq? _g355881_
                                                        absent-value))
                                            (_g355887_
                                             (##cdr _g355891_)
                                             _g355880_
                                             (##car _g355891_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355883_
                                                     _g355882_
                                                     _g355885_))))
                                   (if _g355889_
                                       (begin
                                         (##set-cdr! _g355889_ '())
                                         (##apply gxc#find-loop-uses__%
                                                  #f
                                                  _g355880_
                                                  _g355881_
                                                  _g355885_))
                                       (gxc#find-loop-uses__%
                                        #f
                                        _g355880_
                                        _g355881_)))))
                            ((or (##eq? (##car _g355888_) '#!key)
                                 (##eq? (##car _g355888_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355883_
                                      _g355882_
                                      _g355885_))
                            (else (_g355886_ (##cdr _g355888_) _g355888_))))
                    (##apply gxc#find-loop-uses__%
                             _g355883_
                             (symbolic-table-ref _g355883_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355883_
                              'record:
                              absent-value)
                             (if (##eq? _g355885_ '#!missing-argument)
                                 _g355884_
                                 (##cons _g355885_ _g355884_)))))))
      _g355882_))
  (define gxc#find-loop-uses
    (lambda _%$%args354445354491%_
      (gxc#find-loop-uses__@ '#(#f id: record:) _%$%args354445354491%_)))
  (define gxc#__loop-use-ref%
    (lambda (_%self354371%_ _%stx354372%_)
      (let* ((_%self354381%_ _%self354371%_)
             (_%$%g354393354406%_
              (lambda (_%$%g354394354403%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g354394354403%_))))
             (_%$%g354392354439%_
              (lambda (_%$%g354394354409%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g354394354409%_))
                    (let ((_%$%e354396354411%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g354394354409%_))))
                      (let ((_%$%hd354397354414%_ (##car _%$%e354396354411%_))
                            (_%$%tl354398354416%_ (##cdr _%$%e354396354411%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl354398354416%_))
                            (let ((_%$%e354399354419%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl354398354416%_))))
                              (let ((_%$%hd354400354422%_
                                     (##car _%$%e354399354419%_))
                                    (_%$%tl354401354424%_
                                     (##cdr _%$%e354399354419%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl354401354424%_))
                                    (let ((__tmp355892
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self354381%_
                                              'id))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       __tmp355892
                                       _%$%hd354400354422%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g354393354406%_
                                       _%$%g354394354409%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g354393354406%_ _%$%g354394354409%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g354393354406%_ _%$%g354394354409%_))))))
        (declare (not safe))
        (_%$%g354392354439%_ _%stx354372%_))))
  (define gxc#loop-use-ref%
    (lambda (_%self354349%_ _%stx354350%_)
      (let ((_%self354359%_ _%self354349%_))
        (gxc#__loop-use-ref% _%self354359%_ _%stx354350%_))))
  (define gxc#__loop-use-call%
    (lambda (_%self354236%_ _%stx354237%_)
      (let* ((_%self354246%_ _%self354236%_)
             (_%__stx354759354760%_ _%stx354237%_)
             (_%$%g354259354279%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354759354760%_)))))
        (let ((_%__kont354761354762%_
               (lambda (_%$%g354261354323%_ _%$%g354262354324%_)
                 (let ((__tmp355894
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self354246%_
                           'record)))
                       (__tmp355893
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self354246%_
                           'tests))))
                   (declare (not safe))
                   (__tmp355894 _%$%g354261354323%_ __tmp355893))
                 (let ((__tmp355895
                        (lambda (_%$%g354341354343%_)
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self354246%_
                             _%$%g354341354343%_)))))
                   (##fast-call ormap__0 __tmp355895 _%$%g354261354323%_))))
              (_%__kont354763354764%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#find-body%
                    _%self354246%_
                    _%stx354237%_)))))
          (let ((_%__match354794354795%_
                 (lambda (_%$%e354263354291%_
                          _%$%hd354264354294%_
                          _%$%tl354265354296%_
                          _%$%e354266354299%_
                          _%$%hd354267354302%_
                          _%$%tl354268354304%_
                          _%$%e354269354307%_
                          _%$%hd354270354310%_
                          _%$%tl354271354312%_
                          _%$%e354272354315%_
                          _%$%hd354273354318%_
                          _%$%tl354274354320%_)
                   (let ((_%$%g354261354323%_ _%$%tl354268354304%_)
                         (_%$%g354262354324%_ _%$%hd354273354318%_))
                     (if (let ((__tmp355896
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self354246%_
                                   'id))))
                           (##fast-call
                            gxc#compile-free-identifier=?
                            __tmp355896
                            _%$%g354262354324%_))
                         (_%__kont354761354762%_
                          _%$%g354261354323%_
                          _%$%g354262354324%_)
                         (_%__kont354763354764%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354759354760%_))
                (let ((_%$%e354263354291%_
                       (let () (##fast-call gx#stx-e _%__stx354759354760%_))))
                  (let ((_%$%tl354265354296%_ (##cdr _%$%e354263354291%_))
                        (_%$%hd354264354294%_ (##car _%$%e354263354291%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl354265354296%_))
                        (let ((_%$%e354266354299%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl354265354296%_))))
                          (let ((_%$%tl354268354304%_
                                 (##cdr _%$%e354266354299%_))
                                (_%$%hd354267354302%_
                                 (##car _%$%e354266354299%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd354267354302%_))
                                (let ((_%$%e354269354307%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd354267354302%_))))
                                  (let ((_%$%tl354271354312%_
                                         (##cdr _%$%e354269354307%_))
                                        (_%$%hd354270354310%_
                                         (##car _%$%e354269354307%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd354270354310%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd354270354310%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl354271354312%_))
                                                (let ((_%$%e354272354315%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl354271354312%_))))
                                                  (let ((_%$%tl354274354320%_
                                                         (##cdr _%$%e354272354315%_))
                                                        (_%$%hd354273354318%_
                                                         (##car _%$%e354272354315%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl354274354320%_))
                                                        (_%__match354794354795%_
                                                         _%$%e354263354291%_
                                                         _%$%hd354264354294%_
                                                         _%$%tl354265354296%_
                                                         _%$%e354266354299%_
                                                         _%$%hd354267354302%_
                                                         _%$%tl354268354304%_
                                                         _%$%e354269354307%_
                                                         _%$%hd354270354310%_
                                                         _%$%tl354271354312%_
                                                         _%$%e354272354315%_
                                                         _%$%hd354273354318%_
                                                         _%$%tl354274354320%_)
                                                        (_%__kont354763354764%_))))
                                                (_%__kont354763354764%_))
                                            (_%__kont354763354764%_))
                                        (_%__kont354763354764%_))))
                                (_%__kont354763354764%_))))
                        (_%__kont354763354764%_))))
                (_%__kont354763354764%_)))))))
  (define gxc#loop-use-call%
    (lambda (_%self354214%_ _%stx354215%_)
      (let ((_%self354224%_ _%self354214%_))
        (gxc#__loop-use-call% _%self354224%_ _%stx354215%_))))
  (define gxc#__loop-use-if%
    (lambda (_%self354100%_ _%stx354101%_)
      (let* ((_%self354110%_ _%self354100%_)
             (_%$%g354122354143%_
              (lambda (_%$%g354123354140%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g354123354140%_))))
             (_%$%g354121354211%_
              (lambda (_%$%g354123354146%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g354123354146%_))
                    (let ((_%$%e354127354148%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g354123354146%_))))
                      (let ((_%$%hd354128354151%_ (##car _%$%e354127354148%_))
                            (_%$%tl354129354153%_ (##cdr _%$%e354127354148%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl354129354153%_))
                            (let ((_%$%e354130354156%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl354129354153%_))))
                              (let ((_%$%hd354131354159%_
                                     (##car _%$%e354130354156%_))
                                    (_%$%tl354132354161%_
                                     (##cdr _%$%e354130354156%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl354132354161%_))
                                    (let ((_%$%e354133354164%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl354132354161%_))))
                                      (let ((_%$%hd354134354167%_
                                             (##car _%$%e354133354164%_))
                                            (_%$%tl354135354169%_
                                             (##cdr _%$%e354133354164%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl354135354169%_))
                                            (let ((_%$%e354136354172%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl354135354169%_))))
                                              (let ((_%$%hd354137354175%_
                                                     (##car _%$%e354136354172%_))
                                                    (_%$%tl354138354177%_
                                                     (##cdr _%$%e354136354172%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl354138354177%_))
                                                    (let ((_%$e354200%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self354110%_
                                                              _%$%hd354131354159%_))))
                                                      (if _%$e354200%_
                                                          _%$e354200%_
                                                          (let ((_%$e354208%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((_%then354203%_
                                (let ()
                                  (##fast-call __struct-copy _%self354110%_))))
                           (let ((__tmp355897
                                  (cons _%$%hd354131354159%_
                                        (let ()
                                          (##fast-call
                                           unchecked-slot-ref
                                           _%self354110%_
                                           'tests)))))
                             (##fast-call
                              unchecked-slot-set!
                              _%then354203%_
                              'tests
                              __tmp355897))
                           (let ()
                             (##fast-call
                              gxc#compile-e__1
                              _%then354203%_
                              _%$%hd354134354167%_)))))
                    (if _%$e354208%_
                        _%$e354208%_
                        (let ()
                          (##fast-call
                           gxc#compile-e__1
                           _%self354110%_
                           _%$%hd354137354175%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g354122354143%_
                                                       _%$%g354123354146%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g354122354143%_
                                               _%$%g354123354146%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g354122354143%_
                                       _%$%g354123354146%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g354122354143%_ _%$%g354123354146%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g354122354143%_ _%$%g354123354146%_))))))
        (declare (not safe))
        (_%$%g354121354211%_ _%stx354101%_))))
  (define gxc#loop-use-if%
    (lambda (_%self354078%_ _%stx354079%_)
      (let ((_%self354088%_ _%self354078%_))
        (gxc#__loop-use-if% _%self354088%_ _%stx354079%_))))
  (define gxc#::spine-uses::t
    (let ((__tmp355899 (list gxc#::loop-uses::t))
          (__tmp355898 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::spine-uses::t
       '::spine-uses
       __tmp355899
       '(locals links)
       __tmp355898
       '#f)))
  (define gxc#::spine-uses?
    (let () (##fast-call __make-class-predicate gxc#::spine-uses::t)))
  (define gxc#::spine-uses-locals
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-links
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'tests)))
  (define gxc#::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'tests)))
  (define gxc#&::spine-uses-locals
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-links
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'tests)))
  (define gxc#&::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'tests)))
  (define gxc#__make-::spine-uses__%
    (lambda (_%@@keywords354013%_
             _%$%id354006354014%_
             _%$%record354007354016%_
             _%$%tests354008354018%_
             _%$%locals354009354020%_
             _%$%links354010354022%_)
      (let* ((_%id354025%_
              (if (eq? _%$%id354006354014%_ absent-value)
                  '#f
                  _%$%id354006354014%_))
             (_%record354027%_
              (if (eq? _%$%record354007354016%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record354007354016%_))
             (_%tests354029%_
              (if (eq? _%$%tests354008354018%_ absent-value)
                  '()
                  _%$%tests354008354018%_))
             (_%locals354031%_
              (if (eq? _%$%locals354009354020%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals354009354020%_))
             (_%links354033%_
              (if (eq? _%$%links354010354022%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links354010354022%_))
             (_%record354047%_ _%record354027%_)
             (_%locals354052%_ _%locals354031%_)
             (_%links354055%_ _%links354033%_))
        (##structure
         gxc#::spine-uses::t
         _%id354025%_
         _%record354047%_
         _%tests354029%_
         _%locals354052%_
         _%links354055%_))))
  (define gxc#__make-::spine-uses__@
    (letrec ((_g355905_
              (lambda (_g355906_
                       #!optional
                       (_g355908_ '#!missing-argument)
                       #!rest
                       _g355907_)
                (if (##vector? _g355906_)
                    (let _g355909_ ((_g355911_ _g355908_) (_g355912_ #f))
                      (cond ((##not (##pair? _g355911_))
                             (##apply gxc#__make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355908_))
                            ((##keyword? (##car _g355911_))
                             (let _g355910_ ((_g355911_ _g355911_)
                                             (_g355900_ absent-value)
                                             (_g355901_ absent-value)
                                             (_g355902_ absent-value)
                                             (_g355903_ absent-value)
                                             (_g355904_ absent-value))
                               (if (##pair? _g355911_)
                                   (let ((_g355913_ (##car _g355911_))
                                         (_g355914_ (##cdr _g355911_)))
                                     (cond ((##not (##pair? _g355914_))
                                            (##apply keyword-dispatch
                                                     _g355906_
                                                     _g355905_
                                                     _g355908_))
                                           ((and (##eq? _g355913_ 'id:)
                                                 (##eq? _g355900_
                                                        absent-value))
                                            (_g355910_
                                             (##cdr _g355914_)
                                             (##car _g355914_)
                                             _g355901_
                                             _g355902_
                                             _g355903_
                                             _g355904_))
                                           ((and (##eq? _g355913_ 'record:)
                                                 (##eq? _g355901_
                                                        absent-value))
                                            (_g355910_
                                             (##cdr _g355914_)
                                             _g355900_
                                             (##car _g355914_)
                                             _g355902_
                                             _g355903_
                                             _g355904_))
                                           ((and (##eq? _g355913_ 'tests:)
                                                 (##eq? _g355902_
                                                        absent-value))
                                            (_g355910_
                                             (##cdr _g355914_)
                                             _g355900_
                                             _g355901_
                                             (##car _g355914_)
                                             _g355903_
                                             _g355904_))
                                           ((and (##eq? _g355913_ 'locals:)
                                                 (##eq? _g355903_
                                                        absent-value))
                                            (_g355910_
                                             (##cdr _g355914_)
                                             _g355900_
                                             _g355901_
                                             _g355902_
                                             (##car _g355914_)
                                             _g355904_))
                                           ((and (##eq? _g355913_ 'links:)
                                                 (##eq? _g355904_
                                                        absent-value))
                                            (_g355910_
                                             (##cdr _g355914_)
                                             _g355900_
                                             _g355901_
                                             _g355902_
                                             _g355903_
                                             (##car _g355914_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355906_
                                                     _g355905_
                                                     _g355908_))))
                                   (if _g355912_
                                       (begin
                                         (##set-cdr! _g355912_ '())
                                         (##apply gxc#__make-::spine-uses__%
                                                  #f
                                                  _g355900_
                                                  _g355901_
                                                  _g355902_
                                                  _g355903_
                                                  _g355904_
                                                  _g355908_))
                                       (gxc#__make-::spine-uses__%
                                        #f
                                        _g355900_
                                        _g355901_
                                        _g355902_
                                        _g355903_
                                        _g355904_)))))
                            ((or (##eq? (##car _g355911_) '#!key)
                                 (##eq? (##car _g355911_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355906_
                                      _g355905_
                                      _g355908_))
                            (else (_g355909_ (##cdr _g355911_) _g355911_))))
                    (##apply gxc#__make-::spine-uses__%
                             _g355906_
                             (symbolic-table-ref _g355906_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355906_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355906_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g355906_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g355906_
                              'links:
                              absent-value)
                             (if (##eq? _g355908_ '#!missing-argument)
                                 _g355907_
                                 (##cons _g355908_ _g355907_)))))))
      _g355905_))
  (define gxc#__make-::spine-uses
    (lambda _%$%args354011354075%_
      (gxc#__make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args354011354075%_)))
  (define gxc#make-::spine-uses__%
    (lambda (_%@@keywords353935%_
             _%$%id353928353936%_
             _%$%record353929353938%_
             _%$%tests353930353940%_
             _%$%locals353931353942%_
             _%$%links353932353944%_)
      (let* ((_%id353947%_
              (if (eq? _%$%id353928353936%_ absent-value)
                  '#f
                  _%$%id353928353936%_))
             (_%record353950%_
              (if (eq? _%$%record353929353938%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353929353938%_))
             (_%tests353952%_
              (if (eq? _%$%tests353930353940%_ absent-value)
                  '()
                  _%$%tests353930353940%_))
             (_%locals353955%_
              (if (eq? _%$%locals353931353942%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals353931353942%_))
             (_%links353957%_
              (if (eq? _%$%links353932353944%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353932353944%_))
             (_%record353974%_
              (let ((_%val353971%_ _%record353950%_))
                (if (procedure? _%val353971%_)
                    _%val353971%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val353971%_))
                      '#!void))))
             (_%locals353979%_
              (let ((_g355822_ _%locals353955%_))
                (if (##structure-direct-instance-of? _g355822_ 'HashTable::t)
                    _g355822_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355822_)))))
             (_%links353982%_
              (let ((_g355823_ _%links353957%_))
                (if (##structure-direct-instance-of? _g355823_ 'HashTable::t)
                    _g355823_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355823_))))))
        (gxc#__make-::spine-uses__%
         '#f
         _%id353947%_
         _%record353974%_
         _%tests353952%_
         _%locals353979%_
         _%links353982%_))))
  (define gxc#make-::spine-uses__@
    (letrec ((_g355920_
              (lambda (_g355921_
                       #!optional
                       (_g355923_ '#!missing-argument)
                       #!rest
                       _g355922_)
                (if (##vector? _g355921_)
                    (let _g355924_ ((_g355926_ _g355923_) (_g355927_ #f))
                      (cond ((##not (##pair? _g355926_))
                             (##apply gxc#make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355923_))
                            ((##keyword? (##car _g355926_))
                             (let _g355925_ ((_g355926_ _g355926_)
                                             (_g355915_ absent-value)
                                             (_g355916_ absent-value)
                                             (_g355917_ absent-value)
                                             (_g355918_ absent-value)
                                             (_g355919_ absent-value))
                               (if (##pair? _g355926_)
                                   (let ((_g355928_ (##car _g355926_))
                                         (_g355929_ (##cdr _g355926_)))
                                     (cond ((##not (##pair? _g355929_))
                                            (##apply keyword-dispatch
                                                     _g355921_
                                                     _g355920_
                                                     _g355923_))
                                           ((and (##eq? _g355928_ 'id:)
                                                 (##eq? _g355915_
                                                        absent-value))
                                            (_g355925_
                                             (##cdr _g355929_)
                                             (##car _g355929_)
                                             _g355916_
                                             _g355917_
                                             _g355918_
                                             _g355919_))
                                           ((and (##eq? _g355928_ 'record:)
                                                 (##eq? _g355916_
                                                        absent-value))
                                            (_g355925_
                                             (##cdr _g355929_)
                                             _g355915_
                                             (##car _g355929_)
                                             _g355917_
                                             _g355918_
                                             _g355919_))
                                           ((and (##eq? _g355928_ 'tests:)
                                                 (##eq? _g355917_
                                                        absent-value))
                                            (_g355925_
                                             (##cdr _g355929_)
                                             _g355915_
                                             _g355916_
                                             (##car _g355929_)
                                             _g355918_
                                             _g355919_))
                                           ((and (##eq? _g355928_ 'locals:)
                                                 (##eq? _g355918_
                                                        absent-value))
                                            (_g355925_
                                             (##cdr _g355929_)
                                             _g355915_
                                             _g355916_
                                             _g355917_
                                             (##car _g355929_)
                                             _g355919_))
                                           ((and (##eq? _g355928_ 'links:)
                                                 (##eq? _g355919_
                                                        absent-value))
                                            (_g355925_
                                             (##cdr _g355929_)
                                             _g355915_
                                             _g355916_
                                             _g355917_
                                             _g355918_
                                             (##car _g355929_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355921_
                                                     _g355920_
                                                     _g355923_))))
                                   (if _g355927_
                                       (begin
                                         (##set-cdr! _g355927_ '())
                                         (##apply gxc#make-::spine-uses__%
                                                  #f
                                                  _g355915_
                                                  _g355916_
                                                  _g355917_
                                                  _g355918_
                                                  _g355919_
                                                  _g355923_))
                                       (gxc#make-::spine-uses__%
                                        #f
                                        _g355915_
                                        _g355916_
                                        _g355917_
                                        _g355918_
                                        _g355919_)))))
                            ((or (##eq? (##car _g355926_) '#!key)
                                 (##eq? (##car _g355926_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355921_
                                      _g355920_
                                      _g355923_))
                            (else (_g355924_ (##cdr _g355926_) _g355926_))))
                    (##apply gxc#make-::spine-uses__%
                             _g355921_
                             (symbolic-table-ref _g355921_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355921_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355921_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g355921_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g355921_
                              'links:
                              absent-value)
                             (if (##eq? _g355923_ '#!missing-argument)
                                 _g355922_
                                 (##cons _g355923_ _g355922_)))))))
      _g355920_))
  (define gxc#make-::spine-uses
    (lambda _%$%args353933354002%_
      (gxc#make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args353933354002%_)))
  (define gxc#__::spine-uses-locals-set!
    (lambda (_%$obj353902%_ _%locals353903%_)
      (let* ((_%$obj353912%_ _%$obj353902%_)
             (_%locals353917%_ _%locals353903%_))
        (##unchecked-structure-set!
         _%$obj353912%_
         _%locals353917%_
         '4
         '#f
         '#f))))
  (define gxc#::spine-uses-locals-set!
    (lambda (_%$obj353873%_ _%locals353874%_)
      (let* ((_%$obj353887%_
              (let ((_%val353884%_ _%$obj353873%_))
                (if (##structure-direct-instance-of?
                     _%val353884%_
                     'gxc#::spine-uses::t)
                    _%val353884%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val353884%_))
                      '#!void))))
             (_%locals353892%_
              (let ((_g355824_ _%locals353874%_))
                (if (##structure-direct-instance-of? _g355824_ 'HashTable::t)
                    _g355824_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355824_))))))
        (gxc#__::spine-uses-locals-set! _%$obj353887%_ _%locals353892%_))))
  (define gxc#__::spine-uses-links-set!
    (lambda (_%$obj353848%_ _%links353849%_)
      (let* ((_%$obj353858%_ _%$obj353848%_) (_%links353863%_ _%links353849%_))
        (##unchecked-structure-set!
         _%$obj353858%_
         _%links353863%_
         '5
         '#f
         '#f))))
  (define gxc#::spine-uses-links-set!
    (lambda (_%$obj353819%_ _%links353820%_)
      (let* ((_%$obj353833%_
              (let ((_%val353830%_ _%$obj353819%_))
                (if (##structure-direct-instance-of?
                     _%val353830%_
                     'gxc#::spine-uses::t)
                    _%val353830%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val353830%_))
                      '#!void))))
             (_%links353838%_
              (let ((_g355825_ _%links353820%_))
                (if (##structure-direct-instance-of? _g355825_ 'HashTable::t)
                    _g355825_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355825_))))))
        (gxc#__::spine-uses-links-set! _%$obj353833%_ _%links353838%_))))
  (define gxc#__::spine-uses-record-set!
    (lambda (_%$obj353794%_ _%record353795%_)
      (let* ((_%$obj353804%_ _%$obj353794%_)
             (_%record353809%_ _%record353795%_))
        (##unchecked-structure-set!
         _%$obj353804%_
         _%record353809%_
         '2
         '#f
         '#f))))
  (define gxc#::spine-uses-record-set!
    (lambda (_%$obj353761%_ _%record353763%_)
      (let* ((_%$obj353776%_
              (let ((_%val353773%_ _%$obj353761%_))
                (if (##structure-direct-instance-of?
                     _%val353773%_
                     'gxc#::spine-uses::t)
                    _%val353773%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val353773%_))
                      '#!void))))
             (_%record353784%_
              (let ((_%val353781%_ _%record353763%_))
                (if (procedure? _%val353781%_)
                    _%val353781%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val353781%_))
                      '#!void)))))
        (gxc#__::spine-uses-record-set! _%$obj353776%_ _%record353784%_))))
  (define gxc#::spine-uses-bind-methods!
    (let ((__tmp355930
           (lambda ()
             (force gxc#::loop-uses-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#let-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec*-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#ref
                gxc#spine-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#call
                gxc#spine-use-call%))
             (let () (##fast-call __seal-class! gxc#::spine-uses::t)))))
      (##fast-call make-atomic-promise __tmp355930)))
  (define gxc#__find-spine-uses__%
    (lambda (_%@@keywords353669%_
             _%$%id353664353670%_
             _%$%record353665353671%_
             _%$%links353666353672%_
             _%stx353673%_)
      (let* ((_%id353675%_
              (if (eq? _%$%id353664353670%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353664353670%_))
             (_%record353677%_
              (if (eq? _%$%record353665353671%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353665353671%_))
             (_%links353679%_
              (if (eq? _%$%links353666353672%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353666353672%_))
             (_%record353691%_ _%record353677%_)
             (_%links353696%_ _%links353679%_))
        (force gxc#::spine-uses-bind-methods!)
        (let* ((_%self353742%_
                (let* ((_%id353706%_ _%id353675%_)
                       (_%record353709%_ _%record353691%_)
                       (_%links353712%_ _%links353696%_)
                       (_%tests353715%_ '())
                       (_%locals353718%_
                        (let () (declare (not safe)) (make-hash-table-eq)))
                       (_%record353725%_
                        (let ((_%val353722%_ _%record353709%_)) _%val353722%_))
                       (_%locals353735%_ _%locals353718%_)
                       (_%links353738%_ _%links353712%_))
                  (gxc#__make-::spine-uses__%
                   '#f
                   _%id353706%_
                   _%record353725%_
                   _%tests353715%_
                   _%locals353735%_
                   _%links353738%_)))
               (__tmp355931
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self353742%_
                     _%stx353673%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp355931
           gxc#current-compile-method
           _%self353742%_)))))
  (define gxc#__find-spine-uses__@
    (letrec ((_g355935_
              (lambda (_g355936_
                       #!optional
                       (_g355938_ '#!missing-argument)
                       #!rest
                       _g355937_)
                (if (##vector? _g355936_)
                    (let _g355939_ ((_g355941_ _g355938_) (_g355942_ #f))
                      (cond ((##not (##pair? _g355941_))
                             (##apply gxc#__find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355938_))
                            ((##keyword? (##car _g355941_))
                             (let _g355940_ ((_g355941_ _g355941_)
                                             (_g355932_ absent-value)
                                             (_g355933_ absent-value)
                                             (_g355934_ absent-value))
                               (if (##pair? _g355941_)
                                   (let ((_g355943_ (##car _g355941_))
                                         (_g355944_ (##cdr _g355941_)))
                                     (cond ((##not (##pair? _g355944_))
                                            (##apply keyword-dispatch
                                                     _g355936_
                                                     _g355935_
                                                     _g355938_))
                                           ((and (##eq? _g355943_ 'id:)
                                                 (##eq? _g355932_
                                                        absent-value))
                                            (_g355940_
                                             (##cdr _g355944_)
                                             (##car _g355944_)
                                             _g355933_
                                             _g355934_))
                                           ((and (##eq? _g355943_ 'record:)
                                                 (##eq? _g355933_
                                                        absent-value))
                                            (_g355940_
                                             (##cdr _g355944_)
                                             _g355932_
                                             (##car _g355944_)
                                             _g355934_))
                                           ((and (##eq? _g355943_ 'links:)
                                                 (##eq? _g355934_
                                                        absent-value))
                                            (_g355940_
                                             (##cdr _g355944_)
                                             _g355932_
                                             _g355933_
                                             (##car _g355944_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355936_
                                                     _g355935_
                                                     _g355938_))))
                                   (if _g355942_
                                       (begin
                                         (##set-cdr! _g355942_ '())
                                         (##apply gxc#__find-spine-uses__%
                                                  #f
                                                  _g355932_
                                                  _g355933_
                                                  _g355934_
                                                  _g355938_))
                                       (gxc#__find-spine-uses__%
                                        #f
                                        _g355932_
                                        _g355933_
                                        _g355934_)))))
                            ((or (##eq? (##car _g355941_) '#!key)
                                 (##eq? (##car _g355941_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355936_
                                      _g355935_
                                      _g355938_))
                            (else (_g355939_ (##cdr _g355941_) _g355941_))))
                    (##apply gxc#__find-spine-uses__%
                             _g355936_
                             (symbolic-table-ref _g355936_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355936_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355936_
                              'links:
                              absent-value)
                             (if (##eq? _g355938_ '#!missing-argument)
                                 _g355937_
                                 (##cons _g355938_ _g355937_)))))))
      _g355935_))
  (define gxc#__find-spine-uses
    (lambda _%$%args353667353757%_
      (gxc#__find-spine-uses__@
       '#(links: id: record:)
       _%$%args353667353757%_)))
  (define gxc#find-spine-uses__%
    (lambda (_%@@keywords353609%_
             _%$%id353604353610%_
             _%$%record353605353611%_
             _%$%links353606353612%_
             _%stx353613%_)
      (let* ((_%id353616%_
              (if (eq? _%$%id353604353610%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353604353610%_))
             (_%record353618%_
              (if (eq? _%$%record353605353611%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353605353611%_))
             (_%links353620%_
              (if (eq? _%$%links353606353612%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353606353612%_))
             (_%record353635%_
              (let ((_%val353632%_ _%record353618%_))
                (if (procedure? _%val353632%_)
                    _%val353632%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-loop.ss\"@50.52-50.58"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val353632%_))
                      '#!void))))
             (_%links353640%_
              (let ((_g355826_ _%links353620%_))
                (if (##structure-direct-instance-of? _g355826_ 'HashTable::t)
                    _g355826_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355826_))))))
        (gxc#__find-spine-uses__%
         '#f
         _%id353616%_
         _%record353635%_
         _%links353640%_
         _%stx353613%_))))
  (define gxc#find-spine-uses__@
    (letrec ((_g355948_
              (lambda (_g355949_
                       #!optional
                       (_g355951_ '#!missing-argument)
                       #!rest
                       _g355950_)
                (if (##vector? _g355949_)
                    (let _g355952_ ((_g355954_ _g355951_) (_g355955_ #f))
                      (cond ((##not (##pair? _g355954_))
                             (##apply gxc#find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355951_))
                            ((##keyword? (##car _g355954_))
                             (let _g355953_ ((_g355954_ _g355954_)
                                             (_g355945_ absent-value)
                                             (_g355946_ absent-value)
                                             (_g355947_ absent-value))
                               (if (##pair? _g355954_)
                                   (let ((_g355956_ (##car _g355954_))
                                         (_g355957_ (##cdr _g355954_)))
                                     (cond ((##not (##pair? _g355957_))
                                            (##apply keyword-dispatch
                                                     _g355949_
                                                     _g355948_
                                                     _g355951_))
                                           ((and (##eq? _g355956_ 'id:)
                                                 (##eq? _g355945_
                                                        absent-value))
                                            (_g355953_
                                             (##cdr _g355957_)
                                             (##car _g355957_)
                                             _g355946_
                                             _g355947_))
                                           ((and (##eq? _g355956_ 'record:)
                                                 (##eq? _g355946_
                                                        absent-value))
                                            (_g355953_
                                             (##cdr _g355957_)
                                             _g355945_
                                             (##car _g355957_)
                                             _g355947_))
                                           ((and (##eq? _g355956_ 'links:)
                                                 (##eq? _g355947_
                                                        absent-value))
                                            (_g355953_
                                             (##cdr _g355957_)
                                             _g355945_
                                             _g355946_
                                             (##car _g355957_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355949_
                                                     _g355948_
                                                     _g355951_))))
                                   (if _g355955_
                                       (begin
                                         (##set-cdr! _g355955_ '())
                                         (##apply gxc#find-spine-uses__%
                                                  #f
                                                  _g355945_
                                                  _g355946_
                                                  _g355947_
                                                  _g355951_))
                                       (gxc#find-spine-uses__%
                                        #f
                                        _g355945_
                                        _g355946_
                                        _g355947_)))))
                            ((or (##eq? (##car _g355954_) '#!key)
                                 (##eq? (##car _g355954_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355949_
                                      _g355948_
                                      _g355951_))
                            (else (_g355952_ (##cdr _g355954_) _g355954_))))
                    (##apply gxc#find-spine-uses__%
                             _g355949_
                             (symbolic-table-ref _g355949_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355949_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355949_
                              'links:
                              absent-value)
                             (if (##eq? _g355951_ '#!missing-argument)
                                 _g355950_
                                 (##cons _g355951_ _g355950_)))))))
      _g355948_))
  (define gxc#find-spine-uses
    (lambda _%$%args353607353660%_
      (gxc#find-spine-uses__@ '#(links: id: record:) _%$%args353607353660%_)))
  (define gxc#__spine-use-let%
    (lambda (_%self353036%_ _%expr353037%_)
      (let ((_%self353046%_ _%self353036%_))
        (let* ((_%$%g353058353092%_
                (lambda (_%$%g353059353089%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g353059353089%_))))
               (_%$%g353057353600%_
                (lambda (_%$%g353059353095%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g353059353095%_))
                      (let ((_%$%e353062353097%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g353059353095%_))))
                        (let ((_%$%hd353063353100%_
                               (##car _%$%e353062353097%_))
                              (_%$%tl353064353102%_
                               (##cdr _%$%e353062353097%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl353064353102%_))
                              (let ((_%$%e353065353105%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl353064353102%_))))
                                (let ((_%$%hd353066353108%_
                                       (##car _%$%e353065353105%_))
                                      (_%$%tl353067353110%_
                                       (##cdr _%$%e353065353105%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd353066353108%_))
                                      (let ((_g355958_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%hd353066353108%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target353068353113%_
                                                 (##values-ref _g355958_ 0))
                                                (_%$%tl353070353115%_
                                                 (##values-ref _g355958_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl353070353115%_))
                                                (letrec ((_%$%loop353071353118%_
                                                          (lambda (_%$%hd353069353121%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rhs353075353123%_
                           _%$%hd353076353124%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd353069353121%_))
                        (let ((_%$%e353072353126%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd353069353121%_))))
                          (let ((_%$%lp-hd353073353129%_
                                 (##car _%$%e353072353126%_))
                                (_%$%lp-tl353074353131%_
                                 (##cdr _%$%e353072353126%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%lp-hd353073353129%_))
                                (let ((_%$%e353079353134%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%lp-hd353073353129%_))))
                                  (let ((_%$%hd353080353137%_
                                         (##car _%$%e353079353134%_))
                                        (_%$%tl353081353139%_
                                         (##cdr _%$%e353079353134%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl353081353139%_))
                                        (let ((_%$%e353082353142%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl353081353139%_))))
                                          (let ((_%$%hd353083353145%_
                                                 (##car _%$%e353082353142%_))
                                                (_%$%tl353084353147%_
                                                 (##cdr _%$%e353082353142%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl353084353147%_))
                                                (let ((__tmp355960
                                                       (cons _%$%hd353083353145%_
                                                             _%$%rhs353075353123%_))
                                                      (__tmp355959
                                                       (cons _%$%hd353080353137%_
                                                             _%$%hd353076353124%_)))
                                                  (declare (not safe))
                                                  (_%$%loop353071353118%_
                                                   _%$%lp-tl353074353131%_
                                                   __tmp355960
                                                   __tmp355959))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g353058353092%_
                                                   _%$%g353059353095%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g353058353092%_
                                           _%$%g353059353095%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g353058353092%_ _%$%g353059353095%_)))))
                        (let ((_%$%rhs353077353150%_
                               (reverse _%$%rhs353075353123%_))
                              (_%$%hd353078353151%_
                               (reverse _%$%hd353076353124%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl353067353110%_))
                              (let ((_%$%e353085353153%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl353067353110%_))))
                                (let ((_%$%hd353086353156%_
                                       (##car _%$%e353085353153%_))
                                      (_%$%tl353087353158%_
                                       (##cdr _%$%e353085353153%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl353087353158%_))
                                      (for-each
                                       (lambda (_%hd353181%_ _%rhs353182%_)
                                         (let* ((_%__stx354831354832%_
                                                 _%hd353181%_)
                                                (_%$%g353186353204%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%__stx354831354832%_)))))
                                           (let ((_%__kont354833354834%_
                                                  (lambda (_%$%g353188353360%_)
                                                    (if (and (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%g353188353360%_))
                                                             (not (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             gxc#mutable-binding?
                             _%$%g353188353360%_))))
                (let* ((_%__stx354797354798%_ _%rhs353182%_)
                       (_%$%g353370353395%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx354797354798%_)))))
                  (let ((_%__kont354799354800%_
                         (lambda (_%$%g353372353503%_)
                           (let* ((_%h353533%_
                                   (##unchecked-structure-ref
                                    _%self353046%_
                                    '4
                                    '#f
                                    '#f))
                                  (_%key353536%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g353188353360%_)))
                                  (_%value353546%_
                                   (map gxc#compile-resolve-identifier
                                        (let ((__tmp355961
                                               (lambda (_%$%g353538353541%_
                                                        _%$%g353539353543%_)
                                                 (cons _%$%g353538353541%_
                                                       _%$%g353539353543%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp355961
                                           '()
                                           _%$%g353372353503%_))))
                                  (_%key353568%_
                                   (let ((_%owner353560%_ _%h353533%_)
                                         (_%candidate353562%_ _%key353536%_))
                                     _%candidate353562%_))
                                  (_%value353578%_
                                   (let ((_%owner353570%_ _%h353533%_)
                                         (_%candidate353572%_ _%value353546%_))
                                     _%candidate353572%_)))
                             (##fast-call
                              __hash-put!
                              _%h353533%_
                              _%key353568%_
                              _%value353578%_))))
                        (_%__kont354803354804%_
                         (lambda ()
                           (let* ((_%h353412%_
                                   (##unchecked-structure-ref
                                    _%self353046%_
                                    '5
                                    '#f
                                    '#f))
                                  (_%key353415%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g353188353360%_)))
                                  (_%value353418%_ (cons _%rhs353182%_ '()))
                                  (_%key353440%_
                                   (let ((_%owner353432%_ _%h353412%_)
                                         (_%candidate353434%_ _%key353415%_))
                                     _%candidate353434%_))
                                  (_%value353450%_
                                   (let ((_%owner353442%_ _%h353412%_)
                                         (_%candidate353444%_ _%value353418%_))
                                     _%candidate353444%_)))
                             (##fast-call
                              __hash-put!
                              _%h353412%_
                              _%key353440%_
                              _%value353450%_)))))
                    (let ((_%__match354828354829%_
                           (lambda (_%$%e353373353457%_
                                    _%$%hd353374353460%_
                                    _%$%tl353375353462%_
                                    _%$%e353376353465%_
                                    _%$%hd353377353468%_
                                    _%$%tl353378353470%_
                                    _%__splice354801354802%_
                                    _%$%target353379353473%_
                                    _%$%tl353381353475%_)
                             (letrec ((_%$%loop353382353478%_
                                       (lambda (_%$%hd353380353481%_
                                                _%$%formal353386353483%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd353380353481%_))
                                             (let ((_%$%e353383353485%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd353380353481%_))))
                                               (let ((_%$%lp-tl353385353490%_
                                                      (##cdr _%$%e353383353485%_))
                                                     (_%$%lp-hd353384353488%_
                                                      (##car _%$%e353383353485%_)))
                                                 (let ((__tmp355962
                                                        (cons _%$%lp-hd353384353488%_
                                                              _%$%formal353386353483%_)))
                                                   (declare (not safe))
                                                   (_%$%loop353382353478%_
                                                    _%$%lp-tl353385353490%_
                                                    __tmp355962))))
                                             (let ((_%$%formal353387353493%_
                                                    (reverse _%$%formal353386353483%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl353378353470%_))
                                                   (let ((_%$%e353388353495%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl353378353470%_))))
                                                     (let ((_%$%tl353390353500%_
                                                            (##cdr _%$%e353388353495%_))
                                                           (_%$%hd353389353498%_
                                                            (##car _%$%e353388353495%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl353390353500%_))
                                                           (let ((_%$%g353372353503%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%formal353387353493%_))
                     (if (let ((__tmp355963
                                (let ((__tmp355964
                                       (lambda (_%$%g353519353522%_
                                                _%$%g353520353524%_)
                                         (cons _%$%g353519353522%_
                                               _%$%g353520353524%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355964
                                   '()
                                   _%$%g353372353503%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp355963))
                         (let ()
                           (declare (not safe))
                           (_%__kont354799354800%_ _%$%g353372353503%_))
                         (let ()
                           (declare (not safe))
                           (_%__kont354803354804%_))))
                   (let () (declare (not safe)) (_%__kont354803354804%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont354803354804%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop353382353478%_
                                  _%$%target353379353473%_
                                  '()))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx354797354798%_))
                          (let ((_%$%e353373353457%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx354797354798%_))))
                            (let ((_%$%tl353375353462%_
                                   (##cdr _%$%e353373353457%_))
                                  (_%$%hd353374353460%_
                                   (##car _%$%e353373353457%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd353374353460%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#lambda
                                         _%$%hd353374353460%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl353375353462%_))
                                          (let ((_%$%e353376353465%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl353375353462%_))))
                                            (let ((_%$%tl353378353470%_
                                                   (##cdr _%$%e353376353465%_))
                                                  (_%$%hd353377353468%_
                                                   (##car _%$%e353376353465%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd353377353468%_))
                                                  (let ((_%__splice354801354802%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd353377353468%_
                                                            '0))))
                                                    (let ((_%$%tl353381353475%_
                                                           (##vector-ref
                                                            _%__splice354801354802%_
                                                            '1))
                                                          (_%$%target353379353473%_
                                                           (##vector-ref
                                                            _%__splice354801354802%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl353381353475%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match354828354829%_
                                                             _%$%e353373353457%_
                                                             _%$%hd353374353460%_
                                                             _%$%tl353375353462%_
                                                             _%$%e353376353465%_
                                                             _%$%hd353377353468%_
                                                             _%$%tl353378353470%_
                                                             _%__splice354801354802%_
                                                             _%$%target353379353473%_
                                                             _%$%tl353381353475%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont354803354804%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont354803354804%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont354803354804%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont354803354804%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont354803354804%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont354803354804%_))))))
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354835354836%_
                                                  (lambda (_%$%g353192353232%_
                                                           _%$%g353193353233%_)
                                                    (let ((__tmp355966
                                                           (lambda (_%id353248%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg353249%_)
                     (let* ((_%h353258%_
                             (##unchecked-structure-ref
                              _%self353046%_
                              '5
                              '#f
                              '#f))
                            (_%key353261%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id353248%_)))
                            (_%value353264%_ (cons _%arg353249%_ '()))
                            (_%key353286%_
                             (let ((_%owner353278%_ _%h353258%_)
                                   (_%candidate353280%_ _%key353261%_))
                               _%candidate353280%_))
                            (_%value353296%_
                             (let ((_%owner353288%_ _%h353258%_)
                                   (_%candidate353290%_ _%value353264%_))
                               _%candidate353290%_)))
                       (##fast-call
                        __hash-put!
                        _%h353258%_
                        _%key353286%_
                        _%value353296%_))))
                  (__tmp355965
                   (lambda (_%id353298%_ _%type353299%_)
                     (let* ((_%h353307%_
                             (##unchecked-structure-ref
                              _%self353046%_
                              '5
                              '#f
                              '#f))
                            (_%key353310%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id353298%_)))
                            (_%value353313%_ _%type353299%_)
                            (_%key353335%_
                             (let ((_%owner353327%_ _%h353307%_)
                                   (_%candidate353329%_ _%key353310%_))
                               _%candidate353329%_))
                            (_%value353345%_
                             (let ((_%owner353337%_ _%h353307%_)
                                   (_%candidate353339%_ _%value353313%_))
                               _%candidate353339%_)))
                       (##fast-call
                        __hash-put!
                        _%h353307%_
                        _%key353335%_
                        _%value353345%_)))))
              (##fast-call
               gxc#for-each-values-input
               _%hd353181%_
               _%rhs353182%_
               __tmp355966
               __tmp355965))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354837354838%_
                                                  (lambda () '#!void)))
                                             (let ((_%__match354852354853%_
                                                    (lambda (_%$%e353194353216%_
                                                             _%$%hd353195353219%_
                                                             _%$%tl353196353221%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl353196353221%_))
                                                          (let ((_%$%e353197353224%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl353196353221%_))))
                    (let ((_%$%tl353199353229%_ (##cdr _%$%e353197353224%_))
                          (_%$%hd353198353227%_ (##car _%$%e353197353224%_)))
                      (let ()
                        (declare (not safe))
                        (_%__kont354835354836%_
                         _%$%hd353198353227%_
                         _%$%hd353195353219%_))))
                  '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%__stx354831354832%_))
                                                   (let ((_%$%e353189353352%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%__stx354831354832%_))))
                                                     (let ((_%$%tl353191353357%_
                                                            (##cdr _%$%e353189353352%_))
                                                           (_%$%hd353190353355%_
                                                            (##car _%$%e353189353352%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl353191353357%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont354833354834%_
                                                              _%$%hd353190353355%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__match354852354853%_
                                                              _%$%e353189353352%_
                                                              _%$%hd353190353355%_
                                                              _%$%tl353191353357%_)))))
                                                   '#!void)))))
                                       (let ((__tmp355967
                                              (lambda (_%$%g353585353588%_
                                                       _%$%g353586353590%_)
                                                (cons _%$%g353585353588%_
                                                      _%$%g353586353590%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355967
                                          '()
                                          _%$%hd353078353151%_))
                                       (let ((__tmp355968
                                              (lambda (_%$%g353592353595%_
                                                       _%$%g353593353597%_)
                                                (cons _%$%g353592353595%_
                                                      _%$%g353593353597%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355968
                                          '()
                                          _%$%rhs353077353150%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g353058353092%_
                                         _%$%g353059353095%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g353058353092%_
                                 _%$%g353059353095%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop353071353118%_
                                                     _%$%target353068353113%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g353058353092%_
                                                   _%$%g353059353095%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g353058353092%_
                                         _%$%g353059353095%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g353058353092%_ _%$%g353059353095%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g353058353092%_ _%$%g353059353095%_))))))
          (declare (not safe))
          (_%$%g353057353600%_ _%expr353037%_))
        (let ()
          (##fast-call gxc#find-let-values% _%self353046%_ _%expr353037%_)))))
  (define gxc#spine-use-let%
    (lambda (_%self353014%_ _%expr353015%_)
      (let ((_%self353024%_ _%self353014%_))
        (gxc#__spine-use-let% _%self353024%_ _%expr353015%_))))
  (define gxc#__spine-use-ref%
    (lambda (_%self352840%_ _%expr352841%_)
      (let ((_%self352850%_ _%self352840%_))
        (let* ((_%$%g352862352875%_
                (lambda (_%$%g352863352872%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g352863352872%_))))
               (_%$%g352861352997%_
                (lambda (_%$%g352863352878%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g352863352878%_))
                      (let ((_%$%e352865352880%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g352863352878%_))))
                        (let ((_%$%hd352866352883%_
                               (##car _%$%e352865352880%_))
                              (_%$%tl352867352885%_
                               (##cdr _%$%e352865352880%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352867352885%_))
                              (let ((_%$%e352868352888%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352867352885%_))))
                                (let ((_%$%hd352869352891%_
                                       (##car _%$%e352868352888%_))
                                      (_%$%tl352870352893%_
                                       (##cdr _%$%e352868352888%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl352870352893%_))
                                      (let ((_%$%formals352907352941%_
                                             (let* ((_%h352915%_
                                                     (##unchecked-structure-ref
                                                      _%self352850%_
                                                      '4
                                                      '#f
                                                      '#f))
                                                    (_%key352918%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-resolve-identifier
                                                        _%$%hd352869352891%_)))
                                                    (_%key352939%_
                                                     (let ((_%owner352931%_
                                                            _%h352915%_)
                                                           (_%candidate352933%_
                                                            _%key352918%_))
                                                       _%candidate352933%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h352915%_
                                                _%key352939%_))))
                                        (if _%$%formals352907352941%_
                                            (let ((_%formals352944%_
                                                   _%$%formals352907352941%_))
                                              (for-each
                                               (lambda (_%$%g352946352948%_)
                                                 (let* ((_%h352957%_
                                                         (##unchecked-structure-ref
                                                          _%self352850%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%key352960%_
                                                         _%$%g352946352948%_)
                                                        (_%value352963%_
                                                         (cons '#f '()))
                                                        (_%key352985%_
                                                         (let ((_%owner352977%_
                                                                _%h352957%_)
                                                               (_%candidate352979%_
                                                                _%key352960%_))
                                                           _%candidate352979%_))
                                                        (_%value352995%_
                                                         (let ((_%owner352987%_
                                                                _%h352957%_)
                                                               (_%candidate352989%_
                                                                _%value352963%_))
                                                           _%candidate352989%_)))
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h352957%_
                                                    _%key352985%_
                                                    _%value352995%_)))
                                               _%formals352944%_))
                                            '#f))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352862352875%_
                                         _%$%g352863352878%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352862352875%_ _%$%g352863352878%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g352862352875%_ _%$%g352863352878%_))))))
          (declare (not safe))
          (_%$%g352861352997%_ _%expr352841%_))
        (let* ((_%self353000%_ _%self352850%_)
               (_%stx353003%_ _%expr352841%_)
               (_%self353007%_ _%self353000%_))
          (gxc#__loop-use-ref% _%self353007%_ _%stx353003%_)))))
  (define gxc#spine-use-ref%
    (lambda (_%self352818%_ _%expr352819%_)
      (let ((_%self352828%_ _%self352818%_))
        (gxc#__spine-use-ref% _%self352828%_ _%expr352819%_))))
  (define gxc#__spine-use-call%
    (lambda (_%self352572%_ _%expr352573%_)
      (let* ((_%self352582%_ _%self352572%_)
             (_%__stx354861354862%_ _%expr352573%_)
             (_%$%g352595352615%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354861354862%_)))))
        (let ((_%__kont354863354864%_
               (lambda (_%$%g352597352678%_ _%$%g352598352679%_)
                 (let ((_%formals352727%_
                        (let* ((_%h352701%_
                                (##unchecked-structure-ref
                                 _%self352582%_
                                 '4
                                 '#f
                                 '#f))
                               (_%key352704%_
                                (let ()
                                  (##fast-call
                                   gxc#compile-resolve-identifier
                                   _%$%g352598352679%_)))
                               (_%key352725%_
                                (let ((_%owner352717%_ _%h352701%_)
                                      (_%candidate352719%_ _%key352704%_))
                                  _%candidate352719%_)))
                          (##fast-call __hash-get _%h352701%_ _%key352725%_))))
                   (if (and _%formals352727%_
                            (##fx= (length _%formals352727%_)
                                   (length _%$%g352597352678%_)))
                       (begin
                         (for-each
                          (lambda (_%formal352730%_ _%arg352731%_)
                            (let* ((_%h352741%_
                                    (##unchecked-structure-ref
                                     _%self352582%_
                                     '5
                                     '#f
                                     '#f))
                                   (_%key352744%_ _%formal352730%_)
                                   (_%update352751%_
                                    (lambda (_%$%g352746352748%_)
                                      (cons _%arg352731%_
                                            _%$%g352746352748%_)))
                                   (_%default352754%_ '())
                                   (_%key352779%_
                                    (let ((_%owner352771%_ _%h352741%_)
                                          (_%candidate352773%_ _%key352744%_))
                                      _%candidate352773%_))
                                   (_%update352795%_
                                    (let ((_%owner352781%_ _%h352741%_)
                                          (_%candidate352783%_
                                           _%update352751%_))
                                      _%candidate352783%_)))
                              (##fast-call
                               __hash-update!__case1
                               _%h352741%_
                               _%key352779%_
                               _%update352795%_
                               _%default352754%_)))
                          _%formals352727%_
                          _%$%g352597352678%_)
                         (let ((__tmp355969
                                (lambda (_%$%g352796352798%_)
                                  (let ()
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self352582%_
                                     _%$%g352796352798%_)))))
                           (##fast-call
                            ormap__0
                            __tmp355969
                            _%$%g352597352678%_)))
                       (let* ((_%self352801%_ _%self352582%_)
                              (_%stx352804%_ _%expr352573%_)
                              (_%self352808%_ _%self352801%_))
                         (gxc#__loop-use-call%
                          _%self352808%_
                          _%stx352804%_))))))
              (_%__kont354865354866%_
               (lambda ()
                 (let* ((_%self352622%_ _%self352582%_)
                        (_%stx352625%_ _%expr352573%_)
                        (_%self352629%_ _%self352622%_))
                   (gxc#__loop-use-call% _%self352629%_ _%stx352625%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx354861354862%_))
              (let ((_%$%e352599352646%_
                     (let () (##fast-call gx#stx-e _%__stx354861354862%_))))
                (let ((_%$%tl352601352651%_ (##cdr _%$%e352599352646%_))
                      (_%$%hd352600352649%_ (##car _%$%e352599352646%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl352601352651%_))
                      (let ((_%$%e352602352654%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl352601352651%_))))
                        (let ((_%$%tl352604352659%_
                               (##cdr _%$%e352602352654%_))
                              (_%$%hd352603352657%_
                               (##car _%$%e352602352654%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd352603352657%_))
                              (let ((_%$%e352605352662%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd352603352657%_))))
                                (let ((_%$%tl352607352667%_
                                       (##cdr _%$%e352605352662%_))
                                      (_%$%hd352606352665%_
                                       (##car _%$%e352605352662%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd352606352665%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd352606352665%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl352607352667%_))
                                              (let ((_%$%e352608352670%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl352607352667%_))))
                                                (let ((_%$%tl352610352675%_
                                                       (##cdr _%$%e352608352670%_))
                                                      (_%$%hd352609352673%_
                                                       (##car _%$%e352608352670%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl352610352675%_))
                                                      (_%__kont354863354864%_
                                                       _%$%tl352604352659%_
                                                       _%$%hd352609352673%_)
                                                      (_%__kont354865354866%_))))
                                              (_%__kont354865354866%_))
                                          (_%__kont354865354866%_))
                                      (_%__kont354865354866%_))))
                              (_%__kont354865354866%_))))
                      (_%__kont354865354866%_))))
              (_%__kont354865354866%_))))))
  (define gxc#spine-use-call%
    (lambda (_%self352550%_ _%expr352551%_)
      (let ((_%self352560%_ _%self352550%_))
        (gxc#__spine-use-call% _%self352560%_ _%expr352551%_))))
  (define gxc#loop-spine-inputs
    (lambda (_%expr351839%_
             _%seed-type351840%_
             _%operator351841%_
             _%matches?351842%_)
      (letrec* ((_%edges351844%_ '())
                (_%record351847%_
                 (lambda (_%args352547%_ _%_352548%_)
                   (set! _%edges351844%_
                         (cons _%args352547%_ _%edges351844%_))))
                (_%origin351848%_
                 (lambda (_%links352255%_
                          _%expr352256%_
                          _%binding352257%_
                          _%type352258%_
                          _%seen352259%_)
                   (let* ((_%__stx354899354900%_ _%expr352256%_)
                          (_%$%g352264352308%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx354899354900%_)))))
                     (let ((_%__kont354901354902%_
                            (lambda (_%$%g352266352480%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g352266352480%_))
                                  '#f
                                  (let ((_%source352491%_
                                         (let ()
                                           (##fast-call
                                            gxc#compile-resolve-identifier
                                            _%$%g352266352480%_))))
                                    (if (eq? _%source352491%_
                                             _%binding352257%_)
                                        _%type352258%_
                                        (if (memq _%source352491%_
                                                  _%seen352259%_)
                                            '#f
                                            (if (and _%source352491%_
                                                     (let ((__tmp355970
                                                            (or (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%source352491%_
                         '4
                         '#f
                         '#f)
                        '())))
               (##fast-call pgetq__0 'volatile: __tmp355970)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f
                                                (let ((_%$e352532%_
                                                       (let* ((_%h352506%_
                                                               _%links352255%_)
                                                              (_%key352509%_
                                                               _%source352491%_))
                                                         (if (##structure-instance-of?
                                                              _%h352506%_
                                                              'Table::template::t)
                                                             (let ((_%key352530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((_%owner352522%_ _%h352506%_)
                                  (_%candidate352524%_ _%key352509%_))
                              ((let* ((_%obj352527%_ _%owner352522%_)
                                      (__method355827
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%obj352527%_
                                          '|[:0:]#Table::check-argument-0|))))
                                 (if __method355827
                                     (let ()
                                       (declare (not safe))
                                       (__method355827 _%obj352527%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (error '"Missing method"
                                                _%obj352527%_
                                                '|[:0:]#Table::check-argument-0|))
                                       '#!void)))
                               _%candidate352524%_))))
                       (##fast-call __hash-get _%h352506%_ _%key352530%_))
                     (begin
                       (let ()
                         (declare (not safe))
                         (raise-contract-violation-error
                          '"contract violation"
                          'context:
                          'gerbil/compiler/optimize-loop
                          'contract:
                          '(Table::template? h)
                          'value:
                          _%h352506%_))
                       '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if _%$e352532%_
                                                      (let ((_%inputs352535%_
                                                             _%$e352532%_))
                                                        (if (##structure-instance-of?
                                                             _%inputs352535%_
                                                             'gxc#!application::t)
                                                            _%inputs352535%_
                                                            (if (null? (cdr _%inputs352535%_))
                                                                (if (car _%inputs352535%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((__tmp355972 (car _%inputs352535%_))
                                  (__tmp355971
                                   (cons _%source352491%_ _%seen352259%_)))
                              (declare (not safe))
                              (_%origin351848%_
                               _%links352255%_
                               __tmp355972
                               _%binding352257%_
                               _%type352258%_
                               __tmp355971))
                            '#f)
                        (if (let ((__tmp355973
                                   (lambda (_%arg352539%_)
                                     (and _%arg352539%_
                                          (_%matches?351842%_
                                           _%arg352539%_
                                           (let ((__tmp355974
                                                  (cons _%source352491%_
                                                        _%seen352259%_)))
                                             (declare (not safe))
                                             (_%origin351848%_
                                              _%links352255%_
                                              _%arg352539%_
                                              _%binding352257%_
                                              _%type352258%_
                                              __tmp355974))
                                           _%type352258%_)))))
                              (##fast-call
                               andmap__0
                               __tmp355973
                               _%inputs352535%_))
                            _%type352258%_
                            '#f))))
              '#f)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont354903354904%_
                            (lambda (_%$%g352273352421%_ _%$%g352274352422%_)
                              (let ((_%$%name352439352441%_
                                     (_%operator351841%_ _%$%g352274352422%_)))
                                (if _%$%name352439352441%_
                                    (let* ((_%name352443%_
                                            _%$%name352439352441%_)
                                           (_%$%decl352444352446%_
                                            (let ()
                                              (##fast-call
                                               gxc#structural-rule
                                               _%name352443%_
                                               'project-path))))
                                      (if _%$%decl352444352446%_
                                          (let* ((_%decl352448%_
                                                  _%$%decl352444352446%_)
                                                 (_%$%source352449352451%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%origin351848%_
                                                     _%links352255%_
                                                     _%$%g352273352421%_
                                                     _%binding352257%_
                                                     _%type352258%_
                                                     _%seen352259%_))))
                                            (if _%$%source352449352451%_
                                                (let* ((_%source352453%_
                                                        _%$%source352449352451%_)
                                                       (__tmp355975
                                                        (lambda (_%result352456%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%_352457%_)
                  _%result352456%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#project-path
                                                   _%$%g352274352422%_
                                                   _%decl352448%_
                                                   _%source352453%_
                                                   __tmp355975))
                                                '#f))
                                          '#f))
                                    '#f))))
                           (_%__kont354905354906%_
                            (lambda (_%$%g352290352352%_ _%$%g352291352353%_)
                              (let ((__tmp355976
                                     (lambda (_%field352371%_)
                                       (let ((_%$e352373%_
                                              (let ()
                                                (declare (not safe))
                                                (_%origin351848%_
                                                 _%links352255%_
                                                 _%field352371%_
                                                 _%binding352257%_
                                                 _%type352258%_
                                                 _%seen352259%_))))
                                         (if _%$e352373%_
                                             _%$e352373%_
                                             (let ((__tmp355977
                                                    (let ()
                                                      (##fast-call
                                                       gxc#apply-basic-expression-type
                                                       _%field352371%_))))
                                               (##fast-call
                                                gxc#without-structure
                                                __tmp355977)))))))
                                (##fast-call
                                 gxc#fresh-product-type__%
                                 _%$%g352291352353%_
                                 _%$%g352290352352%_
                                 __tmp355976))))
                           (_%__kont354907354908%_ (lambda () '#f)))
                       (let ((_%__match354934354935%_
                              (lambda (_%$%e352275352381%_
                                       _%$%hd352276352384%_
                                       _%$%tl352277352386%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd352276352384%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl352277352386%_))
                                        (let ((_%$%e352278352389%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl352277352386%_))))
                                          (let ((_%$%tl352280352394%_
                                                 (##cdr _%$%e352278352389%_))
                                                (_%$%hd352279352392%_
                                                 (##car _%$%e352278352389%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd352279352392%_))
                                                (let ((_%$%e352281352397%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd352279352392%_))))
                                                  (let ((_%$%tl352283352402%_
                                                         (##cdr _%$%e352281352397%_))
                                                        (_%$%hd352282352400%_
                                                         (##car _%$%e352281352397%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd352282352400%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd352282352400%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl352283352402%_))
                        (let ((_%$%e352284352405%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl352283352402%_))))
                          (let ((_%$%tl352286352410%_
                                 (##cdr _%$%e352284352405%_))
                                (_%$%hd352285352408%_
                                 (##car _%$%e352284352405%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl352286352410%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl352280352394%_))
                                    (let ((_%$%e352287352413%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl352280352394%_))))
                                      (let ((_%$%tl352289352418%_
                                             (##cdr _%$%e352287352413%_))
                                            (_%$%hd352288352416%_
                                             (##car _%$%e352287352413%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl352289352418%_))
                                            (_%__kont354903354904%_
                                             _%$%hd352288352416%_
                                             _%$%hd352285352408%_)
                                            (_%__kont354905354906%_
                                             _%$%tl352280352394%_
                                             _%$%hd352285352408%_))))
                                    (_%__kont354905354906%_
                                     _%$%tl352280352394%_
                                     _%$%hd352285352408%_))
                                (_%__kont354907354908%_))))
                        (_%__kont354907354908%_))
                    (_%__kont354907354908%_))
                (_%__kont354907354908%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont354907354908%_))))
                                        (_%__kont354907354908%_))
                                    (_%__kont354907354908%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx354899354900%_))
                             (let ((_%$%e352267352464%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx354899354900%_))))
                               (let ((_%$%tl352269352469%_
                                      (##cdr _%$%e352267352464%_))
                                     (_%$%hd352268352467%_
                                      (##car _%$%e352267352464%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd352268352467%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd352268352467%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl352269352469%_))
                                             (let ((_%$%e352270352472%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl352269352469%_))))
                                               (let ((_%$%tl352272352477%_
                                                      (##cdr _%$%e352270352472%_))
                                                     (_%$%hd352271352475%_
                                                      (##car _%$%e352270352472%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl352272352477%_))
                                                     (_%__kont354901354902%_
                                                      _%$%hd352271352475%_)
                                                     (_%__kont354907354908%_))))
                                             (_%__kont354907354908%_))
                                         (_%__match354934354935%_
                                          _%$%e352267352464%_
                                          _%$%hd352268352467%_
                                          _%$%tl352269352469%_))
                                     (_%__kont354907354908%_))))
                             (_%__kont354907354908%_))))))))
        (let* ((_%__stx355005355006%_ _%expr351839%_)
               (_%$%g351851351922%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx355005355006%_)))))
          (let ((_%__kont355007355008%_
                 (lambda (_%$%g351853352090%_
                          _%$%g351854352091%_
                          _%$%g351855352092%_
                          _%$%g351856352093%_
                          _%$%g351857352094%_)
                   (let ((_%arity352170%_
                          (length (let ((__tmp355978
                                         (lambda (_%$%g352155352158%_
                                                  _%$%g352156352160%_)
                                           (cons _%$%g352155352158%_
                                                 _%$%g352156352160%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp355978
                                     '()
                                     _%$%g351856352093%_))))
                         (_%types352171%_
                          (map _%seed-type351840%_
                               (let ((__tmp355979
                                      (lambda (_%$%g352162352165%_
                                               _%$%g352163352167%_)
                                        (cons _%$%g352162352165%_
                                              _%$%g352163352167%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp355979
                                  '()
                                  _%$%g351853352090%_)))))
                     (let ((_%$%_352172352174%_
                            (let ()
                              (##fast-call
                               ormap__0
                               identity
                               _%types352171%_))))
                       (if _%$%_352172352174%_
                           (let* ((_%_352176%_ _%$%_352172352174%_)
                                  (_%$%links352177352179%_
                                   (let ()
                                     (declare (not safe))
                                     (make-hash-table-eq))))
                             (if _%$%links352177352179%_
                                 (let* ((_%links352181%_
                                         _%$%links352177352179%_)
                                        (_%$%_352182352218%_
                                         (not (let* ((_%stx352184%_
                                                      _%$%g351855352092%_)
                                                     (_%id352187%_
                                                      _%$%g351857352094%_)
                                                     (_%record352190%_
                                                      _%record351847%_)
                                                     (_%links352193%_
                                                      _%links352181%_)
                                                     (_%record352200%_
                                                      (let ((_%val352197%_
                                                             _%record352190%_))
                                                        _%val352197%_))
                                                     (_%links352214%_
                                                      _%links352193%_))
                                                (gxc#__find-spine-uses__%
                                                 '#f
                                                 _%id352187%_
                                                 _%record352200%_
                                                 _%links352214%_
                                                 _%stx352184%_)))))
                                   (if _%$%_352182352218%_
                                       (let* ((_%_352220%_ _%$%_352182352218%_)
                                              (_%$%_352221352225%_
                                               (let ((__tmp355980
                                                      (lambda (_%args352223%_)
                                                        (##fx= _%arity352170%_
                                                               (length _%args352223%_)))))
                                                 (##fast-call
                                                  andmap__0
                                                  __tmp355980
                                                  _%edges351844%_))))
                                         (if _%$%_352221352225%_
                                             (let ((_%_352227%_
                                                    _%$%_352221352225%_))
                                               (let ((__tmp355984
                                                      (lambda (_%formal352230%_
                                                               _%type352231%_
                                                               _%i352232%_)
                                                        (if _%type352231%_
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#identifier? _%formal352230%_))
                        (if (let ()
                              (##fast-call
                               gxc#mutable-binding?
                               _%formal352230%_))
                            '#f
                            (let ((_%binding352234%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%formal352230%_))))
                              (if (let ((__tmp355985
                                         (lambda (_%args352243%_)
                                           (_%matches?351842%_
                                            _%expr351839%_
                                            (let ((__tmp355986
                                                   (list-ref
                                                    _%args352243%_
                                                    _%i352232%_)))
                                              (declare (not safe))
                                              (_%origin351848%_
                                               _%links352181%_
                                               __tmp355986
                                               _%binding352234%_
                                               _%type352231%_
                                               '()))
                                            _%type352231%_))))
                                    (##fast-call
                                     andmap__0
                                     __tmp355985
                                     _%edges351844%_))
                                  (##structure
                                   gxc#inference-proof::t
                                   (cons 'product-shape
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal352230%_))
                                               (cons _%type352231%_ '())))
                                   _%expr351839%_
                                   '())
                                  '#f)))
                        '#f)
                    '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp355982
                                                      (let ((__tmp355983
                                                             (lambda (_%$%g352244352247%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g352245352249%_)
                       (cons _%$%g352244352247%_ _%$%g352245352249%_))))
                (##fast-call foldr__0 __tmp355983 '() _%$%g351856352093%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp355981
                                                      (##iota _%arity352170%_)))
                                                 (declare (not safe))
                                                 (filter-map__2
                                                  __tmp355984
                                                  __tmp355982
                                                  _%types352171%_
                                                  __tmp355981)))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
                (_%__kont355013355014%_ (lambda () '#f)))
            (let ((_%__match355096355097%_
                   (lambda (_%$%e351858351934%_
                            _%$%hd351859351937%_
                            _%$%tl351860351939%_
                            _%$%e351861351942%_
                            _%$%hd351862351945%_
                            _%$%tl351863351947%_
                            _%$%e351864351950%_
                            _%$%hd351865351953%_
                            _%$%tl351866351955%_
                            _%$%e351867351958%_
                            _%$%hd351868351961%_
                            _%$%tl351869351963%_
                            _%$%e351870351966%_
                            _%$%hd351871351969%_
                            _%$%tl351872351971%_
                            _%$%e351873351974%_
                            _%$%hd351874351977%_
                            _%$%tl351875351979%_
                            _%$%e351876351982%_
                            _%$%hd351877351985%_
                            _%$%tl351878351987%_
                            _%$%e351879351990%_
                            _%$%hd351880351993%_
                            _%$%tl351881351995%_
                            _%$%e351882351998%_
                            _%$%hd351883352001%_
                            _%$%tl351884352003%_
                            _%$%e351885352006%_
                            _%$%hd351886352009%_
                            _%$%tl351887352011%_
                            _%__splice355009355010%_
                            _%$%target351888352014%_
                            _%$%tl351890352016%_)
                     (letrec ((_%$%loop351891352019%_
                               (lambda (_%$%hd351889352022%_
                                        _%$%formal351895352024%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd351889352022%_))
                                     (let ((_%$%e351892352026%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd351889352022%_))))
                                       (let ((_%$%lp-tl351894352031%_
                                              (##cdr _%$%e351892352026%_))
                                             (_%$%lp-hd351893352029%_
                                              (##car _%$%e351892352026%_)))
                                         (let ((__tmp355987
                                                (cons _%$%lp-hd351893352029%_
                                                      _%$%formal351895352024%_)))
                                           (declare (not safe))
                                           (_%$%loop351891352019%_
                                            _%$%lp-tl351894352031%_
                                            __tmp355987))))
                                     (let ((_%$%formal351896352034%_
                                            (reverse _%$%formal351895352024%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl351887352011%_))
                                           (let ((_%$%e351897352036%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl351887352011%_))))
                                             (let ((_%$%tl351899352041%_
                                                    (##cdr _%$%e351897352036%_))
                                                   (_%$%hd351898352039%_
                                                    (##car _%$%e351897352036%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl351899352041%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl351881351995%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl351872351971%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl351869351963%_))
                       (let ((_%$%e351900352044%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl351869351963%_))))
                         (let ((_%$%tl351902352049%_
                                (##cdr _%$%e351900352044%_))
                               (_%$%hd351901352047%_
                                (##car _%$%e351900352044%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd351901352047%_))
                               (let ((_%$%e351903352052%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd351901352047%_))))
                                 (let ((_%$%tl351905352057%_
                                        (##cdr _%$%e351903352052%_))
                                       (_%$%hd351904352055%_
                                        (##car _%$%e351903352052%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd351904352055%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd351904352055%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl351905352057%_))
                                               (let ((_%$%e351906352060%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl351905352057%_))))
                                                 (let ((_%$%tl351908352065%_
                                                        (##cdr _%$%e351906352060%_))
                                                       (_%$%hd351907352063%_
                                                        (##car _%$%e351906352060%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl351908352065%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl351902352049%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair/null? _%$%tl351863351947%_))
                       (let ((_%__splice355011355012%_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice->vector
                                 _%$%tl351863351947%_
                                 '0))))
                         (let ((_%$%tl351911352070%_
                                (##vector-ref _%__splice355011355012%_ '1))
                               (_%$%target351909352068%_
                                (##vector-ref _%__splice355011355012%_ '0)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl351911352070%_))
                               (letrec ((_%$%loop351912352073%_
                                         (lambda (_%$%hd351910352076%_
                                                  _%$%init351916352078%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd351910352076%_))
                                               (let ((_%$%e351913352080%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd351910352076%_))))
                                                 (let ((_%$%lp-tl351915352085%_
                                                        (##cdr _%$%e351913352080%_))
                                                       (_%$%lp-hd351914352083%_
                                                        (##car _%$%e351913352080%_)))
                                                   (let ((__tmp355988
                                                          (cons _%$%lp-hd351914352083%_
                                                                _%$%init351916352078%_)))
                                                     (declare (not safe))
                                                     (_%$%loop351912352073%_
                                                      _%$%lp-tl351915352085%_
                                                      __tmp355988))))
                                               (let ((_%$%init351917352088%_
                                                      (reverse _%$%init351916352078%_)))
                                                 (let ((_%$%g351853352090%_
                                                        _%$%init351917352088%_)
                                                       (_%$%g351854352091%_
                                                        _%$%hd351907352063%_)
                                                       (_%$%g351855352092%_
                                                        _%$%hd351898352039%_)
                                                       (_%$%g351856352093%_
                                                        _%$%formal351896352034%_)
                                                       (_%$%g351857352094%_
                                                        _%$%hd351877351985%_))
                                                   (if (and (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%g351857352094%_
                                                               _%$%g351854352091%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gxc#mutable-binding?
                           _%$%g351857352094%_))
                        '#f
                        (##fx= (length (let ((__tmp355989
                                              (lambda (_%$%g352141352144%_
                                                       _%$%g352142352146%_)
                                                (cons _%$%g352141352144%_
                                                      _%$%g352142352146%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355989
                                          '()
                                          _%$%g351856352093%_)))
                               (length (let ((__tmp355990
                                              (lambda (_%$%g352148352151%_
                                                       _%$%g352149352153%_)
                                                (cons _%$%g352148352151%_
                                                      _%$%g352149352153%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355990
                                          '()
                                          _%$%g351853352090%_))))))
               (_%__kont355007355008%_
                _%$%g351853352090%_
                _%$%g351854352091%_
                _%$%g351855352092%_
                _%$%g351856352093%_
                _%$%g351857352094%_)
               (_%__kont355013355014%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop351912352073%_
                                    _%$%target351909352068%_
                                    '())))
                               (_%__kont355013355014%_))))
                       (_%__kont355013355014%_))
                   (_%__kont355013355014%_))
               (_%__kont355013355014%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont355013355014%_))
                                           (_%__kont355013355014%_))
                                       (_%__kont355013355014%_))))
                               (_%__kont355013355014%_))))
                       (_%__kont355013355014%_))
                   (_%__kont355013355014%_))
               (_%__kont355013355014%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont355013355014%_))))
                                           (_%__kont355013355014%_)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop351891352019%_
                          _%$%target351888352014%_
                          '()))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx355005355006%_))
                  (let ((_%$%e351858351934%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx355005355006%_))))
                    (let ((_%$%tl351860351939%_ (##cdr _%$%e351858351934%_))
                          (_%$%hd351859351937%_ (##car _%$%e351858351934%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd351859351937%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd351859351937%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl351860351939%_))
                                  (let ((_%$%e351861351942%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl351860351939%_))))
                                    (let ((_%$%tl351863351947%_
                                           (##cdr _%$%e351861351942%_))
                                          (_%$%hd351862351945%_
                                           (##car _%$%e351861351942%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd351862351945%_))
                                          (let ((_%$%e351864351950%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd351862351945%_))))
                                            (let ((_%$%tl351866351955%_
                                                   (##cdr _%$%e351864351950%_))
                                                  (_%$%hd351865351953%_
                                                   (##car _%$%e351864351950%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd351865351953%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#letrec-values
                                                         _%$%hd351865351953%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl351866351955%_))
                                                          (let ((_%$%e351867351958%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl351866351955%_))))
                    (let ((_%$%tl351869351963%_ (##cdr _%$%e351867351958%_))
                          (_%$%hd351868351961%_ (##car _%$%e351867351958%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd351868351961%_))
                          (let ((_%$%e351870351966%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd351868351961%_))))
                            (let ((_%$%tl351872351971%_
                                   (##cdr _%$%e351870351966%_))
                                  (_%$%hd351871351969%_
                                   (##car _%$%e351870351966%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd351871351969%_))
                                  (let ((_%$%e351873351974%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd351871351969%_))))
                                    (let ((_%$%tl351875351979%_
                                           (##cdr _%$%e351873351974%_))
                                          (_%$%hd351874351977%_
                                           (##car _%$%e351873351974%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd351874351977%_))
                                          (let ((_%$%e351876351982%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd351874351977%_))))
                                            (let ((_%$%tl351878351987%_
                                                   (##cdr _%$%e351876351982%_))
                                                  (_%$%hd351877351985%_
                                                   (##car _%$%e351876351982%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl351878351987%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl351875351979%_))
                                                      (let ((_%$%e351879351990%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl351875351979%_))))
                                                        (let ((_%$%tl351881351995%_
                                                               (##cdr _%$%e351879351990%_))
                                                              (_%$%hd351880351993%_
                                                               (##car _%$%e351879351990%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd351880351993%_))
                      (let ((_%$%e351882351998%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd351880351993%_))))
                        (let ((_%$%tl351884352003%_
                               (##cdr _%$%e351882351998%_))
                              (_%$%hd351883352001%_
                               (##car _%$%e351882351998%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd351883352001%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd351883352001%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl351884352003%_))
                                      (let ((_%$%e351885352006%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl351884352003%_))))
                                        (let ((_%$%tl351887352011%_
                                               (##cdr _%$%e351885352006%_))
                                              (_%$%hd351886352009%_
                                               (##car _%$%e351885352006%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd351886352009%_))
                                              (let ((_%__splice355009355010%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd351886352009%_
                                                        '0))))
                                                (let ((_%$%tl351890352016%_
                                                       (##vector-ref
                                                        _%__splice355009355010%_
                                                        '1))
                                                      (_%$%target351888352014%_
                                                       (##vector-ref
                                                        _%__splice355009355010%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl351890352016%_))
                                                      (_%__match355096355097%_
                                                       _%$%e351858351934%_
                                                       _%$%hd351859351937%_
                                                       _%$%tl351860351939%_
                                                       _%$%e351861351942%_
                                                       _%$%hd351862351945%_
                                                       _%$%tl351863351947%_
                                                       _%$%e351864351950%_
                                                       _%$%hd351865351953%_
                                                       _%$%tl351866351955%_
                                                       _%$%e351867351958%_
                                                       _%$%hd351868351961%_
                                                       _%$%tl351869351963%_
                                                       _%$%e351870351966%_
                                                       _%$%hd351871351969%_
                                                       _%$%tl351872351971%_
                                                       _%$%e351873351974%_
                                                       _%$%hd351874351977%_
                                                       _%$%tl351875351979%_
                                                       _%$%e351876351982%_
                                                       _%$%hd351877351985%_
                                                       _%$%tl351878351987%_
                                                       _%$%e351879351990%_
                                                       _%$%hd351880351993%_
                                                       _%$%tl351881351995%_
                                                       _%$%e351882351998%_
                                                       _%$%hd351883352001%_
                                                       _%$%tl351884352003%_
                                                       _%$%e351885352006%_
                                                       _%$%hd351886352009%_
                                                       _%$%tl351887352011%_
                                                       _%__splice355009355010%_
                                                       _%$%target351888352014%_
                                                       _%$%tl351890352016%_)
                                                      (_%__kont355013355014%_))))
                                              (_%__kont355013355014%_))))
                                      (_%__kont355013355014%_))
                                  (_%__kont355013355014%_))
                              (_%__kont355013355014%_))))
                      (_%__kont355013355014%_))))
              (_%__kont355013355014%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont355013355014%_))))
                                          (_%__kont355013355014%_))))
                                  (_%__kont355013355014%_))))
                          (_%__kont355013355014%_))))
                  (_%__kont355013355014%_))
              (_%__kont355013355014%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont355013355014%_))))
                                          (_%__kont355013355014%_))))
                                  (_%__kont355013355014%_))
                              (_%__kont355013355014%_))
                          (_%__kont355013355014%_))))
                  (_%__kont355013355014%_))))))))
  (define gxc#__loop-index-relations
    (lambda (_%formals351603%_
             _%init351604%_
             _%edges351605%_
             _%rules351606%_
             _%operand351607%_
             _%call351608%_)
      (let ((_%rules351617%_ _%rules351606%_))
        (letrec* ((_%additions351629%_
                   (let ((__tmp355992
                          (lambda (_%rule351740%_)
                            (let* ((_%$%rule351741351759%_ _%rule351740%_)
                                   (_%$%else351743351767%_ (lambda () '#f))
                                   (_%$%K351745351772%_
                                    (lambda (_%op351770%_) _%op351770%_)))
                              (if (pair? _%$%rule351741351759%_)
                                  (let ((_%$%tl351747351775%_
                                         (##cdr _%$%rule351741351759%_)))
                                    (if (pair? _%$%tl351747351775%_)
                                        (let ((_%$%hd351748351778%_
                                               (##car _%$%tl351747351775%_))
                                              (_%$%tl351749351780%_
                                               (##cdr _%$%tl351747351775%_)))
                                          (if (pair? _%$%hd351748351778%_)
                                              (let ((_%$%hd351752351783%_
                                                     (##car _%$%hd351748351778%_))
                                                    (_%$%tl351753351785%_
                                                     (##cdr _%$%hd351748351778%_)))
                                                (if (##eq? _%$%hd351752351783%_
                                                           'result-operation)
                                                    (if (pair? _%$%tl351753351785%_)
                                                        (let ((_%$%hd351754351788%_
                                                               (##car _%$%tl351753351785%_))
                                                              (_%$%tl351755351790%_
                                                               (##cdr _%$%tl351753351785%_)))
                                                          (let ((_%op351793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd351754351788%_))
                    (if (pair? _%$%tl351755351790%_)
                        (let ((_%$%hd351756351795%_
                               (##car _%$%tl351755351790%_))
                              (_%$%tl351757351797%_
                               (##cdr _%$%tl351755351790%_)))
                          (if (##eq? _%$%hd351756351795%_ 'index-sum)
                              (if (null? _%$%tl351757351797%_)
                                  (if (pair? _%$%tl351749351780%_)
                                      (let ((_%$%hd351750351800%_
                                             (##car _%$%tl351749351780%_))
                                            (_%$%tl351751351802%_
                                             (##cdr _%$%tl351749351780%_)))
                                        (if (null? _%$%hd351750351800%_)
                                            (if (null? _%$%tl351751351802%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K351745351772%_
                                                   _%op351793%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else351743351767%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else351743351767%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else351743351767%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else351743351767%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else351743351767%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else351743351767%_)))))
                (let () (declare (not safe)) (_%$%else351743351767%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else351743351767%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else351743351767%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else351743351767%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else351743351767%_))))))
                         (__tmp355991
                          (let ((_%$e351836%_
                                 (let* ((_%h351810%_ _%rules351617%_)
                                        (_%key351813%_ 'result-operation)
                                        (_%key351834%_
                                         (let ((_%owner351826%_ _%h351810%_)
                                               (_%candidate351828%_
                                                _%key351813%_))
                                           _%candidate351828%_)))
                                   (##fast-call
                                    __hash-get
                                    _%h351810%_
                                    _%key351834%_))))
                            (if _%$e351836%_ _%$e351836%_ '()))))
                     (##fast-call filter-map__0 __tmp355992 __tmp355991)))
                  (_%stride351632%_
                   (lambda (_%i351687%_ _%arg351688%_)
                     (if (eq? (_%operand351607%_ _%arg351688%_) _%i351687%_)
                         '0
                         (let* ((_%$%g351689351701%_
                                 (_%call351608%_ _%arg351688%_))
                                (_%$%else351691351709%_ (lambda () '#f))
                                (_%$%K351693351716%_
                                 (lambda (_%d351712%_ _%x351713%_ _%op351714%_)
                                   (if (eq? _%x351713%_ _%i351687%_)
                                       (if (>= _%d351712%_ '0)
                                           (if (memq _%op351714%_
                                                     _%additions351629%_)
                                               _%d351712%_
                                               '#f)
                                           '#f)
                                       '#f))))
                           (if (pair? _%$%g351689351701%_)
                               (let ((_%$%hd351694351719%_
                                      (##car _%$%g351689351701%_))
                                     (_%$%tl351695351721%_
                                      (##cdr _%$%g351689351701%_)))
                                 (let ((_%op351724%_ _%$%hd351694351719%_))
                                   (if (pair? _%$%tl351695351721%_)
                                       (let ((_%$%hd351696351726%_
                                              (##car _%$%tl351695351721%_))
                                             (_%$%tl351697351728%_
                                              (##cdr _%$%tl351695351721%_)))
                                         (let ((_%x351731%_
                                                _%$%hd351696351726%_))
                                           (if (pair? _%$%tl351697351728%_)
                                               (let ((_%$%hd351698351733%_
                                                      (##car _%$%tl351697351728%_))
                                                     (_%$%tl351699351735%_
                                                      (##cdr _%$%tl351697351728%_)))
                                                 (if (exact-integer?
                                                      _%$%hd351698351733%_)
                                                     (let ((_%d351738%_
                                                            _%$%hd351698351733%_))
                                                       (if (null? _%$%tl351699351735%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K351693351716%_
                                                              _%d351738%_
                                                              _%x351731%_
                                                              _%op351724%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%else351691351709%_))))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else351691351709%_))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else351691351709%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else351691351709%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else351691351709%_)))))))
                  (_%progression351633%_
                   (lambda (_%formal351648%_ _%seed351649%_ . _%args351650%_)
                     (let ((_%$%start351651351653%_
                            (_%operand351607%_ _%seed351649%_)))
                       (if _%$%start351651351653%_
                           (let* ((_%start351655%_ _%$%start351651351653%_)
                                  (_%$%_351656351658%_
                                   (exact-integer? _%start351655%_)))
                             (if _%$%_351656351658%_
                                 (let* ((_%_351660%_ _%$%_351656351658%_)
                                        (_%$%_351661351663%_
                                         (>= _%start351655%_ '0)))
                                   (if _%$%_351661351663%_
                                       (let* ((_%_351665%_ _%$%_351661351663%_)
                                              (_%$%i351666351668%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal351648%_))))
                                         (if _%$%i351666351668%_
                                             (let* ((_%i351670%_
                                                     _%$%i351666351668%_)
                                                    (_%$%steps351671351677%_
                                                     (map (lambda (_%$%g351672351674%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%stride351632%_
                                                               _%i351670%_
                                                               _%$%g351672351674%_)))
                                                          _%args351650%_)))
                                               (if _%$%steps351671351677%_
                                                   (let* ((_%steps351679%_
                                                           _%$%steps351671351677%_)
                                                          (_%$%_351680351682%_
                                                           (let ()
                                                             (##fast-call
                                                              andmap__0
                                                              identity
                                                              _%steps351679%_))))
                                                     (if _%$%_351680351682%_
                                                         (let ((_%_351684%_
                                                                _%$%_351680351682%_))
                                                           (cons _%i351670%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%start351655%_ _%steps351679%_)))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
          (if (pair? _%additions351629%_)
              (if (pair? _%edges351605%_)
                  (if (let ((__tmp355993
                             (lambda (_%args351635%_)
                               (##fx= (length _%args351635%_)
                                      (length _%formals351603%_)))))
                        (##fast-call andmap__0 __tmp355993 _%edges351605%_))
                      (let ((_%indices351637%_
                             (let ((_g355828_ filter-map)
                                   (_g355829_ _%progression351633%_)
                                   (_g355830_ _%formals351603%_)
                                   (_g355831_ _%init351604%_)
                                   (_g355832_ _%edges351605%_))
                               (if (list? _g355832_)
                                   (##apply _g355828_
                                            _g355829_
                                            _g355830_
                                            _g355831_
                                            _g355832_)
                                   (apply _g355828_
                                          _g355829_
                                          _g355830_
                                          _g355831_
                                          _g355832_))))
                            (_%facts351638%_ '()))
                        (letrec ((_%record!351640%_
                                  (lambda (_%goal351646%_)
                                    (set! _%facts351638%_
                                          (cons (##structure
                                                 gxc#inference-proof::t
                                                 _%goal351646%_
                                                 'induction
                                                 '())
                                                _%facts351638%_)))))
                          (if (and (pair? _%indices351637%_)
                                   (pair? (##cdr _%indices351637%_)))
                              (for-each
                               (lambda (_%a351642%_)
                                 (let ((__tmp355994
                                        (cons 'index-natural
                                              (cons (car _%a351642%_) '()))))
                                   (declare (not safe))
                                   (_%record!351640%_ __tmp355994))
                                 (for-each
                                  (lambda (_%b351644%_)
                                    (if (if (eq? _%a351642%_ _%b351644%_)
                                            '#f
                                            (let ((__tmp355996
                                                   (cdr _%a351642%_))
                                                  (__tmp355995
                                                   (cdr _%b351644%_)))
                                              (##fast-call
                                               andmap__1
                                               <=
                                               __tmp355996
                                               __tmp355995)))
                                        (let ((__tmp355997
                                               (cons 'index-ordered
                                                     (cons (car _%a351642%_)
                                                           (cons (car _%b351644%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%record!351640%_ __tmp355997))
                                        '#!void))
                                  _%indices351637%_))
                               _%indices351637%_)
                              '#!void)
                          (if (pair? _%facts351638%_) _%facts351638%_ '#f)))
                      '#f)
                  '#f)
              '#f)))))
  (define gxc#loop-index-relations
    (lambda (_%formals351577%_
             _%init351578%_
             _%edges351579%_
             _%rules351580%_
             _%operand351581%_
             _%call351582%_)
      (let ((_%rules351591%_
             (let ((_g355833_ _%rules351580%_))
               (if (##structure-direct-instance-of? _g355833_ 'HashTable::t)
                   _g355833_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355833_))))))
        (gxc#__loop-index-relations
         _%formals351577%_
         _%init351578%_
         _%edges351579%_
         _%rules351591%_
         _%operand351581%_
         _%call351582%_))))
  (define gxc#::loop-copy-barrier::t
    (let ((__tmp355999 (list gxc#::find-expression::t))
          (__tmp355998 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::loop-copy-barrier::t
       '::loop-copy-barrier
       __tmp355999
       '(calls)
       __tmp355998
       '#f)))
  (define gxc#::loop-copy-barrier?
    (let () (##fast-call __make-class-predicate gxc#::loop-copy-barrier::t)))
  (define gxc#::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#make-::loop-copy-barrier__%
    (lambda (_%@@keywords351556%_ _%$%calls351553351557%_)
      (let ((_%calls351560%_
             (if (eq? _%$%calls351553351557%_ absent-value)
                 '0
                 _%$%calls351553351557%_)))
        (##structure gxc#::loop-copy-barrier::t _%calls351560%_))))
  (define gxc#make-::loop-copy-barrier__@
    (letrec ((_g356001_
              (lambda (_g356002_
                       #!optional
                       (_g356004_ '#!missing-argument)
                       #!rest
                       _g356003_)
                (if (##vector? _g356002_)
                    (let _g356005_ ((_g356007_ _g356004_) (_g356008_ #f))
                      (cond ((##not (##pair? _g356007_))
                             (##apply gxc#make-::loop-copy-barrier__%
                                      #f
                                      absent-value
                                      _g356004_))
                            ((##keyword? (##car _g356007_))
                             (let _g356006_ ((_g356007_ _g356007_)
                                             (_g356000_ absent-value))
                               (if (##pair? _g356007_)
                                   (let ((_g356009_ (##car _g356007_))
                                         (_g356010_ (##cdr _g356007_)))
                                     (cond ((##not (##pair? _g356010_))
                                            (##apply keyword-dispatch
                                                     _g356002_
                                                     _g356001_
                                                     _g356004_))
                                           ((and (##eq? _g356009_ 'calls:)
                                                 (##eq? _g356000_
                                                        absent-value))
                                            (_g356006_
                                             (##cdr _g356010_)
                                             (##car _g356010_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g356002_
                                                     _g356001_
                                                     _g356004_))))
                                   (if _g356008_
                                       (begin
                                         (##set-cdr! _g356008_ '())
                                         (##apply gxc#make-::loop-copy-barrier__%
                                                  #f
                                                  _g356000_
                                                  _g356004_))
                                       (gxc#make-::loop-copy-barrier__%
                                        #f
                                        _g356000_)))))
                            ((or (##eq? (##car _g356007_) '#!key)
                                 (##eq? (##car _g356007_) '#!rest))
                             (##apply keyword-dispatch
                                      _g356002_
                                      _g356001_
                                      _g356004_))
                            (else (_g356005_ (##cdr _g356007_) _g356007_))))
                    (##apply gxc#make-::loop-copy-barrier__%
                             _g356002_
                             (symbolic-table-ref
                              _g356002_
                              'calls:
                              absent-value)
                             (if (##eq? _g356004_ '#!missing-argument)
                                 _g356003_
                                 (##cons _g356004_ _g356003_)))))))
      _g356001_))
  (define gxc#make-::loop-copy-barrier
    (lambda _%$%args351554351574%_
      (gxc#make-::loop-copy-barrier__@ '#(calls:) _%$%args351554351574%_)))
  (define gxc#::loop-copy-barrier-bind-methods!
    (let ((__tmp356011
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#begin-annotation
                gxc#loop-copy-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#case-lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#let-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec*-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#call
                gxc#loop-copy-call%))
             (let () (##fast-call __seal-class! gxc#::loop-copy-barrier::t)))))
      (##fast-call make-atomic-promise __tmp356011)))
  (define gxc#apply-loop-copy-barrier
    (lambda (_%stx351542%_)
      (force gxc#::loop-copy-barrier-bind-methods!)
      (let* ((_%self351545%_
              (gxc#make-::loop-copy-barrier__% '#f absent-value))
             (__tmp356012
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self351545%_
                   _%stx351542%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp356012
         gxc#current-compile-method
         _%self351545%_))))
  (define gxc#loop-copy-annotation%
    (lambda (_%self351389%_ _%expr351390%_)
      (let* ((_%__stx355099355100%_ _%expr351390%_)
             (_%$%g351394351426%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx355099355100%_)))))
        (let ((_%__kont355101355102%_
               (lambda (_%$%g351396351524%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self351389%_
                    _%$%g351396351524%_))))
              (_%__kont355103355104%_
               (lambda (_%$%g351409351470%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self351389%_
                    _%$%g351409351470%_))))
              (_%__kont355105355106%_ (lambda () '#t)))
          (let ((_%__match355158355159%_
                 (lambda (_%$%e351410351438%_
                          _%$%hd351411351441%_
                          _%$%tl351412351443%_
                          _%$%e351413351446%_
                          _%$%hd351414351449%_
                          _%$%tl351415351451%_
                          _%$%e351416351454%_
                          _%$%hd351417351457%_
                          _%$%tl351418351459%_)
                   (if (let ()
                         (##fast-call
                          gx#stx-eq?
                          '@effect
                          _%$%hd351417351457%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl351415351451%_))
                           (let ((_%$%e351419351462%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl351415351451%_))))
                             (let ((_%$%tl351421351467%_
                                    (##cdr _%$%e351419351462%_))
                                   (_%$%hd351420351465%_
                                    (##car _%$%e351419351462%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl351421351467%_))
                                   (_%__kont355103355104%_
                                    _%$%hd351420351465%_)
                                   (_%__kont355105355106%_))))
                           (_%__kont355105355106%_))
                       (_%__kont355105355106%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx355099355100%_))
                (let ((_%$%e351397351492%_
                       (let () (##fast-call gx#stx-e _%__stx355099355100%_))))
                  (let ((_%$%tl351399351497%_ (##cdr _%$%e351397351492%_))
                        (_%$%hd351398351495%_ (##car _%$%e351397351492%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl351399351497%_))
                        (let ((_%$%e351400351500%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl351399351497%_))))
                          (let ((_%$%tl351402351505%_
                                 (##cdr _%$%e351400351500%_))
                                (_%$%hd351401351503%_
                                 (##car _%$%e351400351500%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd351401351503%_))
                                (let ((_%$%e351403351508%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd351401351503%_))))
                                  (let ((_%$%tl351405351513%_
                                         (##cdr _%$%e351403351508%_))
                                        (_%$%hd351404351511%_
                                         (##car _%$%e351403351508%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd351404351511%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd351404351511%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl351405351513%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl351402351505%_))
                                                    (let ((_%$%e351406351516%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl351402351505%_))))
                                                      (let ((_%$%tl351408351521%_
                                                             (##cdr _%$%e351406351516%_))
                                                            (_%$%hd351407351519%_
                                                             (##car _%$%e351406351516%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl351408351521%_))
                                                            (_%__kont355101355102%_
                                                             _%$%hd351407351519%_)
                                                            (_%__kont355105355106%_))))
                                                    (_%__kont355105355106%_))
                                                (_%__kont355105355106%_))
                                            (_%__match355158355159%_
                                             _%$%e351397351492%_
                                             _%$%hd351398351495%_
                                             _%$%tl351399351497%_
                                             _%$%e351400351500%_
                                             _%$%hd351401351503%_
                                             _%$%tl351402351505%_
                                             _%$%e351403351508%_
                                             _%$%hd351404351511%_
                                             _%$%tl351405351513%_))
                                        (_%__kont355105355106%_))))
                                (_%__kont355105355106%_))))
                        (_%__kont355105355106%_))))
                (_%__kont355105355106%_)))))))
  (define gxc#__loop-copy-call%
    (lambda (_%self351364%_ _%expr351365%_)
      (let ((_%self351374%_ _%self351364%_))
        (##unchecked-structure-set!
         _%self351374%_
         (+ (##unchecked-structure-ref _%self351374%_ '1 '#f '#f) '1)
         '1
         '#f
         '#f)
        (let ((_%$e351386%_
               (> (##unchecked-structure-ref _%self351374%_ '1 '#f '#f) '24)))
          (if _%$e351386%_
              _%$e351386%_
              (let ()
                (##fast-call
                 gxc#find-body%
                 _%self351374%_
                 _%expr351365%_)))))))
  (define gxc#loop-copy-call%
    (lambda (_%self351342%_ _%expr351343%_)
      (let ((_%self351352%_ _%self351342%_))
        (gxc#__loop-copy-call% _%self351352%_ _%expr351343%_))))
  (define gxc#loop-back-edge
    (lambda (_%graph350955%_ _%id350956%_ _%formals350957%_)
      (letrec* ((_%edge350959%_ '#f)
                (_%mentions-id?350960%_
                 (lambda (_%expr351340%_)
                   (let ((__tmp356013 (cons _%id350956%_ '())))
                     (##fast-call
                      gxc#apply-find-var-refs__%
                      '#f
                      __tmp356013
                      _%expr351340%_))))
                (_%tail-call350961%_
                 (lambda (_%expr350997%_)
                   (let* ((_%__stx355171355172%_ _%expr350997%_)
                          (_%$%g351002351074%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx355171355172%_)))))
                     (let ((_%__kont355173355174%_
                            (lambda (_%$%g351004351302%_ _%$%g351005351303%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#compile-free-identifier=?
                                     _%$%g351005351303%_
                                     _%id350956%_))
                                  (if (##fx= (length (let ((__tmp356014
                                                            (lambda (_%$%g351322351325%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g351323351327%_)
                      (cons _%$%g351322351325%_ _%$%g351323351327%_))))
               (##fast-call foldr__0 __tmp356014 '() _%$%g351004351302%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (length _%formals350957%_))
                                      (if (let ((__tmp356015
                                                 (let ((__tmp356016
                                                        (lambda (_%$%g351329351332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g351330351334%_)
                  (cons _%$%g351329351332%_ _%$%g351330351334%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp356016
                                                    '()
                                                    _%$%g351004351302%_))))
                                            (##fast-call
                                             ormap__0
                                             _%mentions-id?350960%_
                                             __tmp356015))
                                          '#f
                                          _%expr350997%_)
                                      '#f)
                                  '#f)))
                           (_%__kont355177355178%_
                            (lambda (_%$%g351027351217%_ _%$%g351028351218%_)
                              (if (let ((__tmp356017
                                         (let ((__tmp356018
                                                (lambda (_%$%g351235351238%_
                                                         _%$%g351236351240%_)
                                                  (cons _%$%g351235351238%_
                                                        _%$%g351236351240%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp356018
                                            '()
                                            _%$%g351028351218%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?350960%_
                                     __tmp356017))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call350961%_
                                     _%$%g351027351217%_)))))
                           (_%__kont355181355182%_
                            (lambda (_%$%g351053351124%_ _%$%g351054351125%_)
                              (if (let ((__tmp356019
                                         (let ((__tmp356020
                                                (lambda (_%$%g351142351145%_
                                                         _%$%g351143351147%_)
                                                  (cons _%$%g351142351145%_
                                                        _%$%g351143351147%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp356020
                                            '()
                                            _%$%g351054351125%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?350960%_
                                     __tmp356019))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call350961%_
                                     _%$%g351053351124%_)))))
                           (_%__kont355185355186%_ (lambda () '#f)))
                       (let* ((_%__match355278355279%_
                               (lambda (_%$%e351055351086%_
                                        _%$%hd351056351089%_
                                        _%$%tl351057351091%_
                                        _%__splice355183355184%_
                                        _%$%target351058351094%_
                                        _%$%tl351060351096%_
                                        _%$%e351067351099%_
                                        _%$%hd351068351102%_
                                        _%$%tl351069351104%_)
                                 (letrec ((_%$%loop351061351107%_
                                           (lambda (_%$%hd351059351110%_
                                                    _%$%item351065351112%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd351059351110%_))
                                                 (let ((_%$%e351062351114%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd351059351110%_))))
                                                   (let ((_%$%lp-tl351064351119%_
                                                          (##cdr _%$%e351062351114%_))
                                                         (_%$%lp-hd351063351117%_
                                                          (##car _%$%e351062351114%_)))
                                                     (let ((__tmp356021
                                                            (cons _%$%lp-hd351063351117%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%item351065351112%_)))
               (declare (not safe))
               (_%$%loop351061351107%_ _%$%lp-tl351064351119%_ __tmp356021))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%item351066351122%_
                                                        (reverse _%$%item351065351112%_)))
                                                   (_%__kont355181355182%_
                                                    _%$%hd351068351102%_
                                                    _%$%item351066351122%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop351061351107%_
                                      _%$%target351058351094%_
                                      '())))))
                              (_%__match355260355261%_
                               (lambda (_%$%e351055351086%_
                                        _%$%hd351056351089%_
                                        _%$%tl351057351091%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin
                                        _%$%hd351056351089%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl351057351091%_))
                                         (if (fx>= (let ()
                                                     (##fast-call
                                                      gx#stx-length
                                                      _%$%tl351057351091%_))
                                                   '1)
                                             (let ((_%__splice355183355184%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#syntax-split-splice->vector
                                                       _%$%tl351057351091%_
                                                       '1))))
                                               (let ((_%$%tl351060351096%_
                                                      (##vector-ref
                                                       _%__splice355183355184%_
                                                       '1))
                                                     (_%$%target351058351094%_
                                                      (##vector-ref
                                                       _%__splice355183355184%_
                                                       '0)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl351060351096%_))
                                                     (let ((_%$%e351067351099%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl351060351096%_))))
                                                       (let ((_%$%tl351069351104%_
                                                              (##cdr _%$%e351067351099%_))
                                                             (_%$%hd351068351102%_
                                                              (##car _%$%e351067351099%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl351069351104%_))
                                                             (_%__match355278355279%_
                                                              _%$%e351055351086%_
                                                              _%$%hd351056351089%_
                                                              _%$%tl351057351091%_
                                                              _%__splice355183355184%_
                                                              _%$%target351058351094%_
                                                              _%$%tl351060351096%_
                                                              _%$%e351067351099%_
                                                              _%$%hd351068351102%_
                                                              _%$%tl351069351104%_)
                                                             (_%__kont355185355186%_))))
                                                     (_%__kont355185355186%_))))
                                             (_%__kont355185355186%_))
                                         (_%__kont355185355186%_))
                                     (_%__kont355185355186%_))))
                              (_%__match355252355253%_
                               (lambda (_%$%e351029351155%_
                                        _%$%hd351030351158%_
                                        _%$%tl351031351160%_
                                        _%$%e351032351163%_
                                        _%$%hd351033351166%_
                                        _%$%tl351034351168%_
                                        _%__splice355179355180%_
                                        _%$%target351035351171%_
                                        _%$%tl351037351173%_)
                                 (letrec ((_%$%loop351038351176%_
                                           (lambda (_%$%hd351036351179%_
                                                    _%$%rhs351042351181%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd351036351179%_))
                                                 (let ((_%$%e351039351183%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd351036351179%_))))
                                                   (let ((_%$%lp-tl351041351188%_
                                                          (##cdr _%$%e351039351183%_))
                                                         (_%$%lp-hd351040351186%_
                                                          (##car _%$%e351039351183%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd351040351186%_))
                                                         (let ((_%$%e351044351191%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd351040351186%_))))
                   (let ((_%$%tl351046351196%_ (##cdr _%$%e351044351191%_))
                         (_%$%hd351045351194%_ (##car _%$%e351044351191%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl351046351196%_))
                         (let ((_%$%e351047351199%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl351046351196%_))))
                           (let ((_%$%tl351049351204%_
                                  (##cdr _%$%e351047351199%_))
                                 (_%$%hd351048351202%_
                                  (##car _%$%e351047351199%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl351049351204%_))
                                 (let ((__tmp356022
                                        (cons _%$%hd351048351202%_
                                              _%$%rhs351042351181%_)))
                                   (declare (not safe))
                                   (_%$%loop351038351176%_
                                    _%$%lp-tl351041351188%_
                                    __tmp356022))
                                 (_%__kont355185355186%_))))
                         (_%__kont355185355186%_))))
                 (_%__kont355185355186%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rhs351043351207%_
                                                        (reverse _%$%rhs351042351181%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl351034351168%_))
                                                       (let ((_%$%e351050351209%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl351034351168%_))))
                 (let ((_%$%tl351052351214%_ (##cdr _%$%e351050351209%_))
                       (_%$%hd351051351212%_ (##car _%$%e351050351209%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl351052351214%_))
                       (_%__kont355177355178%_
                        _%$%hd351051351212%_
                        _%$%rhs351043351207%_)
                       (_%__kont355185355186%_))))
               (_%__kont355185355186%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop351038351176%_
                                      _%$%target351035351171%_
                                      '())))))
                              (_%__match355236355237%_
                               (lambda (_%$%e351029351155%_
                                        _%$%hd351030351158%_
                                        _%$%tl351031351160%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd351030351158%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl351031351160%_))
                                         (let ((_%$%e351032351163%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl351031351160%_))))
                                           (let ((_%$%tl351034351168%_
                                                  (##cdr _%$%e351032351163%_))
                                                 (_%$%hd351033351166%_
                                                  (##car _%$%e351032351163%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd351033351166%_))
                                                 (let ((_%__splice355179355180%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd351033351166%_
                                                           '0))))
                                                   (let ((_%$%tl351037351173%_
                                                          (##vector-ref
                                                           _%__splice355179355180%_
                                                           '1))
                                                         (_%$%target351035351171%_
                                                          (##vector-ref
                                                           _%__splice355179355180%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl351037351173%_))
                                                         (_%__match355252355253%_
                                                          _%$%e351029351155%_
                                                          _%$%hd351030351158%_
                                                          _%$%tl351031351160%_
                                                          _%$%e351032351163%_
                                                          _%$%hd351033351166%_
                                                          _%$%tl351034351168%_
                                                          _%__splice355179355180%_
                                                          _%$%target351035351171%_
                                                          _%$%tl351037351173%_)
                                                         (_%__kont355185355186%_))))
                                                 (_%__kont355185355186%_))))
                                         (_%__kont355185355186%_))
                                     (_%__match355260355261%_
                                      _%$%e351029351155%_
                                      _%$%hd351030351158%_
                                      _%$%tl351031351160%_))))
                              (_%__match355228355229%_
                               (lambda (_%$%e351006351248%_
                                        _%$%hd351007351251%_
                                        _%$%tl351008351253%_
                                        _%$%e351009351256%_
                                        _%$%hd351010351259%_
                                        _%$%tl351011351261%_
                                        _%$%e351012351264%_
                                        _%$%hd351013351267%_
                                        _%$%tl351014351269%_
                                        _%$%e351015351272%_
                                        _%$%hd351016351275%_
                                        _%$%tl351017351277%_
                                        _%__splice355175355176%_
                                        _%$%target351018351280%_
                                        _%$%tl351020351282%_)
                                 (letrec ((_%$%loop351021351285%_
                                           (lambda (_%$%hd351019351288%_
                                                    _%$%arg351025351290%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd351019351288%_))
                                                 (let ((_%$%e351022351292%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd351019351288%_))))
                                                   (let ((_%$%lp-tl351024351297%_
                                                          (##cdr _%$%e351022351292%_))
                                                         (_%$%lp-hd351023351295%_
                                                          (##car _%$%e351022351292%_)))
                                                     (let ((__tmp356023
                                                            (cons _%$%lp-hd351023351295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%arg351025351290%_)))
               (declare (not safe))
               (_%$%loop351021351285%_ _%$%lp-tl351024351297%_ __tmp356023))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%arg351026351300%_
                                                        (reverse _%$%arg351025351290%_)))
                                                   (_%__kont355173355174%_
                                                    _%$%arg351026351300%_
                                                    _%$%hd351016351275%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop351021351285%_
                                      _%$%target351018351280%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx355171355172%_))
                             (let ((_%$%e351006351248%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx355171355172%_))))
                               (let ((_%$%tl351008351253%_
                                      (##cdr _%$%e351006351248%_))
                                     (_%$%hd351007351251%_
                                      (##car _%$%e351006351248%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd351007351251%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd351007351251%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl351008351253%_))
                                             (let ((_%$%e351009351256%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl351008351253%_))))
                                               (let ((_%$%tl351011351261%_
                                                      (##cdr _%$%e351009351256%_))
                                                     (_%$%hd351010351259%_
                                                      (##car _%$%e351009351256%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd351010351259%_))
                                                     (let ((_%$%e351012351264%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd351010351259%_))))
                                                       (let ((_%$%tl351014351269%_
                                                              (##cdr _%$%e351012351264%_))
                                                             (_%$%hd351013351267%_
                                                              (##car _%$%e351012351264%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd351013351267%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd351013351267%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl351014351269%_))
                             (let ((_%$%e351015351272%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl351014351269%_))))
                               (let ((_%$%tl351017351277%_
                                      (##cdr _%$%e351015351272%_))
                                     (_%$%hd351016351275%_
                                      (##car _%$%e351015351272%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl351017351277%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl351011351261%_))
                                         (let ((_%__splice355175355176%_
                                                (let ()
                                                  (##fast-call
                                                   gx#syntax-split-splice->vector
                                                   _%$%tl351011351261%_
                                                   '0))))
                                           (let ((_%$%tl351020351282%_
                                                  (##vector-ref
                                                   _%__splice355175355176%_
                                                   '1))
                                                 (_%$%target351018351280%_
                                                  (##vector-ref
                                                   _%__splice355175355176%_
                                                   '0)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl351020351282%_))
                                                 (_%__match355228355229%_
                                                  _%$%e351006351248%_
                                                  _%$%hd351007351251%_
                                                  _%$%tl351008351253%_
                                                  _%$%e351009351256%_
                                                  _%$%hd351010351259%_
                                                  _%$%tl351011351261%_
                                                  _%$%e351012351264%_
                                                  _%$%hd351013351267%_
                                                  _%$%tl351014351269%_
                                                  _%$%e351015351272%_
                                                  _%$%hd351016351275%_
                                                  _%$%tl351017351277%_
                                                  _%__splice355175355176%_
                                                  _%$%target351018351280%_
                                                  _%$%tl351020351282%_)
                                                 (_%__kont355185355186%_))))
                                         (_%__kont355185355186%_))
                                     (_%__kont355185355186%_))))
                             (_%__kont355185355186%_))
                         (_%__kont355185355186%_))
                     (_%__kont355185355186%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355185355186%_))))
                                             (_%__kont355185355186%_))
                                         (_%__match355236355237%_
                                          _%$%e351006351248%_
                                          _%$%hd351007351251%_
                                          _%$%tl351008351253%_))
                                     (_%__kont355185355186%_))))
                             (_%__kont355185355186%_))))))))
        (if (let ((__tmp356025
                   (lambda (_%block350963%_)
                     (let* ((_%block350974%_ _%block350963%_)
                            (_%exit350986%_
                             (##unchecked-structure-ref
                              _%block350974%_
                              '3
                              '#f
                              '#f))
                            (_%expr350988%_
                             (if (##structure-direct-instance-of?
                                  _%exit350986%_
                                  'gxc#flow-branch::t)
                                 (##unchecked-structure-ref
                                  _%exit350986%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%block350974%_
                                  '2
                                  '#f
                                  '#f)))
                            (_%$e350991%_
                             (if _%edge350959%_
                                 '#f
                                 (and (##structure-direct-instance-of?
                                       _%exit350986%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (declare (not safe))
                                        (_%tail-call350961%_
                                         _%expr350988%_))))))
                       (if _%$e350991%_
                           (let ((_%call350994%_ _%$e350991%_))
                             (set! _%edge350959%_
                                   (cons _%block350974%_ _%call350994%_))
                             '#t)
                           (not (let ()
                                  (declare (not safe))
                                  (_%mentions-id?350960%_ _%expr350988%_)))))))
                  (__tmp356024
                   (##direct-structure-ref
                    _%graph350955%_
                    '2
                    gxc#flow-graph::t
                    '#f)))
              (##fast-call andmap__0 __tmp356025 __tmp356024))
            _%edge350959%_
            '#f))))
  (define gxc#loop-carried-facts
    (lambda (_%facts350878%_ _%formals350879%_ _%args350880%_)
      (letrec* ((_%varying350882%_
                 (let ((__tmp356026
                        (lambda (_%id350894%_ _%arg350895%_)
                          (if (let* ((_%__stx355281355282%_ _%arg350895%_)
                                     (_%$%g350898350911%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx355281355282%_)))))
                                (let ((_%__kont355283355284%_
                                       (lambda (_%$%g350900350939%_)
                                         (let ()
                                           (##fast-call
                                            gxc#compile-free-identifier=?
                                            _%id350894%_
                                            _%$%g350900350939%_))))
                                      (_%__kont355285355286%_ (lambda () '#f)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx355281355282%_))
                                      (let ((_%$%e350901350923%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx355281355282%_))))
                                        (let ((_%$%tl350903350928%_
                                               (##cdr _%$%e350901350923%_))
                                              (_%$%hd350902350926%_
                                               (##car _%$%e350901350923%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd350902350926%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd350902350926%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl350903350928%_))
                                                      (let ((_%$%e350904350931%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl350903350928%_))))
                                                        (let ((_%$%tl350906350936%_
                                                               (##cdr _%$%e350904350931%_))
                                                              (_%$%hd350905350934%_
                                                               (##car _%$%e350904350931%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl350906350936%_))
                      (_%__kont355283355284%_ _%$%hd350905350934%_)
                      (_%__kont355285355286%_))))
              (_%__kont355285355286%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont355285355286%_))
                                              (_%__kont355285355286%_))))
                                      (_%__kont355285355286%_))))
                              '#f
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id350894%_))))))
                   (##fast-call
                    filter-map__1
                    __tmp356026
                    _%formals350879%_
                    _%args350880%_)))
                (_%varies?350885%_
                 (lambda (_%term350889%_)
                   (if (pair? _%term350889%_)
                       (let ((_%$e350891%_
                              (let ((__tmp356027 (##car _%term350889%_)))
                                (declare (not safe))
                                (_%varies?350885%_ __tmp356027))))
                         (if _%$e350891%_
                             _%$e350891%_
                             (let ((__tmp356028 (##cdr _%term350889%_)))
                               (declare (not safe))
                               (_%varies?350885%_ __tmp356028))))
                       (memq _%term350889%_ _%varying350882%_)))))
        (filter (lambda (_%proof350887%_)
                  (not (let ((__tmp356029
                              (##direct-structure-ref
                               _%proof350887%_
                               '1
                               gxc#inference-proof::t
                               '#f)))
                         (declare (not safe))
                         (_%varies?350885%_ __tmp356029))))
                _%facts350878%_))))
  (define gxc#rewrite-loop-checks!__%
    (lambda (_%graph350699%_
             _%baseline350700%_
             _%analysis350701%_
             _%improve350702%_
             _%first350703%_)
      (letrec* ((_%changed?350705%_ '#f))
        (for-each
         (lambda (_%block350707%_)
           (let* ((_%block350718%_ _%block350707%_)
                  (_%exit350730%_
                   (##unchecked-structure-ref _%block350718%_ '3 '#f '#f))
                  (_%test?350732%_
                   (##structure-direct-instance-of?
                    _%exit350730%_
                    'gxc#flow-branch::t))
                  (_%site350737%_
                   (if _%test?350732%_
                       (##direct-structure-ref
                        _%exit350730%_
                        '1
                        gxc#flow-branch::t
                        '#f)
                       (##unchecked-structure-ref _%block350718%_ '2 '#f '#f)))
                  (_%$%before350739350774%_
                   (let* ((_%h350748%_
                           (##direct-structure-ref
                            _%baseline350700%_
                            '1
                            gxc#flow-analysis::t
                            '#f))
                          (_%key350751%_
                           (##unchecked-structure-ref
                            _%block350718%_
                            '1
                            '#f
                            '#f))
                          (_%key350772%_
                           (let ((_%owner350764%_ _%h350748%_)
                                 (_%candidate350766%_ _%key350751%_))
                             _%candidate350766%_)))
                     (##fast-call __hash-get _%h350748%_ _%key350772%_))))
             (if _%$%before350739350774%_
                 (let* ((_%before350777%_ _%$%before350739350774%_)
                        (_%$%after350779350812%_
                         (let* ((_%h350786%_
                                 (##direct-structure-ref
                                  _%analysis350701%_
                                  '1
                                  gxc#flow-analysis::t
                                  '#f))
                                (_%key350789%_
                                 (##unchecked-structure-ref
                                  _%block350718%_
                                  '1
                                  '#f
                                  '#f))
                                (_%key350810%_
                                 (let ((_%owner350802%_ _%h350786%_)
                                       (_%candidate350804%_ _%key350789%_))
                                   _%candidate350804%_)))
                           (##fast-call
                            __hash-get
                            _%h350786%_
                            _%key350810%_))))
                   (if _%$%after350779350812%_
                       (let* ((_%after350815%_ _%$%after350779350812%_)
                              (_%$%replacement350817350819%_
                               (_%improve350702%_
                                _%site350737%_
                                _%test?350732%_
                                _%before350777%_
                                _%after350815%_)))
                         (if _%$%replacement350817350819%_
                             (let ((_%replacement350821%_
                                    _%$%replacement350817350819%_))
                               (if (or (eq? _%first350703%_ _%baseline350700%_)
                                       (_%improve350702%_
                                        _%site350737%_
                                        _%test?350732%_
                                        (let* ((_%h350836%_
                                                (##direct-structure-ref
                                                 _%first350703%_
                                                 '1
                                                 gxc#flow-analysis::t
                                                 '#f))
                                               (_%key350839%_
                                                (##unchecked-structure-ref
                                                 _%block350718%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%key350860%_
                                                (let ((_%owner350852%_
                                                       _%h350836%_)
                                                      (_%candidate350854%_
                                                       _%key350839%_))
                                                  _%candidate350854%_)))
                                          (##fast-call
                                           __hash-get
                                           _%h350836%_
                                           _%key350860%_))
                                        _%after350815%_))
                                   (set! _%changed?350705%_ '#t)
                                   '#!void)
                               (if _%test?350732%_
                                   (##direct-structure-set!
                                    _%exit350730%_
                                    _%replacement350821%_
                                    '1
                                    gxc#flow-branch::t
                                    '#f)
                                   (##unchecked-structure-set!
                                    _%block350718%_
                                    _%replacement350821%_
                                    '2
                                    '#f
                                    '#f)))
                             '#f))
                       '#f))
                 '#f)))
         (##direct-structure-ref _%graph350699%_ '2 gxc#flow-graph::t '#f))
        _%changed?350705%_)))
  (define gxc#rewrite-loop-checks!__0
    (lambda (_%graph350865%_
             _%baseline350866%_
             _%analysis350867%_
             _%improve350868%_)
      (let ((_%first350870%_ _%baseline350866%_))
        (gxc#rewrite-loop-checks!__%
         _%graph350865%_
         _%baseline350866%_
         _%analysis350867%_
         _%improve350868%_
         _%first350870%_))))
  (define gxc#rewrite-loop-checks!
    (lambda (_g356030_
             _g356031_
             _g356032_
             _g356033_
             #!optional
             (_g356034_ '#!missing-argument))
      (cond ((##eq? _g356034_ '#!missing-argument)
             (gxc#rewrite-loop-checks!__0
              _g356030_
              _g356031_
              _g356032_
              _g356033_))
            (else
             (gxc#rewrite-loop-checks!__%
              _g356030_
              _g356031_
              _g356032_
              _g356033_
              _g356034_)))))
  (define gxc#improve-loop-region
    (lambda (_%expr350603%_
             _%before350604%_
             _%after350605%_
             _%transfer350606%_
             _%split350607%_
             _%join350608%_
             _%improve350609%_)
      (let ((_%graph350611%_
             (let () (##fast-call gxc#lower-flow-graph _%expr350603%_))))
        (letrec ((_%analyze350615%_
                  (lambda (_%facts350631%_)
                    (let* ((_%graph350633%_ _%graph350611%_)
                           (_%incoming350636%_ _%facts350631%_)
                           (_%transfer350639%_ _%transfer350606%_)
                           (_%split350642%_ _%split350607%_)
                           (_%join350645%_ _%join350608%_)
                           (_%visit350648%_ '#f)
                           (_%graph350655%_
                            (let ((_%val350652%_ _%graph350633%_))
                              _%val350652%_))
                           (_%incoming350676%_
                            (let ((_%val350666%_ _%incoming350636%_))
                              (if (or (not _%val350666%_)
                                      (let ()
                                        (##fast-call
                                         list-of?__1
                                         true
                                         _%val350666%_)))
                                  _%val350666%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '((lambda (val)
                                           (or (not val)
                                               ((lambda (val)
                                                  (and (true val)
                                                       (list-of? true val)))
                                                val)))
                                         val)
                                       'value:
                                       _%val350666%_))
                                    '#!void))))
                           (_%transfer350682%_
                            (let ((_%val350679%_ _%transfer350639%_))
                              (if (procedure? _%val350679%_)
                                  _%val350679%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val350679%_))
                                    '#!void))))
                           (_%split350688%_
                            (let ((_%val350685%_ _%split350642%_))
                              (if (procedure? _%val350685%_)
                                  _%val350685%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val350685%_))
                                    '#!void))))
                           (_%join350694%_
                            (let ((_%val350691%_ _%join350645%_))
                              (if (procedure? _%val350691%_)
                                  _%val350691%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val350691%_))
                                    '#!void)))))
                      (##fast-call
                       gxc#__analyze-flow-graph__%
                       _%graph350655%_
                       _%incoming350676%_
                       _%transfer350682%_
                       _%split350688%_
                       _%join350694%_
                       _%visit350648%_)))))
          (if (gxc#rewrite-loop-checks!__0
               _%graph350611%_
               (let ()
                 (declare (not safe))
                 (_%analyze350615%_ _%before350604%_))
               (let ()
                 (declare (not safe))
                 (_%analyze350615%_ _%after350605%_))
               _%improve350609%_)
              (let* ((_%graph350617%_ _%graph350611%_)
                     (_%graph350624%_
                      (let ((_%val350621%_ _%graph350617%_)) _%val350621%_)))
                (##fast-call gxc#__flow-graph->syntax _%graph350624%_))
              '#f)))))
  (define gxc#loop-operator
    (lambda (_%id350599%_ _%formals350600%_ _%body350601%_)
      (cons '%#letrec-values
            (cons (cons (cons (cons _%id350599%_ '())
                              (cons (cons '%#lambda
                                          (cons _%formals350600%_
                                                (cons _%body350601%_ '())))
                                    '()))
                        '())
                  (cons (cons '%#ref (cons _%id350599%_ '())) '())))))
  (define gxc#install-peeled-worker!
    (lambda (_%edge350569%_
             _%hot350570%_
             _%id350571%_
             _%formals350572%_
             _%args350573%_)
      (let* ((_%fresh350577%_
              (map (lambda (_%_350575%_)
                     (let () (##fast-call gxc#generate-runtime-temporary__0)))
                   (cons _%id350571%_ _%formals350572%_)))
             (_%body350594%_
              (let ((__tmp356036
                     (map cons
                          (cons _%id350571%_ _%formals350572%_)
                          _%fresh350577%_))
                    (__tmp356035
                     (let* ((_%graph350579%_ _%hot350570%_)
                            (_%graph350586%_
                             (let ((_%val350583%_ _%graph350579%_))
                               (if (##structure-direct-instance-of?
                                    _%val350583%_
                                    'gxc#flow-graph::t)
                                   _%val350583%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/compiler/optimize-loop
                                        'contract:
                                        '(flow-graph? val)
                                        'value:
                                        _%val350583%_))
                                     '#!void)))))
                       (##fast-call
                        gxc#__flow-graph->syntax
                        _%graph350586%_))))
                (##fast-call
                 gxc#apply-expression-subst*__%
                 '#f
                 __tmp356036
                 __tmp356035)))
             (_%worker350596%_
              (gxc#loop-operator
               (car _%fresh350577%_)
               (cdr _%fresh350577%_)
               _%body350594%_)))
        (##direct-structure-set!
         _%edge350569%_
         (let ((__tmp356038
                (cons '%#call (cons _%worker350596%_ _%args350573%_)))
               (__tmp356037
                (##direct-structure-ref
                 _%edge350569%_
                 '2
                 gxc#flow-block::t
                 '#f)))
           (##fast-call gxc#xform-wrap-source __tmp356038 __tmp356037))
         '2
         gxc#flow-block::t
         '#f))))
  (define gxc#has-loop-extent?
    (lambda (_%facts350565%_)
      (if _%facts350565%_
          (let ((__tmp356039
                 (lambda (_%p350567%_)
                   (eq? (car (##direct-structure-ref
                              _%p350567%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        'extent))))
            (##fast-call ormap__0 __tmp356039 _%facts350565%_))
          '#f)))
  (define gxc#loop-index-base
    (lambda (_%i350541%_
             _%init350542%_
             _%stable350543%_
             _%operand350544%_
             _%call350545%_)
      (letrec ((_%record350547%_
                (lambda (_%goal350562%_ _%facts350563%_)
                  (cons (##structure
                         gxc#inference-proof::t
                         _%goal350562%_
                         _%init350542%_
                         '())
                        _%facts350563%_))))
        (let ((_%$e350549%_
               (_%operand350544%_ _%init350542%_ _%stable350543%_)))
          (if _%$e350549%_
              (let* ((_%seed350552%_ _%$e350549%_)
                     (_%base350554%_
                      (let ((__tmp356040
                             (cons 'index-start
                                   (cons _%i350541%_
                                         (cons _%seed350552%_ '())))))
                        (declare (not safe))
                        (_%record350547%_ __tmp356040 _%stable350543%_))))
                (if (let ()
                      (##fast-call gxc#compile-target-fixnum? _%seed350552%_))
                    (let ((__tmp356043
                           (cons (if (< _%seed350552%_ '0)
                                     'negative
                                     'nonnegative)
                                 (cons _%seed350552%_ '())))
                          (__tmp356041
                           (let ((__tmp356042
                                  (cons 'fixnum (cons _%seed350552%_ '()))))
                             (declare (not safe))
                             (_%record350547%_ __tmp356042 _%base350554%_))))
                      (declare (not safe))
                      (_%record350547%_ __tmp356043 __tmp356041))
                    _%base350554%_))
              (let ((_%$e350556%_
                     (_%call350545%_ _%init350542%_ _%stable350543%_)))
                (if _%$e350556%_
                    (let* ((_%term350559%_ _%$e350556%_)
                           (__tmp356044
                            (cons 'index-start-call
                                  (cons _%i350541%_ _%term350559%_))))
                      (declare (not safe))
                      (_%record350547%_ __tmp356044 _%stable350543%_))
                    '())))))))
  (define gxc#__loop-index-invariants
    (lambda (_%formals350393%_
             _%init350394%_
             _%args350395%_
             _%stable350396%_
             _%edge350397%_
             _%rules350398%_
             _%operand350399%_
             _%call350400%_)
      (let ((_%rules350409%_ _%rules350398%_))
        (letrec* ((_%facts350421%_ _%stable350396%_)
                  (_%extents350424%_
                   (let ((__tmp356045
                          (lambda (_%p350497%_)
                            (let* ((_%$%g350498350510%_
                                    (##direct-structure-ref
                                     _%p350497%_
                                     '1
                                     gxc#inference-proof::t
                                     '#f))
                                   (_%$%else350500350518%_ (lambda () '#f))
                                   (_%$%K350502350523%_
                                    (lambda (_%container350521%_)
                                      _%container350521%_)))
                              (if (pair? _%$%g350498350510%_)
                                  (let ((_%$%hd350503350526%_
                                         (##car _%$%g350498350510%_))
                                        (_%$%tl350504350528%_
                                         (##cdr _%$%g350498350510%_)))
                                    (if (##eq? _%$%hd350503350526%_ 'extent)
                                        (if (pair? _%$%tl350504350528%_)
                                            (let ((_%$%hd350505350531%_
                                                   (##car _%$%tl350504350528%_))
                                                  (_%$%tl350506350533%_
                                                   (##cdr _%$%tl350504350528%_)))
                                              (let ((_%container350536%_
                                                     _%$%hd350505350531%_))
                                                (if (pair? _%$%tl350506350533%_)
                                                    (let ((_%$%tl350508350538%_
                                                           (##cdr _%$%tl350506350533%_)))
                                                      (if (null? _%$%tl350508350538%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K350502350523%_
                                                             _%container350536%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%else350500350518%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else350500350518%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else350500350518%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else350500350518%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else350500350518%_)))))))
                     (##fast-call filter-map__0 __tmp356045 _%stable350396%_)))
                  (_%proven?350425%_
                   (lambda (_%in350494%_ _%goal350495%_)
                     (eq? (##direct-structure-ref
                           (let ()
                             (##fast-call
                              gxc#inference-query__0
                              _%rules350409%_
                              _%in350494%_
                              _%goal350495%_))
                           '1
                           gxc#inference-answer::t
                           '#f)
                          'proven)))
                  (_%fact350426%_
                   (lambda (_%goal350491%_ _%site350492%_)
                     (##structure
                      gxc#inference-proof::t
                      _%goal350491%_
                      _%site350492%_
                      '()))))
          (if (gxc#has-loop-extent? _%edge350397%_)
              (for-each
               (lambda (_%formal350428%_ _%init350429%_ _%arg350430%_)
                 (let* ((_%i350432%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%formal350428%_)))
                        (_%$%g350433350445%_ (_%call350400%_ _%arg350430%_))
                        (_%$%else350435350453%_ (lambda () '#!void))
                        (_%$%K350437350467%_
                         (lambda (_%delta350456%_ _%index350457%_ _%op350458%_)
                           (if (eq? _%index350457%_ _%i350432%_)
                               (let ((_%base350460%_
                                      (gxc#loop-index-base
                                       _%i350432%_
                                       _%init350429%_
                                       _%stable350396%_
                                       _%operand350399%_
                                       _%call350400%_))
                                     (_%step350461%_
                                      (cons (let ((__tmp356046
                                                   (cons 'index-update
                                                         (cons _%i350432%_
                                                               (cons _%op350458%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%delta350456%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%fact350426%_
                                               __tmp356046
                                               _%arg350430%_))
                                            _%edge350397%_)))
                                 (if (and (let ((__tmp356047
                                                 (cons 'index-floor-base
                                                       (cons _%i350432%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?350425%_
                                             _%base350460%_
                                             __tmp356047))
                                          (let ((__tmp356048
                                                 (cons 'index-floor-step
                                                       (cons _%i350432%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?350425%_
                                             _%step350461%_
                                             __tmp356048)))
                                     (set! _%facts350421%_
                                           (cons (let ((__tmp356049
                                                        (cons 'fixnum
                                                              (cons _%i350432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%fact350426%_
                                                    __tmp356049
                                                    _%formal350428%_))
                                                 (cons (let ((__tmp356050
                                                              (cons 'index-natural
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%i350432%_ '()))))
                 (declare (not safe))
                 (_%fact350426%_ __tmp356050 _%formal350428%_))
               _%facts350421%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (let ((__tmp356051
                                                (cons 'index-ceiling-step
                                                      (cons _%i350432%_ '()))))
                                           (declare (not safe))
                                           (_%proven?350425%_
                                            _%step350461%_
                                            __tmp356051))
                                         (for-each
                                          (lambda (_%v350465%_)
                                            (if (let ((__tmp356052
                                                       (cons 'index-ceiling-base
                                                             (cons _%i350432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%v350465%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%proven?350425%_
                                                   _%base350460%_
                                                   __tmp356052))
                                                (set! _%facts350421%_
                                                      (cons (let ((__tmp356053
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'fixnum (cons _%i350432%_ '()))))
                      (declare (not safe))
                      (_%fact350426%_ __tmp356053 _%formal350428%_))
                    (cons (let ((__tmp356054
                                 (cons 'before-end
                                       (cons _%v350465%_
                                             (cons _%i350432%_ '())))))
                            (declare (not safe))
                            (_%fact350426%_ __tmp356054 _%formal350428%_))
                          _%facts350421%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void))
                                          _%extents350424%_)
                                         '#!void)))
                               '#!void))))
                   (if (pair? _%$%g350433350445%_)
                       (let ((_%$%hd350438350470%_ (##car _%$%g350433350445%_))
                             (_%$%tl350439350472%_
                              (##cdr _%$%g350433350445%_)))
                         (let ((_%op350475%_ _%$%hd350438350470%_))
                           (if (pair? _%$%tl350439350472%_)
                               (let ((_%$%hd350440350477%_
                                      (##car _%$%tl350439350472%_))
                                     (_%$%tl350441350479%_
                                      (##cdr _%$%tl350439350472%_)))
                                 (let ((_%index350482%_ _%$%hd350440350477%_))
                                   (if (pair? _%$%tl350441350479%_)
                                       (let ((_%$%hd350442350484%_
                                              (##car _%$%tl350441350479%_))
                                             (_%$%tl350443350486%_
                                              (##cdr _%$%tl350441350479%_)))
                                         (if (exact-integer?
                                              _%$%hd350442350484%_)
                                             (let ((_%delta350489%_
                                                    _%$%hd350442350484%_))
                                               (if (null? _%$%tl350443350486%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K350437350467%_
                                                      _%delta350489%_
                                                      _%index350482%_
                                                      _%op350475%_))
                                                   '#!void))
                                             '#!void))
                                       '#!void)))
                               '#!void)))
                       '#!void)))
               _%formals350393%_
               _%init350394%_
               _%args350395%_)
              '#!void)
          _%facts350421%_))))
  (define gxc#loop-index-invariants
    (lambda (_%formals350365%_
             _%init350366%_
             _%args350367%_
             _%stable350368%_
             _%edge350369%_
             _%rules350370%_
             _%operand350371%_
             _%call350372%_)
      (let ((_%rules350381%_
             (let ((_g355835_ _%rules350370%_))
               (if (##structure-direct-instance-of? _g355835_ 'HashTable::t)
                   _g355835_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355835_))))))
        (gxc#__loop-index-invariants
         _%formals350365%_
         _%init350366%_
         _%args350367%_
         _%stable350368%_
         _%edge350369%_
         _%rules350381%_
         _%operand350371%_
         _%call350372%_))))
  (define gxc#specialize-loop-body
    (lambda (_%expr350140%_
             _%id350141%_
             _%formals350142%_
             _%body350143%_
             _%init350144%_
             _%stable350145%_
             _%transfer350146%_
             _%split350147%_
             _%join350148%_
             _%after-args350149%_
             _%improve350150%_
             _%induct350151%_
             _%copy?350152%_
             _%lower350153%_)
      (letrec* ((_%graph350155%_
                 (let () (##fast-call gxc#lower-flow-graph _%body350143%_)))
                (_%analyze350158%_
                 (lambda (_%graph350297%_ _%facts350298%_)
                   (let* ((_%graph350300%_ _%graph350297%_)
                          (_%incoming350303%_ _%facts350298%_)
                          (_%transfer350306%_ _%transfer350146%_)
                          (_%split350309%_ _%split350147%_)
                          (_%join350312%_ _%join350148%_)
                          (_%visit350315%_ '#f)
                          (_%graph350322%_
                           (let ((_%val350319%_ _%graph350300%_))
                             (if (##structure-direct-instance-of?
                                  _%val350319%_
                                  'gxc#flow-graph::t)
                                 _%val350319%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(flow-graph? val)
                                      'value:
                                      _%val350319%_))
                                   '#!void))))
                          (_%incoming350343%_
                           (let ((_%val350333%_ _%incoming350303%_))
                             (if (or (not _%val350333%_)
                                     (let ()
                                       (##fast-call
                                        list-of?__1
                                        true
                                        _%val350333%_)))
                                 _%val350333%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of? true val)))
                                               val)))
                                        val)
                                      'value:
                                      _%val350333%_))
                                   '#!void))))
                          (_%transfer350349%_
                           (let ((_%val350346%_ _%transfer350306%_))
                             (if (procedure? _%val350346%_)
                                 _%val350346%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val350346%_))
                                   '#!void))))
                          (_%split350355%_
                           (let ((_%val350352%_ _%split350309%_))
                             (if (procedure? _%val350352%_)
                                 _%val350352%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val350352%_))
                                   '#!void))))
                          (_%join350361%_
                           (let ((_%val350358%_ _%join350312%_))
                             (if (procedure? _%val350358%_)
                                 _%val350358%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val350358%_))
                                   '#!void)))))
                     (##fast-call
                      gxc#__analyze-flow-graph__%
                      _%graph350322%_
                      _%incoming350343%_
                      _%transfer350349%_
                      _%split350355%_
                      _%join350361%_
                      _%visit350315%_)))))
        (let ((_%$%_350159350161%_
               (##fx<= (##length
                        (##unchecked-structure-ref _%graph350155%_ '2 '#f '#f))
                       '24)))
          (if _%$%_350159350161%_
              (let* ((_%_350163%_ _%$%_350159350161%_)
                     (_%$%back350164350166%_
                      (gxc#loop-back-edge
                       _%graph350155%_
                       _%id350141%_
                       _%formals350142%_)))
                (if _%$%back350164350166%_
                    (let* ((_%back350168%_ _%$%back350164350166%_)
                           (_%edge350171%_ (##car _%back350168%_))
                           (_%args350173%_
                            (let ((__tmp356055
                                   (let ((__tmp356056 (##cdr _%back350168%_)))
                                     (##fast-call gx#stx-cdr __tmp356056))))
                              (##fast-call gx#stx-cdr __tmp356055)))
                           (_%baseline350175%_
                            (if _%copy?350152%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze350158%_ _%graph350155%_ '()))
                                '#f))
                           (_%initial350177%_
                            (if (and _%baseline350175%_
                                     (null? _%stable350145%_))
                                _%baseline350175%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze350158%_
                                   _%graph350155%_
                                   _%stable350145%_))))
                           (_%edge-in350219%_
                            (if _%initial350177%_
                                (let* ((_%h350193%_
                                        (##unchecked-structure-ref
                                         _%initial350177%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%key350196%_
                                        (##direct-structure-ref
                                         _%edge350171%_
                                         '1
                                         gxc#flow-block::t
                                         '#f))
                                       (_%key350217%_
                                        (let ((_%owner350209%_ _%h350193%_)
                                              (_%candidate350211%_
                                               _%key350196%_))
                                          _%candidate350211%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h350193%_
                                   _%key350217%_))
                                '#f))
                           (_%edge-facts350221%_
                            (if _%edge-in350219%_
                                (_%after-args350149%_
                                 _%edge-in350219%_
                                 (if _%copy?350152%_
                                     _%args350173%_
                                     (cons (##direct-structure-ref
                                            _%edge350171%_
                                            '2
                                            gxc#flow-block::t
                                            '#f)
                                           '())))
                                '#f))
                           (_%invariants350223%_
                            (_%induct350151%_
                             _%formals350142%_
                             _%init350144%_
                             _%args350173%_
                             _%stable350145%_
                             _%edge-facts350221%_)))
                      (if _%copy?350152%_
                          (let* ((_%first350226%_
                                  (if (eq? _%stable350145%_
                                           _%invariants350223%_)
                                      _%initial350177%_
                                      (let ()
                                        (declare (not safe))
                                        (_%analyze350158%_
                                         _%graph350155%_
                                         _%invariants350223%_))))
                                 (_%in350264%_
                                  (let* ((_%h350238%_
                                          (##unchecked-structure-ref
                                           _%first350226%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%key350241%_
                                          (##direct-structure-ref
                                           _%edge350171%_
                                           '1
                                           gxc#flow-block::t
                                           '#f))
                                         (_%key350262%_
                                          (let ((_%owner350254%_ _%h350238%_)
                                                (_%candidate350256%_
                                                 _%key350241%_))
                                            _%candidate350256%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h350238%_
                                     _%key350262%_)))
                                 (_%facts350267%_
                                  (if _%in350264%_
                                      (gxc#loop-carried-facts
                                       (_%after-args350149%_
                                        _%in350264%_
                                        _%args350173%_)
                                       _%formals350142%_
                                       _%args350173%_)
                                      '#f))
                                 (_%hot350269%_
                                  (if (pair? _%facts350267%_)
                                      (let ()
                                        (##fast-call
                                         gxc#lower-flow-graph
                                         _%body350143%_))
                                      '#f))
                                 (_%peel?350271%_
                                  (if _%hot350269%_
                                      (gxc#rewrite-loop-checks!__%
                                       _%hot350269%_
                                       _%baseline350175%_
                                       (let ()
                                         (declare (not safe))
                                         (_%analyze350158%_
                                          _%hot350269%_
                                          _%facts350267%_))
                                       _%improve350150%_
                                       _%first350226%_)
                                      '#f))
                                 (_%entry-changed?350273%_
                                  (if (pair? _%invariants350223%_)
                                      (gxc#rewrite-loop-checks!__0
                                       _%graph350155%_
                                       _%baseline350175%_
                                       _%first350226%_
                                       _%improve350150%_)
                                      '#f)))
                            (if _%peel?350271%_
                                (gxc#install-peeled-worker!
                                 _%edge350171%_
                                 _%hot350269%_
                                 _%id350141%_
                                 _%formals350142%_
                                 _%args350173%_)
                                '#!void)
                            (if (or _%peel?350271%_ _%entry-changed?350273%_)
                                (_%lower350153%_
                                 (let ((__tmp356057
                                        (cons '%#call
                                              (cons (gxc#loop-operator
                                                     _%id350141%_
                                                     _%formals350142%_
                                                     (let* ((_%graph350279%_
                                                             _%graph350155%_)
                                                            (_%graph350286%_
                                                             (let ((_%val350283%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%graph350279%_))
                       _%val350283%_)))
               (##fast-call gxc#__flow-graph->syntax _%graph350286%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%init350144%_))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp356057
                                    _%expr350140%_))
                                 '#f)
                                '#f))
                          (if (eq? _%stable350145%_ _%invariants350223%_)
                              '#f
                              (_%lower350153%_
                               _%expr350140%_
                               _%invariants350223%_))))
                    '#f))
              '#f)))))
  (define gxc#__peel-proof-loop
    (lambda (_%expr349621%_
             _%entry-facts349622%_
             _%transfer349623%_
             _%split349624%_
             _%join349625%_
             _%after-args349626%_
             _%improve349627%_
             _%rules349628%_
             _%operand349629%_
             _%call349630%_
             _%lower349631%_)
      (let* ((_%rules349640%_ _%rules349628%_)
             (_%__stx355307355308%_ _%expr349621%_)
             (_%$%g349653349724%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx355307355308%_)))))
        (let ((_%__kont355309355310%_
               (lambda (_%$%g349655349892%_
                        _%$%g349656349893%_
                        _%$%g349657349894%_
                        _%$%g349658349895%_
                        _%$%g349659349896%_)
                 (let* ((_%formals349973%_
                         (let ((__tmp356058
                                (lambda (_%$%g349965349968%_
                                         _%$%g349966349970%_)
                                  (cons _%$%g349965349968%_
                                        _%$%g349966349970%_))))
                           (##fast-call
                            foldr__0
                            __tmp356058
                            '()
                            _%$%g349658349895%_)))
                        (_%init349982%_
                         (let ((__tmp356059
                                (lambda (_%$%g349974349977%_
                                         _%$%g349975349979%_)
                                  (cons _%$%g349974349977%_
                                        _%$%g349975349979%_))))
                           (##fast-call
                            foldr__0
                            __tmp356059
                            '()
                            _%$%g349655349892%_)))
                        (_%copy?349984%_
                         (not (gxc#apply-loop-copy-barrier
                               _%$%g349657349894%_)))
                        (_%indexed?349986%_
                         (gxc#has-loop-extent? _%entry-facts349622%_)))
                   (if (or _%copy?349984%_
                           _%indexed?349986%_
                           (eq? (let ()
                                  (##fast-call
                                   gxc#stx-car-e
                                   _%$%g349657349894%_))
                                '%#if))
                       (let* ((_%stable349995%_
                               (if (pair? _%entry-facts349622%_)
                                   (_%after-args349626%_
                                    _%entry-facts349622%_
                                    (cons _%$%g349657349894%_ _%init349982%_))
                                   '()))
                              (_%related350068%_
                               (if _%indexed?349986%_
                                   (if (pair? _%formals349973%_)
                                       (if (pair? (##cdr _%formals349973%_))
                                           (let ((_%edges349997%_ '()))
                                             (letrec ((_%record349999%_
                                                       (lambda (_%args350065%_
                                                                _%_350066%_)
                                                         (set! _%edges349997%_
                                                               (cons _%args350065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%edges349997%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let* ((_%stx350001%_
                                                           _%$%g349657349894%_)
                                                          (_%id350004%_
                                                           _%$%g349659349896%_)
                                                          (_%record350007%_
                                                           _%record349999%_)
                                                          (_%record350014%_
                                                           (let ((_%val350011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%record350007%_))
                     _%val350011%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (gxc#__find-loop-uses__%
                                                      '#f
                                                      _%id350004%_
                                                      _%record350014%_
                                                      _%stx350001%_))
                                                   '#f
                                                   (let* ((_%formals350031%_
                                                           _%formals349973%_)
                                                          (_%init350034%_
                                                           _%init349982%_)
                                                          (_%edges350037%_
                                                           _%edges349997%_)
                                                          (_%rules350040%_
                                                           _%rules349640%_)
                                                          (_%operand350047%_
                                                           (lambda (_%$%g350042350044%_)
                                                             (_%operand349629%_
                                                              _%$%g350042350044%_
                                                              _%stable349995%_)))
                                                          (_%call350050%_
                                                           _%call349630%_)
                                                          (_%rules350054%_
                                                           _%rules350040%_))
                                                     (gxc#__loop-index-relations
                                                      _%formals350031%_
                                                      _%init350034%_
                                                      _%edges350037%_
                                                      _%rules350054%_
                                                      _%operand350047%_
                                                      _%call350050%_)))))
                                           '#f)
                                       '#f)
                                   '#f))
                              (_%facts350070%_
                               (if _%related350068%_
                                   (append _%related350068%_ _%stable349995%_)
                                   _%stable349995%_))
                              (_%$e350134%_
                               (if (or _%copy?349984%_ (not _%related350068%_))
                                   (gxc#specialize-loop-body
                                    _%expr349621%_
                                    _%$%g349659349896%_
                                    _%formals349973%_
                                    _%$%g349657349894%_
                                    _%init349982%_
                                    _%facts350070%_
                                    _%transfer349623%_
                                    _%split349624%_
                                    _%join349625%_
                                    _%after-args349626%_
                                    _%improve349627%_
                                    (lambda (_%$%g350075350081%_
                                             _%$%g350076350083%_
                                             _%$%g350077350085%_
                                             _%$%g350078350087%_
                                             _%$%g350079350089%_)
                                      (let* ((_%formals350092%_
                                              _%$%g350075350081%_)
                                             (_%init350095%_
                                              _%$%g350076350083%_)
                                             (_%args350098%_
                                              _%$%g350077350085%_)
                                             (_%stable350101%_
                                              _%$%g350078350087%_)
                                             (_%edge350104%_
                                              _%$%g350079350089%_)
                                             (_%rules350107%_ _%rules349640%_)
                                             (_%operand350110%_
                                              _%operand349629%_)
                                             (_%call350113%_ _%call349630%_)
                                             (_%rules350117%_ _%rules350107%_))
                                        (gxc#__loop-index-invariants
                                         _%formals350092%_
                                         _%init350095%_
                                         _%args350098%_
                                         _%stable350101%_
                                         _%edge350104%_
                                         _%rules350117%_
                                         _%operand350110%_
                                         _%call350113%_)))
                                    _%copy?349984%_
                                    _%lower349631%_)
                                   '#f)))
                         (if _%$e350134%_
                             _%$e350134%_
                             (if _%related350068%_
                                 (_%lower349631%_
                                  _%expr349621%_
                                  _%facts350070%_)
                                 '#f)))
                       '#f))))
              (_%__kont355315355316%_ (lambda () '#f)))
          (let ((_%__match355398355399%_
                 (lambda (_%$%e349660349736%_
                          _%$%hd349661349739%_
                          _%$%tl349662349741%_
                          _%$%e349663349744%_
                          _%$%hd349664349747%_
                          _%$%tl349665349749%_
                          _%$%e349666349752%_
                          _%$%hd349667349755%_
                          _%$%tl349668349757%_
                          _%$%e349669349760%_
                          _%$%hd349670349763%_
                          _%$%tl349671349765%_
                          _%$%e349672349768%_
                          _%$%hd349673349771%_
                          _%$%tl349674349773%_
                          _%$%e349675349776%_
                          _%$%hd349676349779%_
                          _%$%tl349677349781%_
                          _%$%e349678349784%_
                          _%$%hd349679349787%_
                          _%$%tl349680349789%_
                          _%$%e349681349792%_
                          _%$%hd349682349795%_
                          _%$%tl349683349797%_
                          _%$%e349684349800%_
                          _%$%hd349685349803%_
                          _%$%tl349686349805%_
                          _%$%e349687349808%_
                          _%$%hd349688349811%_
                          _%$%tl349689349813%_
                          _%__splice355311355312%_
                          _%$%target349690349816%_
                          _%$%tl349692349818%_)
                   (letrec ((_%$%loop349693349821%_
                             (lambda (_%$%hd349691349824%_
                                      _%$%formal349697349826%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd349691349824%_))
                                   (let ((_%$%e349694349828%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd349691349824%_))))
                                     (let ((_%$%lp-tl349696349833%_
                                            (##cdr _%$%e349694349828%_))
                                           (_%$%lp-hd349695349831%_
                                            (##car _%$%e349694349828%_)))
                                       (let ((__tmp356060
                                              (cons _%$%lp-hd349695349831%_
                                                    _%$%formal349697349826%_)))
                                         (declare (not safe))
                                         (_%$%loop349693349821%_
                                          _%$%lp-tl349696349833%_
                                          __tmp356060))))
                                   (let ((_%$%formal349698349836%_
                                          (reverse _%$%formal349697349826%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl349689349813%_))
                                         (let ((_%$%e349699349838%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl349689349813%_))))
                                           (let ((_%$%tl349701349843%_
                                                  (##cdr _%$%e349699349838%_))
                                                 (_%$%hd349700349841%_
                                                  (##car _%$%e349699349838%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl349701349843%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl349683349797%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl349674349773%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl349671349765%_))
                                                             (let ((_%$%e349702349846%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl349671349765%_))))
                       (let ((_%$%tl349704349851%_ (##cdr _%$%e349702349846%_))
                             (_%$%hd349703349849%_
                              (##car _%$%e349702349846%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd349703349849%_))
                             (let ((_%$%e349705349854%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd349703349849%_))))
                               (let ((_%$%tl349707349859%_
                                      (##cdr _%$%e349705349854%_))
                                     (_%$%hd349706349857%_
                                      (##car _%$%e349705349854%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd349706349857%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd349706349857%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl349707349859%_))
                                             (let ((_%$%e349708349862%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl349707349859%_))))
                                               (let ((_%$%tl349710349867%_
                                                      (##cdr _%$%e349708349862%_))
                                                     (_%$%hd349709349865%_
                                                      (##car _%$%e349708349862%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl349710349867%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl349704349851%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl349665349749%_))
                                                             (let ((_%__splice355313355314%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl349665349749%_
                               '0))))
                       (let ((_%$%tl349713349872%_
                              (##vector-ref _%__splice355313355314%_ '1))
                             (_%$%target349711349870%_
                              (##vector-ref _%__splice355313355314%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl349713349872%_))
                             (letrec ((_%$%loop349714349875%_
                                       (lambda (_%$%hd349712349878%_
                                                _%$%init349718349880%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd349712349878%_))
                                             (let ((_%$%e349715349882%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd349712349878%_))))
                                               (let ((_%$%lp-tl349717349887%_
                                                      (##cdr _%$%e349715349882%_))
                                                     (_%$%lp-hd349716349885%_
                                                      (##car _%$%e349715349882%_)))
                                                 (let ((__tmp356061
                                                        (cons _%$%lp-hd349716349885%_
                                                              _%$%init349718349880%_)))
                                                   (declare (not safe))
                                                   (_%$%loop349714349875%_
                                                    _%$%lp-tl349717349887%_
                                                    __tmp356061))))
                                             (let ((_%$%init349719349890%_
                                                    (reverse _%$%init349718349880%_)))
                                               (let ((_%$%g349655349892%_
                                                      _%$%init349719349890%_)
                                                     (_%$%g349656349893%_
                                                      _%$%hd349709349865%_)
                                                     (_%$%g349657349894%_
                                                      _%$%hd349700349841%_)
                                                     (_%$%g349658349895%_
                                                      _%$%formal349698349836%_)
                                                     (_%$%g349659349896%_
                                                      _%$%hd349679349787%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g349659349896%_
                                                             _%$%g349656349893%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g349659349896%_))
                      '#f
                      (and (##fx= (length (let ((__tmp356062
                                                 (lambda (_%$%g349944349947%_
                                                          _%$%g349945349949%_)
                                                   (cons _%$%g349944349947%_
                                                         _%$%g349945349949%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp356062
                                             '()
                                             _%$%g349658349895%_)))
                                  (length (let ((__tmp356063
                                                 (lambda (_%$%g349951349954%_
                                                          _%$%g349952349956%_)
                                                   (cons _%$%g349951349954%_
                                                         _%$%g349952349956%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp356063
                                             '()
                                             _%$%g349655349892%_))))
                           (not (let ((__tmp356064
                                       (let ((__tmp356065
                                              (lambda (_%$%g349958349961%_
                                                       _%$%g349959349963%_)
                                                (cons _%$%g349958349961%_
                                                      _%$%g349959349963%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp356065
                                          '()
                                          _%$%g349658349895%_))))
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   __tmp356064))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355309355310%_
                                                      _%$%g349655349892%_
                                                      _%$%g349656349893%_
                                                      _%$%g349657349894%_
                                                      _%$%g349658349895%_
                                                      _%$%g349659349896%_)
                                                     (_%__kont355315355316%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop349714349875%_
                                  _%$%target349711349870%_
                                  '())))
                             (_%__kont355315355316%_))))
                     (_%__kont355315355316%_))
                 (_%__kont355315355316%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355315355316%_))))
                                             (_%__kont355315355316%_))
                                         (_%__kont355315355316%_))
                                     (_%__kont355315355316%_))))
                             (_%__kont355315355316%_))))
                     (_%__kont355315355316%_))
                 (_%__kont355315355316%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355315355316%_))
                                                 (_%__kont355315355316%_))))
                                         (_%__kont355315355316%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop349693349821%_
                        _%$%target349690349816%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx355307355308%_))
                (let ((_%$%e349660349736%_
                       (let () (##fast-call gx#stx-e _%__stx355307355308%_))))
                  (let ((_%$%tl349662349741%_ (##cdr _%$%e349660349736%_))
                        (_%$%hd349661349739%_ (##car _%$%e349660349736%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd349661349739%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd349661349739%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl349662349741%_))
                                (let ((_%$%e349663349744%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl349662349741%_))))
                                  (let ((_%$%tl349665349749%_
                                         (##cdr _%$%e349663349744%_))
                                        (_%$%hd349664349747%_
                                         (##car _%$%e349663349744%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd349664349747%_))
                                        (let ((_%$%e349666349752%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd349664349747%_))))
                                          (let ((_%$%tl349668349757%_
                                                 (##cdr _%$%e349666349752%_))
                                                (_%$%hd349667349755%_
                                                 (##car _%$%e349666349752%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd349667349755%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd349667349755%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl349668349757%_))
                                                        (let ((_%$%e349669349760%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl349668349757%_))))
                  (let ((_%$%tl349671349765%_ (##cdr _%$%e349669349760%_))
                        (_%$%hd349670349763%_ (##car _%$%e349669349760%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd349670349763%_))
                        (let ((_%$%e349672349768%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd349670349763%_))))
                          (let ((_%$%tl349674349773%_
                                 (##cdr _%$%e349672349768%_))
                                (_%$%hd349673349771%_
                                 (##car _%$%e349672349768%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd349673349771%_))
                                (let ((_%$%e349675349776%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd349673349771%_))))
                                  (let ((_%$%tl349677349781%_
                                         (##cdr _%$%e349675349776%_))
                                        (_%$%hd349676349779%_
                                         (##car _%$%e349675349776%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd349676349779%_))
                                        (let ((_%$%e349678349784%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd349676349779%_))))
                                          (let ((_%$%tl349680349789%_
                                                 (##cdr _%$%e349678349784%_))
                                                (_%$%hd349679349787%_
                                                 (##car _%$%e349678349784%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl349680349789%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl349677349781%_))
                                                    (let ((_%$%e349681349792%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl349677349781%_))))
                                                      (let ((_%$%tl349683349797%_
                                                             (##cdr _%$%e349681349792%_))
                                                            (_%$%hd349682349795%_
                                                             (##car _%$%e349681349792%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd349682349795%_))
                                                            (let ((_%$%e349684349800%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd349682349795%_))))
                      (let ((_%$%tl349686349805%_ (##cdr _%$%e349684349800%_))
                            (_%$%hd349685349803%_ (##car _%$%e349684349800%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd349685349803%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd349685349803%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl349686349805%_))
                                    (let ((_%$%e349687349808%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl349686349805%_))))
                                      (let ((_%$%tl349689349813%_
                                             (##cdr _%$%e349687349808%_))
                                            (_%$%hd349688349811%_
                                             (##car _%$%e349687349808%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd349688349811%_))
                                            (let ((_%__splice355311355312%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd349688349811%_
                                                      '0))))
                                              (let ((_%$%tl349692349818%_
                                                     (##vector-ref
                                                      _%__splice355311355312%_
                                                      '1))
                                                    (_%$%target349690349816%_
                                                     (##vector-ref
                                                      _%__splice355311355312%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl349692349818%_))
                                                    (_%__match355398355399%_
                                                     _%$%e349660349736%_
                                                     _%$%hd349661349739%_
                                                     _%$%tl349662349741%_
                                                     _%$%e349663349744%_
                                                     _%$%hd349664349747%_
                                                     _%$%tl349665349749%_
                                                     _%$%e349666349752%_
                                                     _%$%hd349667349755%_
                                                     _%$%tl349668349757%_
                                                     _%$%e349669349760%_
                                                     _%$%hd349670349763%_
                                                     _%$%tl349671349765%_
                                                     _%$%e349672349768%_
                                                     _%$%hd349673349771%_
                                                     _%$%tl349674349773%_
                                                     _%$%e349675349776%_
                                                     _%$%hd349676349779%_
                                                     _%$%tl349677349781%_
                                                     _%$%e349678349784%_
                                                     _%$%hd349679349787%_
                                                     _%$%tl349680349789%_
                                                     _%$%e349681349792%_
                                                     _%$%hd349682349795%_
                                                     _%$%tl349683349797%_
                                                     _%$%e349684349800%_
                                                     _%$%hd349685349803%_
                                                     _%$%tl349686349805%_
                                                     _%$%e349687349808%_
                                                     _%$%hd349688349811%_
                                                     _%$%tl349689349813%_
                                                     _%__splice355311355312%_
                                                     _%$%target349690349816%_
                                                     _%$%tl349692349818%_)
                                                    (_%__kont355315355316%_))))
                                            (_%__kont355315355316%_))))
                                    (_%__kont355315355316%_))
                                (_%__kont355315355316%_))
                            (_%__kont355315355316%_))))
                    (_%__kont355315355316%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont355315355316%_))
                                                (_%__kont355315355316%_))))
                                        (_%__kont355315355316%_))))
                                (_%__kont355315355316%_))))
                        (_%__kont355315355316%_))))
                (_%__kont355315355316%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont355315355316%_))
                                                (_%__kont355315355316%_))))
                                        (_%__kont355315355316%_))))
                                (_%__kont355315355316%_))
                            (_%__kont355315355316%_))
                        (_%__kont355315355316%_))))
                (_%__kont355315355316%_)))))))
  (define gxc#peel-proof-loop
    (lambda (_%expr349590%_
             _%entry-facts349591%_
             _%transfer349592%_
             _%split349593%_
             _%join349594%_
             _%after-args349595%_
             _%improve349596%_
             _%rules349597%_
             _%operand349598%_
             _%call349599%_
             _%lower349600%_)
      (let ((_%rules349609%_
             (let ((_g355836_ _%rules349597%_))
               (if (##structure-direct-instance-of? _g355836_ 'HashTable::t)
                   _g355836_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355836_))))))
        (gxc#__peel-proof-loop
         _%expr349590%_
         _%entry-facts349591%_
         _%transfer349592%_
         _%split349593%_
         _%join349594%_
         _%after-args349595%_
         _%improve349596%_
         _%rules349609%_
         _%operand349598%_
         _%call349599%_
         _%lower349600%_))))
  (define gxc#::spine-builder::t
    (let ((__tmp356066 (list gxc#::false::t)))
      (##fast-call
       make-class-type
       'gxc#::spine-builder::t
       '::spine-builder
       __tmp356066
       '(loop acc
              position
              arity
              seed
              family
              element-type
              helpers
              protected
              result)
       '()
       '#f)))
  (define gxc#::spine-builder?
    (let () (##fast-call __make-class-predicate gxc#::spine-builder::t)))
  (define gxc#::spine-builder-loop
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'result)))
  (define gxc#::spine-builder-loop-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'helpers)))
  (define gxc#::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'result)))
  (define gxc#&::spine-builder-loop
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'result)))
  (define gxc#&::spine-builder-loop-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'result)))
  (define gxc#__make-::spine-builder__%
    (lambda (_%@@keywords349506%_
             _%$%loop349494349507%_
             _%$%acc349495349509%_
             _%$%position349496349511%_
             _%$%arity349497349513%_
             _%$%seed349498349515%_
             _%$%family349499349517%_
             _%$%element-type349500349519%_
             _%$%helpers349501349521%_
             _%$%protected349502349523%_
             _%$%result349503349525%_)
      (let* ((_%loop349528%_
              (if (eq? _%$%loop349494349507%_ absent-value)
                  '#f
                  _%$%loop349494349507%_))
             (_%acc349530%_
              (if (eq? _%$%acc349495349509%_ absent-value)
                  '#f
                  _%$%acc349495349509%_))
             (_%position349532%_
              (if (eq? _%$%position349496349511%_ absent-value)
                  '#f
                  _%$%position349496349511%_))
             (_%arity349534%_
              (if (eq? _%$%arity349497349513%_ absent-value)
                  '#f
                  _%$%arity349497349513%_))
             (_%seed349536%_
              (if (eq? _%$%seed349498349515%_ absent-value)
                  '#f
                  _%$%seed349498349515%_))
             (_%family349538%_
              (if (eq? _%$%family349499349517%_ absent-value)
                  '#f
                  _%$%family349499349517%_))
             (_%element-type349540%_
              (if (eq? _%$%element-type349500349519%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type349500349519%_))
             (_%helpers349542%_
              (if (eq? _%$%helpers349501349521%_ absent-value)
                  '()
                  _%$%helpers349501349521%_))
             (_%protected349544%_
              (if (eq? _%$%protected349502349523%_ absent-value)
                  '()
                  _%$%protected349502349523%_))
             (_%result349546%_
              (if (eq? _%$%result349503349525%_ absent-value)
                  '#f
                  _%$%result349503349525%_))
             (_%element-type349565%_ _%element-type349540%_))
        (##structure
         gxc#::spine-builder::t
         _%loop349528%_
         _%acc349530%_
         _%position349532%_
         _%arity349534%_
         _%seed349536%_
         _%family349538%_
         _%element-type349565%_
         _%helpers349542%_
         _%protected349544%_
         _%result349546%_))))
  (define gxc#__make-::spine-builder__@
    (letrec ((_g356077_
              (lambda (_g356078_
                       #!optional
                       (_g356080_ '#!missing-argument)
                       #!rest
                       _g356079_)
                (if (##vector? _g356078_)
                    (let _g356081_ ((_g356083_ _g356080_) (_g356084_ #f))
                      (cond ((##not (##pair? _g356083_))
                             (##apply gxc#__make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g356080_))
                            ((##keyword? (##car _g356083_))
                             (let _g356082_ ((_g356083_ _g356083_)
                                             (_g356067_ absent-value)
                                             (_g356068_ absent-value)
                                             (_g356069_ absent-value)
                                             (_g356070_ absent-value)
                                             (_g356071_ absent-value)
                                             (_g356072_ absent-value)
                                             (_g356073_ absent-value)
                                             (_g356074_ absent-value)
                                             (_g356075_ absent-value)
                                             (_g356076_ absent-value))
                               (if (##pair? _g356083_)
                                   (let ((_g356085_ (##car _g356083_))
                                         (_g356086_ (##cdr _g356083_)))
                                     (cond ((##not (##pair? _g356086_))
                                            (##apply keyword-dispatch
                                                     _g356078_
                                                     _g356077_
                                                     _g356080_))
                                           ((and (##eq? _g356085_ 'loop:)
                                                 (##eq? _g356067_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             (##car _g356086_)
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'acc:)
                                                 (##eq? _g356068_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             (##car _g356086_)
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'position:)
                                                 (##eq? _g356069_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             (##car _g356086_)
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'arity:)
                                                 (##eq? _g356070_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             (##car _g356086_)
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'seed:)
                                                 (##eq? _g356071_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             (##car _g356086_)
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'family:)
                                                 (##eq? _g356072_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             (##car _g356086_)
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_
                                                        'element-type:)
                                                 (##eq? _g356073_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             (##car _g356086_)
                                             _g356074_
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'helpers:)
                                                 (##eq? _g356074_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             (##car _g356086_)
                                             _g356075_
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'protected:)
                                                 (##eq? _g356075_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             (##car _g356086_)
                                             _g356076_))
                                           ((and (##eq? _g356085_ 'result:)
                                                 (##eq? _g356076_
                                                        absent-value))
                                            (_g356082_
                                             (##cdr _g356086_)
                                             _g356067_
                                             _g356068_
                                             _g356069_
                                             _g356070_
                                             _g356071_
                                             _g356072_
                                             _g356073_
                                             _g356074_
                                             _g356075_
                                             (##car _g356086_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g356078_
                                                     _g356077_
                                                     _g356080_))))
                                   (if _g356084_
                                       (begin
                                         (##set-cdr! _g356084_ '())
                                         (##apply gxc#__make-::spine-builder__%
                                                  #f
                                                  _g356067_
                                                  _g356068_
                                                  _g356069_
                                                  _g356070_
                                                  _g356071_
                                                  _g356072_
                                                  _g356073_
                                                  _g356074_
                                                  _g356075_
                                                  _g356076_
                                                  _g356080_))
                                       (gxc#__make-::spine-builder__%
                                        #f
                                        _g356067_
                                        _g356068_
                                        _g356069_
                                        _g356070_
                                        _g356071_
                                        _g356072_
                                        _g356073_
                                        _g356074_
                                        _g356075_
                                        _g356076_)))))
                            ((or (##eq? (##car _g356083_) '#!key)
                                 (##eq? (##car _g356083_) '#!rest))
                             (##apply keyword-dispatch
                                      _g356078_
                                      _g356077_
                                      _g356080_))
                            (else (_g356081_ (##cdr _g356083_) _g356083_))))
                    (##apply gxc#__make-::spine-builder__%
                             _g356078_
                             (symbolic-table-ref _g356078_ 'loop: absent-value)
                             (symbolic-table-ref _g356078_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g356078_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g356078_
                              'result:
                              absent-value)
                             (if (##eq? _g356080_ '#!missing-argument)
                                 _g356079_
                                 (##cons _g356080_ _g356079_)))))))
      _g356077_))
  (define gxc#__make-::spine-builder
    (lambda _%$%args349504349587%_
      (gxc#__make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args349504349587%_)))
  (define gxc#make-::spine-builder__%
    (lambda (_%@@keywords349397%_
             _%$%loop349385349398%_
             _%$%acc349386349400%_
             _%$%position349387349402%_
             _%$%arity349388349404%_
             _%$%seed349389349406%_
             _%$%family349390349408%_
             _%$%element-type349391349410%_
             _%$%helpers349392349412%_
             _%$%protected349393349414%_
             _%$%result349394349416%_)
      (let* ((_%loop349419%_
              (if (eq? _%$%loop349385349398%_ absent-value)
                  '#f
                  _%$%loop349385349398%_))
             (_%acc349422%_
              (if (eq? _%$%acc349386349400%_ absent-value)
                  '#f
                  _%$%acc349386349400%_))
             (_%position349425%_
              (if (eq? _%$%position349387349402%_ absent-value)
                  '#f
                  _%$%position349387349402%_))
             (_%arity349428%_
              (if (eq? _%$%arity349388349404%_ absent-value)
                  '#f
                  _%$%arity349388349404%_))
             (_%seed349431%_
              (if (eq? _%$%seed349389349406%_ absent-value)
                  '#f
                  _%$%seed349389349406%_))
             (_%family349434%_
              (if (eq? _%$%family349390349408%_ absent-value)
                  '#f
                  _%$%family349390349408%_))
             (_%element-type349437%_
              (if (eq? _%$%element-type349391349410%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type349391349410%_))
             (_%helpers349439%_
              (if (eq? _%$%helpers349392349412%_ absent-value)
                  '()
                  _%$%helpers349392349412%_))
             (_%protected349442%_
              (if (eq? _%$%protected349393349414%_ absent-value)
                  '()
                  _%$%protected349393349414%_))
             (_%result349445%_
              (if (eq? _%$%result349394349416%_ absent-value)
                  '#f
                  _%$%result349394349416%_))
             (_%element-type349468%_
              (let ((_%val349465%_ _%element-type349437%_))
                (if (procedure? _%val349465%_)
                    _%val349465%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val349465%_))
                      '#!void)))))
        (gxc#__make-::spine-builder__%
         '#f
         _%loop349419%_
         _%acc349422%_
         _%position349425%_
         _%arity349428%_
         _%seed349431%_
         _%family349434%_
         _%element-type349468%_
         _%helpers349439%_
         _%protected349442%_
         _%result349445%_))))
  (define gxc#make-::spine-builder__@
    (letrec ((_g356097_
              (lambda (_g356098_
                       #!optional
                       (_g356100_ '#!missing-argument)
                       #!rest
                       _g356099_)
                (if (##vector? _g356098_)
                    (let _g356101_ ((_g356103_ _g356100_) (_g356104_ #f))
                      (cond ((##not (##pair? _g356103_))
                             (##apply gxc#make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g356100_))
                            ((##keyword? (##car _g356103_))
                             (let _g356102_ ((_g356103_ _g356103_)
                                             (_g356087_ absent-value)
                                             (_g356088_ absent-value)
                                             (_g356089_ absent-value)
                                             (_g356090_ absent-value)
                                             (_g356091_ absent-value)
                                             (_g356092_ absent-value)
                                             (_g356093_ absent-value)
                                             (_g356094_ absent-value)
                                             (_g356095_ absent-value)
                                             (_g356096_ absent-value))
                               (if (##pair? _g356103_)
                                   (let ((_g356105_ (##car _g356103_))
                                         (_g356106_ (##cdr _g356103_)))
                                     (cond ((##not (##pair? _g356106_))
                                            (##apply keyword-dispatch
                                                     _g356098_
                                                     _g356097_
                                                     _g356100_))
                                           ((and (##eq? _g356105_ 'loop:)
                                                 (##eq? _g356087_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             (##car _g356106_)
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'acc:)
                                                 (##eq? _g356088_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             (##car _g356106_)
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'position:)
                                                 (##eq? _g356089_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             (##car _g356106_)
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'arity:)
                                                 (##eq? _g356090_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             (##car _g356106_)
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'seed:)
                                                 (##eq? _g356091_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             (##car _g356106_)
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'family:)
                                                 (##eq? _g356092_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             (##car _g356106_)
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_
                                                        'element-type:)
                                                 (##eq? _g356093_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             (##car _g356106_)
                                             _g356094_
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'helpers:)
                                                 (##eq? _g356094_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             (##car _g356106_)
                                             _g356095_
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'protected:)
                                                 (##eq? _g356095_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             (##car _g356106_)
                                             _g356096_))
                                           ((and (##eq? _g356105_ 'result:)
                                                 (##eq? _g356096_
                                                        absent-value))
                                            (_g356102_
                                             (##cdr _g356106_)
                                             _g356087_
                                             _g356088_
                                             _g356089_
                                             _g356090_
                                             _g356091_
                                             _g356092_
                                             _g356093_
                                             _g356094_
                                             _g356095_
                                             (##car _g356106_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g356098_
                                                     _g356097_
                                                     _g356100_))))
                                   (if _g356104_
                                       (begin
                                         (##set-cdr! _g356104_ '())
                                         (##apply gxc#make-::spine-builder__%
                                                  #f
                                                  _g356087_
                                                  _g356088_
                                                  _g356089_
                                                  _g356090_
                                                  _g356091_
                                                  _g356092_
                                                  _g356093_
                                                  _g356094_
                                                  _g356095_
                                                  _g356096_
                                                  _g356100_))
                                       (gxc#make-::spine-builder__%
                                        #f
                                        _g356087_
                                        _g356088_
                                        _g356089_
                                        _g356090_
                                        _g356091_
                                        _g356092_
                                        _g356093_
                                        _g356094_
                                        _g356095_
                                        _g356096_)))))
                            ((or (##eq? (##car _g356103_) '#!key)
                                 (##eq? (##car _g356103_) '#!rest))
                             (##apply keyword-dispatch
                                      _g356098_
                                      _g356097_
                                      _g356100_))
                            (else (_g356101_ (##cdr _g356103_) _g356103_))))
                    (##apply gxc#make-::spine-builder__%
                             _g356098_
                             (symbolic-table-ref _g356098_ 'loop: absent-value)
                             (symbolic-table-ref _g356098_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g356098_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g356098_
                              'result:
                              absent-value)
                             (if (##eq? _g356100_ '#!missing-argument)
                                 _g356099_
                                 (##cons _g356100_ _g356099_)))))))
      _g356097_))
  (define gxc#make-::spine-builder
    (lambda _%$%args349395349490%_
      (gxc#make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args349395349490%_)))
  (define gxc#__::spine-builder-element-type-set!
    (lambda (_%$obj349359%_ _%element-type349360%_)
      (let* ((_%$obj349369%_ _%$obj349359%_)
             (_%element-type349374%_ _%element-type349360%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj349369%_
         'element-type
         _%element-type349374%_))))
  (define gxc#::spine-builder-element-type-set!
    (lambda (_%$obj349326%_ _%element-type349328%_)
      (let* ((_%$obj349341%_
              (let ((_%val349338%_ _%$obj349326%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::spine-builder::t
                       _%val349338%_))
                    _%val349338%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-builder? val)
                         'value:
                         _%val349338%_))
                      '#!void))))
             (_%element-type349349%_
              (let ((_%val349346%_ _%element-type349328%_))
                (if (procedure? _%val349346%_)
                    _%val349346%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val349346%_))
                      '#!void)))))
        (gxc#__::spine-builder-element-type-set!
         _%$obj349341%_
         _%element-type349349%_))))
  (define gxc#::spine-builder-bind-methods!
    (let ((__tmp356107
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#let-values
                gxc#spine-builder-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#if
                gxc#spine-builder-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#ref
                gxc#spine-builder-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#call
                gxc#spine-builder-call%))
             (let () (##fast-call __seal-class! gxc#::spine-builder::t)))))
      (##fast-call make-atomic-promise __tmp356107)))
  (define gxc#__spine-independent?
    (lambda (_%self349303%_ _%expr349304%_)
      (let ((_%self349313%_ _%self349303%_))
        (not (let ((__tmp356108
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self349313%_
                       'protected))))
               (##fast-call
                gxc#apply-find-var-refs__%
                '#f
                __tmp356108
                _%expr349304%_))))))
  (define gxc#spine-independent?
    (lambda (_%self349281%_ _%expr349282%_)
      (let ((_%self349291%_ _%self349281%_))
        (gxc#__spine-independent? _%self349291%_ _%expr349282%_))))
  (define gxc#__spine-builder-let%
    (lambda (_%self348935%_ _%stx348936%_)
      (let ((_%self348945%_ _%self348935%_))
        (letrec ((_%register!348957%_
                  (lambda (_%id349130%_ _%expr349131%_)
                    (let* ((_%__stx355401355402%_ _%expr349131%_)
                           (_%$%g349135349161%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx355401355402%_)))))
                      (let ((_%__kont355403355404%_
                             (lambda (_%$%g349137349265%_)
                               (let ()
                                 (declare (not safe))
                                 (_%register!348957%_
                                  _%id349130%_
                                  _%$%g349137349265%_))))
                            (_%__kont355405355406%_
                             (lambda (_%$%g349147349216%_)
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%id349130%_))
                                   '#f
                                   (let* ((_%path349229%_
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-path-type)))
                                          (_%result349233%_
                                           (let ((__tmp356109
                                                  (lambda ()
                                                    (let ((__tmp356110
                                                           (lambda ()
                                                             (let ()
                                                               (##fast-call
                                                                gxc#compile-e__1
                                                                _%self348945%_
                                                                _%$%g349147349216%_)))))
                                                      (##fast-call
                                                       call-with-parameters__1
                                                       __tmp356110
                                                       gxc#current-compile-path-type
                                                       _%path349229%_)))))
                                             (##fast-call
                                              make-promise
                                              __tmp356109))))
                                     (let ((__tmp356111
                                            (cons (cons (let ()
                                                          (##fast-call
                                                           gxc#identifier-symbol
                                                           _%id349130%_))
                                                        _%result349233%_)
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self348945%_
                                                     'helpers)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self348945%_
                                        'helpers
                                        __tmp356111))
                                     (let ((__tmp356112
                                            (cons _%id349130%_
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self348945%_
                                                     'protected)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self348945%_
                                        'protected
                                        __tmp356112))
                                     '#t))))
                            (_%__kont355407355408%_
                             (lambda ()
                               (let* ((_%self349168%_ _%self348945%_)
                                      (_%expr349171%_ _%expr349131%_)
                                      (_%self349175%_ _%self349168%_))
                                 (gxc#__spine-independent?
                                  _%self349175%_
                                  _%expr349171%_)))))
                        (let ((_%__match355440355441%_
                               (lambda (_%$%e349148349192%_
                                        _%$%hd349149349195%_
                                        _%$%tl349150349197%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd349149349195%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl349150349197%_))
                                         (let ((_%$%e349151349200%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl349150349197%_))))
                                           (let ((_%$%tl349153349205%_
                                                  (##cdr _%$%e349151349200%_))
                                                 (_%$%hd349152349203%_
                                                  (##car _%$%e349151349200%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl349153349205%_))
                                                 (let ((_%$%e349154349208%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl349153349205%_))))
                                                   (let ((_%$%tl349156349213%_
                                                          (##cdr _%$%e349154349208%_))
                                                         (_%$%hd349155349211%_
                                                          (##car _%$%e349154349208%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl349156349213%_))
                                                         (_%__kont355405355406%_
                                                          _%$%hd349155349211%_)
                                                         (_%__kont355407355408%_))))
                                                 (_%__kont355407355408%_))))
                                         (_%__kont355407355408%_))
                                     (_%__kont355407355408%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx355401355402%_))
                              (let ((_%$%e349138349241%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx355401355402%_))))
                                (let ((_%$%tl349140349246%_
                                       (##cdr _%$%e349138349241%_))
                                      (_%$%hd349139349244%_
                                       (##car _%$%e349138349241%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd349139349244%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin-annotation
                                             _%$%hd349139349244%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl349140349246%_))
                                              (let ((_%$%e349141349249%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl349140349246%_))))
                                                (let ((_%$%tl349143349254%_
                                                       (##cdr _%$%e349141349249%_))
                                                      (_%$%hd349142349252%_
                                                       (##car _%$%e349141349249%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl349143349254%_))
                                                      (let ((_%$%e349144349257%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl349143349254%_))))
                                                        (let ((_%$%tl349146349262%_
                                                               (##cdr _%$%e349144349257%_))
                                                              (_%$%hd349145349260%_
                                                               (##car _%$%e349144349257%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl349146349262%_))
                      (_%__kont355403355404%_ _%$%hd349145349260%_)
                      (_%__kont355407355408%_))))
              (_%__kont355407355408%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont355407355408%_))
                                          (_%__match355440355441%_
                                           _%$%e349138349241%_
                                           _%$%hd349139349244%_
                                           _%$%tl349140349246%_))
                                      (_%__kont355407355408%_))))
                              (_%__kont355407355408%_))))))))
          (let* ((_%__stx355459355460%_ _%stx348936%_)
                 (_%$%g348960348998%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx355459355460%_)))))
            (let ((_%__kont355461355462%_
                   (lambda (_%$%g348962349082%_
                            _%$%g348963349083%_
                            _%$%g348964349084%_)
                     (if (let ((__tmp356113
                                (let ((__tmp356114
                                       (lambda (_%$%g349105349108%_
                                                _%$%g349106349110%_)
                                         (cons _%$%g349105349108%_
                                               _%$%g349106349110%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp356114
                                   '()
                                   _%$%g348964349084%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp356113))
                         (if (let ((__tmp356117
                                    (let ((__tmp356118
                                           (lambda (_%$%g349112349115%_
                                                    _%$%g349113349117%_)
                                             (cons _%$%g349112349115%_
                                                   _%$%g349113349117%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp356118
                                       '()
                                       _%$%g348964349084%_)))
                                   (__tmp356115
                                    (let ((__tmp356116
                                           (lambda (_%$%g349119349122%_
                                                    _%$%g349120349124%_)
                                             (cons _%$%g349119349122%_
                                                   _%$%g349120349124%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp356116
                                       '()
                                       _%$%g348963349083%_))))
                               (##fast-call
                                andmap__1
                                _%register!348957%_
                                __tmp356117
                                __tmp356115))
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self348945%_
                                _%$%g348962349082%_))
                             '#f)
                         '#f)))
                  (_%__kont355465355466%_ (lambda () '#f)))
              (let ((_%__match355486355487%_
                     (lambda (_%$%e348965349010%_
                              _%$%hd348966349013%_
                              _%$%tl348967349015%_
                              _%$%e348968349018%_
                              _%$%hd348969349021%_
                              _%$%tl348970349023%_
                              _%__splice355463355464%_
                              _%$%target348971349026%_
                              _%$%tl348973349028%_)
                       (letrec ((_%$%loop348974349031%_
                                 (lambda (_%$%hd348972349034%_
                                          _%$%value348978349036%_
                                          _%$%id348979349037%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd348972349034%_))
                                       (let ((_%$%e348975349039%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd348972349034%_))))
                                         (let ((_%$%lp-tl348977349044%_
                                                (##cdr _%$%e348975349039%_))
                                               (_%$%lp-hd348976349042%_
                                                (##car _%$%e348975349039%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%lp-hd348976349042%_))
                                               (let ((_%$%e348982349047%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%lp-hd348976349042%_))))
                                                 (let ((_%$%tl348984349052%_
                                                        (##cdr _%$%e348982349047%_))
                                                       (_%$%hd348983349050%_
                                                        (##car _%$%e348982349047%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd348983349050%_))
                                                       (let ((_%$%e348985349055%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd348983349050%_))))
                 (let ((_%$%tl348987349060%_ (##cdr _%$%e348985349055%_))
                       (_%$%hd348986349058%_ (##car _%$%e348985349055%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl348987349060%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl348984349052%_))
                           (let ((_%$%e348988349063%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl348984349052%_))))
                             (let ((_%$%tl348990349068%_
                                    (##cdr _%$%e348988349063%_))
                                   (_%$%hd348989349066%_
                                    (##car _%$%e348988349063%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl348990349068%_))
                                   (let ((__tmp356120
                                          (cons _%$%hd348989349066%_
                                                _%$%value348978349036%_))
                                         (__tmp356119
                                          (cons _%$%hd348986349058%_
                                                _%$%id348979349037%_)))
                                     (declare (not safe))
                                     (_%$%loop348974349031%_
                                      _%$%lp-tl348977349044%_
                                      __tmp356120
                                      __tmp356119))
                                   (_%__kont355465355466%_))))
                           (_%__kont355465355466%_))
                       (_%__kont355465355466%_))))
               (_%__kont355465355466%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont355465355466%_))))
                                       (let ((_%$%id348981349072%_
                                              (reverse _%$%id348979349037%_))
                                             (_%$%value348980349071%_
                                              (reverse _%$%value348978349036%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl348970349023%_))
                                             (let ((_%$%e348991349074%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl348970349023%_))))
                                               (let ((_%$%tl348993349079%_
                                                      (##cdr _%$%e348991349074%_))
                                                     (_%$%hd348992349077%_
                                                      (##car _%$%e348991349074%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348993349079%_))
                                                     (_%__kont355461355462%_
                                                      _%$%hd348992349077%_
                                                      _%$%value348980349071%_
                                                      _%$%id348981349072%_)
                                                     (_%__kont355465355466%_))))
                                             (_%__kont355465355466%_)))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop348974349031%_
                            _%$%target348971349026%_
                            '()
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx355459355460%_))
                    (let ((_%$%e348965349010%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx355459355460%_))))
                      (let ((_%$%tl348967349015%_ (##cdr _%$%e348965349010%_))
                            (_%$%hd348966349013%_ (##car _%$%e348965349010%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl348967349015%_))
                            (let ((_%$%e348968349018%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl348967349015%_))))
                              (let ((_%$%tl348970349023%_
                                     (##cdr _%$%e348968349018%_))
                                    (_%$%hd348969349021%_
                                     (##car _%$%e348968349018%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd348969349021%_))
                                    (let ((_%__splice355463355464%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd348969349021%_
                                              '0))))
                                      (let ((_%$%tl348973349028%_
                                             (##vector-ref
                                              _%__splice355463355464%_
                                              '1))
                                            (_%$%target348971349026%_
                                             (##vector-ref
                                              _%__splice355463355464%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl348973349028%_))
                                            (_%__match355486355487%_
                                             _%$%e348965349010%_
                                             _%$%hd348966349013%_
                                             _%$%tl348967349015%_
                                             _%$%e348968349018%_
                                             _%$%hd348969349021%_
                                             _%$%tl348970349023%_
                                             _%__splice355463355464%_
                                             _%$%target348971349026%_
                                             _%$%tl348973349028%_)
                                            (_%__kont355465355466%_))))
                                    (_%__kont355465355466%_))))
                            (_%__kont355465355466%_))))
                    (_%__kont355465355466%_)))))))))
  (define gxc#spine-builder-let%
    (lambda (_%self348913%_ _%stx348914%_)
      (let ((_%self348923%_ _%self348913%_))
        (gxc#__spine-builder-let% _%self348923%_ _%stx348914%_))))
  (define gxc#spine-builder-if%
    (lambda (_%self348777%_ _%stx348778%_)
      (letrec ((_%check348780%_
                (lambda (_%arm348906%_ _%path348907%_)
                  (let ((_%$e348909%_ (not _%path348907%_)))
                    (if _%$e348909%_
                        _%$e348909%_
                        (let ((__tmp356121
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self348777%_
                                    _%arm348906%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp356121
                           gxc#current-compile-path-type
                           _%path348907%_)))))))
        (let* ((_%$%g348782348803%_
                (lambda (_%$%g348783348800%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g348783348800%_))))
               (_%$%g348781348903%_
                (lambda (_%$%g348783348806%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g348783348806%_))
                      (let ((_%$%e348787348808%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g348783348806%_))))
                        (let ((_%$%hd348788348811%_
                               (##car _%$%e348787348808%_))
                              (_%$%tl348789348813%_
                               (##cdr _%$%e348787348808%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl348789348813%_))
                              (let ((_%$%e348790348816%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl348789348813%_))))
                                (let ((_%$%hd348791348819%_
                                       (##car _%$%e348790348816%_))
                                      (_%$%tl348792348821%_
                                       (##cdr _%$%e348790348816%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl348792348821%_))
                                      (let ((_%$%e348793348824%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl348792348821%_))))
                                        (let ((_%$%hd348794348827%_
                                               (##car _%$%e348793348824%_))
                                              (_%$%tl348795348829%_
                                               (##cdr _%$%e348793348824%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348795348829%_))
                                              (let ((_%$%e348796348832%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348795348829%_))))
                                                (let ((_%$%hd348797348835%_
                                                       (##car _%$%e348796348832%_))
                                                      (_%$%tl348798348837%_
                                                       (##cdr _%$%e348796348832%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl348798348837%_))
                                                      (if (let* ((_%self348861%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self348777%_)
                         (_%expr348864%_ _%$%hd348791348819%_)
                         (_%self348868%_ _%self348861%_))
                    (gxc#__spine-independent? _%self348868%_ _%expr348864%_))
                  (let ((_g356122_
                         (let* ((_%test348876%_ _%$%hd348791348819%_)
                                (_%path348879%_
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-path-type)))
                                (_%path348893%_
                                 (let ((_%val348883%_ _%path348879%_))
                                   (if (or (not _%val348883%_)
                                           (let ()
                                             (##fast-call
                                              list-of?__1
                                              true
                                              _%val348883%_)))
                                       _%val348883%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/compiler/optimize-loop
                                            'contract:
                                            '((lambda (val)
                                                (or (not val)
                                                    ((lambda (val)
                                                       (and (true val)
                                                            (list-of?
                                                             true
                                                             val)))
                                                     val)))
                                              val)
                                            'value:
                                            _%val348883%_))
                                         '#!void)))))
                           (##fast-call
                            gxc#__expression-flow-split
                            _%test348876%_
                            _%path348893%_))))
                    (begin
                      #!void
                      (let ((_%then348900%_ (##values-ref _g356122_ 0))
                            (_%else348901%_ (##values-ref _g356122_ 1)))
                        (if (let ()
                              (declare (not safe))
                              (_%check348780%_
                               _%$%hd348794348827%_
                               _%then348900%_))
                            (let ()
                              (declare (not safe))
                              (_%check348780%_
                               _%$%hd348797348835%_
                               _%else348901%_))
                            '#f))))
                  '#f)
              (let ()
                (declare (not safe))
                (_%$%g348782348803%_ _%$%g348783348806%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g348782348803%_
                                                 _%$%g348783348806%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g348782348803%_
                                         _%$%g348783348806%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g348782348803%_ _%$%g348783348806%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g348782348803%_ _%$%g348783348806%_))))))
          (declare (not safe))
          (_%$%g348781348903%_ _%stx348778%_)))))
  (define gxc#__spine-builder-ref%
    (lambda (_%self348706%_ _%stx348707%_)
      (let* ((_%self348716%_ _%self348706%_)
             (_%$%g348728348741%_
              (lambda (_%$%g348729348738%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g348729348738%_))))
             (_%$%g348727348774%_
              (lambda (_%$%g348729348744%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g348729348744%_))
                    (let ((_%$%e348731348746%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g348729348744%_))))
                      (let ((_%$%hd348732348749%_ (##car _%$%e348731348746%_))
                            (_%$%tl348733348751%_ (##cdr _%$%e348731348746%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl348733348751%_))
                            (let ((_%$%e348734348754%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl348733348751%_))))
                              (let ((_%$%hd348735348757%_
                                     (##car _%$%e348734348754%_))
                                    (_%$%tl348736348759%_
                                     (##cdr _%$%e348734348754%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl348736348759%_))
                                    (let ((__tmp356123
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self348716%_
                                              'acc))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       _%$%hd348735348757%_
                                       __tmp356123))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g348728348741%_
                                       _%$%g348729348744%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g348728348741%_ _%$%g348729348744%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g348728348741%_ _%$%g348729348744%_))))))
        (declare (not safe))
        (_%$%g348727348774%_ _%stx348707%_))))
  (define gxc#spine-builder-ref%
    (lambda (_%self348684%_ _%stx348685%_)
      (let ((_%self348694%_ _%self348684%_))
        (gxc#__spine-builder-ref% _%self348694%_ _%stx348685%_))))
  (define gxc#__spine-include!
    (lambda (_%self348657%_ _%type348658%_)
      (let* ((_%self348667%_ _%self348657%_)
             (_%prior348679%_
              (let ()
                (##fast-call unchecked-slot-ref _%self348667%_ 'result))))
        (if (##structure-instance-of? _%type348658%_ 'gxc#!application::t)
            (if (or (not _%prior348679%_)
                    (eq? (##structure-ref
                          _%prior348679%_
                          '2
                          gxc#!application::t
                          '#f)
                         (##unchecked-structure-ref
                          _%type348658%_
                          '2
                          '#f
                          '#f)))
                (begin
                  (let ((__tmp356124
                         (if _%prior348679%_
                             (let ((__tmp356127
                                    (##unchecked-structure-ref
                                     _%type348658%_
                                     '2
                                     '#f
                                     '#f))
                                   (__tmp356126
                                    (##unchecked-structure-ref
                                     _%type348658%_
                                     '3
                                     '#f
                                     '#f))
                                   (__tmp356125
                                    (map gxc#join-element-types
                                         (##structure-ref
                                          _%prior348679%_
                                          '4
                                          gxc#!application::t
                                          '#f)
                                         (##unchecked-structure-ref
                                          _%type348658%_
                                          '4
                                          '#f
                                          '#f))))
                               (##fast-call
                                gxc#application-type
                                __tmp356127
                                __tmp356126
                                __tmp356125))
                             _%type348658%_)))
                    (##fast-call
                     unchecked-slot-set!
                     _%self348667%_
                     'result
                     __tmp356124))
                  '#t)
                '#f)
            '#f))))
  (define gxc#spine-include!
    (lambda (_%self348635%_ _%type348636%_)
      (let ((_%self348645%_ _%self348635%_))
        (gxc#__spine-include! _%self348645%_ _%type348636%_))))
  (define gxc#__spine-builder-call%
    (lambda (_%self347955%_ _%stx347956%_)
      (let ((_%self347965%_ _%self347955%_))
        (letrec ((_%extension347977%_
                  (lambda (_%expr348437%_)
                    (let* ((_%__stx355489355490%_ _%expr348437%_)
                           (_%$%g348441348475%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx355489355490%_)))))
                      (let ((_%__kont355491355492%_
                             (lambda (_%$%g348443348621%_)
                               (if (let ((__tmp356128
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self347965%_
                                             'acc))))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g348443348621%_
                                      __tmp356128))
                                   (let ((__tmp356129
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self347965%_
                                             'seed))))
                                     (##fast-call
                                      gxc#apply-basic-expression-type
                                      __tmp356129))
                                   '#f)))
                            (_%__kont355493355494%_
                             (lambda (_%$%g348450348535%_
                                      _%$%g348451348536%_
                                      _%$%g348452348537%_)
                               (let ((_%$%_348559348561%_
                                      (not (let ((__tmp356130
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self347965%_
                                                     'loop))))
                                             (##fast-call
                                              gxc#compile-free-identifier=?
                                              _%$%g348452348537%_
                                              __tmp356130)))))
                                 (if _%$%_348559348561%_
                                     (let* ((_%_348563%_ _%$%_348559348561%_)
                                            (_%$%_348564348583%_
                                             (let* ((_%self348566%_
                                                     _%self347965%_)
                                                    (_%expr348569%_
                                                     _%$%g348451348536%_)
                                                    (_%self348573%_
                                                     _%self348566%_))
                                               (gxc#__spine-independent?
                                                _%self348573%_
                                                _%expr348569%_))))
                                       (if _%$%_348564348583%_
                                           (let* ((_%_348585%_
                                                   _%$%_348564348583%_)
                                                  (_%$%tail348586348588%_
                                                   _%$%g348450348535%_))
                                             (if _%$%tail348586348588%_
                                                 (let* ((_%tail348590%_
                                                         _%$%tail348586348588%_)
                                                        (_%$%rest348591348593%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%extension347977%_
                                                            _%tail348590%_))))
                                                   (if _%$%rest348591348593%_
                                                       (let ((_%rest348595%_
                                                              _%$%rest348591348593%_))
                                                         (let ((__tmp356133
                                                                (cons _%$%g348451348536%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%tail348590%_ '())))
                       (__tmp356131
                        (lambda (_%field348598%_)
                          (if (eq? _%field348598%_ _%tail348590%_)
                              _%rest348595%_
                              (let ((__tmp356132
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self347965%_
                                        'element-type))))
                                (declare (not safe))
                                (__tmp356132 _%field348598%_))))))
                   (##fast-call
                    gxc#fresh-product-type__%
                    _%$%g348452348537%_
                    __tmp356133
                    __tmp356131)))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f))))
                            (_%__kont355495355496%_ (lambda () '#f)))
                        (let ((_%__match355522355523%_
                               (lambda (_%$%e348453348487%_
                                        _%$%hd348454348490%_
                                        _%$%tl348455348492%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd348454348490%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348455348492%_))
                                         (let ((_%$%e348456348495%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348455348492%_))))
                                           (let ((_%$%tl348458348500%_
                                                  (##cdr _%$%e348456348495%_))
                                                 (_%$%hd348457348498%_
                                                  (##car _%$%e348456348495%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd348457348498%_))
                                                 (let ((_%$%e348459348503%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd348457348498%_))))
                                                   (let ((_%$%tl348461348508%_
                                                          (##cdr _%$%e348459348503%_))
                                                         (_%$%hd348460348506%_
                                                          (##car _%$%e348459348503%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd348460348506%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd348460348506%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl348461348508%_))
                         (let ((_%$%e348462348511%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl348461348508%_))))
                           (let ((_%$%tl348464348516%_
                                  (##cdr _%$%e348462348511%_))
                                 (_%$%hd348463348514%_
                                  (##car _%$%e348462348511%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl348464348516%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl348458348500%_))
                                     (let ((_%$%e348465348519%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl348458348500%_))))
                                       (let ((_%$%tl348467348524%_
                                              (##cdr _%$%e348465348519%_))
                                             (_%$%hd348466348522%_
                                              (##car _%$%e348465348519%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl348467348524%_))
                                             (let ((_%$%e348468348527%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl348467348524%_))))
                                               (let ((_%$%tl348470348532%_
                                                      (##cdr _%$%e348468348527%_))
                                                     (_%$%hd348469348530%_
                                                      (##car _%$%e348468348527%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348470348532%_))
                                                     (_%__kont355493355494%_
                                                      _%$%hd348469348530%_
                                                      _%$%hd348466348522%_
                                                      _%$%hd348463348514%_)
                                                     (_%__kont355495355496%_))))
                                             (_%__kont355495355496%_))))
                                     (_%__kont355495355496%_))
                                 (_%__kont355495355496%_))))
                         (_%__kont355495355496%_))
                     (_%__kont355495355496%_))
                 (_%__kont355495355496%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont355495355496%_))))
                                         (_%__kont355495355496%_))
                                     (_%__kont355495355496%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx355489355490%_))
                              (let ((_%$%e348444348605%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx355489355490%_))))
                                (let ((_%$%tl348446348610%_
                                       (##cdr _%$%e348444348605%_))
                                      (_%$%hd348445348608%_
                                       (##car _%$%e348444348605%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd348445348608%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd348445348608%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348446348610%_))
                                              (let ((_%$%e348447348613%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348446348610%_))))
                                                (let ((_%$%tl348449348618%_
                                                       (##cdr _%$%e348447348613%_))
                                                      (_%$%hd348448348616%_
                                                       (##car _%$%e348447348613%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl348449348618%_))
                                                      (_%__kont355491355492%_
                                                       _%$%hd348448348616%_)
                                                      (_%__kont355495355496%_))))
                                              (_%__kont355495355496%_))
                                          (_%__match355522355523%_
                                           _%$%e348444348605%_
                                           _%$%hd348445348608%_
                                           _%$%tl348446348610%_))
                                      (_%__kont355495355496%_))))
                              (_%__kont355495355496%_)))))))
                 (_%step?347978%_
                  (lambda (_%arg348280%_)
                    (let* ((_%__stx355565355566%_ _%arg348280%_)
                           (_%$%g348284348309%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx355565355566%_)))))
                      (let ((_%__kont355567355568%_
                             (lambda ()
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self347965%_
                                  _%arg348280%_))))
                            (_%__kont355569355570%_
                             (lambda (_%$%g348292348396%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self347965%_
                                  _%arg348280%_))))
                            (_%__kont355571355572%_
                             (lambda ()
                               (let ((_%$%product348315348317%_
                                      (let ()
                                        (declare (not safe))
                                        (_%extension347977%_ _%arg348280%_))))
                                 (if _%$%product348315348317%_
                                     (let* ((_%product348319%_
                                             _%$%product348315348317%_)
                                            (_%$%family348320348330%_
                                             (let ((_%$e348322%_
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self347965%_
                                                       'family))))
                                               (if _%$e348322%_
                                                   _%$e348322%_
                                                   (let ((_%$%rule348324348326%_
                                                          (let ((__tmp356134
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##structure-ref
                          _%product348319%_
                          '2
                          gxc#!application::t
                          '#f)))
                    (##fast-call
                     gxc#structural-rule
                     __tmp356134
                     'spine-extension))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$%rule348324348326%_
                                                         (let ((_%rule348328%_
                                                                _%$%rule348324348326%_))
                                                           (car _%rule348328%_))
                                                         '#f))))))
                                       (if _%$%family348320348330%_
                                           (let* ((_%family348332%_
                                                   _%$%family348320348330%_)
                                                  (_%self348335%_
                                                   _%self347965%_)
                                                  (_%type348338%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-view
                                                      _%arg348280%_
                                                      _%product348319%_
                                                      _%family348332%_)))
                                                  (_%self348342%_
                                                   _%self348335%_))
                                             (gxc#__spine-include!
                                              _%self348342%_
                                              _%type348338%_))
                                           '#f))
                                     '#f)))))
                        (let* ((_%__match355624355625%_
                                (lambda (_%$%e348293348364%_
                                         _%$%hd348294348367%_
                                         _%$%tl348295348369%_
                                         _%$%e348296348372%_
                                         _%$%hd348297348375%_
                                         _%$%tl348298348377%_
                                         _%$%e348299348380%_
                                         _%$%hd348300348383%_
                                         _%$%tl348301348385%_
                                         _%$%e348302348388%_
                                         _%$%hd348303348391%_
                                         _%$%tl348304348393%_)
                                  (let ((_%$%g348292348396%_
                                         _%$%hd348303348391%_))
                                    (if (let ((__tmp356135
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self347965%_
                                                  'loop))))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%g348292348396%_
                                           __tmp356135))
                                        (_%__kont355569355570%_
                                         _%$%g348292348396%_)
                                        (_%__kont355571355572%_)))))
                               (_%__match355598355599%_
                                (lambda (_%$%e348293348364%_
                                         _%$%hd348294348367%_
                                         _%$%tl348295348369%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#call
                                         _%$%hd348294348367%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl348295348369%_))
                                          (let ((_%$%e348296348372%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl348295348369%_))))
                                            (let ((_%$%tl348298348377%_
                                                   (##cdr _%$%e348296348372%_))
                                                  (_%$%hd348297348375%_
                                                   (##car _%$%e348296348372%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd348297348375%_))
                                                  (let ((_%$%e348299348380%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd348297348375%_))))
                                                    (let ((_%$%tl348301348385%_
                                                           (##cdr _%$%e348299348380%_))
                                                          (_%$%hd348300348383%_
                                                           (##car _%$%e348299348380%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd348300348383%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#ref
                         _%$%hd348300348383%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl348301348385%_))
                          (let ((_%$%e348302348388%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl348301348385%_))))
                            (let ((_%$%tl348304348393%_
                                   (##cdr _%$%e348302348388%_))
                                  (_%$%hd348303348391%_
                                   (##car _%$%e348302348388%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl348304348393%_))
                                  (_%__match355624355625%_
                                   _%$%e348293348364%_
                                   _%$%hd348294348367%_
                                   _%$%tl348295348369%_
                                   _%$%e348296348372%_
                                   _%$%hd348297348375%_
                                   _%$%tl348298348377%_
                                   _%$%e348299348380%_
                                   _%$%hd348300348383%_
                                   _%$%tl348301348385%_
                                   _%$%e348302348388%_
                                   _%$%hd348303348391%_
                                   _%$%tl348304348393%_)
                                  (_%__kont355571355572%_))))
                          (_%__kont355571355572%_))
                      (_%__kont355571355572%_))
                  (_%__kont355571355572%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont355571355572%_))))
                                          (_%__kont355571355572%_))
                                      (_%__kont355571355572%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx355565355566%_))
                              (let ((_%$%e348286348416%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx355565355566%_))))
                                (let ((_%$%tl348288348421%_
                                       (##cdr _%$%e348286348416%_))
                                      (_%$%hd348287348419%_
                                       (##car _%$%e348286348416%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd348287348419%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd348287348419%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348288348421%_))
                                              (let ((_%$%e348289348424%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348288348421%_))))
                                                (let ((_%$%tl348291348429%_
                                                       (##cdr _%$%e348289348424%_))
                                                      (_%$%hd348290348427%_
                                                       (##car _%$%e348289348424%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl348291348429%_))
                                                      (_%__kont355567355568%_)
                                                      (_%__kont355571355572%_))))
                                              (_%__kont355571355572%_))
                                          (_%__match355598355599%_
                                           _%$%e348286348416%_
                                           _%$%hd348287348419%_
                                           _%$%tl348288348421%_))
                                      (_%__kont355571355572%_))))
                              (_%__kont355571355572%_))))))))
          (let* ((_%__stx355661355662%_ _%stx347956%_)
                 (_%$%g347981348001%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx355661355662%_)))))
            (let ((_%__kont355663355664%_
                   (lambda (_%$%g347983348045%_ _%$%g347984348046%_)
                     (let ((_%args348065%_ _%$%g347983348045%_))
                       (if (let ((__tmp356136
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self347965%_
                                     'loop))))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%g347984348046%_
                              __tmp356136))
                           (if (= (length _%args348065%_)
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self347965%_
                                     'arity)))
                               (let ((__tmp356138
                                      (lambda (_%arg348068%_ _%i348069%_)
                                        (if (= _%i348069%_
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self347965%_
                                                  'position)))
                                            (let ()
                                              (declare (not safe))
                                              (_%step?347978%_ _%arg348068%_))
                                            (let* ((_%self348071%_
                                                    _%self347965%_)
                                                   (_%expr348074%_
                                                    _%arg348068%_)
                                                   (_%self348078%_
                                                    _%self348071%_))
                                              (gxc#__spine-independent?
                                               _%self348078%_
                                               _%expr348074%_)))))
                                     (__tmp356137
                                      (iota (let ()
                                              (##fast-call
                                               unchecked-slot-ref
                                               _%self347965%_
                                               'arity)))))
                                 (##fast-call
                                  andmap__1
                                  __tmp356138
                                  _%args348065%_
                                  __tmp356137))
                               '#f)
                           (let ((_%$e348089%_
                                  (let ((__tmp356140
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g347984348046%_)))
                                        (__tmp356139
                                         (let ()
                                           (##fast-call
                                            unchecked-slot-ref
                                            _%self347965%_
                                            'helpers))))
                                    (##fast-call
                                     agetq__0
                                     __tmp356140
                                     __tmp356139))))
                             (if _%$e348089%_
                                 (let ((_%result348092%_ _%$e348089%_))
                                   (if (let ((__tmp356141
                                              (lambda (_%$%g348093348095%_)
                                                (let* ((_%self348098%_
                                                        _%self347965%_)
                                                       (_%expr348101%_
                                                        _%$%g348093348095%_)
                                                       (_%self348105%_
                                                        _%self348098%_))
                                                  (gxc#__spine-independent?
                                                   _%self348105%_
                                                   _%expr348101%_)))))
                                         (##fast-call
                                          andmap__0
                                          __tmp356141
                                          _%args348065%_))
                                       (force _%result348092%_)
                                       '#f))
                                 (if (##structure-instance-of?
                                      (let ()
                                        (##fast-call
                                         gxc#apply-basic-expression-type
                                         _%stx347956%_))
                                      'gxc#!abort::t)
                                     (let* ((_%self348116%_ _%self347965%_)
                                            (_%expr348119%_ _%stx347956%_)
                                            (_%self348123%_ _%self348116%_))
                                       (gxc#__spine-independent?
                                        _%self348123%_
                                        _%expr348119%_))
                                     (if (let ()
                                           (##fast-call
                                            gxc#mutable-binding?
                                            _%$%g347984348046%_))
                                         '#f
                                         (if (##fx= (length _%args348065%_) '1)
                                             (if (let* ((_%__stx355627355628%_
                                                         _%args348065%_)
                                                        (_%$%g348133348149%_
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%__stx355627355628%_)))))
                                                   (let ((_%__kont355629355630%_
                                                          (lambda (_%$%g348135348185%_)
                                                            (let ((__tmp356142
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%self347965%_
                              'acc))))
                      (##fast-call
                       gxc#compile-free-identifier=?
                       _%$%g348135348185%_
                       __tmp356142))))
                 (_%__kont355631355632%_ (lambda () '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%__stx355627355628%_))
                                                         (let ((_%$%e348136348161%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%__stx355627355628%_))))
                   (let ((_%$%tl348138348166%_ (##cdr _%$%e348136348161%_))
                         (_%$%hd348137348164%_ (##car _%$%e348136348161%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd348137348164%_))
                         (let ((_%$%e348139348169%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd348137348164%_))))
                           (let ((_%$%tl348141348174%_
                                  (##cdr _%$%e348139348169%_))
                                 (_%$%hd348140348172%_
                                  (##car _%$%e348139348169%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#identifier?
                                    _%$%hd348140348172%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd348140348172%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348141348174%_))
                                         (let ((_%$%e348142348177%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348141348174%_))))
                                           (let ((_%$%tl348144348182%_
                                                  (##cdr _%$%e348142348177%_))
                                                 (_%$%hd348143348180%_
                                                  (##car _%$%e348142348177%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl348144348182%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348138348166%_))
                                                     (_%__kont355629355630%_
                                                      _%$%hd348143348180%_)
                                                     (_%__kont355631355632%_))
                                                 (_%__kont355631355632%_))))
                                         (_%__kont355631355632%_))
                                     (_%__kont355631355632%_))
                                 (_%__kont355631355632%_))))
                         (_%__kont355631355632%_))))
                 (_%__kont355631355632%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((__tmp356143
                                                        (lambda (_%$%e348202348204%_)
                                                          (let* ((_%$%$%e348202348206348218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%e348202348204%_)
                         (_%$%else348208348226%_ (lambda () '#f))
                         (_%$%K348210348257%_
                          (lambda (_%family348229%_)
                            (let ((_%$%shape348230348232%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%family348229%_
                                      'spine-shape))))
                              (if _%$%shape348230348232%_
                                  (let* ((_%shape348234%_
                                          _%$%shape348230348232%_)
                                         (_%self348236%_ _%self347965%_)
                                         (_%type348239%_
                                          (let ((__tmp356145
                                                 (let ((__tmp356146
                                                        (cadddr _%shape348234%_)))
                                                   (##fast-call
                                                    gxc#optimizer-resolve-class
                                                    _%stx347956%_
                                                    __tmp356146)))
                                                (__tmp356144
                                                 (cons (let ((__obj355838
                                                              (##structure
                                                               gxc#!abort::t
                                                               '#f)))
                                                         (let ()
                                                           (##fast-call
                                                            gxc#!abort:::init!
                                                            __obj355838))
                                                         __obj355838)
                                                       '())))
                                            (##fast-call
                                             gxc#application-type
                                             _%family348229%_
                                             __tmp356145
                                             __tmp356144)))
                                         (_%self348243%_ _%self348236%_))
                                    (gxc#__spine-include!
                                     _%self348243%_
                                     _%type348239%_))
                                  '#f)))))
                    (if (pair? _%$%$%e348202348206348218%_)
                        (let ((_%$%hd348211348260%_
                               (##car _%$%$%e348202348206348218%_))
                              (_%$%tl348212348262%_
                               (##cdr _%$%$%e348202348206348218%_)))
                          (if (##eq? _%$%hd348211348260%_ 'element-union)
                              (if (pair? _%$%tl348212348262%_)
                                  (let ((_%$%hd348213348265%_
                                         (##car _%$%tl348212348262%_))
                                        (_%$%tl348214348267%_
                                         (##cdr _%$%tl348212348262%_)))
                                    (let ((_%family348270%_
                                           _%$%hd348213348265%_))
                                      (if (pair? _%$%tl348214348267%_)
                                          (let ((_%$%hd348215348272%_
                                                 (##car _%$%tl348214348267%_))
                                                (_%$%tl348216348274%_
                                                 (##cdr _%$%tl348214348267%_)))
                                            (if (##eq? _%$%hd348215348272%_ '0)
                                                (if (null? _%$%tl348216348274%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K348210348257%_
                                                       _%family348270%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else348208348226%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else348208348226%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else348208348226%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else348208348226%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else348208348226%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else348208348226%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#apply-call-rule
                                                    _%$%g347984348046%_
                                                    'call-result
                                                    _%args348065%_
                                                    gxc#soft-operand-type
                                                    __tmp356143))
                                                 '#f)
                                             '#f)))))))))
                  (_%__kont355665355666%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx355661355662%_))
                  (let ((_%$%e347985348013%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx355661355662%_))))
                    (let ((_%$%tl347987348018%_ (##cdr _%$%e347985348013%_))
                          (_%$%hd347986348016%_ (##car _%$%e347985348013%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl347987348018%_))
                          (let ((_%$%e347988348021%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl347987348018%_))))
                            (let ((_%$%tl347990348026%_
                                   (##cdr _%$%e347988348021%_))
                                  (_%$%hd347989348024%_
                                   (##car _%$%e347988348021%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd347989348024%_))
                                  (let ((_%$%e347991348029%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd347989348024%_))))
                                    (let ((_%$%tl347993348034%_
                                           (##cdr _%$%e347991348029%_))
                                          (_%$%hd347992348032%_
                                           (##car _%$%e347991348029%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd347992348032%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#ref
                                                 _%$%hd347992348032%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl347993348034%_))
                                                  (let ((_%$%e347994348037%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl347993348034%_))))
                                                    (let ((_%$%tl347996348042%_
                                                           (##cdr _%$%e347994348037%_))
                                                          (_%$%hd347995348040%_
                                                           (##car _%$%e347994348037%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl347996348042%_))
                                                          (_%__kont355663355664%_
                                                           _%$%tl347990348026%_
                                                           _%$%hd347995348040%_)
                                                          (_%__kont355665355666%_))))
                                                  (_%__kont355665355666%_))
                                              (_%__kont355665355666%_))
                                          (_%__kont355665355666%_))))
                                  (_%__kont355665355666%_))))
                          (_%__kont355665355666%_))))
                  (_%__kont355665355666%_))))))))
  (define gxc#spine-builder-call%
    (lambda (_%self347933%_ _%stx347934%_)
      (let ((_%self347943%_ _%self347933%_))
        (gxc#__spine-builder-call% _%self347943%_ _%stx347934%_))))
  (define gxc#loop-spine-result
    (lambda (_%expr347482%_ _%family347483%_ _%element-type347484%_)
      (let* ((_%__stx355727355728%_ _%expr347482%_)
             (_%$%g347487347558%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx355727355728%_)))))
        (let ((_%__kont355729355730%_
               (lambda (_%$%g347489347726%_
                        _%$%g347490347727%_
                        _%$%g347491347728%_
                        _%$%g347492347729%_
                        _%$%g347493347730%_)
                 (let ((_%arity347800%_
                        (length (let ((__tmp356147
                                       (lambda (_%$%g347792347795%_
                                                _%$%g347793347797%_)
                                         (cons _%$%g347792347795%_
                                               _%$%g347793347797%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp356147
                                   '()
                                   _%$%g347492347729%_)))))
                   (let ((__tmp356153
                          (lambda (_%acc347802%_ _%seed347803%_ _%i347804%_)
                            (let* ((_%__stx355699355700%_ _%seed347803%_)
                                   (_%$%g347807347819%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx355699355700%_)))))
                              (let ((_%__kont355701355702%_
                                     (lambda ()
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%acc347802%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gxc#mutable-binding?
                                                  _%acc347802%_))
                                               '#f
                                               (begin
                                                 (force gxc#::spine-builder-bind-methods!)
                                                 (let ((_%pass347910%_
                                                        (let* ((_%loop347849%_
                                                                _%$%g347493347730%_)
                                                               (_%acc347852%_
                                                                _%acc347802%_)
                                                               (_%seed347855%_
                                                                _%seed347803%_)
                                                               (_%family347858%_
                                                                _%family347483%_)
                                                               (_%position347861%_
                                                                _%i347804%_)
                                                               (_%arity347864%_
                                                                _%arity347800%_)
                                                               (_%element-type347867%_
                                                                _%element-type347484%_)
                                                               (_%protected347870%_
                                                                (cons _%$%g347493347730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%acc347802%_ '())))
                       (_%helpers347873%_ '())
                       (_%result347876%_ '#f)
                       (_%element-type347883%_
                        (let ((_%val347880%_ _%element-type347867%_))
                          (if (procedure? _%val347880%_)
                              _%val347880%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-loop
                                   'contract:
                                   '(procedure? val)
                                   'value:
                                   _%val347880%_))
                                '#!void)))))
                  (gxc#__make-::spine-builder__%
                   '#f
                   _%loop347849%_
                   _%acc347852%_
                   _%position347861%_
                   _%arity347864%_
                   _%seed347855%_
                   _%family347858%_
                   _%element-type347883%_
                   _%helpers347873%_
                   _%protected347870%_
                   _%result347876%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%pass347910%_
                                                          _%$%g347491347728%_))
                                                       (let ()
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          _%pass347910%_
                                                          'result))
                                                       '#f))))
                                           '#f)))
                                    (_%__kont355703355704%_ (lambda () '#f)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%__stx355699355700%_))
                                    (let ((_%$%e347809347831%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%__stx355699355700%_))))
                                      (let ((_%$%tl347811347836%_
                                             (##cdr _%$%e347809347831%_))
                                            (_%$%hd347810347834%_
                                             (##car _%$%e347809347831%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd347810347834%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#quote
                                                   _%$%hd347810347834%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl347811347836%_))
                                                    (let ((_%$%e347812347839%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl347811347836%_))))
                                                      (let ((_%$%tl347814347844%_
                                                             (##cdr _%$%e347812347839%_))
                                                            (_%$%hd347813347842%_
                                                             (##car _%$%e347812347839%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%hd347813347842%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl347814347844%_))
                        (_%__kont355701355702%_)
                        (_%__kont355703355704%_))
                    (_%__kont355703355704%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont355703355704%_))
                                                (_%__kont355703355704%_))
                                            (_%__kont355703355704%_))))
                                    (_%__kont355703355704%_))))))
                         (__tmp356151
                          (let ((__tmp356152
                                 (lambda (_%$%g347915347918%_
                                          _%$%g347916347920%_)
                                   (cons _%$%g347915347918%_
                                         _%$%g347916347920%_))))
                            (##fast-call
                             foldr__0
                             __tmp356152
                             '()
                             _%$%g347492347729%_)))
                         (__tmp356149
                          (let ((__tmp356150
                                 (lambda (_%$%g347922347925%_
                                          _%$%g347923347927%_)
                                   (cons _%$%g347922347925%_
                                         _%$%g347923347927%_))))
                            (##fast-call
                             foldr__0
                             __tmp356150
                             '()
                             _%$%g347489347726%_)))
                         (__tmp356148 (##iota _%arity347800%_)))
                     (declare (not safe))
                     (ormap__2
                      __tmp356153
                      __tmp356151
                      __tmp356149
                      __tmp356148)))))
              (_%__kont355735355736%_ (lambda () '#f)))
          (let ((_%__match355818355819%_
                 (lambda (_%$%e347494347570%_
                          _%$%hd347495347573%_
                          _%$%tl347496347575%_
                          _%$%e347497347578%_
                          _%$%hd347498347581%_
                          _%$%tl347499347583%_
                          _%$%e347500347586%_
                          _%$%hd347501347589%_
                          _%$%tl347502347591%_
                          _%$%e347503347594%_
                          _%$%hd347504347597%_
                          _%$%tl347505347599%_
                          _%$%e347506347602%_
                          _%$%hd347507347605%_
                          _%$%tl347508347607%_
                          _%$%e347509347610%_
                          _%$%hd347510347613%_
                          _%$%tl347511347615%_
                          _%$%e347512347618%_
                          _%$%hd347513347621%_
                          _%$%tl347514347623%_
                          _%$%e347515347626%_
                          _%$%hd347516347629%_
                          _%$%tl347517347631%_
                          _%$%e347518347634%_
                          _%$%hd347519347637%_
                          _%$%tl347520347639%_
                          _%$%e347521347642%_
                          _%$%hd347522347645%_
                          _%$%tl347523347647%_
                          _%__splice355731355732%_
                          _%$%target347524347650%_
                          _%$%tl347526347652%_)
                   (letrec ((_%$%loop347527347655%_
                             (lambda (_%$%hd347525347658%_
                                      _%$%formal347531347660%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd347525347658%_))
                                   (let ((_%$%e347528347662%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd347525347658%_))))
                                     (let ((_%$%lp-tl347530347667%_
                                            (##cdr _%$%e347528347662%_))
                                           (_%$%lp-hd347529347665%_
                                            (##car _%$%e347528347662%_)))
                                       (let ((__tmp356154
                                              (cons _%$%lp-hd347529347665%_
                                                    _%$%formal347531347660%_)))
                                         (declare (not safe))
                                         (_%$%loop347527347655%_
                                          _%$%lp-tl347530347667%_
                                          __tmp356154))))
                                   (let ((_%$%formal347532347670%_
                                          (reverse _%$%formal347531347660%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347523347647%_))
                                         (let ((_%$%e347533347672%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347523347647%_))))
                                           (let ((_%$%tl347535347677%_
                                                  (##cdr _%$%e347533347672%_))
                                                 (_%$%hd347534347675%_
                                                  (##car _%$%e347533347672%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl347535347677%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347517347631%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl347508347607%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl347505347599%_))
                                                             (let ((_%$%e347536347680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl347505347599%_))))
                       (let ((_%$%tl347538347685%_ (##cdr _%$%e347536347680%_))
                             (_%$%hd347537347683%_
                              (##car _%$%e347536347680%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd347537347683%_))
                             (let ((_%$%e347539347688%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd347537347683%_))))
                               (let ((_%$%tl347541347693%_
                                      (##cdr _%$%e347539347688%_))
                                     (_%$%hd347540347691%_
                                      (##car _%$%e347539347688%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd347540347691%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd347540347691%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl347541347693%_))
                                             (let ((_%$%e347542347696%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl347541347693%_))))
                                               (let ((_%$%tl347544347701%_
                                                      (##cdr _%$%e347542347696%_))
                                                     (_%$%hd347543347699%_
                                                      (##car _%$%e347542347696%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347544347701%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl347538347685%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl347499347583%_))
                                                             (let ((_%__splice355733355734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl347499347583%_
                               '0))))
                       (let ((_%$%tl347547347706%_
                              (##vector-ref _%__splice355733355734%_ '1))
                             (_%$%target347545347704%_
                              (##vector-ref _%__splice355733355734%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl347547347706%_))
                             (letrec ((_%$%loop347548347709%_
                                       (lambda (_%$%hd347546347712%_
                                                _%$%init347552347714%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd347546347712%_))
                                             (let ((_%$%e347549347716%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd347546347712%_))))
                                               (let ((_%$%lp-tl347551347721%_
                                                      (##cdr _%$%e347549347716%_))
                                                     (_%$%lp-hd347550347719%_
                                                      (##car _%$%e347549347716%_)))
                                                 (let ((__tmp356155
                                                        (cons _%$%lp-hd347550347719%_
                                                              _%$%init347552347714%_)))
                                                   (declare (not safe))
                                                   (_%$%loop347548347709%_
                                                    _%$%lp-tl347551347721%_
                                                    __tmp356155))))
                                             (let ((_%$%init347553347724%_
                                                    (reverse _%$%init347552347714%_)))
                                               (let ((_%$%g347489347726%_
                                                      _%$%init347553347724%_)
                                                     (_%$%g347490347727%_
                                                      _%$%hd347543347699%_)
                                                     (_%$%g347491347728%_
                                                      _%$%hd347534347675%_)
                                                     (_%$%g347492347729%_
                                                      _%$%formal347532347670%_)
                                                     (_%$%g347493347730%_
                                                      _%$%hd347513347621%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g347493347730%_
                                                             _%$%g347490347727%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g347493347730%_))
                      '#f
                      (##fx= (length (let ((__tmp356156
                                            (lambda (_%$%g347778347781%_
                                                     _%$%g347779347783%_)
                                              (cons _%$%g347778347781%_
                                                    _%$%g347779347783%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp356156
                                        '()
                                        _%$%g347492347729%_)))
                             (length (let ((__tmp356157
                                            (lambda (_%$%g347785347788%_
                                                     _%$%g347786347790%_)
                                              (cons _%$%g347785347788%_
                                                    _%$%g347786347790%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp356157
                                        '()
                                        _%$%g347489347726%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355729355730%_
                                                      _%$%g347489347726%_
                                                      _%$%g347490347727%_
                                                      _%$%g347491347728%_
                                                      _%$%g347492347729%_
                                                      _%$%g347493347730%_)
                                                     (_%__kont355735355736%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop347548347709%_
                                  _%$%target347545347704%_
                                  '())))
                             (_%__kont355735355736%_))))
                     (_%__kont355735355736%_))
                 (_%__kont355735355736%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355735355736%_))))
                                             (_%__kont355735355736%_))
                                         (_%__kont355735355736%_))
                                     (_%__kont355735355736%_))))
                             (_%__kont355735355736%_))))
                     (_%__kont355735355736%_))
                 (_%__kont355735355736%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont355735355736%_))
                                                 (_%__kont355735355736%_))))
                                         (_%__kont355735355736%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop347527347655%_
                        _%$%target347524347650%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx355727355728%_))
                (let ((_%$%e347494347570%_
                       (let () (##fast-call gx#stx-e _%__stx355727355728%_))))
                  (let ((_%$%tl347496347575%_ (##cdr _%$%e347494347570%_))
                        (_%$%hd347495347573%_ (##car _%$%e347494347570%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd347495347573%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd347495347573%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl347496347575%_))
                                (let ((_%$%e347497347578%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl347496347575%_))))
                                  (let ((_%$%tl347499347583%_
                                         (##cdr _%$%e347497347578%_))
                                        (_%$%hd347498347581%_
                                         (##car _%$%e347497347578%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd347498347581%_))
                                        (let ((_%$%e347500347586%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd347498347581%_))))
                                          (let ((_%$%tl347502347591%_
                                                 (##cdr _%$%e347500347586%_))
                                                (_%$%hd347501347589%_
                                                 (##car _%$%e347500347586%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd347501347589%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd347501347589%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl347502347591%_))
                                                        (let ((_%$%e347503347594%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl347502347591%_))))
                  (let ((_%$%tl347505347599%_ (##cdr _%$%e347503347594%_))
                        (_%$%hd347504347597%_ (##car _%$%e347503347594%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd347504347597%_))
                        (let ((_%$%e347506347602%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd347504347597%_))))
                          (let ((_%$%tl347508347607%_
                                 (##cdr _%$%e347506347602%_))
                                (_%$%hd347507347605%_
                                 (##car _%$%e347506347602%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd347507347605%_))
                                (let ((_%$%e347509347610%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd347507347605%_))))
                                  (let ((_%$%tl347511347615%_
                                         (##cdr _%$%e347509347610%_))
                                        (_%$%hd347510347613%_
                                         (##car _%$%e347509347610%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd347510347613%_))
                                        (let ((_%$%e347512347618%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd347510347613%_))))
                                          (let ((_%$%tl347514347623%_
                                                 (##cdr _%$%e347512347618%_))
                                                (_%$%hd347513347621%_
                                                 (##car _%$%e347512347618%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl347514347623%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl347511347615%_))
                                                    (let ((_%$%e347515347626%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl347511347615%_))))
                                                      (let ((_%$%tl347517347631%_
                                                             (##cdr _%$%e347515347626%_))
                                                            (_%$%hd347516347629%_
                                                             (##car _%$%e347515347626%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd347516347629%_))
                                                            (let ((_%$%e347518347634%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd347516347629%_))))
                      (let ((_%$%tl347520347639%_ (##cdr _%$%e347518347634%_))
                            (_%$%hd347519347637%_ (##car _%$%e347518347634%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd347519347637%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd347519347637%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl347520347639%_))
                                    (let ((_%$%e347521347642%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl347520347639%_))))
                                      (let ((_%$%tl347523347647%_
                                             (##cdr _%$%e347521347642%_))
                                            (_%$%hd347522347645%_
                                             (##car _%$%e347521347642%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd347522347645%_))
                                            (let ((_%__splice355731355732%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd347522347645%_
                                                      '0))))
                                              (let ((_%$%tl347526347652%_
                                                     (##vector-ref
                                                      _%__splice355731355732%_
                                                      '1))
                                                    (_%$%target347524347650%_
                                                     (##vector-ref
                                                      _%__splice355731355732%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl347526347652%_))
                                                    (_%__match355818355819%_
                                                     _%$%e347494347570%_
                                                     _%$%hd347495347573%_
                                                     _%$%tl347496347575%_
                                                     _%$%e347497347578%_
                                                     _%$%hd347498347581%_
                                                     _%$%tl347499347583%_
                                                     _%$%e347500347586%_
                                                     _%$%hd347501347589%_
                                                     _%$%tl347502347591%_
                                                     _%$%e347503347594%_
                                                     _%$%hd347504347597%_
                                                     _%$%tl347505347599%_
                                                     _%$%e347506347602%_
                                                     _%$%hd347507347605%_
                                                     _%$%tl347508347607%_
                                                     _%$%e347509347610%_
                                                     _%$%hd347510347613%_
                                                     _%$%tl347511347615%_
                                                     _%$%e347512347618%_
                                                     _%$%hd347513347621%_
                                                     _%$%tl347514347623%_
                                                     _%$%e347515347626%_
                                                     _%$%hd347516347629%_
                                                     _%$%tl347517347631%_
                                                     _%$%e347518347634%_
                                                     _%$%hd347519347637%_
                                                     _%$%tl347520347639%_
                                                     _%$%e347521347642%_
                                                     _%$%hd347522347645%_
                                                     _%$%tl347523347647%_
                                                     _%__splice355731355732%_
                                                     _%$%target347524347650%_
                                                     _%$%tl347526347652%_)
                                                    (_%__kont355735355736%_))))
                                            (_%__kont355735355736%_))))
                                    (_%__kont355735355736%_))
                                (_%__kont355735355736%_))
                            (_%__kont355735355736%_))))
                    (_%__kont355735355736%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont355735355736%_))
                                                (_%__kont355735355736%_))))
                                        (_%__kont355735355736%_))))
                                (_%__kont355735355736%_))))
                        (_%__kont355735355736%_))))
                (_%__kont355735355736%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont355735355736%_))
                                                (_%__kont355735355736%_))))
                                        (_%__kont355735355736%_))))
                                (_%__kont355735355736%_))
                            (_%__kont355735355736%_))
                        (_%__kont355735355736%_))))
                (_%__kont355735355736%_))))))))
