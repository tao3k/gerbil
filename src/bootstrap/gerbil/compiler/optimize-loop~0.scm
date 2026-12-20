(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::loop-uses::t
    (let ((__tmp354850 (list gxc#::find-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::loop-uses::t
       '::loop-uses
       __tmp354850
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
    (lambda (_%@@keywords353705%_
             _%$%id353700353706%_
             _%$%record353701353708%_
             _%$%tests353702353710%_)
      (let* ((_%id353713%_
              (if (eq? _%$%id353700353706%_ absent-value)
                  '#f
                  _%$%id353700353706%_))
             (_%record353715%_
              (if (eq? _%$%record353701353708%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353701353708%_))
             (_%tests353717%_
              (if (eq? _%$%tests353702353710%_ absent-value)
                  '()
                  _%$%tests353702353710%_))
             (_%record353729%_ _%record353715%_))
        (##structure
         gxc#::loop-uses::t
         _%id353713%_
         _%record353729%_
         _%tests353717%_))))
  (define gxc#__make-::loop-uses__@
    (letrec ((_g354854_
              (lambda (_g354855_
                       #!optional
                       (_g354857_ '#!missing-argument)
                       #!rest
                       _g354856_)
                (if (##vector? _g354855_)
                    (let _g354858_ ((_g354860_ _g354857_) (_g354861_ #f))
                      (cond ((##not (##pair? _g354860_))
                             (##apply gxc#__make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354857_))
                            ((##keyword? (##car _g354860_))
                             (let _g354859_ ((_g354860_ _g354860_)
                                             (_g354851_ absent-value)
                                             (_g354852_ absent-value)
                                             (_g354853_ absent-value))
                               (if (##pair? _g354860_)
                                   (let ((_g354862_ (##car _g354860_))
                                         (_g354863_ (##cdr _g354860_)))
                                     (cond ((##not (##pair? _g354863_))
                                            (##apply keyword-dispatch
                                                     _g354855_
                                                     _g354854_
                                                     _g354857_))
                                           ((and (##eq? _g354862_ 'id:)
                                                 (##eq? _g354851_
                                                        absent-value))
                                            (_g354859_
                                             (##cdr _g354863_)
                                             (##car _g354863_)
                                             _g354852_
                                             _g354853_))
                                           ((and (##eq? _g354862_ 'record:)
                                                 (##eq? _g354852_
                                                        absent-value))
                                            (_g354859_
                                             (##cdr _g354863_)
                                             _g354851_
                                             (##car _g354863_)
                                             _g354853_))
                                           ((and (##eq? _g354862_ 'tests:)
                                                 (##eq? _g354853_
                                                        absent-value))
                                            (_g354859_
                                             (##cdr _g354863_)
                                             _g354851_
                                             _g354852_
                                             (##car _g354863_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354855_
                                                     _g354854_
                                                     _g354857_))))
                                   (if _g354861_
                                       (begin
                                         (##set-cdr! _g354861_ '())
                                         (##apply gxc#__make-::loop-uses__%
                                                  #f
                                                  _g354851_
                                                  _g354852_
                                                  _g354853_
                                                  _g354857_))
                                       (gxc#__make-::loop-uses__%
                                        #f
                                        _g354851_
                                        _g354852_
                                        _g354853_)))))
                            ((or (##eq? (##car _g354860_) '#!key)
                                 (##eq? (##car _g354860_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354855_
                                      _g354854_
                                      _g354857_))
                            (else (_g354858_ (##cdr _g354860_) _g354860_))))
                    (##apply gxc#__make-::loop-uses__%
                             _g354855_
                             (symbolic-table-ref _g354855_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354855_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354855_
                              'tests:
                              absent-value)
                             (if (##eq? _g354857_ '#!missing-argument)
                                 _g354856_
                                 (##cons _g354857_ _g354856_)))))))
      _g354854_))
  (define gxc#__make-::loop-uses
    (lambda _%$%args353703353751%_
      (gxc#__make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args353703353751%_)))
  (define gxc#make-::loop-uses__%
    (lambda (_%@@keywords353645%_
             _%$%id353640353646%_
             _%$%record353641353648%_
             _%$%tests353642353650%_)
      (let* ((_%id353653%_
              (if (eq? _%$%id353640353646%_ absent-value)
                  '#f
                  _%$%id353640353646%_))
             (_%record353656%_
              (if (eq? _%$%record353641353648%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353641353648%_))
             (_%tests353658%_
              (if (eq? _%$%tests353642353650%_ absent-value)
                  '()
                  _%$%tests353642353650%_))
             (_%record353674%_
              (let ((_%val353671%_ _%record353656%_))
                (if (procedure? _%val353671%_)
                    _%val353671%_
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
                         _%val353671%_))
                      '#!void)))))
        (gxc#__make-::loop-uses__%
         '#f
         _%id353653%_
         _%record353674%_
         _%tests353658%_))))
  (define gxc#make-::loop-uses__@
    (letrec ((_g354867_
              (lambda (_g354868_
                       #!optional
                       (_g354870_ '#!missing-argument)
                       #!rest
                       _g354869_)
                (if (##vector? _g354868_)
                    (let _g354871_ ((_g354873_ _g354870_) (_g354874_ #f))
                      (cond ((##not (##pair? _g354873_))
                             (##apply gxc#make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354870_))
                            ((##keyword? (##car _g354873_))
                             (let _g354872_ ((_g354873_ _g354873_)
                                             (_g354864_ absent-value)
                                             (_g354865_ absent-value)
                                             (_g354866_ absent-value))
                               (if (##pair? _g354873_)
                                   (let ((_g354875_ (##car _g354873_))
                                         (_g354876_ (##cdr _g354873_)))
                                     (cond ((##not (##pair? _g354876_))
                                            (##apply keyword-dispatch
                                                     _g354868_
                                                     _g354867_
                                                     _g354870_))
                                           ((and (##eq? _g354875_ 'id:)
                                                 (##eq? _g354864_
                                                        absent-value))
                                            (_g354872_
                                             (##cdr _g354876_)
                                             (##car _g354876_)
                                             _g354865_
                                             _g354866_))
                                           ((and (##eq? _g354875_ 'record:)
                                                 (##eq? _g354865_
                                                        absent-value))
                                            (_g354872_
                                             (##cdr _g354876_)
                                             _g354864_
                                             (##car _g354876_)
                                             _g354866_))
                                           ((and (##eq? _g354875_ 'tests:)
                                                 (##eq? _g354866_
                                                        absent-value))
                                            (_g354872_
                                             (##cdr _g354876_)
                                             _g354864_
                                             _g354865_
                                             (##car _g354876_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354868_
                                                     _g354867_
                                                     _g354870_))))
                                   (if _g354874_
                                       (begin
                                         (##set-cdr! _g354874_ '())
                                         (##apply gxc#make-::loop-uses__%
                                                  #f
                                                  _g354864_
                                                  _g354865_
                                                  _g354866_
                                                  _g354870_))
                                       (gxc#make-::loop-uses__%
                                        #f
                                        _g354864_
                                        _g354865_
                                        _g354866_)))))
                            ((or (##eq? (##car _g354873_) '#!key)
                                 (##eq? (##car _g354873_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354868_
                                      _g354867_
                                      _g354870_))
                            (else (_g354871_ (##cdr _g354873_) _g354873_))))
                    (##apply gxc#make-::loop-uses__%
                             _g354868_
                             (symbolic-table-ref _g354868_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354868_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354868_
                              'tests:
                              absent-value)
                             (if (##eq? _g354870_ '#!missing-argument)
                                 _g354869_
                                 (##cons _g354870_ _g354869_)))))))
      _g354867_))
  (define gxc#make-::loop-uses
    (lambda _%$%args353643353696%_
      (gxc#make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args353643353696%_)))
  (define gxc#__::loop-uses-record-set!
    (lambda (_%$obj353614%_ _%record353615%_)
      (let* ((_%$obj353624%_ _%$obj353614%_)
             (_%record353629%_ _%record353615%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj353624%_
         'record
         _%record353629%_))))
  (define gxc#::loop-uses-record-set!
    (lambda (_%$obj353581%_ _%record353583%_)
      (let* ((_%$obj353596%_
              (let ((_%val353593%_ _%$obj353581%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::loop-uses::t
                       _%val353593%_))
                    _%val353593%_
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
                         _%val353593%_))
                      '#!void))))
             (_%record353604%_
              (let ((_%val353601%_ _%record353583%_))
                (if (procedure? _%val353601%_)
                    _%val353601%_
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
                         _%val353601%_))
                      '#!void)))))
        (gxc#__::loop-uses-record-set! _%$obj353596%_ _%record353604%_))))
  (define gxc#::loop-uses-bind-methods!
    (let ((__tmp354877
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
      (##fast-call make-atomic-promise __tmp354877)))
  (define gxc#__find-loop-uses__%
    (lambda (_%@@keywords353510%_
             _%$%id353506353511%_
             _%$%record353507353512%_
             _%stx353513%_)
      (let* ((_%id353515%_
              (if (eq? _%$%id353506353511%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353506353511%_))
             (_%record353517%_
              (if (eq? _%$%record353507353512%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353507353512%_))
             (_%record353528%_ _%record353517%_))
        (force gxc#::loop-uses-bind-methods!)
        (let* ((_%self353562%_
                (let* ((_%id353540%_ _%id353515%_)
                       (_%record353543%_ _%record353528%_)
                       (_%tests353546%_ '())
                       (_%record353553%_
                        (let ((_%val353550%_ _%record353543%_))
                          _%val353550%_)))
                  (gxc#__make-::loop-uses__%
                   '#f
                   _%id353540%_
                   _%record353553%_
                   _%tests353546%_)))
               (__tmp354878
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self353562%_
                     _%stx353513%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp354878
           gxc#current-compile-method
           _%self353562%_)))))
  (define gxc#__find-loop-uses__@
    (letrec ((_g354881_
              (lambda (_g354882_
                       #!optional
                       (_g354884_ '#!missing-argument)
                       #!rest
                       _g354883_)
                (if (##vector? _g354882_)
                    (let _g354885_ ((_g354887_ _g354884_) (_g354888_ #f))
                      (cond ((##not (##pair? _g354887_))
                             (##apply gxc#__find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g354884_))
                            ((##keyword? (##car _g354887_))
                             (let _g354886_ ((_g354887_ _g354887_)
                                             (_g354879_ absent-value)
                                             (_g354880_ absent-value))
                               (if (##pair? _g354887_)
                                   (let ((_g354889_ (##car _g354887_))
                                         (_g354890_ (##cdr _g354887_)))
                                     (cond ((##not (##pair? _g354890_))
                                            (##apply keyword-dispatch
                                                     _g354882_
                                                     _g354881_
                                                     _g354884_))
                                           ((and (##eq? _g354889_ 'id:)
                                                 (##eq? _g354879_
                                                        absent-value))
                                            (_g354886_
                                             (##cdr _g354890_)
                                             (##car _g354890_)
                                             _g354880_))
                                           ((and (##eq? _g354889_ 'record:)
                                                 (##eq? _g354880_
                                                        absent-value))
                                            (_g354886_
                                             (##cdr _g354890_)
                                             _g354879_
                                             (##car _g354890_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354882_
                                                     _g354881_
                                                     _g354884_))))
                                   (if _g354888_
                                       (begin
                                         (##set-cdr! _g354888_ '())
                                         (##apply gxc#__find-loop-uses__%
                                                  #f
                                                  _g354879_
                                                  _g354880_
                                                  _g354884_))
                                       (gxc#__find-loop-uses__%
                                        #f
                                        _g354879_
                                        _g354880_)))))
                            ((or (##eq? (##car _g354887_) '#!key)
                                 (##eq? (##car _g354887_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354882_
                                      _g354881_
                                      _g354884_))
                            (else (_g354885_ (##cdr _g354887_) _g354887_))))
                    (##apply gxc#__find-loop-uses__%
                             _g354882_
                             (symbolic-table-ref _g354882_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354882_
                              'record:
                              absent-value)
                             (if (##eq? _g354884_ '#!missing-argument)
                                 _g354883_
                                 (##cons _g354884_ _g354883_)))))))
      _g354881_))
  (define gxc#__find-loop-uses
    (lambda _%$%args353508353577%_
      (gxc#__find-loop-uses__@ '#(#f id: record:) _%$%args353508353577%_)))
  (define gxc#find-loop-uses__%
    (lambda (_%@@keywords353458%_
             _%$%id353454353459%_
             _%$%record353455353460%_
             _%stx353461%_)
      (let* ((_%id353464%_
              (if (eq? _%$%id353454353459%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353454353459%_))
             (_%record353466%_
              (if (eq? _%$%record353455353460%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353455353460%_))
             (_%record353480%_
              (let ((_%val353477%_ _%record353466%_))
                (if (procedure? _%val353477%_)
                    _%val353477%_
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
                         _%val353477%_))
                      '#!void)))))
        (gxc#__find-loop-uses__%
         '#f
         _%id353464%_
         _%record353480%_
         _%stx353461%_))))
  (define gxc#find-loop-uses__@
    (letrec ((_g354893_
              (lambda (_g354894_
                       #!optional
                       (_g354896_ '#!missing-argument)
                       #!rest
                       _g354895_)
                (if (##vector? _g354894_)
                    (let _g354897_ ((_g354899_ _g354896_) (_g354900_ #f))
                      (cond ((##not (##pair? _g354899_))
                             (##apply gxc#find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g354896_))
                            ((##keyword? (##car _g354899_))
                             (let _g354898_ ((_g354899_ _g354899_)
                                             (_g354891_ absent-value)
                                             (_g354892_ absent-value))
                               (if (##pair? _g354899_)
                                   (let ((_g354901_ (##car _g354899_))
                                         (_g354902_ (##cdr _g354899_)))
                                     (cond ((##not (##pair? _g354902_))
                                            (##apply keyword-dispatch
                                                     _g354894_
                                                     _g354893_
                                                     _g354896_))
                                           ((and (##eq? _g354901_ 'id:)
                                                 (##eq? _g354891_
                                                        absent-value))
                                            (_g354898_
                                             (##cdr _g354902_)
                                             (##car _g354902_)
                                             _g354892_))
                                           ((and (##eq? _g354901_ 'record:)
                                                 (##eq? _g354892_
                                                        absent-value))
                                            (_g354898_
                                             (##cdr _g354902_)
                                             _g354891_
                                             (##car _g354902_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354894_
                                                     _g354893_
                                                     _g354896_))))
                                   (if _g354900_
                                       (begin
                                         (##set-cdr! _g354900_ '())
                                         (##apply gxc#find-loop-uses__%
                                                  #f
                                                  _g354891_
                                                  _g354892_
                                                  _g354896_))
                                       (gxc#find-loop-uses__%
                                        #f
                                        _g354891_
                                        _g354892_)))))
                            ((or (##eq? (##car _g354899_) '#!key)
                                 (##eq? (##car _g354899_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354894_
                                      _g354893_
                                      _g354896_))
                            (else (_g354897_ (##cdr _g354899_) _g354899_))))
                    (##apply gxc#find-loop-uses__%
                             _g354894_
                             (symbolic-table-ref _g354894_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354894_
                              'record:
                              absent-value)
                             (if (##eq? _g354896_ '#!missing-argument)
                                 _g354895_
                                 (##cons _g354896_ _g354895_)))))))
      _g354893_))
  (define gxc#find-loop-uses
    (lambda _%$%args353456353502%_
      (gxc#find-loop-uses__@ '#(#f id: record:) _%$%args353456353502%_)))
  (define gxc#__loop-use-ref%
    (lambda (_%self353382%_ _%stx353383%_)
      (let* ((_%self353392%_ _%self353382%_)
             (_%$%g353404353417%_
              (lambda (_%$%g353405353414%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g353405353414%_))))
             (_%$%g353403353450%_
              (lambda (_%$%g353405353420%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g353405353420%_))
                    (let ((_%$%e353407353422%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g353405353420%_))))
                      (let ((_%$%hd353408353425%_ (##car _%$%e353407353422%_))
                            (_%$%tl353409353427%_ (##cdr _%$%e353407353422%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl353409353427%_))
                            (let ((_%$%e353410353430%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl353409353427%_))))
                              (let ((_%$%hd353411353433%_
                                     (##car _%$%e353410353430%_))
                                    (_%$%tl353412353435%_
                                     (##cdr _%$%e353410353430%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl353412353435%_))
                                    (let ((__tmp354903
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self353392%_
                                              'id))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       __tmp354903
                                       _%$%hd353411353433%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g353404353417%_
                                       _%$%g353405353420%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g353404353417%_ _%$%g353405353420%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g353404353417%_ _%$%g353405353420%_))))))
        (declare (not safe))
        (_%$%g353403353450%_ _%stx353383%_))))
  (define gxc#loop-use-ref%
    (lambda (_%self353360%_ _%stx353361%_)
      (let ((_%self353370%_ _%self353360%_))
        (gxc#__loop-use-ref% _%self353370%_ _%stx353361%_))))
  (define gxc#__loop-use-call%
    (lambda (_%self353247%_ _%stx353248%_)
      (let* ((_%self353257%_ _%self353247%_)
             (_%__stx353770353771%_ _%stx353248%_)
             (_%$%g353270353290%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx353770353771%_)))))
        (let ((_%__kont353772353773%_
               (lambda (_%$%g353272353334%_ _%$%g353273353335%_)
                 (let ((__tmp354905
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self353257%_
                           'record)))
                       (__tmp354904
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self353257%_
                           'tests))))
                   (declare (not safe))
                   (__tmp354905 _%$%g353272353334%_ __tmp354904))
                 (let ((__tmp354906
                        (lambda (_%$%g353352353354%_)
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self353257%_
                             _%$%g353352353354%_)))))
                   (##fast-call ormap__0 __tmp354906 _%$%g353272353334%_))))
              (_%__kont353774353775%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#find-body%
                    _%self353257%_
                    _%stx353248%_)))))
          (let ((_%__match353805353806%_
                 (lambda (_%$%e353274353302%_
                          _%$%hd353275353305%_
                          _%$%tl353276353307%_
                          _%$%e353277353310%_
                          _%$%hd353278353313%_
                          _%$%tl353279353315%_
                          _%$%e353280353318%_
                          _%$%hd353281353321%_
                          _%$%tl353282353323%_
                          _%$%e353283353326%_
                          _%$%hd353284353329%_
                          _%$%tl353285353331%_)
                   (let ((_%$%g353272353334%_ _%$%tl353279353315%_)
                         (_%$%g353273353335%_ _%$%hd353284353329%_))
                     (if (let ((__tmp354907
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self353257%_
                                   'id))))
                           (##fast-call
                            gxc#compile-free-identifier=?
                            __tmp354907
                            _%$%g353273353335%_))
                         (_%__kont353772353773%_
                          _%$%g353272353334%_
                          _%$%g353273353335%_)
                         (_%__kont353774353775%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx353770353771%_))
                (let ((_%$%e353274353302%_
                       (let () (##fast-call gx#stx-e _%__stx353770353771%_))))
                  (let ((_%$%tl353276353307%_ (##cdr _%$%e353274353302%_))
                        (_%$%hd353275353305%_ (##car _%$%e353274353302%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl353276353307%_))
                        (let ((_%$%e353277353310%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl353276353307%_))))
                          (let ((_%$%tl353279353315%_
                                 (##cdr _%$%e353277353310%_))
                                (_%$%hd353278353313%_
                                 (##car _%$%e353277353310%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd353278353313%_))
                                (let ((_%$%e353280353318%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd353278353313%_))))
                                  (let ((_%$%tl353282353323%_
                                         (##cdr _%$%e353280353318%_))
                                        (_%$%hd353281353321%_
                                         (##car _%$%e353280353318%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd353281353321%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd353281353321%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl353282353323%_))
                                                (let ((_%$%e353283353326%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl353282353323%_))))
                                                  (let ((_%$%tl353285353331%_
                                                         (##cdr _%$%e353283353326%_))
                                                        (_%$%hd353284353329%_
                                                         (##car _%$%e353283353326%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl353285353331%_))
                                                        (_%__match353805353806%_
                                                         _%$%e353274353302%_
                                                         _%$%hd353275353305%_
                                                         _%$%tl353276353307%_
                                                         _%$%e353277353310%_
                                                         _%$%hd353278353313%_
                                                         _%$%tl353279353315%_
                                                         _%$%e353280353318%_
                                                         _%$%hd353281353321%_
                                                         _%$%tl353282353323%_
                                                         _%$%e353283353326%_
                                                         _%$%hd353284353329%_
                                                         _%$%tl353285353331%_)
                                                        (_%__kont353774353775%_))))
                                                (_%__kont353774353775%_))
                                            (_%__kont353774353775%_))
                                        (_%__kont353774353775%_))))
                                (_%__kont353774353775%_))))
                        (_%__kont353774353775%_))))
                (_%__kont353774353775%_)))))))
  (define gxc#loop-use-call%
    (lambda (_%self353225%_ _%stx353226%_)
      (let ((_%self353235%_ _%self353225%_))
        (gxc#__loop-use-call% _%self353235%_ _%stx353226%_))))
  (define gxc#__loop-use-if%
    (lambda (_%self353111%_ _%stx353112%_)
      (let* ((_%self353121%_ _%self353111%_)
             (_%$%g353133353154%_
              (lambda (_%$%g353134353151%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g353134353151%_))))
             (_%$%g353132353222%_
              (lambda (_%$%g353134353157%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g353134353157%_))
                    (let ((_%$%e353138353159%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g353134353157%_))))
                      (let ((_%$%hd353139353162%_ (##car _%$%e353138353159%_))
                            (_%$%tl353140353164%_ (##cdr _%$%e353138353159%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl353140353164%_))
                            (let ((_%$%e353141353167%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl353140353164%_))))
                              (let ((_%$%hd353142353170%_
                                     (##car _%$%e353141353167%_))
                                    (_%$%tl353143353172%_
                                     (##cdr _%$%e353141353167%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl353143353172%_))
                                    (let ((_%$%e353144353175%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl353143353172%_))))
                                      (let ((_%$%hd353145353178%_
                                             (##car _%$%e353144353175%_))
                                            (_%$%tl353146353180%_
                                             (##cdr _%$%e353144353175%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl353146353180%_))
                                            (let ((_%$%e353147353183%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl353146353180%_))))
                                              (let ((_%$%hd353148353186%_
                                                     (##car _%$%e353147353183%_))
                                                    (_%$%tl353149353188%_
                                                     (##cdr _%$%e353147353183%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl353149353188%_))
                                                    (let ((_%$e353211%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self353121%_
                                                              _%$%hd353142353170%_))))
                                                      (if _%$e353211%_
                                                          _%$e353211%_
                                                          (let ((_%$e353219%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((_%then353214%_
                                (let ()
                                  (##fast-call __struct-copy _%self353121%_))))
                           (let ((__tmp354908
                                  (cons _%$%hd353142353170%_
                                        (let ()
                                          (##fast-call
                                           unchecked-slot-ref
                                           _%self353121%_
                                           'tests)))))
                             (##fast-call
                              unchecked-slot-set!
                              _%then353214%_
                              'tests
                              __tmp354908))
                           (let ()
                             (##fast-call
                              gxc#compile-e__1
                              _%then353214%_
                              _%$%hd353145353178%_)))))
                    (if _%$e353219%_
                        _%$e353219%_
                        (let ()
                          (##fast-call
                           gxc#compile-e__1
                           _%self353121%_
                           _%$%hd353148353186%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g353133353154%_
                                                       _%$%g353134353157%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g353133353154%_
                                               _%$%g353134353157%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g353133353154%_
                                       _%$%g353134353157%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g353133353154%_ _%$%g353134353157%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g353133353154%_ _%$%g353134353157%_))))))
        (declare (not safe))
        (_%$%g353132353222%_ _%stx353112%_))))
  (define gxc#loop-use-if%
    (lambda (_%self353089%_ _%stx353090%_)
      (let ((_%self353099%_ _%self353089%_))
        (gxc#__loop-use-if% _%self353099%_ _%stx353090%_))))
  (define gxc#::spine-uses::t
    (let ((__tmp354910 (list gxc#::loop-uses::t))
          (__tmp354909 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::spine-uses::t
       '::spine-uses
       __tmp354910
       '(locals links)
       __tmp354909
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
    (lambda (_%@@keywords353024%_
             _%$%id353017353025%_
             _%$%record353018353027%_
             _%$%tests353019353029%_
             _%$%locals353020353031%_
             _%$%links353021353033%_)
      (let* ((_%id353036%_
              (if (eq? _%$%id353017353025%_ absent-value)
                  '#f
                  _%$%id353017353025%_))
             (_%record353038%_
              (if (eq? _%$%record353018353027%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353018353027%_))
             (_%tests353040%_
              (if (eq? _%$%tests353019353029%_ absent-value)
                  '()
                  _%$%tests353019353029%_))
             (_%locals353042%_
              (if (eq? _%$%locals353020353031%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals353020353031%_))
             (_%links353044%_
              (if (eq? _%$%links353021353033%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353021353033%_))
             (_%record353058%_ _%record353038%_)
             (_%locals353063%_ _%locals353042%_)
             (_%links353066%_ _%links353044%_))
        (##structure
         gxc#::spine-uses::t
         _%id353036%_
         _%record353058%_
         _%tests353040%_
         _%locals353063%_
         _%links353066%_))))
  (define gxc#__make-::spine-uses__@
    (letrec ((_g354916_
              (lambda (_g354917_
                       #!optional
                       (_g354919_ '#!missing-argument)
                       #!rest
                       _g354918_)
                (if (##vector? _g354917_)
                    (let _g354920_ ((_g354922_ _g354919_) (_g354923_ #f))
                      (cond ((##not (##pair? _g354922_))
                             (##apply gxc#__make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354919_))
                            ((##keyword? (##car _g354922_))
                             (let _g354921_ ((_g354922_ _g354922_)
                                             (_g354911_ absent-value)
                                             (_g354912_ absent-value)
                                             (_g354913_ absent-value)
                                             (_g354914_ absent-value)
                                             (_g354915_ absent-value))
                               (if (##pair? _g354922_)
                                   (let ((_g354924_ (##car _g354922_))
                                         (_g354925_ (##cdr _g354922_)))
                                     (cond ((##not (##pair? _g354925_))
                                            (##apply keyword-dispatch
                                                     _g354917_
                                                     _g354916_
                                                     _g354919_))
                                           ((and (##eq? _g354924_ 'id:)
                                                 (##eq? _g354911_
                                                        absent-value))
                                            (_g354921_
                                             (##cdr _g354925_)
                                             (##car _g354925_)
                                             _g354912_
                                             _g354913_
                                             _g354914_
                                             _g354915_))
                                           ((and (##eq? _g354924_ 'record:)
                                                 (##eq? _g354912_
                                                        absent-value))
                                            (_g354921_
                                             (##cdr _g354925_)
                                             _g354911_
                                             (##car _g354925_)
                                             _g354913_
                                             _g354914_
                                             _g354915_))
                                           ((and (##eq? _g354924_ 'tests:)
                                                 (##eq? _g354913_
                                                        absent-value))
                                            (_g354921_
                                             (##cdr _g354925_)
                                             _g354911_
                                             _g354912_
                                             (##car _g354925_)
                                             _g354914_
                                             _g354915_))
                                           ((and (##eq? _g354924_ 'locals:)
                                                 (##eq? _g354914_
                                                        absent-value))
                                            (_g354921_
                                             (##cdr _g354925_)
                                             _g354911_
                                             _g354912_
                                             _g354913_
                                             (##car _g354925_)
                                             _g354915_))
                                           ((and (##eq? _g354924_ 'links:)
                                                 (##eq? _g354915_
                                                        absent-value))
                                            (_g354921_
                                             (##cdr _g354925_)
                                             _g354911_
                                             _g354912_
                                             _g354913_
                                             _g354914_
                                             (##car _g354925_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354917_
                                                     _g354916_
                                                     _g354919_))))
                                   (if _g354923_
                                       (begin
                                         (##set-cdr! _g354923_ '())
                                         (##apply gxc#__make-::spine-uses__%
                                                  #f
                                                  _g354911_
                                                  _g354912_
                                                  _g354913_
                                                  _g354914_
                                                  _g354915_
                                                  _g354919_))
                                       (gxc#__make-::spine-uses__%
                                        #f
                                        _g354911_
                                        _g354912_
                                        _g354913_
                                        _g354914_
                                        _g354915_)))))
                            ((or (##eq? (##car _g354922_) '#!key)
                                 (##eq? (##car _g354922_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354917_
                                      _g354916_
                                      _g354919_))
                            (else (_g354920_ (##cdr _g354922_) _g354922_))))
                    (##apply gxc#__make-::spine-uses__%
                             _g354917_
                             (symbolic-table-ref _g354917_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354917_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354917_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g354917_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g354917_
                              'links:
                              absent-value)
                             (if (##eq? _g354919_ '#!missing-argument)
                                 _g354918_
                                 (##cons _g354919_ _g354918_)))))))
      _g354916_))
  (define gxc#__make-::spine-uses
    (lambda _%$%args353022353086%_
      (gxc#__make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args353022353086%_)))
  (define gxc#make-::spine-uses__%
    (lambda (_%@@keywords352946%_
             _%$%id352939352947%_
             _%$%record352940352949%_
             _%$%tests352941352951%_
             _%$%locals352942352953%_
             _%$%links352943352955%_)
      (let* ((_%id352958%_
              (if (eq? _%$%id352939352947%_ absent-value)
                  '#f
                  _%$%id352939352947%_))
             (_%record352961%_
              (if (eq? _%$%record352940352949%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record352940352949%_))
             (_%tests352963%_
              (if (eq? _%$%tests352941352951%_ absent-value)
                  '()
                  _%$%tests352941352951%_))
             (_%locals352966%_
              (if (eq? _%$%locals352942352953%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals352942352953%_))
             (_%links352968%_
              (if (eq? _%$%links352943352955%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links352943352955%_))
             (_%record352985%_
              (let ((_%val352982%_ _%record352961%_))
                (if (procedure? _%val352982%_)
                    _%val352982%_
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
                         _%val352982%_))
                      '#!void))))
             (_%locals352990%_
              (let ((_g354833_ _%locals352966%_))
                (if (##structure-direct-instance-of? _g354833_ 'HashTable::t)
                    _g354833_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g354833_)))))
             (_%links352993%_
              (let ((_g354834_ _%links352968%_))
                (if (##structure-direct-instance-of? _g354834_ 'HashTable::t)
                    _g354834_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g354834_))))))
        (gxc#__make-::spine-uses__%
         '#f
         _%id352958%_
         _%record352985%_
         _%tests352963%_
         _%locals352990%_
         _%links352993%_))))
  (define gxc#make-::spine-uses__@
    (letrec ((_g354931_
              (lambda (_g354932_
                       #!optional
                       (_g354934_ '#!missing-argument)
                       #!rest
                       _g354933_)
                (if (##vector? _g354932_)
                    (let _g354935_ ((_g354937_ _g354934_) (_g354938_ #f))
                      (cond ((##not (##pair? _g354937_))
                             (##apply gxc#make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354934_))
                            ((##keyword? (##car _g354937_))
                             (let _g354936_ ((_g354937_ _g354937_)
                                             (_g354926_ absent-value)
                                             (_g354927_ absent-value)
                                             (_g354928_ absent-value)
                                             (_g354929_ absent-value)
                                             (_g354930_ absent-value))
                               (if (##pair? _g354937_)
                                   (let ((_g354939_ (##car _g354937_))
                                         (_g354940_ (##cdr _g354937_)))
                                     (cond ((##not (##pair? _g354940_))
                                            (##apply keyword-dispatch
                                                     _g354932_
                                                     _g354931_
                                                     _g354934_))
                                           ((and (##eq? _g354939_ 'id:)
                                                 (##eq? _g354926_
                                                        absent-value))
                                            (_g354936_
                                             (##cdr _g354940_)
                                             (##car _g354940_)
                                             _g354927_
                                             _g354928_
                                             _g354929_
                                             _g354930_))
                                           ((and (##eq? _g354939_ 'record:)
                                                 (##eq? _g354927_
                                                        absent-value))
                                            (_g354936_
                                             (##cdr _g354940_)
                                             _g354926_
                                             (##car _g354940_)
                                             _g354928_
                                             _g354929_
                                             _g354930_))
                                           ((and (##eq? _g354939_ 'tests:)
                                                 (##eq? _g354928_
                                                        absent-value))
                                            (_g354936_
                                             (##cdr _g354940_)
                                             _g354926_
                                             _g354927_
                                             (##car _g354940_)
                                             _g354929_
                                             _g354930_))
                                           ((and (##eq? _g354939_ 'locals:)
                                                 (##eq? _g354929_
                                                        absent-value))
                                            (_g354936_
                                             (##cdr _g354940_)
                                             _g354926_
                                             _g354927_
                                             _g354928_
                                             (##car _g354940_)
                                             _g354930_))
                                           ((and (##eq? _g354939_ 'links:)
                                                 (##eq? _g354930_
                                                        absent-value))
                                            (_g354936_
                                             (##cdr _g354940_)
                                             _g354926_
                                             _g354927_
                                             _g354928_
                                             _g354929_
                                             (##car _g354940_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354932_
                                                     _g354931_
                                                     _g354934_))))
                                   (if _g354938_
                                       (begin
                                         (##set-cdr! _g354938_ '())
                                         (##apply gxc#make-::spine-uses__%
                                                  #f
                                                  _g354926_
                                                  _g354927_
                                                  _g354928_
                                                  _g354929_
                                                  _g354930_
                                                  _g354934_))
                                       (gxc#make-::spine-uses__%
                                        #f
                                        _g354926_
                                        _g354927_
                                        _g354928_
                                        _g354929_
                                        _g354930_)))))
                            ((or (##eq? (##car _g354937_) '#!key)
                                 (##eq? (##car _g354937_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354932_
                                      _g354931_
                                      _g354934_))
                            (else (_g354935_ (##cdr _g354937_) _g354937_))))
                    (##apply gxc#make-::spine-uses__%
                             _g354932_
                             (symbolic-table-ref _g354932_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354932_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354932_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g354932_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g354932_
                              'links:
                              absent-value)
                             (if (##eq? _g354934_ '#!missing-argument)
                                 _g354933_
                                 (##cons _g354934_ _g354933_)))))))
      _g354931_))
  (define gxc#make-::spine-uses
    (lambda _%$%args352944353013%_
      (gxc#make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args352944353013%_)))
  (define gxc#__::spine-uses-locals-set!
    (lambda (_%$obj352913%_ _%locals352914%_)
      (let* ((_%$obj352923%_ _%$obj352913%_)
             (_%locals352928%_ _%locals352914%_))
        (##unchecked-structure-set!
         _%$obj352923%_
         _%locals352928%_
         '4
         '#f
         '#f))))
  (define gxc#::spine-uses-locals-set!
    (lambda (_%$obj352884%_ _%locals352885%_)
      (let* ((_%$obj352898%_
              (let ((_%val352895%_ _%$obj352884%_))
                (if (##structure-direct-instance-of?
                     _%val352895%_
                     'gxc#::spine-uses::t)
                    _%val352895%_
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
                         _%val352895%_))
                      '#!void))))
             (_%locals352903%_
              (let ((_g354835_ _%locals352885%_))
                (if (##structure-direct-instance-of? _g354835_ 'HashTable::t)
                    _g354835_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g354835_))))))
        (gxc#__::spine-uses-locals-set! _%$obj352898%_ _%locals352903%_))))
  (define gxc#__::spine-uses-links-set!
    (lambda (_%$obj352859%_ _%links352860%_)
      (let* ((_%$obj352869%_ _%$obj352859%_) (_%links352874%_ _%links352860%_))
        (##unchecked-structure-set!
         _%$obj352869%_
         _%links352874%_
         '5
         '#f
         '#f))))
  (define gxc#::spine-uses-links-set!
    (lambda (_%$obj352830%_ _%links352831%_)
      (let* ((_%$obj352844%_
              (let ((_%val352841%_ _%$obj352830%_))
                (if (##structure-direct-instance-of?
                     _%val352841%_
                     'gxc#::spine-uses::t)
                    _%val352841%_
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
                         _%val352841%_))
                      '#!void))))
             (_%links352849%_
              (let ((_g354836_ _%links352831%_))
                (if (##structure-direct-instance-of? _g354836_ 'HashTable::t)
                    _g354836_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g354836_))))))
        (gxc#__::spine-uses-links-set! _%$obj352844%_ _%links352849%_))))
  (define gxc#__::spine-uses-record-set!
    (lambda (_%$obj352805%_ _%record352806%_)
      (let* ((_%$obj352815%_ _%$obj352805%_)
             (_%record352820%_ _%record352806%_))
        (##unchecked-structure-set!
         _%$obj352815%_
         _%record352820%_
         '2
         '#f
         '#f))))
  (define gxc#::spine-uses-record-set!
    (lambda (_%$obj352772%_ _%record352774%_)
      (let* ((_%$obj352787%_
              (let ((_%val352784%_ _%$obj352772%_))
                (if (##structure-direct-instance-of?
                     _%val352784%_
                     'gxc#::spine-uses::t)
                    _%val352784%_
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
                         _%val352784%_))
                      '#!void))))
             (_%record352795%_
              (let ((_%val352792%_ _%record352774%_))
                (if (procedure? _%val352792%_)
                    _%val352792%_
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
                         _%val352792%_))
                      '#!void)))))
        (gxc#__::spine-uses-record-set! _%$obj352787%_ _%record352795%_))))
  (define gxc#::spine-uses-bind-methods!
    (let ((__tmp354941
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
      (##fast-call make-atomic-promise __tmp354941)))
  (define gxc#__find-spine-uses__%
    (lambda (_%@@keywords352680%_
             _%$%id352675352681%_
             _%$%record352676352682%_
             _%$%links352677352683%_
             _%stx352684%_)
      (let* ((_%id352686%_
              (if (eq? _%$%id352675352681%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id352675352681%_))
             (_%record352688%_
              (if (eq? _%$%record352676352682%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record352676352682%_))
             (_%links352690%_
              (if (eq? _%$%links352677352683%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links352677352683%_))
             (_%record352702%_ _%record352688%_)
             (_%links352707%_ _%links352690%_))
        (force gxc#::spine-uses-bind-methods!)
        (let* ((_%self352753%_
                (let* ((_%id352717%_ _%id352686%_)
                       (_%record352720%_ _%record352702%_)
                       (_%links352723%_ _%links352707%_)
                       (_%tests352726%_ '())
                       (_%locals352729%_
                        (let () (declare (not safe)) (make-hash-table-eq)))
                       (_%record352736%_
                        (let ((_%val352733%_ _%record352720%_)) _%val352733%_))
                       (_%locals352746%_ _%locals352729%_)
                       (_%links352749%_ _%links352723%_))
                  (gxc#__make-::spine-uses__%
                   '#f
                   _%id352717%_
                   _%record352736%_
                   _%tests352726%_
                   _%locals352746%_
                   _%links352749%_)))
               (__tmp354942
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self352753%_
                     _%stx352684%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp354942
           gxc#current-compile-method
           _%self352753%_)))))
  (define gxc#__find-spine-uses__@
    (letrec ((_g354946_
              (lambda (_g354947_
                       #!optional
                       (_g354949_ '#!missing-argument)
                       #!rest
                       _g354948_)
                (if (##vector? _g354947_)
                    (let _g354950_ ((_g354952_ _g354949_) (_g354953_ #f))
                      (cond ((##not (##pair? _g354952_))
                             (##apply gxc#__find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354949_))
                            ((##keyword? (##car _g354952_))
                             (let _g354951_ ((_g354952_ _g354952_)
                                             (_g354943_ absent-value)
                                             (_g354944_ absent-value)
                                             (_g354945_ absent-value))
                               (if (##pair? _g354952_)
                                   (let ((_g354954_ (##car _g354952_))
                                         (_g354955_ (##cdr _g354952_)))
                                     (cond ((##not (##pair? _g354955_))
                                            (##apply keyword-dispatch
                                                     _g354947_
                                                     _g354946_
                                                     _g354949_))
                                           ((and (##eq? _g354954_ 'id:)
                                                 (##eq? _g354943_
                                                        absent-value))
                                            (_g354951_
                                             (##cdr _g354955_)
                                             (##car _g354955_)
                                             _g354944_
                                             _g354945_))
                                           ((and (##eq? _g354954_ 'record:)
                                                 (##eq? _g354944_
                                                        absent-value))
                                            (_g354951_
                                             (##cdr _g354955_)
                                             _g354943_
                                             (##car _g354955_)
                                             _g354945_))
                                           ((and (##eq? _g354954_ 'links:)
                                                 (##eq? _g354945_
                                                        absent-value))
                                            (_g354951_
                                             (##cdr _g354955_)
                                             _g354943_
                                             _g354944_
                                             (##car _g354955_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354947_
                                                     _g354946_
                                                     _g354949_))))
                                   (if _g354953_
                                       (begin
                                         (##set-cdr! _g354953_ '())
                                         (##apply gxc#__find-spine-uses__%
                                                  #f
                                                  _g354943_
                                                  _g354944_
                                                  _g354945_
                                                  _g354949_))
                                       (gxc#__find-spine-uses__%
                                        #f
                                        _g354943_
                                        _g354944_
                                        _g354945_)))))
                            ((or (##eq? (##car _g354952_) '#!key)
                                 (##eq? (##car _g354952_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354947_
                                      _g354946_
                                      _g354949_))
                            (else (_g354950_ (##cdr _g354952_) _g354952_))))
                    (##apply gxc#__find-spine-uses__%
                             _g354947_
                             (symbolic-table-ref _g354947_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354947_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354947_
                              'links:
                              absent-value)
                             (if (##eq? _g354949_ '#!missing-argument)
                                 _g354948_
                                 (##cons _g354949_ _g354948_)))))))
      _g354946_))
  (define gxc#__find-spine-uses
    (lambda _%$%args352678352768%_
      (gxc#__find-spine-uses__@
       '#(links: id: record:)
       _%$%args352678352768%_)))
  (define gxc#find-spine-uses__%
    (lambda (_%@@keywords352620%_
             _%$%id352615352621%_
             _%$%record352616352622%_
             _%$%links352617352623%_
             _%stx352624%_)
      (let* ((_%id352627%_
              (if (eq? _%$%id352615352621%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id352615352621%_))
             (_%record352629%_
              (if (eq? _%$%record352616352622%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record352616352622%_))
             (_%links352631%_
              (if (eq? _%$%links352617352623%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links352617352623%_))
             (_%record352646%_
              (let ((_%val352643%_ _%record352629%_))
                (if (procedure? _%val352643%_)
                    _%val352643%_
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
                         _%val352643%_))
                      '#!void))))
             (_%links352651%_
              (let ((_g354837_ _%links352631%_))
                (if (##structure-direct-instance-of? _g354837_ 'HashTable::t)
                    _g354837_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g354837_))))))
        (gxc#__find-spine-uses__%
         '#f
         _%id352627%_
         _%record352646%_
         _%links352651%_
         _%stx352624%_))))
  (define gxc#find-spine-uses__@
    (letrec ((_g354959_
              (lambda (_g354960_
                       #!optional
                       (_g354962_ '#!missing-argument)
                       #!rest
                       _g354961_)
                (if (##vector? _g354960_)
                    (let _g354963_ ((_g354965_ _g354962_) (_g354966_ #f))
                      (cond ((##not (##pair? _g354965_))
                             (##apply gxc#find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g354962_))
                            ((##keyword? (##car _g354965_))
                             (let _g354964_ ((_g354965_ _g354965_)
                                             (_g354956_ absent-value)
                                             (_g354957_ absent-value)
                                             (_g354958_ absent-value))
                               (if (##pair? _g354965_)
                                   (let ((_g354967_ (##car _g354965_))
                                         (_g354968_ (##cdr _g354965_)))
                                     (cond ((##not (##pair? _g354968_))
                                            (##apply keyword-dispatch
                                                     _g354960_
                                                     _g354959_
                                                     _g354962_))
                                           ((and (##eq? _g354967_ 'id:)
                                                 (##eq? _g354956_
                                                        absent-value))
                                            (_g354964_
                                             (##cdr _g354968_)
                                             (##car _g354968_)
                                             _g354957_
                                             _g354958_))
                                           ((and (##eq? _g354967_ 'record:)
                                                 (##eq? _g354957_
                                                        absent-value))
                                            (_g354964_
                                             (##cdr _g354968_)
                                             _g354956_
                                             (##car _g354968_)
                                             _g354958_))
                                           ((and (##eq? _g354967_ 'links:)
                                                 (##eq? _g354958_
                                                        absent-value))
                                            (_g354964_
                                             (##cdr _g354968_)
                                             _g354956_
                                             _g354957_
                                             (##car _g354968_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g354960_
                                                     _g354959_
                                                     _g354962_))))
                                   (if _g354966_
                                       (begin
                                         (##set-cdr! _g354966_ '())
                                         (##apply gxc#find-spine-uses__%
                                                  #f
                                                  _g354956_
                                                  _g354957_
                                                  _g354958_
                                                  _g354962_))
                                       (gxc#find-spine-uses__%
                                        #f
                                        _g354956_
                                        _g354957_
                                        _g354958_)))))
                            ((or (##eq? (##car _g354965_) '#!key)
                                 (##eq? (##car _g354965_) '#!rest))
                             (##apply keyword-dispatch
                                      _g354960_
                                      _g354959_
                                      _g354962_))
                            (else (_g354963_ (##cdr _g354965_) _g354965_))))
                    (##apply gxc#find-spine-uses__%
                             _g354960_
                             (symbolic-table-ref _g354960_ 'id: absent-value)
                             (symbolic-table-ref
                              _g354960_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g354960_
                              'links:
                              absent-value)
                             (if (##eq? _g354962_ '#!missing-argument)
                                 _g354961_
                                 (##cons _g354962_ _g354961_)))))))
      _g354959_))
  (define gxc#find-spine-uses
    (lambda _%$%args352618352671%_
      (gxc#find-spine-uses__@ '#(links: id: record:) _%$%args352618352671%_)))
  (define gxc#__spine-use-let%
    (lambda (_%self352047%_ _%expr352048%_)
      (let ((_%self352057%_ _%self352047%_))
        (let* ((_%$%g352069352103%_
                (lambda (_%$%g352070352100%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g352070352100%_))))
               (_%$%g352068352611%_
                (lambda (_%$%g352070352106%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g352070352106%_))
                      (let ((_%$%e352073352108%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g352070352106%_))))
                        (let ((_%$%hd352074352111%_
                               (##car _%$%e352073352108%_))
                              (_%$%tl352075352113%_
                               (##cdr _%$%e352073352108%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352075352113%_))
                              (let ((_%$%e352076352116%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352075352113%_))))
                                (let ((_%$%hd352077352119%_
                                       (##car _%$%e352076352116%_))
                                      (_%$%tl352078352121%_
                                       (##cdr _%$%e352076352116%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd352077352119%_))
                                      (let ((_g354969_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%hd352077352119%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target352079352124%_
                                                 (##values-ref _g354969_ 0))
                                                (_%$%tl352081352126%_
                                                 (##values-ref _g354969_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl352081352126%_))
                                                (letrec ((_%$%loop352082352129%_
                                                          (lambda (_%$%hd352080352132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rhs352086352134%_
                           _%$%hd352087352135%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd352080352132%_))
                        (let ((_%$%e352083352137%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd352080352132%_))))
                          (let ((_%$%lp-hd352084352140%_
                                 (##car _%$%e352083352137%_))
                                (_%$%lp-tl352085352142%_
                                 (##cdr _%$%e352083352137%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%lp-hd352084352140%_))
                                (let ((_%$%e352090352145%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%lp-hd352084352140%_))))
                                  (let ((_%$%hd352091352148%_
                                         (##car _%$%e352090352145%_))
                                        (_%$%tl352092352150%_
                                         (##cdr _%$%e352090352145%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl352092352150%_))
                                        (let ((_%$%e352093352153%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl352092352150%_))))
                                          (let ((_%$%hd352094352156%_
                                                 (##car _%$%e352093352153%_))
                                                (_%$%tl352095352158%_
                                                 (##cdr _%$%e352093352153%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl352095352158%_))
                                                (let ((__tmp354971
                                                       (cons _%$%hd352094352156%_
                                                             _%$%rhs352086352134%_))
                                                      (__tmp354970
                                                       (cons _%$%hd352091352148%_
                                                             _%$%hd352087352135%_)))
                                                  (declare (not safe))
                                                  (_%$%loop352082352129%_
                                                   _%$%lp-tl352085352142%_
                                                   __tmp354971
                                                   __tmp354970))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g352069352103%_
                                                   _%$%g352070352106%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g352069352103%_
                                           _%$%g352070352106%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g352069352103%_ _%$%g352070352106%_)))))
                        (let ((_%$%rhs352088352161%_
                               (reverse _%$%rhs352086352134%_))
                              (_%$%hd352089352162%_
                               (reverse _%$%hd352087352135%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352078352121%_))
                              (let ((_%$%e352096352164%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352078352121%_))))
                                (let ((_%$%hd352097352167%_
                                       (##car _%$%e352096352164%_))
                                      (_%$%tl352098352169%_
                                       (##cdr _%$%e352096352164%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl352098352169%_))
                                      (for-each
                                       (lambda (_%hd352192%_ _%rhs352193%_)
                                         (let* ((_%__stx353842353843%_
                                                 _%hd352192%_)
                                                (_%$%g352197352215%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%__stx353842353843%_)))))
                                           (let ((_%__kont353844353845%_
                                                  (lambda (_%$%g352199352371%_)
                                                    (if (and (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%g352199352371%_))
                                                             (not (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             gxc#mutable-binding?
                             _%$%g352199352371%_))))
                (let* ((_%__stx353808353809%_ _%rhs352193%_)
                       (_%$%g352381352406%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx353808353809%_)))))
                  (let ((_%__kont353810353811%_
                         (lambda (_%$%g352383352514%_)
                           (let* ((_%h352544%_
                                   (##unchecked-structure-ref
                                    _%self352057%_
                                    '4
                                    '#f
                                    '#f))
                                  (_%key352547%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g352199352371%_)))
                                  (_%value352557%_
                                   (map gxc#compile-resolve-identifier
                                        (let ((__tmp354972
                                               (lambda (_%$%g352549352552%_
                                                        _%$%g352550352554%_)
                                                 (cons _%$%g352549352552%_
                                                       _%$%g352550352554%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp354972
                                           '()
                                           _%$%g352383352514%_))))
                                  (_%key352579%_
                                   (let ((_%owner352571%_ _%h352544%_)
                                         (_%candidate352573%_ _%key352547%_))
                                     _%candidate352573%_))
                                  (_%value352589%_
                                   (let ((_%owner352581%_ _%h352544%_)
                                         (_%candidate352583%_ _%value352557%_))
                                     _%candidate352583%_)))
                             (##fast-call
                              __hash-put!
                              _%h352544%_
                              _%key352579%_
                              _%value352589%_))))
                        (_%__kont353814353815%_
                         (lambda ()
                           (let* ((_%h352423%_
                                   (##unchecked-structure-ref
                                    _%self352057%_
                                    '5
                                    '#f
                                    '#f))
                                  (_%key352426%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g352199352371%_)))
                                  (_%value352429%_ (cons _%rhs352193%_ '()))
                                  (_%key352451%_
                                   (let ((_%owner352443%_ _%h352423%_)
                                         (_%candidate352445%_ _%key352426%_))
                                     _%candidate352445%_))
                                  (_%value352461%_
                                   (let ((_%owner352453%_ _%h352423%_)
                                         (_%candidate352455%_ _%value352429%_))
                                     _%candidate352455%_)))
                             (##fast-call
                              __hash-put!
                              _%h352423%_
                              _%key352451%_
                              _%value352461%_)))))
                    (let ((_%__match353839353840%_
                           (lambda (_%$%e352384352468%_
                                    _%$%hd352385352471%_
                                    _%$%tl352386352473%_
                                    _%$%e352387352476%_
                                    _%$%hd352388352479%_
                                    _%$%tl352389352481%_
                                    _%__splice353812353813%_
                                    _%$%target352390352484%_
                                    _%$%tl352392352486%_)
                             (letrec ((_%$%loop352393352489%_
                                       (lambda (_%$%hd352391352492%_
                                                _%$%formal352397352494%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd352391352492%_))
                                             (let ((_%$%e352394352496%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd352391352492%_))))
                                               (let ((_%$%lp-tl352396352501%_
                                                      (##cdr _%$%e352394352496%_))
                                                     (_%$%lp-hd352395352499%_
                                                      (##car _%$%e352394352496%_)))
                                                 (let ((__tmp354973
                                                        (cons _%$%lp-hd352395352499%_
                                                              _%$%formal352397352494%_)))
                                                   (declare (not safe))
                                                   (_%$%loop352393352489%_
                                                    _%$%lp-tl352396352501%_
                                                    __tmp354973))))
                                             (let ((_%$%formal352398352504%_
                                                    (reverse _%$%formal352397352494%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl352389352481%_))
                                                   (let ((_%$%e352399352506%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl352389352481%_))))
                                                     (let ((_%$%tl352401352511%_
                                                            (##cdr _%$%e352399352506%_))
                                                           (_%$%hd352400352509%_
                                                            (##car _%$%e352399352506%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl352401352511%_))
                                                           (let ((_%$%g352383352514%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%formal352398352504%_))
                     (if (let ((__tmp354974
                                (let ((__tmp354975
                                       (lambda (_%$%g352530352533%_
                                                _%$%g352531352535%_)
                                         (cons _%$%g352530352533%_
                                               _%$%g352531352535%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp354975
                                   '()
                                   _%$%g352383352514%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp354974))
                         (let ()
                           (declare (not safe))
                           (_%__kont353810353811%_ _%$%g352383352514%_))
                         (let ()
                           (declare (not safe))
                           (_%__kont353814353815%_))))
                   (let () (declare (not safe)) (_%__kont353814353815%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont353814353815%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop352393352489%_
                                  _%$%target352390352484%_
                                  '()))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx353808353809%_))
                          (let ((_%$%e352384352468%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx353808353809%_))))
                            (let ((_%$%tl352386352473%_
                                   (##cdr _%$%e352384352468%_))
                                  (_%$%hd352385352471%_
                                   (##car _%$%e352384352468%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd352385352471%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#lambda
                                         _%$%hd352385352471%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl352386352473%_))
                                          (let ((_%$%e352387352476%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl352386352473%_))))
                                            (let ((_%$%tl352389352481%_
                                                   (##cdr _%$%e352387352476%_))
                                                  (_%$%hd352388352479%_
                                                   (##car _%$%e352387352476%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd352388352479%_))
                                                  (let ((_%__splice353812353813%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd352388352479%_
                                                            '0))))
                                                    (let ((_%$%tl352392352486%_
                                                           (##vector-ref
                                                            _%__splice353812353813%_
                                                            '1))
                                                          (_%$%target352390352484%_
                                                           (##vector-ref
                                                            _%__splice353812353813%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl352392352486%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match353839353840%_
                                                             _%$%e352384352468%_
                                                             _%$%hd352385352471%_
                                                             _%$%tl352386352473%_
                                                             _%$%e352387352476%_
                                                             _%$%hd352388352479%_
                                                             _%$%tl352389352481%_
                                                             _%__splice353812353813%_
                                                             _%$%target352390352484%_
                                                             _%$%tl352392352486%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont353814353815%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont353814353815%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont353814353815%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont353814353815%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont353814353815%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont353814353815%_))))))
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont353846353847%_
                                                  (lambda (_%$%g352203352243%_
                                                           _%$%g352204352244%_)
                                                    (let ((__tmp354977
                                                           (lambda (_%id352259%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg352260%_)
                     (let* ((_%h352269%_
                             (##unchecked-structure-ref
                              _%self352057%_
                              '5
                              '#f
                              '#f))
                            (_%key352272%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id352259%_)))
                            (_%value352275%_ (cons _%arg352260%_ '()))
                            (_%key352297%_
                             (let ((_%owner352289%_ _%h352269%_)
                                   (_%candidate352291%_ _%key352272%_))
                               _%candidate352291%_))
                            (_%value352307%_
                             (let ((_%owner352299%_ _%h352269%_)
                                   (_%candidate352301%_ _%value352275%_))
                               _%candidate352301%_)))
                       (##fast-call
                        __hash-put!
                        _%h352269%_
                        _%key352297%_
                        _%value352307%_))))
                  (__tmp354976
                   (lambda (_%id352309%_ _%type352310%_)
                     (let* ((_%h352318%_
                             (##unchecked-structure-ref
                              _%self352057%_
                              '5
                              '#f
                              '#f))
                            (_%key352321%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id352309%_)))
                            (_%value352324%_ _%type352310%_)
                            (_%key352346%_
                             (let ((_%owner352338%_ _%h352318%_)
                                   (_%candidate352340%_ _%key352321%_))
                               _%candidate352340%_))
                            (_%value352356%_
                             (let ((_%owner352348%_ _%h352318%_)
                                   (_%candidate352350%_ _%value352324%_))
                               _%candidate352350%_)))
                       (##fast-call
                        __hash-put!
                        _%h352318%_
                        _%key352346%_
                        _%value352356%_)))))
              (##fast-call
               gxc#for-each-values-input
               _%hd352192%_
               _%rhs352193%_
               __tmp354977
               __tmp354976))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont353848353849%_
                                                  (lambda () '#!void)))
                                             (let ((_%__match353863353864%_
                                                    (lambda (_%$%e352205352227%_
                                                             _%$%hd352206352230%_
                                                             _%$%tl352207352232%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl352207352232%_))
                                                          (let ((_%$%e352208352235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl352207352232%_))))
                    (let ((_%$%tl352210352240%_ (##cdr _%$%e352208352235%_))
                          (_%$%hd352209352238%_ (##car _%$%e352208352235%_)))
                      (let ()
                        (declare (not safe))
                        (_%__kont353846353847%_
                         _%$%hd352209352238%_
                         _%$%hd352206352230%_))))
                  '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%__stx353842353843%_))
                                                   (let ((_%$%e352200352363%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%__stx353842353843%_))))
                                                     (let ((_%$%tl352202352368%_
                                                            (##cdr _%$%e352200352363%_))
                                                           (_%$%hd352201352366%_
                                                            (##car _%$%e352200352363%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl352202352368%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont353844353845%_
                                                              _%$%hd352201352366%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__match353863353864%_
                                                              _%$%e352200352363%_
                                                              _%$%hd352201352366%_
                                                              _%$%tl352202352368%_)))))
                                                   '#!void)))))
                                       (let ((__tmp354978
                                              (lambda (_%$%g352596352599%_
                                                       _%$%g352597352601%_)
                                                (cons _%$%g352596352599%_
                                                      _%$%g352597352601%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp354978
                                          '()
                                          _%$%hd352089352162%_))
                                       (let ((__tmp354979
                                              (lambda (_%$%g352603352606%_
                                                       _%$%g352604352608%_)
                                                (cons _%$%g352603352606%_
                                                      _%$%g352604352608%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp354979
                                          '()
                                          _%$%rhs352088352161%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352069352103%_
                                         _%$%g352070352106%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352069352103%_
                                 _%$%g352070352106%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop352082352129%_
                                                     _%$%target352079352124%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g352069352103%_
                                                   _%$%g352070352106%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352069352103%_
                                         _%$%g352070352106%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352069352103%_ _%$%g352070352106%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g352069352103%_ _%$%g352070352106%_))))))
          (declare (not safe))
          (_%$%g352068352611%_ _%expr352048%_))
        (let ()
          (##fast-call gxc#find-let-values% _%self352057%_ _%expr352048%_)))))
  (define gxc#spine-use-let%
    (lambda (_%self352025%_ _%expr352026%_)
      (let ((_%self352035%_ _%self352025%_))
        (gxc#__spine-use-let% _%self352035%_ _%expr352026%_))))
  (define gxc#__spine-use-ref%
    (lambda (_%self351851%_ _%expr351852%_)
      (let ((_%self351861%_ _%self351851%_))
        (let* ((_%$%g351873351886%_
                (lambda (_%$%g351874351883%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g351874351883%_))))
               (_%$%g351872352008%_
                (lambda (_%$%g351874351889%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g351874351889%_))
                      (let ((_%$%e351876351891%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g351874351889%_))))
                        (let ((_%$%hd351877351894%_
                               (##car _%$%e351876351891%_))
                              (_%$%tl351878351896%_
                               (##cdr _%$%e351876351891%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl351878351896%_))
                              (let ((_%$%e351879351899%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl351878351896%_))))
                                (let ((_%$%hd351880351902%_
                                       (##car _%$%e351879351899%_))
                                      (_%$%tl351881351904%_
                                       (##cdr _%$%e351879351899%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl351881351904%_))
                                      (let ((_%$%formals351918351952%_
                                             (let* ((_%h351926%_
                                                     (##unchecked-structure-ref
                                                      _%self351861%_
                                                      '4
                                                      '#f
                                                      '#f))
                                                    (_%key351929%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-resolve-identifier
                                                        _%$%hd351880351902%_)))
                                                    (_%key351950%_
                                                     (let ((_%owner351942%_
                                                            _%h351926%_)
                                                           (_%candidate351944%_
                                                            _%key351929%_))
                                                       _%candidate351944%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h351926%_
                                                _%key351950%_))))
                                        (if _%$%formals351918351952%_
                                            (let ((_%formals351955%_
                                                   _%$%formals351918351952%_))
                                              (for-each
                                               (lambda (_%$%g351957351959%_)
                                                 (let* ((_%h351968%_
                                                         (##unchecked-structure-ref
                                                          _%self351861%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%key351971%_
                                                         _%$%g351957351959%_)
                                                        (_%value351974%_
                                                         (cons '#f '()))
                                                        (_%key351996%_
                                                         (let ((_%owner351988%_
                                                                _%h351968%_)
                                                               (_%candidate351990%_
                                                                _%key351971%_))
                                                           _%candidate351990%_))
                                                        (_%value352006%_
                                                         (let ((_%owner351998%_
                                                                _%h351968%_)
                                                               (_%candidate352000%_
                                                                _%value351974%_))
                                                           _%candidate352000%_)))
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h351968%_
                                                    _%key351996%_
                                                    _%value352006%_)))
                                               _%formals351955%_))
                                            '#f))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g351873351886%_
                                         _%$%g351874351889%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g351873351886%_ _%$%g351874351889%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g351873351886%_ _%$%g351874351889%_))))))
          (declare (not safe))
          (_%$%g351872352008%_ _%expr351852%_))
        (let* ((_%self352011%_ _%self351861%_)
               (_%stx352014%_ _%expr351852%_)
               (_%self352018%_ _%self352011%_))
          (gxc#__loop-use-ref% _%self352018%_ _%stx352014%_)))))
  (define gxc#spine-use-ref%
    (lambda (_%self351829%_ _%expr351830%_)
      (let ((_%self351839%_ _%self351829%_))
        (gxc#__spine-use-ref% _%self351839%_ _%expr351830%_))))
  (define gxc#__spine-use-call%
    (lambda (_%self351583%_ _%expr351584%_)
      (let* ((_%self351593%_ _%self351583%_)
             (_%__stx353872353873%_ _%expr351584%_)
             (_%$%g351606351626%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx353872353873%_)))))
        (let ((_%__kont353874353875%_
               (lambda (_%$%g351608351689%_ _%$%g351609351690%_)
                 (let ((_%formals351738%_
                        (let* ((_%h351712%_
                                (##unchecked-structure-ref
                                 _%self351593%_
                                 '4
                                 '#f
                                 '#f))
                               (_%key351715%_
                                (let ()
                                  (##fast-call
                                   gxc#compile-resolve-identifier
                                   _%$%g351609351690%_)))
                               (_%key351736%_
                                (let ((_%owner351728%_ _%h351712%_)
                                      (_%candidate351730%_ _%key351715%_))
                                  _%candidate351730%_)))
                          (##fast-call __hash-get _%h351712%_ _%key351736%_))))
                   (if (and _%formals351738%_
                            (##fx= (length _%formals351738%_)
                                   (length _%$%g351608351689%_)))
                       (begin
                         (for-each
                          (lambda (_%formal351741%_ _%arg351742%_)
                            (let* ((_%h351752%_
                                    (##unchecked-structure-ref
                                     _%self351593%_
                                     '5
                                     '#f
                                     '#f))
                                   (_%key351755%_ _%formal351741%_)
                                   (_%update351762%_
                                    (lambda (_%$%g351757351759%_)
                                      (cons _%arg351742%_
                                            _%$%g351757351759%_)))
                                   (_%default351765%_ '())
                                   (_%key351790%_
                                    (let ((_%owner351782%_ _%h351752%_)
                                          (_%candidate351784%_ _%key351755%_))
                                      _%candidate351784%_))
                                   (_%update351806%_
                                    (let ((_%owner351792%_ _%h351752%_)
                                          (_%candidate351794%_
                                           _%update351762%_))
                                      _%candidate351794%_)))
                              (##fast-call
                               __hash-update!__case1
                               _%h351752%_
                               _%key351790%_
                               _%update351806%_
                               _%default351765%_)))
                          _%formals351738%_
                          _%$%g351608351689%_)
                         (let ((__tmp354980
                                (lambda (_%$%g351807351809%_)
                                  (let ()
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self351593%_
                                     _%$%g351807351809%_)))))
                           (##fast-call
                            ormap__0
                            __tmp354980
                            _%$%g351608351689%_)))
                       (let* ((_%self351812%_ _%self351593%_)
                              (_%stx351815%_ _%expr351584%_)
                              (_%self351819%_ _%self351812%_))
                         (gxc#__loop-use-call%
                          _%self351819%_
                          _%stx351815%_))))))
              (_%__kont353876353877%_
               (lambda ()
                 (let* ((_%self351633%_ _%self351593%_)
                        (_%stx351636%_ _%expr351584%_)
                        (_%self351640%_ _%self351633%_))
                   (gxc#__loop-use-call% _%self351640%_ _%stx351636%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx353872353873%_))
              (let ((_%$%e351610351657%_
                     (let () (##fast-call gx#stx-e _%__stx353872353873%_))))
                (let ((_%$%tl351612351662%_ (##cdr _%$%e351610351657%_))
                      (_%$%hd351611351660%_ (##car _%$%e351610351657%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl351612351662%_))
                      (let ((_%$%e351613351665%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl351612351662%_))))
                        (let ((_%$%tl351615351670%_
                               (##cdr _%$%e351613351665%_))
                              (_%$%hd351614351668%_
                               (##car _%$%e351613351665%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd351614351668%_))
                              (let ((_%$%e351616351673%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd351614351668%_))))
                                (let ((_%$%tl351618351678%_
                                       (##cdr _%$%e351616351673%_))
                                      (_%$%hd351617351676%_
                                       (##car _%$%e351616351673%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd351617351676%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd351617351676%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl351618351678%_))
                                              (let ((_%$%e351619351681%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl351618351678%_))))
                                                (let ((_%$%tl351621351686%_
                                                       (##cdr _%$%e351619351681%_))
                                                      (_%$%hd351620351684%_
                                                       (##car _%$%e351619351681%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl351621351686%_))
                                                      (_%__kont353874353875%_
                                                       _%$%tl351615351670%_
                                                       _%$%hd351620351684%_)
                                                      (_%__kont353876353877%_))))
                                              (_%__kont353876353877%_))
                                          (_%__kont353876353877%_))
                                      (_%__kont353876353877%_))))
                              (_%__kont353876353877%_))))
                      (_%__kont353876353877%_))))
              (_%__kont353876353877%_))))))
  (define gxc#spine-use-call%
    (lambda (_%self351561%_ _%expr351562%_)
      (let ((_%self351571%_ _%self351561%_))
        (gxc#__spine-use-call% _%self351571%_ _%expr351562%_))))
  (define gxc#loop-spine-inputs
    (lambda (_%expr350850%_
             _%seed-type350851%_
             _%operator350852%_
             _%matches?350853%_)
      (letrec* ((_%edges350855%_ '())
                (_%record350858%_
                 (lambda (_%args351558%_ _%_351559%_)
                   (set! _%edges350855%_
                         (cons _%args351558%_ _%edges350855%_))))
                (_%origin350859%_
                 (lambda (_%links351266%_
                          _%expr351267%_
                          _%binding351268%_
                          _%type351269%_
                          _%seen351270%_)
                   (let* ((_%__stx353910353911%_ _%expr351267%_)
                          (_%$%g351275351319%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx353910353911%_)))))
                     (let ((_%__kont353912353913%_
                            (lambda (_%$%g351277351491%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g351277351491%_))
                                  '#f
                                  (let ((_%source351502%_
                                         (let ()
                                           (##fast-call
                                            gxc#compile-resolve-identifier
                                            _%$%g351277351491%_))))
                                    (if (eq? _%source351502%_
                                             _%binding351268%_)
                                        _%type351269%_
                                        (if (memq _%source351502%_
                                                  _%seen351270%_)
                                            '#f
                                            (if (and _%source351502%_
                                                     (let ((__tmp354981
                                                            (or (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%source351502%_
                         '4
                         '#f
                         '#f)
                        '())))
               (##fast-call pgetq__0 'volatile: __tmp354981)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f
                                                (let ((_%$e351543%_
                                                       (let* ((_%h351517%_
                                                               _%links351266%_)
                                                              (_%key351520%_
                                                               _%source351502%_))
                                                         (if (##structure-instance-of?
                                                              _%h351517%_
                                                              'Table::template::t)
                                                             (let ((_%key351541%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((_%owner351533%_ _%h351517%_)
                                  (_%candidate351535%_ _%key351520%_))
                              ((let* ((_%obj351538%_ _%owner351533%_)
                                      (__method354838
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%obj351538%_
                                          '|[:0:]#Table::check-argument-0|))))
                                 (if __method354838
                                     (let ()
                                       (declare (not safe))
                                       (__method354838 _%obj351538%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (error '"Missing method"
                                                _%obj351538%_
                                                '|[:0:]#Table::check-argument-0|))
                                       '#!void)))
                               _%candidate351535%_))))
                       (##fast-call __hash-get _%h351517%_ _%key351541%_))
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
                          _%h351517%_))
                       '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if _%$e351543%_
                                                      (let ((_%inputs351546%_
                                                             _%$e351543%_))
                                                        (if (##structure-instance-of?
                                                             _%inputs351546%_
                                                             'gxc#!application::t)
                                                            _%inputs351546%_
                                                            (if (null? (cdr _%inputs351546%_))
                                                                (if (car _%inputs351546%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((__tmp354983 (car _%inputs351546%_))
                                  (__tmp354982
                                   (cons _%source351502%_ _%seen351270%_)))
                              (declare (not safe))
                              (_%origin350859%_
                               _%links351266%_
                               __tmp354983
                               _%binding351268%_
                               _%type351269%_
                               __tmp354982))
                            '#f)
                        (if (let ((__tmp354984
                                   (lambda (_%arg351550%_)
                                     (and _%arg351550%_
                                          (_%matches?350853%_
                                           _%arg351550%_
                                           (let ((__tmp354985
                                                  (cons _%source351502%_
                                                        _%seen351270%_)))
                                             (declare (not safe))
                                             (_%origin350859%_
                                              _%links351266%_
                                              _%arg351550%_
                                              _%binding351268%_
                                              _%type351269%_
                                              __tmp354985))
                                           _%type351269%_)))))
                              (##fast-call
                               andmap__0
                               __tmp354984
                               _%inputs351546%_))
                            _%type351269%_
                            '#f))))
              '#f)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont353914353915%_
                            (lambda (_%$%g351284351432%_ _%$%g351285351433%_)
                              (let ((_%$%name351450351452%_
                                     (_%operator350852%_ _%$%g351285351433%_)))
                                (if _%$%name351450351452%_
                                    (let* ((_%name351454%_
                                            _%$%name351450351452%_)
                                           (_%$%decl351455351457%_
                                            (let ()
                                              (##fast-call
                                               gxc#structural-rule
                                               _%name351454%_
                                               'project-path))))
                                      (if _%$%decl351455351457%_
                                          (let* ((_%decl351459%_
                                                  _%$%decl351455351457%_)
                                                 (_%$%source351460351462%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%origin350859%_
                                                     _%links351266%_
                                                     _%$%g351284351432%_
                                                     _%binding351268%_
                                                     _%type351269%_
                                                     _%seen351270%_))))
                                            (if _%$%source351460351462%_
                                                (let* ((_%source351464%_
                                                        _%$%source351460351462%_)
                                                       (__tmp354986
                                                        (lambda (_%result351467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%_351468%_)
                  _%result351467%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#project-path
                                                   _%$%g351285351433%_
                                                   _%decl351459%_
                                                   _%source351464%_
                                                   __tmp354986))
                                                '#f))
                                          '#f))
                                    '#f))))
                           (_%__kont353916353917%_
                            (lambda (_%$%g351301351363%_ _%$%g351302351364%_)
                              (let ((__tmp354987
                                     (lambda (_%field351382%_)
                                       (let ((_%$e351384%_
                                              (let ()
                                                (declare (not safe))
                                                (_%origin350859%_
                                                 _%links351266%_
                                                 _%field351382%_
                                                 _%binding351268%_
                                                 _%type351269%_
                                                 _%seen351270%_))))
                                         (if _%$e351384%_
                                             _%$e351384%_
                                             (let ((__tmp354988
                                                    (let ()
                                                      (##fast-call
                                                       gxc#apply-basic-expression-type
                                                       _%field351382%_))))
                                               (##fast-call
                                                gxc#without-structure
                                                __tmp354988)))))))
                                (##fast-call
                                 gxc#fresh-product-type__%
                                 _%$%g351302351364%_
                                 _%$%g351301351363%_
                                 __tmp354987))))
                           (_%__kont353918353919%_ (lambda () '#f)))
                       (let ((_%__match353945353946%_
                              (lambda (_%$%e351286351392%_
                                       _%$%hd351287351395%_
                                       _%$%tl351288351397%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd351287351395%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl351288351397%_))
                                        (let ((_%$%e351289351400%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl351288351397%_))))
                                          (let ((_%$%tl351291351405%_
                                                 (##cdr _%$%e351289351400%_))
                                                (_%$%hd351290351403%_
                                                 (##car _%$%e351289351400%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd351290351403%_))
                                                (let ((_%$%e351292351408%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd351290351403%_))))
                                                  (let ((_%$%tl351294351413%_
                                                         (##cdr _%$%e351292351408%_))
                                                        (_%$%hd351293351411%_
                                                         (##car _%$%e351292351408%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd351293351411%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd351293351411%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl351294351413%_))
                        (let ((_%$%e351295351416%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl351294351413%_))))
                          (let ((_%$%tl351297351421%_
                                 (##cdr _%$%e351295351416%_))
                                (_%$%hd351296351419%_
                                 (##car _%$%e351295351416%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl351297351421%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl351291351405%_))
                                    (let ((_%$%e351298351424%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl351291351405%_))))
                                      (let ((_%$%tl351300351429%_
                                             (##cdr _%$%e351298351424%_))
                                            (_%$%hd351299351427%_
                                             (##car _%$%e351298351424%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl351300351429%_))
                                            (_%__kont353914353915%_
                                             _%$%hd351299351427%_
                                             _%$%hd351296351419%_)
                                            (_%__kont353916353917%_
                                             _%$%tl351291351405%_
                                             _%$%hd351296351419%_))))
                                    (_%__kont353916353917%_
                                     _%$%tl351291351405%_
                                     _%$%hd351296351419%_))
                                (_%__kont353918353919%_))))
                        (_%__kont353918353919%_))
                    (_%__kont353918353919%_))
                (_%__kont353918353919%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont353918353919%_))))
                                        (_%__kont353918353919%_))
                                    (_%__kont353918353919%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx353910353911%_))
                             (let ((_%$%e351278351475%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx353910353911%_))))
                               (let ((_%$%tl351280351480%_
                                      (##cdr _%$%e351278351475%_))
                                     (_%$%hd351279351478%_
                                      (##car _%$%e351278351475%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd351279351478%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd351279351478%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl351280351480%_))
                                             (let ((_%$%e351281351483%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl351280351480%_))))
                                               (let ((_%$%tl351283351488%_
                                                      (##cdr _%$%e351281351483%_))
                                                     (_%$%hd351282351486%_
                                                      (##car _%$%e351281351483%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl351283351488%_))
                                                     (_%__kont353912353913%_
                                                      _%$%hd351282351486%_)
                                                     (_%__kont353918353919%_))))
                                             (_%__kont353918353919%_))
                                         (_%__match353945353946%_
                                          _%$%e351278351475%_
                                          _%$%hd351279351478%_
                                          _%$%tl351280351480%_))
                                     (_%__kont353918353919%_))))
                             (_%__kont353918353919%_))))))))
        (let* ((_%__stx354016354017%_ _%expr350850%_)
               (_%$%g350862350933%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx354016354017%_)))))
          (let ((_%__kont354018354019%_
                 (lambda (_%$%g350864351101%_
                          _%$%g350865351102%_
                          _%$%g350866351103%_
                          _%$%g350867351104%_
                          _%$%g350868351105%_)
                   (let ((_%arity351181%_
                          (length (let ((__tmp354989
                                         (lambda (_%$%g351166351169%_
                                                  _%$%g351167351171%_)
                                           (cons _%$%g351166351169%_
                                                 _%$%g351167351171%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp354989
                                     '()
                                     _%$%g350867351104%_))))
                         (_%types351182%_
                          (map _%seed-type350851%_
                               (let ((__tmp354990
                                      (lambda (_%$%g351173351176%_
                                               _%$%g351174351178%_)
                                        (cons _%$%g351173351176%_
                                              _%$%g351174351178%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp354990
                                  '()
                                  _%$%g350864351101%_)))))
                     (let ((_%$%_351183351185%_
                            (let ()
                              (##fast-call
                               ormap__0
                               identity
                               _%types351182%_))))
                       (if _%$%_351183351185%_
                           (let* ((_%_351187%_ _%$%_351183351185%_)
                                  (_%$%links351188351190%_
                                   (let ()
                                     (declare (not safe))
                                     (make-hash-table-eq))))
                             (if _%$%links351188351190%_
                                 (let* ((_%links351192%_
                                         _%$%links351188351190%_)
                                        (_%$%_351193351229%_
                                         (not (let* ((_%stx351195%_
                                                      _%$%g350866351103%_)
                                                     (_%id351198%_
                                                      _%$%g350868351105%_)
                                                     (_%record351201%_
                                                      _%record350858%_)
                                                     (_%links351204%_
                                                      _%links351192%_)
                                                     (_%record351211%_
                                                      (let ((_%val351208%_
                                                             _%record351201%_))
                                                        _%val351208%_))
                                                     (_%links351225%_
                                                      _%links351204%_))
                                                (gxc#__find-spine-uses__%
                                                 '#f
                                                 _%id351198%_
                                                 _%record351211%_
                                                 _%links351225%_
                                                 _%stx351195%_)))))
                                   (if _%$%_351193351229%_
                                       (let* ((_%_351231%_ _%$%_351193351229%_)
                                              (_%$%_351232351236%_
                                               (let ((__tmp354991
                                                      (lambda (_%args351234%_)
                                                        (##fx= _%arity351181%_
                                                               (length _%args351234%_)))))
                                                 (##fast-call
                                                  andmap__0
                                                  __tmp354991
                                                  _%edges350855%_))))
                                         (if _%$%_351232351236%_
                                             (let ((_%_351238%_
                                                    _%$%_351232351236%_))
                                               (let ((__tmp354995
                                                      (lambda (_%formal351241%_
                                                               _%type351242%_
                                                               _%i351243%_)
                                                        (if _%type351242%_
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#identifier? _%formal351241%_))
                        (if (let ()
                              (##fast-call
                               gxc#mutable-binding?
                               _%formal351241%_))
                            '#f
                            (let ((_%binding351245%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%formal351241%_))))
                              (if (let ((__tmp354996
                                         (lambda (_%args351254%_)
                                           (_%matches?350853%_
                                            _%expr350850%_
                                            (let ((__tmp354997
                                                   (list-ref
                                                    _%args351254%_
                                                    _%i351243%_)))
                                              (declare (not safe))
                                              (_%origin350859%_
                                               _%links351192%_
                                               __tmp354997
                                               _%binding351245%_
                                               _%type351242%_
                                               '()))
                                            _%type351242%_))))
                                    (##fast-call
                                     andmap__0
                                     __tmp354996
                                     _%edges350855%_))
                                  (##structure
                                   gxc#inference-proof::t
                                   (cons 'product-shape
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal351241%_))
                                               (cons _%type351242%_ '())))
                                   _%expr350850%_
                                   '())
                                  '#f)))
                        '#f)
                    '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp354993
                                                      (let ((__tmp354994
                                                             (lambda (_%$%g351255351258%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g351256351260%_)
                       (cons _%$%g351255351258%_ _%$%g351256351260%_))))
                (##fast-call foldr__0 __tmp354994 '() _%$%g350867351104%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp354992
                                                      (##iota _%arity351181%_)))
                                                 (declare (not safe))
                                                 (filter-map__2
                                                  __tmp354995
                                                  __tmp354993
                                                  _%types351182%_
                                                  __tmp354992)))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
                (_%__kont354024354025%_ (lambda () '#f)))
            (let ((_%__match354107354108%_
                   (lambda (_%$%e350869350945%_
                            _%$%hd350870350948%_
                            _%$%tl350871350950%_
                            _%$%e350872350953%_
                            _%$%hd350873350956%_
                            _%$%tl350874350958%_
                            _%$%e350875350961%_
                            _%$%hd350876350964%_
                            _%$%tl350877350966%_
                            _%$%e350878350969%_
                            _%$%hd350879350972%_
                            _%$%tl350880350974%_
                            _%$%e350881350977%_
                            _%$%hd350882350980%_
                            _%$%tl350883350982%_
                            _%$%e350884350985%_
                            _%$%hd350885350988%_
                            _%$%tl350886350990%_
                            _%$%e350887350993%_
                            _%$%hd350888350996%_
                            _%$%tl350889350998%_
                            _%$%e350890351001%_
                            _%$%hd350891351004%_
                            _%$%tl350892351006%_
                            _%$%e350893351009%_
                            _%$%hd350894351012%_
                            _%$%tl350895351014%_
                            _%$%e350896351017%_
                            _%$%hd350897351020%_
                            _%$%tl350898351022%_
                            _%__splice354020354021%_
                            _%$%target350899351025%_
                            _%$%tl350901351027%_)
                     (letrec ((_%$%loop350902351030%_
                               (lambda (_%$%hd350900351033%_
                                        _%$%formal350906351035%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd350900351033%_))
                                     (let ((_%$%e350903351037%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd350900351033%_))))
                                       (let ((_%$%lp-tl350905351042%_
                                              (##cdr _%$%e350903351037%_))
                                             (_%$%lp-hd350904351040%_
                                              (##car _%$%e350903351037%_)))
                                         (let ((__tmp354998
                                                (cons _%$%lp-hd350904351040%_
                                                      _%$%formal350906351035%_)))
                                           (declare (not safe))
                                           (_%$%loop350902351030%_
                                            _%$%lp-tl350905351042%_
                                            __tmp354998))))
                                     (let ((_%$%formal350907351045%_
                                            (reverse _%$%formal350906351035%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl350898351022%_))
                                           (let ((_%$%e350908351047%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl350898351022%_))))
                                             (let ((_%$%tl350910351052%_
                                                    (##cdr _%$%e350908351047%_))
                                                   (_%$%hd350909351050%_
                                                    (##car _%$%e350908351047%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl350910351052%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl350892351006%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl350883350982%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl350880350974%_))
                       (let ((_%$%e350911351055%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl350880350974%_))))
                         (let ((_%$%tl350913351060%_
                                (##cdr _%$%e350911351055%_))
                               (_%$%hd350912351058%_
                                (##car _%$%e350911351055%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd350912351058%_))
                               (let ((_%$%e350914351063%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd350912351058%_))))
                                 (let ((_%$%tl350916351068%_
                                        (##cdr _%$%e350914351063%_))
                                       (_%$%hd350915351066%_
                                        (##car _%$%e350914351063%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd350915351066%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd350915351066%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl350916351068%_))
                                               (let ((_%$%e350917351071%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl350916351068%_))))
                                                 (let ((_%$%tl350919351076%_
                                                        (##cdr _%$%e350917351071%_))
                                                       (_%$%hd350918351074%_
                                                        (##car _%$%e350917351071%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl350919351076%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl350913351060%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair/null? _%$%tl350874350958%_))
                       (let ((_%__splice354022354023%_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice->vector
                                 _%$%tl350874350958%_
                                 '0))))
                         (let ((_%$%tl350922351081%_
                                (##vector-ref _%__splice354022354023%_ '1))
                               (_%$%target350920351079%_
                                (##vector-ref _%__splice354022354023%_ '0)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl350922351081%_))
                               (letrec ((_%$%loop350923351084%_
                                         (lambda (_%$%hd350921351087%_
                                                  _%$%init350927351089%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd350921351087%_))
                                               (let ((_%$%e350924351091%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd350921351087%_))))
                                                 (let ((_%$%lp-tl350926351096%_
                                                        (##cdr _%$%e350924351091%_))
                                                       (_%$%lp-hd350925351094%_
                                                        (##car _%$%e350924351091%_)))
                                                   (let ((__tmp354999
                                                          (cons _%$%lp-hd350925351094%_
                                                                _%$%init350927351089%_)))
                                                     (declare (not safe))
                                                     (_%$%loop350923351084%_
                                                      _%$%lp-tl350926351096%_
                                                      __tmp354999))))
                                               (let ((_%$%init350928351099%_
                                                      (reverse _%$%init350927351089%_)))
                                                 (let ((_%$%g350864351101%_
                                                        _%$%init350928351099%_)
                                                       (_%$%g350865351102%_
                                                        _%$%hd350918351074%_)
                                                       (_%$%g350866351103%_
                                                        _%$%hd350909351050%_)
                                                       (_%$%g350867351104%_
                                                        _%$%formal350907351045%_)
                                                       (_%$%g350868351105%_
                                                        _%$%hd350888350996%_))
                                                   (if (and (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%g350868351105%_
                                                               _%$%g350865351102%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gxc#mutable-binding?
                           _%$%g350868351105%_))
                        '#f
                        (##fx= (length (let ((__tmp355000
                                              (lambda (_%$%g351152351155%_
                                                       _%$%g351153351157%_)
                                                (cons _%$%g351152351155%_
                                                      _%$%g351153351157%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355000
                                          '()
                                          _%$%g350867351104%_)))
                               (length (let ((__tmp355001
                                              (lambda (_%$%g351159351162%_
                                                       _%$%g351160351164%_)
                                                (cons _%$%g351159351162%_
                                                      _%$%g351160351164%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355001
                                          '()
                                          _%$%g350864351101%_))))))
               (_%__kont354018354019%_
                _%$%g350864351101%_
                _%$%g350865351102%_
                _%$%g350866351103%_
                _%$%g350867351104%_
                _%$%g350868351105%_)
               (_%__kont354024354025%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop350923351084%_
                                    _%$%target350920351079%_
                                    '())))
                               (_%__kont354024354025%_))))
                       (_%__kont354024354025%_))
                   (_%__kont354024354025%_))
               (_%__kont354024354025%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont354024354025%_))
                                           (_%__kont354024354025%_))
                                       (_%__kont354024354025%_))))
                               (_%__kont354024354025%_))))
                       (_%__kont354024354025%_))
                   (_%__kont354024354025%_))
               (_%__kont354024354025%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont354024354025%_))))
                                           (_%__kont354024354025%_)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop350902351030%_
                          _%$%target350899351025%_
                          '()))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx354016354017%_))
                  (let ((_%$%e350869350945%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx354016354017%_))))
                    (let ((_%$%tl350871350950%_ (##cdr _%$%e350869350945%_))
                          (_%$%hd350870350948%_ (##car _%$%e350869350945%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd350870350948%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd350870350948%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl350871350950%_))
                                  (let ((_%$%e350872350953%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl350871350950%_))))
                                    (let ((_%$%tl350874350958%_
                                           (##cdr _%$%e350872350953%_))
                                          (_%$%hd350873350956%_
                                           (##car _%$%e350872350953%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd350873350956%_))
                                          (let ((_%$%e350875350961%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd350873350956%_))))
                                            (let ((_%$%tl350877350966%_
                                                   (##cdr _%$%e350875350961%_))
                                                  (_%$%hd350876350964%_
                                                   (##car _%$%e350875350961%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd350876350964%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#letrec-values
                                                         _%$%hd350876350964%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl350877350966%_))
                                                          (let ((_%$%e350878350969%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl350877350966%_))))
                    (let ((_%$%tl350880350974%_ (##cdr _%$%e350878350969%_))
                          (_%$%hd350879350972%_ (##car _%$%e350878350969%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd350879350972%_))
                          (let ((_%$%e350881350977%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd350879350972%_))))
                            (let ((_%$%tl350883350982%_
                                   (##cdr _%$%e350881350977%_))
                                  (_%$%hd350882350980%_
                                   (##car _%$%e350881350977%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd350882350980%_))
                                  (let ((_%$%e350884350985%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd350882350980%_))))
                                    (let ((_%$%tl350886350990%_
                                           (##cdr _%$%e350884350985%_))
                                          (_%$%hd350885350988%_
                                           (##car _%$%e350884350985%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd350885350988%_))
                                          (let ((_%$%e350887350993%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd350885350988%_))))
                                            (let ((_%$%tl350889350998%_
                                                   (##cdr _%$%e350887350993%_))
                                                  (_%$%hd350888350996%_
                                                   (##car _%$%e350887350993%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl350889350998%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl350886350990%_))
                                                      (let ((_%$%e350890351001%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl350886350990%_))))
                                                        (let ((_%$%tl350892351006%_
                                                               (##cdr _%$%e350890351001%_))
                                                              (_%$%hd350891351004%_
                                                               (##car _%$%e350890351001%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd350891351004%_))
                      (let ((_%$%e350893351009%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd350891351004%_))))
                        (let ((_%$%tl350895351014%_
                               (##cdr _%$%e350893351009%_))
                              (_%$%hd350894351012%_
                               (##car _%$%e350893351009%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd350894351012%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd350894351012%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl350895351014%_))
                                      (let ((_%$%e350896351017%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl350895351014%_))))
                                        (let ((_%$%tl350898351022%_
                                               (##cdr _%$%e350896351017%_))
                                              (_%$%hd350897351020%_
                                               (##car _%$%e350896351017%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd350897351020%_))
                                              (let ((_%__splice354020354021%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd350897351020%_
                                                        '0))))
                                                (let ((_%$%tl350901351027%_
                                                       (##vector-ref
                                                        _%__splice354020354021%_
                                                        '1))
                                                      (_%$%target350899351025%_
                                                       (##vector-ref
                                                        _%__splice354020354021%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl350901351027%_))
                                                      (_%__match354107354108%_
                                                       _%$%e350869350945%_
                                                       _%$%hd350870350948%_
                                                       _%$%tl350871350950%_
                                                       _%$%e350872350953%_
                                                       _%$%hd350873350956%_
                                                       _%$%tl350874350958%_
                                                       _%$%e350875350961%_
                                                       _%$%hd350876350964%_
                                                       _%$%tl350877350966%_
                                                       _%$%e350878350969%_
                                                       _%$%hd350879350972%_
                                                       _%$%tl350880350974%_
                                                       _%$%e350881350977%_
                                                       _%$%hd350882350980%_
                                                       _%$%tl350883350982%_
                                                       _%$%e350884350985%_
                                                       _%$%hd350885350988%_
                                                       _%$%tl350886350990%_
                                                       _%$%e350887350993%_
                                                       _%$%hd350888350996%_
                                                       _%$%tl350889350998%_
                                                       _%$%e350890351001%_
                                                       _%$%hd350891351004%_
                                                       _%$%tl350892351006%_
                                                       _%$%e350893351009%_
                                                       _%$%hd350894351012%_
                                                       _%$%tl350895351014%_
                                                       _%$%e350896351017%_
                                                       _%$%hd350897351020%_
                                                       _%$%tl350898351022%_
                                                       _%__splice354020354021%_
                                                       _%$%target350899351025%_
                                                       _%$%tl350901351027%_)
                                                      (_%__kont354024354025%_))))
                                              (_%__kont354024354025%_))))
                                      (_%__kont354024354025%_))
                                  (_%__kont354024354025%_))
                              (_%__kont354024354025%_))))
                      (_%__kont354024354025%_))))
              (_%__kont354024354025%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354024354025%_))))
                                          (_%__kont354024354025%_))))
                                  (_%__kont354024354025%_))))
                          (_%__kont354024354025%_))))
                  (_%__kont354024354025%_))
              (_%__kont354024354025%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354024354025%_))))
                                          (_%__kont354024354025%_))))
                                  (_%__kont354024354025%_))
                              (_%__kont354024354025%_))
                          (_%__kont354024354025%_))))
                  (_%__kont354024354025%_))))))))
  (define gxc#__loop-index-relations
    (lambda (_%formals350614%_
             _%init350615%_
             _%edges350616%_
             _%rules350617%_
             _%operand350618%_
             _%call350619%_)
      (let ((_%rules350628%_ _%rules350617%_))
        (letrec* ((_%additions350640%_
                   (let ((__tmp355003
                          (lambda (_%rule350751%_)
                            (let* ((_%$%rule350752350770%_ _%rule350751%_)
                                   (_%$%else350754350778%_ (lambda () '#f))
                                   (_%$%K350756350783%_
                                    (lambda (_%op350781%_) _%op350781%_)))
                              (if (pair? _%$%rule350752350770%_)
                                  (let ((_%$%tl350758350786%_
                                         (##cdr _%$%rule350752350770%_)))
                                    (if (pair? _%$%tl350758350786%_)
                                        (let ((_%$%hd350759350789%_
                                               (##car _%$%tl350758350786%_))
                                              (_%$%tl350760350791%_
                                               (##cdr _%$%tl350758350786%_)))
                                          (if (pair? _%$%hd350759350789%_)
                                              (let ((_%$%hd350763350794%_
                                                     (##car _%$%hd350759350789%_))
                                                    (_%$%tl350764350796%_
                                                     (##cdr _%$%hd350759350789%_)))
                                                (if (##eq? _%$%hd350763350794%_
                                                           'result-operation)
                                                    (if (pair? _%$%tl350764350796%_)
                                                        (let ((_%$%hd350765350799%_
                                                               (##car _%$%tl350764350796%_))
                                                              (_%$%tl350766350801%_
                                                               (##cdr _%$%tl350764350796%_)))
                                                          (let ((_%op350804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd350765350799%_))
                    (if (pair? _%$%tl350766350801%_)
                        (let ((_%$%hd350767350806%_
                               (##car _%$%tl350766350801%_))
                              (_%$%tl350768350808%_
                               (##cdr _%$%tl350766350801%_)))
                          (if (##eq? _%$%hd350767350806%_ 'index-sum)
                              (if (null? _%$%tl350768350808%_)
                                  (if (pair? _%$%tl350760350791%_)
                                      (let ((_%$%hd350761350811%_
                                             (##car _%$%tl350760350791%_))
                                            (_%$%tl350762350813%_
                                             (##cdr _%$%tl350760350791%_)))
                                        (if (null? _%$%hd350761350811%_)
                                            (if (null? _%$%tl350762350813%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K350756350783%_
                                                   _%op350804%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else350754350778%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else350754350778%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else350754350778%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else350754350778%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else350754350778%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else350754350778%_)))))
                (let () (declare (not safe)) (_%$%else350754350778%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else350754350778%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else350754350778%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else350754350778%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else350754350778%_))))))
                         (__tmp355002
                          (let ((_%$e350847%_
                                 (let* ((_%h350821%_ _%rules350628%_)
                                        (_%key350824%_ 'result-operation)
                                        (_%key350845%_
                                         (let ((_%owner350837%_ _%h350821%_)
                                               (_%candidate350839%_
                                                _%key350824%_))
                                           _%candidate350839%_)))
                                   (##fast-call
                                    __hash-get
                                    _%h350821%_
                                    _%key350845%_))))
                            (if _%$e350847%_ _%$e350847%_ '()))))
                     (##fast-call filter-map__0 __tmp355003 __tmp355002)))
                  (_%stride350643%_
                   (lambda (_%i350698%_ _%arg350699%_)
                     (if (eq? (_%operand350618%_ _%arg350699%_) _%i350698%_)
                         '0
                         (let* ((_%$%g350700350712%_
                                 (_%call350619%_ _%arg350699%_))
                                (_%$%else350702350720%_ (lambda () '#f))
                                (_%$%K350704350727%_
                                 (lambda (_%d350723%_ _%x350724%_ _%op350725%_)
                                   (if (eq? _%x350724%_ _%i350698%_)
                                       (if (>= _%d350723%_ '0)
                                           (if (memq _%op350725%_
                                                     _%additions350640%_)
                                               _%d350723%_
                                               '#f)
                                           '#f)
                                       '#f))))
                           (if (pair? _%$%g350700350712%_)
                               (let ((_%$%hd350705350730%_
                                      (##car _%$%g350700350712%_))
                                     (_%$%tl350706350732%_
                                      (##cdr _%$%g350700350712%_)))
                                 (let ((_%op350735%_ _%$%hd350705350730%_))
                                   (if (pair? _%$%tl350706350732%_)
                                       (let ((_%$%hd350707350737%_
                                              (##car _%$%tl350706350732%_))
                                             (_%$%tl350708350739%_
                                              (##cdr _%$%tl350706350732%_)))
                                         (let ((_%x350742%_
                                                _%$%hd350707350737%_))
                                           (if (pair? _%$%tl350708350739%_)
                                               (let ((_%$%hd350709350744%_
                                                      (##car _%$%tl350708350739%_))
                                                     (_%$%tl350710350746%_
                                                      (##cdr _%$%tl350708350739%_)))
                                                 (if (exact-integer?
                                                      _%$%hd350709350744%_)
                                                     (let ((_%d350749%_
                                                            _%$%hd350709350744%_))
                                                       (if (null? _%$%tl350710350746%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K350704350727%_
                                                              _%d350749%_
                                                              _%x350742%_
                                                              _%op350735%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%else350702350720%_))))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else350702350720%_))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else350702350720%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else350702350720%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else350702350720%_)))))))
                  (_%progression350644%_
                   (lambda (_%formal350659%_ _%seed350660%_ . _%args350661%_)
                     (let ((_%$%start350662350664%_
                            (_%operand350618%_ _%seed350660%_)))
                       (if _%$%start350662350664%_
                           (let* ((_%start350666%_ _%$%start350662350664%_)
                                  (_%$%_350667350669%_
                                   (exact-integer? _%start350666%_)))
                             (if _%$%_350667350669%_
                                 (let* ((_%_350671%_ _%$%_350667350669%_)
                                        (_%$%_350672350674%_
                                         (>= _%start350666%_ '0)))
                                   (if _%$%_350672350674%_
                                       (let* ((_%_350676%_ _%$%_350672350674%_)
                                              (_%$%i350677350679%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal350659%_))))
                                         (if _%$%i350677350679%_
                                             (let* ((_%i350681%_
                                                     _%$%i350677350679%_)
                                                    (_%$%steps350682350688%_
                                                     (map (lambda (_%$%g350683350685%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%stride350643%_
                                                               _%i350681%_
                                                               _%$%g350683350685%_)))
                                                          _%args350661%_)))
                                               (if _%$%steps350682350688%_
                                                   (let* ((_%steps350690%_
                                                           _%$%steps350682350688%_)
                                                          (_%$%_350691350693%_
                                                           (let ()
                                                             (##fast-call
                                                              andmap__0
                                                              identity
                                                              _%steps350690%_))))
                                                     (if _%$%_350691350693%_
                                                         (let ((_%_350695%_
                                                                _%$%_350691350693%_))
                                                           (cons _%i350681%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%start350666%_ _%steps350690%_)))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
          (if (pair? _%additions350640%_)
              (if (pair? _%edges350616%_)
                  (if (let ((__tmp355004
                             (lambda (_%args350646%_)
                               (##fx= (length _%args350646%_)
                                      (length _%formals350614%_)))))
                        (##fast-call andmap__0 __tmp355004 _%edges350616%_))
                      (let ((_%indices350648%_
                             (let ((_g354839_ filter-map)
                                   (_g354840_ _%progression350644%_)
                                   (_g354841_ _%formals350614%_)
                                   (_g354842_ _%init350615%_)
                                   (_g354843_ _%edges350616%_))
                               (if (list? _g354843_)
                                   (##apply _g354839_
                                            _g354840_
                                            _g354841_
                                            _g354842_
                                            _g354843_)
                                   (apply _g354839_
                                          _g354840_
                                          _g354841_
                                          _g354842_
                                          _g354843_))))
                            (_%facts350649%_ '()))
                        (letrec ((_%record!350651%_
                                  (lambda (_%goal350657%_)
                                    (set! _%facts350649%_
                                          (cons (##structure
                                                 gxc#inference-proof::t
                                                 _%goal350657%_
                                                 'induction
                                                 '())
                                                _%facts350649%_)))))
                          (if (and (pair? _%indices350648%_)
                                   (pair? (##cdr _%indices350648%_)))
                              (for-each
                               (lambda (_%a350653%_)
                                 (let ((__tmp355005
                                        (cons 'index-natural
                                              (cons (car _%a350653%_) '()))))
                                   (declare (not safe))
                                   (_%record!350651%_ __tmp355005))
                                 (for-each
                                  (lambda (_%b350655%_)
                                    (if (if (eq? _%a350653%_ _%b350655%_)
                                            '#f
                                            (let ((__tmp355007
                                                   (cdr _%a350653%_))
                                                  (__tmp355006
                                                   (cdr _%b350655%_)))
                                              (##fast-call
                                               andmap__1
                                               <=
                                               __tmp355007
                                               __tmp355006)))
                                        (let ((__tmp355008
                                               (cons 'index-ordered
                                                     (cons (car _%a350653%_)
                                                           (cons (car _%b350655%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%record!350651%_ __tmp355008))
                                        '#!void))
                                  _%indices350648%_))
                               _%indices350648%_)
                              '#!void)
                          (if (pair? _%facts350649%_) _%facts350649%_ '#f)))
                      '#f)
                  '#f)
              '#f)))))
  (define gxc#loop-index-relations
    (lambda (_%formals350588%_
             _%init350589%_
             _%edges350590%_
             _%rules350591%_
             _%operand350592%_
             _%call350593%_)
      (let ((_%rules350602%_
             (let ((_g354844_ _%rules350591%_))
               (if (##structure-direct-instance-of? _g354844_ 'HashTable::t)
                   _g354844_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g354844_))))))
        (gxc#__loop-index-relations
         _%formals350588%_
         _%init350589%_
         _%edges350590%_
         _%rules350602%_
         _%operand350592%_
         _%call350593%_))))
  (define gxc#::loop-copy-barrier::t
    (let ((__tmp355010 (list gxc#::find-expression::t))
          (__tmp355009 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::loop-copy-barrier::t
       '::loop-copy-barrier
       __tmp355010
       '(calls)
       __tmp355009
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
    (lambda (_%@@keywords350567%_ _%$%calls350564350568%_)
      (let ((_%calls350571%_
             (if (eq? _%$%calls350564350568%_ absent-value)
                 '0
                 _%$%calls350564350568%_)))
        (##structure gxc#::loop-copy-barrier::t _%calls350571%_))))
  (define gxc#make-::loop-copy-barrier__@
    (letrec ((_g355012_
              (lambda (_g355013_
                       #!optional
                       (_g355015_ '#!missing-argument)
                       #!rest
                       _g355014_)
                (if (##vector? _g355013_)
                    (let _g355016_ ((_g355018_ _g355015_) (_g355019_ #f))
                      (cond ((##not (##pair? _g355018_))
                             (##apply gxc#make-::loop-copy-barrier__%
                                      #f
                                      absent-value
                                      _g355015_))
                            ((##keyword? (##car _g355018_))
                             (let _g355017_ ((_g355018_ _g355018_)
                                             (_g355011_ absent-value))
                               (if (##pair? _g355018_)
                                   (let ((_g355020_ (##car _g355018_))
                                         (_g355021_ (##cdr _g355018_)))
                                     (cond ((##not (##pair? _g355021_))
                                            (##apply keyword-dispatch
                                                     _g355013_
                                                     _g355012_
                                                     _g355015_))
                                           ((and (##eq? _g355020_ 'calls:)
                                                 (##eq? _g355011_
                                                        absent-value))
                                            (_g355017_
                                             (##cdr _g355021_)
                                             (##car _g355021_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355013_
                                                     _g355012_
                                                     _g355015_))))
                                   (if _g355019_
                                       (begin
                                         (##set-cdr! _g355019_ '())
                                         (##apply gxc#make-::loop-copy-barrier__%
                                                  #f
                                                  _g355011_
                                                  _g355015_))
                                       (gxc#make-::loop-copy-barrier__%
                                        #f
                                        _g355011_)))))
                            ((or (##eq? (##car _g355018_) '#!key)
                                 (##eq? (##car _g355018_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355013_
                                      _g355012_
                                      _g355015_))
                            (else (_g355016_ (##cdr _g355018_) _g355018_))))
                    (##apply gxc#make-::loop-copy-barrier__%
                             _g355013_
                             (symbolic-table-ref
                              _g355013_
                              'calls:
                              absent-value)
                             (if (##eq? _g355015_ '#!missing-argument)
                                 _g355014_
                                 (##cons _g355015_ _g355014_)))))))
      _g355012_))
  (define gxc#make-::loop-copy-barrier
    (lambda _%$%args350565350585%_
      (gxc#make-::loop-copy-barrier__@ '#(calls:) _%$%args350565350585%_)))
  (define gxc#::loop-copy-barrier-bind-methods!
    (let ((__tmp355022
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
      (##fast-call make-atomic-promise __tmp355022)))
  (define gxc#apply-loop-copy-barrier
    (lambda (_%stx350553%_)
      (force gxc#::loop-copy-barrier-bind-methods!)
      (let* ((_%self350556%_
              (gxc#make-::loop-copy-barrier__% '#f absent-value))
             (__tmp355023
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self350556%_
                   _%stx350553%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp355023
         gxc#current-compile-method
         _%self350556%_))))
  (define gxc#loop-copy-annotation%
    (lambda (_%self350400%_ _%expr350401%_)
      (let* ((_%__stx354110354111%_ _%expr350401%_)
             (_%$%g350405350437%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354110354111%_)))))
        (let ((_%__kont354112354113%_
               (lambda (_%$%g350407350535%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self350400%_
                    _%$%g350407350535%_))))
              (_%__kont354114354115%_
               (lambda (_%$%g350420350481%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self350400%_
                    _%$%g350420350481%_))))
              (_%__kont354116354117%_ (lambda () '#t)))
          (let ((_%__match354169354170%_
                 (lambda (_%$%e350421350449%_
                          _%$%hd350422350452%_
                          _%$%tl350423350454%_
                          _%$%e350424350457%_
                          _%$%hd350425350460%_
                          _%$%tl350426350462%_
                          _%$%e350427350465%_
                          _%$%hd350428350468%_
                          _%$%tl350429350470%_)
                   (if (let ()
                         (##fast-call
                          gx#stx-eq?
                          '@effect
                          _%$%hd350428350468%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl350426350462%_))
                           (let ((_%$%e350430350473%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl350426350462%_))))
                             (let ((_%$%tl350432350478%_
                                    (##cdr _%$%e350430350473%_))
                                   (_%$%hd350431350476%_
                                    (##car _%$%e350430350473%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl350432350478%_))
                                   (_%__kont354114354115%_
                                    _%$%hd350431350476%_)
                                   (_%__kont354116354117%_))))
                           (_%__kont354116354117%_))
                       (_%__kont354116354117%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354110354111%_))
                (let ((_%$%e350408350503%_
                       (let () (##fast-call gx#stx-e _%__stx354110354111%_))))
                  (let ((_%$%tl350410350508%_ (##cdr _%$%e350408350503%_))
                        (_%$%hd350409350506%_ (##car _%$%e350408350503%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl350410350508%_))
                        (let ((_%$%e350411350511%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl350410350508%_))))
                          (let ((_%$%tl350413350516%_
                                 (##cdr _%$%e350411350511%_))
                                (_%$%hd350412350514%_
                                 (##car _%$%e350411350511%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd350412350514%_))
                                (let ((_%$%e350414350519%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd350412350514%_))))
                                  (let ((_%$%tl350416350524%_
                                         (##cdr _%$%e350414350519%_))
                                        (_%$%hd350415350522%_
                                         (##car _%$%e350414350519%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd350415350522%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd350415350522%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl350416350524%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl350413350516%_))
                                                    (let ((_%$%e350417350527%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl350413350516%_))))
                                                      (let ((_%$%tl350419350532%_
                                                             (##cdr _%$%e350417350527%_))
                                                            (_%$%hd350418350530%_
                                                             (##car _%$%e350417350527%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl350419350532%_))
                                                            (_%__kont354112354113%_
                                                             _%$%hd350418350530%_)
                                                            (_%__kont354116354117%_))))
                                                    (_%__kont354116354117%_))
                                                (_%__kont354116354117%_))
                                            (_%__match354169354170%_
                                             _%$%e350408350503%_
                                             _%$%hd350409350506%_
                                             _%$%tl350410350508%_
                                             _%$%e350411350511%_
                                             _%$%hd350412350514%_
                                             _%$%tl350413350516%_
                                             _%$%e350414350519%_
                                             _%$%hd350415350522%_
                                             _%$%tl350416350524%_))
                                        (_%__kont354116354117%_))))
                                (_%__kont354116354117%_))))
                        (_%__kont354116354117%_))))
                (_%__kont354116354117%_)))))))
  (define gxc#__loop-copy-call%
    (lambda (_%self350375%_ _%expr350376%_)
      (let ((_%self350385%_ _%self350375%_))
        (##unchecked-structure-set!
         _%self350385%_
         (+ (##unchecked-structure-ref _%self350385%_ '1 '#f '#f) '1)
         '1
         '#f
         '#f)
        (let ((_%$e350397%_
               (> (##unchecked-structure-ref _%self350385%_ '1 '#f '#f) '24)))
          (if _%$e350397%_
              _%$e350397%_
              (let ()
                (##fast-call
                 gxc#find-body%
                 _%self350385%_
                 _%expr350376%_)))))))
  (define gxc#loop-copy-call%
    (lambda (_%self350353%_ _%expr350354%_)
      (let ((_%self350363%_ _%self350353%_))
        (gxc#__loop-copy-call% _%self350363%_ _%expr350354%_))))
  (define gxc#loop-back-edge
    (lambda (_%graph349966%_ _%id349967%_ _%formals349968%_)
      (letrec* ((_%edge349970%_ '#f)
                (_%mentions-id?349971%_
                 (lambda (_%expr350351%_)
                   (let ((__tmp355024 (cons _%id349967%_ '())))
                     (##fast-call
                      gxc#apply-find-var-refs__%
                      '#f
                      __tmp355024
                      _%expr350351%_))))
                (_%tail-call349972%_
                 (lambda (_%expr350008%_)
                   (let* ((_%__stx354182354183%_ _%expr350008%_)
                          (_%$%g350013350085%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx354182354183%_)))))
                     (let ((_%__kont354184354185%_
                            (lambda (_%$%g350015350313%_ _%$%g350016350314%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#compile-free-identifier=?
                                     _%$%g350016350314%_
                                     _%id349967%_))
                                  (if (##fx= (length (let ((__tmp355025
                                                            (lambda (_%$%g350333350336%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g350334350338%_)
                      (cons _%$%g350333350336%_ _%$%g350334350338%_))))
               (##fast-call foldr__0 __tmp355025 '() _%$%g350015350313%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (length _%formals349968%_))
                                      (if (let ((__tmp355026
                                                 (let ((__tmp355027
                                                        (lambda (_%$%g350340350343%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g350341350345%_)
                  (cons _%$%g350340350343%_ _%$%g350341350345%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp355027
                                                    '()
                                                    _%$%g350015350313%_))))
                                            (##fast-call
                                             ormap__0
                                             _%mentions-id?349971%_
                                             __tmp355026))
                                          '#f
                                          _%expr350008%_)
                                      '#f)
                                  '#f)))
                           (_%__kont354188354189%_
                            (lambda (_%$%g350038350228%_ _%$%g350039350229%_)
                              (if (let ((__tmp355028
                                         (let ((__tmp355029
                                                (lambda (_%$%g350246350249%_
                                                         _%$%g350247350251%_)
                                                  (cons _%$%g350246350249%_
                                                        _%$%g350247350251%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp355029
                                            '()
                                            _%$%g350039350229%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?349971%_
                                     __tmp355028))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call349972%_
                                     _%$%g350038350228%_)))))
                           (_%__kont354192354193%_
                            (lambda (_%$%g350064350135%_ _%$%g350065350136%_)
                              (if (let ((__tmp355030
                                         (let ((__tmp355031
                                                (lambda (_%$%g350153350156%_
                                                         _%$%g350154350158%_)
                                                  (cons _%$%g350153350156%_
                                                        _%$%g350154350158%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp355031
                                            '()
                                            _%$%g350065350136%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?349971%_
                                     __tmp355030))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call349972%_
                                     _%$%g350064350135%_)))))
                           (_%__kont354196354197%_ (lambda () '#f)))
                       (let* ((_%__match354289354290%_
                               (lambda (_%$%e350066350097%_
                                        _%$%hd350067350100%_
                                        _%$%tl350068350102%_
                                        _%__splice354194354195%_
                                        _%$%target350069350105%_
                                        _%$%tl350071350107%_
                                        _%$%e350078350110%_
                                        _%$%hd350079350113%_
                                        _%$%tl350080350115%_)
                                 (letrec ((_%$%loop350072350118%_
                                           (lambda (_%$%hd350070350121%_
                                                    _%$%item350076350123%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350070350121%_))
                                                 (let ((_%$%e350073350125%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350070350121%_))))
                                                   (let ((_%$%lp-tl350075350130%_
                                                          (##cdr _%$%e350073350125%_))
                                                         (_%$%lp-hd350074350128%_
                                                          (##car _%$%e350073350125%_)))
                                                     (let ((__tmp355032
                                                            (cons _%$%lp-hd350074350128%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%item350076350123%_)))
               (declare (not safe))
               (_%$%loop350072350118%_ _%$%lp-tl350075350130%_ __tmp355032))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%item350077350133%_
                                                        (reverse _%$%item350076350123%_)))
                                                   (_%__kont354192354193%_
                                                    _%$%hd350079350113%_
                                                    _%$%item350077350133%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350072350118%_
                                      _%$%target350069350105%_
                                      '())))))
                              (_%__match354271354272%_
                               (lambda (_%$%e350066350097%_
                                        _%$%hd350067350100%_
                                        _%$%tl350068350102%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin
                                        _%$%hd350067350100%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl350068350102%_))
                                         (if (fx>= (let ()
                                                     (##fast-call
                                                      gx#stx-length
                                                      _%$%tl350068350102%_))
                                                   '1)
                                             (let ((_%__splice354194354195%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#syntax-split-splice->vector
                                                       _%$%tl350068350102%_
                                                       '1))))
                                               (let ((_%$%tl350071350107%_
                                                      (##vector-ref
                                                       _%__splice354194354195%_
                                                       '1))
                                                     (_%$%target350069350105%_
                                                      (##vector-ref
                                                       _%__splice354194354195%_
                                                       '0)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl350071350107%_))
                                                     (let ((_%$%e350078350110%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl350071350107%_))))
                                                       (let ((_%$%tl350080350115%_
                                                              (##cdr _%$%e350078350110%_))
                                                             (_%$%hd350079350113%_
                                                              (##car _%$%e350078350110%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl350080350115%_))
                                                             (_%__match354289354290%_
                                                              _%$%e350066350097%_
                                                              _%$%hd350067350100%_
                                                              _%$%tl350068350102%_
                                                              _%__splice354194354195%_
                                                              _%$%target350069350105%_
                                                              _%$%tl350071350107%_
                                                              _%$%e350078350110%_
                                                              _%$%hd350079350113%_
                                                              _%$%tl350080350115%_)
                                                             (_%__kont354196354197%_))))
                                                     (_%__kont354196354197%_))))
                                             (_%__kont354196354197%_))
                                         (_%__kont354196354197%_))
                                     (_%__kont354196354197%_))))
                              (_%__match354263354264%_
                               (lambda (_%$%e350040350166%_
                                        _%$%hd350041350169%_
                                        _%$%tl350042350171%_
                                        _%$%e350043350174%_
                                        _%$%hd350044350177%_
                                        _%$%tl350045350179%_
                                        _%__splice354190354191%_
                                        _%$%target350046350182%_
                                        _%$%tl350048350184%_)
                                 (letrec ((_%$%loop350049350187%_
                                           (lambda (_%$%hd350047350190%_
                                                    _%$%rhs350053350192%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350047350190%_))
                                                 (let ((_%$%e350050350194%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350047350190%_))))
                                                   (let ((_%$%lp-tl350052350199%_
                                                          (##cdr _%$%e350050350194%_))
                                                         (_%$%lp-hd350051350197%_
                                                          (##car _%$%e350050350194%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd350051350197%_))
                                                         (let ((_%$%e350055350202%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd350051350197%_))))
                   (let ((_%$%tl350057350207%_ (##cdr _%$%e350055350202%_))
                         (_%$%hd350056350205%_ (##car _%$%e350055350202%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl350057350207%_))
                         (let ((_%$%e350058350210%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl350057350207%_))))
                           (let ((_%$%tl350060350215%_
                                  (##cdr _%$%e350058350210%_))
                                 (_%$%hd350059350213%_
                                  (##car _%$%e350058350210%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl350060350215%_))
                                 (let ((__tmp355033
                                        (cons _%$%hd350059350213%_
                                              _%$%rhs350053350192%_)))
                                   (declare (not safe))
                                   (_%$%loop350049350187%_
                                    _%$%lp-tl350052350199%_
                                    __tmp355033))
                                 (_%__kont354196354197%_))))
                         (_%__kont354196354197%_))))
                 (_%__kont354196354197%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rhs350054350218%_
                                                        (reverse _%$%rhs350053350192%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl350045350179%_))
                                                       (let ((_%$%e350061350220%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl350045350179%_))))
                 (let ((_%$%tl350063350225%_ (##cdr _%$%e350061350220%_))
                       (_%$%hd350062350223%_ (##car _%$%e350061350220%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl350063350225%_))
                       (_%__kont354188354189%_
                        _%$%hd350062350223%_
                        _%$%rhs350054350218%_)
                       (_%__kont354196354197%_))))
               (_%__kont354196354197%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350049350187%_
                                      _%$%target350046350182%_
                                      '())))))
                              (_%__match354247354248%_
                               (lambda (_%$%e350040350166%_
                                        _%$%hd350041350169%_
                                        _%$%tl350042350171%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd350041350169%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl350042350171%_))
                                         (let ((_%$%e350043350174%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl350042350171%_))))
                                           (let ((_%$%tl350045350179%_
                                                  (##cdr _%$%e350043350174%_))
                                                 (_%$%hd350044350177%_
                                                  (##car _%$%e350043350174%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd350044350177%_))
                                                 (let ((_%__splice354190354191%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd350044350177%_
                                                           '0))))
                                                   (let ((_%$%tl350048350184%_
                                                          (##vector-ref
                                                           _%__splice354190354191%_
                                                           '1))
                                                         (_%$%target350046350182%_
                                                          (##vector-ref
                                                           _%__splice354190354191%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl350048350184%_))
                                                         (_%__match354263354264%_
                                                          _%$%e350040350166%_
                                                          _%$%hd350041350169%_
                                                          _%$%tl350042350171%_
                                                          _%$%e350043350174%_
                                                          _%$%hd350044350177%_
                                                          _%$%tl350045350179%_
                                                          _%__splice354190354191%_
                                                          _%$%target350046350182%_
                                                          _%$%tl350048350184%_)
                                                         (_%__kont354196354197%_))))
                                                 (_%__kont354196354197%_))))
                                         (_%__kont354196354197%_))
                                     (_%__match354271354272%_
                                      _%$%e350040350166%_
                                      _%$%hd350041350169%_
                                      _%$%tl350042350171%_))))
                              (_%__match354239354240%_
                               (lambda (_%$%e350017350259%_
                                        _%$%hd350018350262%_
                                        _%$%tl350019350264%_
                                        _%$%e350020350267%_
                                        _%$%hd350021350270%_
                                        _%$%tl350022350272%_
                                        _%$%e350023350275%_
                                        _%$%hd350024350278%_
                                        _%$%tl350025350280%_
                                        _%$%e350026350283%_
                                        _%$%hd350027350286%_
                                        _%$%tl350028350288%_
                                        _%__splice354186354187%_
                                        _%$%target350029350291%_
                                        _%$%tl350031350293%_)
                                 (letrec ((_%$%loop350032350296%_
                                           (lambda (_%$%hd350030350299%_
                                                    _%$%arg350036350301%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350030350299%_))
                                                 (let ((_%$%e350033350303%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350030350299%_))))
                                                   (let ((_%$%lp-tl350035350308%_
                                                          (##cdr _%$%e350033350303%_))
                                                         (_%$%lp-hd350034350306%_
                                                          (##car _%$%e350033350303%_)))
                                                     (let ((__tmp355034
                                                            (cons _%$%lp-hd350034350306%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%arg350036350301%_)))
               (declare (not safe))
               (_%$%loop350032350296%_ _%$%lp-tl350035350308%_ __tmp355034))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%arg350037350311%_
                                                        (reverse _%$%arg350036350301%_)))
                                                   (_%__kont354184354185%_
                                                    _%$%arg350037350311%_
                                                    _%$%hd350027350286%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350032350296%_
                                      _%$%target350029350291%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx354182354183%_))
                             (let ((_%$%e350017350259%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx354182354183%_))))
                               (let ((_%$%tl350019350264%_
                                      (##cdr _%$%e350017350259%_))
                                     (_%$%hd350018350262%_
                                      (##car _%$%e350017350259%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd350018350262%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd350018350262%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl350019350264%_))
                                             (let ((_%$%e350020350267%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl350019350264%_))))
                                               (let ((_%$%tl350022350272%_
                                                      (##cdr _%$%e350020350267%_))
                                                     (_%$%hd350021350270%_
                                                      (##car _%$%e350020350267%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd350021350270%_))
                                                     (let ((_%$%e350023350275%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd350021350270%_))))
                                                       (let ((_%$%tl350025350280%_
                                                              (##cdr _%$%e350023350275%_))
                                                             (_%$%hd350024350278%_
                                                              (##car _%$%e350023350275%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd350024350278%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd350024350278%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl350025350280%_))
                             (let ((_%$%e350026350283%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl350025350280%_))))
                               (let ((_%$%tl350028350288%_
                                      (##cdr _%$%e350026350283%_))
                                     (_%$%hd350027350286%_
                                      (##car _%$%e350026350283%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl350028350288%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl350022350272%_))
                                         (let ((_%__splice354186354187%_
                                                (let ()
                                                  (##fast-call
                                                   gx#syntax-split-splice->vector
                                                   _%$%tl350022350272%_
                                                   '0))))
                                           (let ((_%$%tl350031350293%_
                                                  (##vector-ref
                                                   _%__splice354186354187%_
                                                   '1))
                                                 (_%$%target350029350291%_
                                                  (##vector-ref
                                                   _%__splice354186354187%_
                                                   '0)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl350031350293%_))
                                                 (_%__match354239354240%_
                                                  _%$%e350017350259%_
                                                  _%$%hd350018350262%_
                                                  _%$%tl350019350264%_
                                                  _%$%e350020350267%_
                                                  _%$%hd350021350270%_
                                                  _%$%tl350022350272%_
                                                  _%$%e350023350275%_
                                                  _%$%hd350024350278%_
                                                  _%$%tl350025350280%_
                                                  _%$%e350026350283%_
                                                  _%$%hd350027350286%_
                                                  _%$%tl350028350288%_
                                                  _%__splice354186354187%_
                                                  _%$%target350029350291%_
                                                  _%$%tl350031350293%_)
                                                 (_%__kont354196354197%_))))
                                         (_%__kont354196354197%_))
                                     (_%__kont354196354197%_))))
                             (_%__kont354196354197%_))
                         (_%__kont354196354197%_))
                     (_%__kont354196354197%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354196354197%_))))
                                             (_%__kont354196354197%_))
                                         (_%__match354247354248%_
                                          _%$%e350017350259%_
                                          _%$%hd350018350262%_
                                          _%$%tl350019350264%_))
                                     (_%__kont354196354197%_))))
                             (_%__kont354196354197%_))))))))
        (if (let ((__tmp355036
                   (lambda (_%block349974%_)
                     (let* ((_%block349985%_ _%block349974%_)
                            (_%exit349997%_
                             (##unchecked-structure-ref
                              _%block349985%_
                              '3
                              '#f
                              '#f))
                            (_%expr349999%_
                             (if (##structure-direct-instance-of?
                                  _%exit349997%_
                                  'gxc#flow-branch::t)
                                 (##unchecked-structure-ref
                                  _%exit349997%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%block349985%_
                                  '2
                                  '#f
                                  '#f)))
                            (_%$e350002%_
                             (if _%edge349970%_
                                 '#f
                                 (and (##structure-direct-instance-of?
                                       _%exit349997%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (declare (not safe))
                                        (_%tail-call349972%_
                                         _%expr349999%_))))))
                       (if _%$e350002%_
                           (let ((_%call350005%_ _%$e350002%_))
                             (set! _%edge349970%_
                                   (cons _%block349985%_ _%call350005%_))
                             '#t)
                           (not (let ()
                                  (declare (not safe))
                                  (_%mentions-id?349971%_ _%expr349999%_)))))))
                  (__tmp355035
                   (##direct-structure-ref
                    _%graph349966%_
                    '2
                    gxc#flow-graph::t
                    '#f)))
              (##fast-call andmap__0 __tmp355036 __tmp355035))
            _%edge349970%_
            '#f))))
  (define gxc#loop-carried-facts
    (lambda (_%facts349889%_ _%formals349890%_ _%args349891%_)
      (letrec* ((_%varying349893%_
                 (let ((__tmp355037
                        (lambda (_%id349905%_ _%arg349906%_)
                          (if (let* ((_%__stx354292354293%_ _%arg349906%_)
                                     (_%$%g349909349922%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx354292354293%_)))))
                                (let ((_%__kont354294354295%_
                                       (lambda (_%$%g349911349950%_)
                                         (let ()
                                           (##fast-call
                                            gxc#compile-free-identifier=?
                                            _%id349905%_
                                            _%$%g349911349950%_))))
                                      (_%__kont354296354297%_ (lambda () '#f)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx354292354293%_))
                                      (let ((_%$%e349912349934%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx354292354293%_))))
                                        (let ((_%$%tl349914349939%_
                                               (##cdr _%$%e349912349934%_))
                                              (_%$%hd349913349937%_
                                               (##car _%$%e349912349934%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd349913349937%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd349913349937%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl349914349939%_))
                                                      (let ((_%$%e349915349942%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl349914349939%_))))
                                                        (let ((_%$%tl349917349947%_
                                                               (##cdr _%$%e349915349942%_))
                                                              (_%$%hd349916349945%_
                                                               (##car _%$%e349915349942%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl349917349947%_))
                      (_%__kont354294354295%_ _%$%hd349916349945%_)
                      (_%__kont354296354297%_))))
              (_%__kont354296354297%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354296354297%_))
                                              (_%__kont354296354297%_))))
                                      (_%__kont354296354297%_))))
                              '#f
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id349905%_))))))
                   (##fast-call
                    filter-map__1
                    __tmp355037
                    _%formals349890%_
                    _%args349891%_)))
                (_%varies?349896%_
                 (lambda (_%term349900%_)
                   (if (pair? _%term349900%_)
                       (let ((_%$e349902%_
                              (let ((__tmp355038 (##car _%term349900%_)))
                                (declare (not safe))
                                (_%varies?349896%_ __tmp355038))))
                         (if _%$e349902%_
                             _%$e349902%_
                             (let ((__tmp355039 (##cdr _%term349900%_)))
                               (declare (not safe))
                               (_%varies?349896%_ __tmp355039))))
                       (memq _%term349900%_ _%varying349893%_)))))
        (filter (lambda (_%proof349898%_)
                  (not (let ((__tmp355040
                              (##direct-structure-ref
                               _%proof349898%_
                               '1
                               gxc#inference-proof::t
                               '#f)))
                         (declare (not safe))
                         (_%varies?349896%_ __tmp355040))))
                _%facts349889%_))))
  (define gxc#rewrite-loop-checks!__%
    (lambda (_%graph349710%_
             _%baseline349711%_
             _%analysis349712%_
             _%improve349713%_
             _%first349714%_)
      (letrec* ((_%changed?349716%_ '#f))
        (for-each
         (lambda (_%block349718%_)
           (let* ((_%block349729%_ _%block349718%_)
                  (_%exit349741%_
                   (##unchecked-structure-ref _%block349729%_ '3 '#f '#f))
                  (_%test?349743%_
                   (##structure-direct-instance-of?
                    _%exit349741%_
                    'gxc#flow-branch::t))
                  (_%site349748%_
                   (if _%test?349743%_
                       (##direct-structure-ref
                        _%exit349741%_
                        '1
                        gxc#flow-branch::t
                        '#f)
                       (##unchecked-structure-ref _%block349729%_ '2 '#f '#f)))
                  (_%$%before349750349785%_
                   (let* ((_%h349759%_
                           (##direct-structure-ref
                            _%baseline349711%_
                            '1
                            gxc#flow-analysis::t
                            '#f))
                          (_%key349762%_
                           (##unchecked-structure-ref
                            _%block349729%_
                            '1
                            '#f
                            '#f))
                          (_%key349783%_
                           (let ((_%owner349775%_ _%h349759%_)
                                 (_%candidate349777%_ _%key349762%_))
                             _%candidate349777%_)))
                     (##fast-call __hash-get _%h349759%_ _%key349783%_))))
             (if _%$%before349750349785%_
                 (let* ((_%before349788%_ _%$%before349750349785%_)
                        (_%$%after349790349823%_
                         (let* ((_%h349797%_
                                 (##direct-structure-ref
                                  _%analysis349712%_
                                  '1
                                  gxc#flow-analysis::t
                                  '#f))
                                (_%key349800%_
                                 (##unchecked-structure-ref
                                  _%block349729%_
                                  '1
                                  '#f
                                  '#f))
                                (_%key349821%_
                                 (let ((_%owner349813%_ _%h349797%_)
                                       (_%candidate349815%_ _%key349800%_))
                                   _%candidate349815%_)))
                           (##fast-call
                            __hash-get
                            _%h349797%_
                            _%key349821%_))))
                   (if _%$%after349790349823%_
                       (let* ((_%after349826%_ _%$%after349790349823%_)
                              (_%$%replacement349828349830%_
                               (_%improve349713%_
                                _%site349748%_
                                _%test?349743%_
                                _%before349788%_
                                _%after349826%_)))
                         (if _%$%replacement349828349830%_
                             (let ((_%replacement349832%_
                                    _%$%replacement349828349830%_))
                               (if (or (eq? _%first349714%_ _%baseline349711%_)
                                       (_%improve349713%_
                                        _%site349748%_
                                        _%test?349743%_
                                        (let* ((_%h349847%_
                                                (##direct-structure-ref
                                                 _%first349714%_
                                                 '1
                                                 gxc#flow-analysis::t
                                                 '#f))
                                               (_%key349850%_
                                                (##unchecked-structure-ref
                                                 _%block349729%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%key349871%_
                                                (let ((_%owner349863%_
                                                       _%h349847%_)
                                                      (_%candidate349865%_
                                                       _%key349850%_))
                                                  _%candidate349865%_)))
                                          (##fast-call
                                           __hash-get
                                           _%h349847%_
                                           _%key349871%_))
                                        _%after349826%_))
                                   (set! _%changed?349716%_ '#t)
                                   '#!void)
                               (if _%test?349743%_
                                   (##direct-structure-set!
                                    _%exit349741%_
                                    _%replacement349832%_
                                    '1
                                    gxc#flow-branch::t
                                    '#f)
                                   (##unchecked-structure-set!
                                    _%block349729%_
                                    _%replacement349832%_
                                    '2
                                    '#f
                                    '#f)))
                             '#f))
                       '#f))
                 '#f)))
         (##direct-structure-ref _%graph349710%_ '2 gxc#flow-graph::t '#f))
        _%changed?349716%_)))
  (define gxc#rewrite-loop-checks!__0
    (lambda (_%graph349876%_
             _%baseline349877%_
             _%analysis349878%_
             _%improve349879%_)
      (let ((_%first349881%_ _%baseline349877%_))
        (gxc#rewrite-loop-checks!__%
         _%graph349876%_
         _%baseline349877%_
         _%analysis349878%_
         _%improve349879%_
         _%first349881%_))))
  (define gxc#rewrite-loop-checks!
    (lambda (_g355041_
             _g355042_
             _g355043_
             _g355044_
             #!optional
             (_g355045_ '#!missing-argument))
      (cond ((##eq? _g355045_ '#!missing-argument)
             (gxc#rewrite-loop-checks!__0
              _g355041_
              _g355042_
              _g355043_
              _g355044_))
            (else
             (gxc#rewrite-loop-checks!__%
              _g355041_
              _g355042_
              _g355043_
              _g355044_
              _g355045_)))))
  (define gxc#improve-loop-region
    (lambda (_%expr349614%_
             _%before349615%_
             _%after349616%_
             _%transfer349617%_
             _%split349618%_
             _%join349619%_
             _%improve349620%_)
      (let ((_%graph349622%_
             (let () (##fast-call gxc#lower-flow-graph _%expr349614%_))))
        (letrec ((_%analyze349626%_
                  (lambda (_%facts349642%_)
                    (let* ((_%graph349644%_ _%graph349622%_)
                           (_%incoming349647%_ _%facts349642%_)
                           (_%transfer349650%_ _%transfer349617%_)
                           (_%split349653%_ _%split349618%_)
                           (_%join349656%_ _%join349619%_)
                           (_%visit349659%_ '#f)
                           (_%graph349666%_
                            (let ((_%val349663%_ _%graph349644%_))
                              _%val349663%_))
                           (_%incoming349687%_
                            (let ((_%val349677%_ _%incoming349647%_))
                              (if (or (not _%val349677%_)
                                      (let ()
                                        (##fast-call
                                         list-of?__1
                                         true
                                         _%val349677%_)))
                                  _%val349677%_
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
                                       _%val349677%_))
                                    '#!void))))
                           (_%transfer349693%_
                            (let ((_%val349690%_ _%transfer349650%_))
                              (if (procedure? _%val349690%_)
                                  _%val349690%_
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
                                       _%val349690%_))
                                    '#!void))))
                           (_%split349699%_
                            (let ((_%val349696%_ _%split349653%_))
                              (if (procedure? _%val349696%_)
                                  _%val349696%_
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
                                       _%val349696%_))
                                    '#!void))))
                           (_%join349705%_
                            (let ((_%val349702%_ _%join349656%_))
                              (if (procedure? _%val349702%_)
                                  _%val349702%_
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
                                       _%val349702%_))
                                    '#!void)))))
                      (##fast-call
                       gxc#__analyze-flow-graph__%
                       _%graph349666%_
                       _%incoming349687%_
                       _%transfer349693%_
                       _%split349699%_
                       _%join349705%_
                       _%visit349659%_)))))
          (if (gxc#rewrite-loop-checks!__0
               _%graph349622%_
               (let ()
                 (declare (not safe))
                 (_%analyze349626%_ _%before349615%_))
               (let ()
                 (declare (not safe))
                 (_%analyze349626%_ _%after349616%_))
               _%improve349620%_)
              (let* ((_%graph349628%_ _%graph349622%_)
                     (_%graph349635%_
                      (let ((_%val349632%_ _%graph349628%_)) _%val349632%_)))
                (##fast-call gxc#__flow-graph->syntax _%graph349635%_))
              '#f)))))
  (define gxc#loop-operator
    (lambda (_%id349610%_ _%formals349611%_ _%body349612%_)
      (cons '%#letrec-values
            (cons (cons (cons (cons _%id349610%_ '())
                              (cons (cons '%#lambda
                                          (cons _%formals349611%_
                                                (cons _%body349612%_ '())))
                                    '()))
                        '())
                  (cons (cons '%#ref (cons _%id349610%_ '())) '())))))
  (define gxc#install-peeled-worker!
    (lambda (_%edge349580%_
             _%hot349581%_
             _%id349582%_
             _%formals349583%_
             _%args349584%_)
      (let* ((_%fresh349588%_
              (map (lambda (_%_349586%_)
                     (let () (##fast-call gxc#generate-runtime-temporary__0)))
                   (cons _%id349582%_ _%formals349583%_)))
             (_%body349605%_
              (let ((__tmp355047
                     (map cons
                          (cons _%id349582%_ _%formals349583%_)
                          _%fresh349588%_))
                    (__tmp355046
                     (let* ((_%graph349590%_ _%hot349581%_)
                            (_%graph349597%_
                             (let ((_%val349594%_ _%graph349590%_))
                               (if (##structure-direct-instance-of?
                                    _%val349594%_
                                    'gxc#flow-graph::t)
                                   _%val349594%_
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
                                        _%val349594%_))
                                     '#!void)))))
                       (##fast-call
                        gxc#__flow-graph->syntax
                        _%graph349597%_))))
                (##fast-call
                 gxc#apply-expression-subst*__%
                 '#f
                 __tmp355047
                 __tmp355046)))
             (_%worker349607%_
              (gxc#loop-operator
               (car _%fresh349588%_)
               (cdr _%fresh349588%_)
               _%body349605%_)))
        (##direct-structure-set!
         _%edge349580%_
         (let ((__tmp355049
                (cons '%#call (cons _%worker349607%_ _%args349584%_)))
               (__tmp355048
                (##direct-structure-ref
                 _%edge349580%_
                 '2
                 gxc#flow-block::t
                 '#f)))
           (##fast-call gxc#xform-wrap-source __tmp355049 __tmp355048))
         '2
         gxc#flow-block::t
         '#f))))
  (define gxc#has-loop-extent?
    (lambda (_%facts349576%_)
      (if _%facts349576%_
          (let ((__tmp355050
                 (lambda (_%p349578%_)
                   (eq? (car (##direct-structure-ref
                              _%p349578%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        'extent))))
            (##fast-call ormap__0 __tmp355050 _%facts349576%_))
          '#f)))
  (define gxc#loop-index-base
    (lambda (_%i349552%_
             _%init349553%_
             _%stable349554%_
             _%operand349555%_
             _%call349556%_)
      (letrec ((_%record349558%_
                (lambda (_%goal349573%_ _%facts349574%_)
                  (cons (##structure
                         gxc#inference-proof::t
                         _%goal349573%_
                         _%init349553%_
                         '())
                        _%facts349574%_))))
        (let ((_%$e349560%_
               (_%operand349555%_ _%init349553%_ _%stable349554%_)))
          (if _%$e349560%_
              (let* ((_%seed349563%_ _%$e349560%_)
                     (_%base349565%_
                      (let ((__tmp355051
                             (cons 'index-start
                                   (cons _%i349552%_
                                         (cons _%seed349563%_ '())))))
                        (declare (not safe))
                        (_%record349558%_ __tmp355051 _%stable349554%_))))
                (if (let ()
                      (##fast-call gxc#compile-target-fixnum? _%seed349563%_))
                    (let ((__tmp355054
                           (cons (if (< _%seed349563%_ '0)
                                     'negative
                                     'nonnegative)
                                 (cons _%seed349563%_ '())))
                          (__tmp355052
                           (let ((__tmp355053
                                  (cons 'fixnum (cons _%seed349563%_ '()))))
                             (declare (not safe))
                             (_%record349558%_ __tmp355053 _%base349565%_))))
                      (declare (not safe))
                      (_%record349558%_ __tmp355054 __tmp355052))
                    _%base349565%_))
              (let ((_%$e349567%_
                     (_%call349556%_ _%init349553%_ _%stable349554%_)))
                (if _%$e349567%_
                    (let* ((_%term349570%_ _%$e349567%_)
                           (__tmp355055
                            (cons 'index-start-call
                                  (cons _%i349552%_ _%term349570%_))))
                      (declare (not safe))
                      (_%record349558%_ __tmp355055 _%stable349554%_))
                    '())))))))
  (define gxc#__loop-index-invariants
    (lambda (_%formals349404%_
             _%init349405%_
             _%args349406%_
             _%stable349407%_
             _%edge349408%_
             _%rules349409%_
             _%operand349410%_
             _%call349411%_)
      (let ((_%rules349420%_ _%rules349409%_))
        (letrec* ((_%facts349432%_ _%stable349407%_)
                  (_%extents349435%_
                   (let ((__tmp355056
                          (lambda (_%p349508%_)
                            (let* ((_%$%g349509349521%_
                                    (##direct-structure-ref
                                     _%p349508%_
                                     '1
                                     gxc#inference-proof::t
                                     '#f))
                                   (_%$%else349511349529%_ (lambda () '#f))
                                   (_%$%K349513349534%_
                                    (lambda (_%container349532%_)
                                      _%container349532%_)))
                              (if (pair? _%$%g349509349521%_)
                                  (let ((_%$%hd349514349537%_
                                         (##car _%$%g349509349521%_))
                                        (_%$%tl349515349539%_
                                         (##cdr _%$%g349509349521%_)))
                                    (if (##eq? _%$%hd349514349537%_ 'extent)
                                        (if (pair? _%$%tl349515349539%_)
                                            (let ((_%$%hd349516349542%_
                                                   (##car _%$%tl349515349539%_))
                                                  (_%$%tl349517349544%_
                                                   (##cdr _%$%tl349515349539%_)))
                                              (let ((_%container349547%_
                                                     _%$%hd349516349542%_))
                                                (if (pair? _%$%tl349517349544%_)
                                                    (let ((_%$%tl349519349549%_
                                                           (##cdr _%$%tl349517349544%_)))
                                                      (if (null? _%$%tl349519349549%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K349513349534%_
                                                             _%container349547%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%else349511349529%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else349511349529%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else349511349529%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else349511349529%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else349511349529%_)))))))
                     (##fast-call filter-map__0 __tmp355056 _%stable349407%_)))
                  (_%proven?349436%_
                   (lambda (_%in349505%_ _%goal349506%_)
                     (eq? (##direct-structure-ref
                           (let ()
                             (##fast-call
                              gxc#inference-query__0
                              _%rules349420%_
                              _%in349505%_
                              _%goal349506%_))
                           '1
                           gxc#inference-answer::t
                           '#f)
                          'proven)))
                  (_%fact349437%_
                   (lambda (_%goal349502%_ _%site349503%_)
                     (##structure
                      gxc#inference-proof::t
                      _%goal349502%_
                      _%site349503%_
                      '()))))
          (if (gxc#has-loop-extent? _%edge349408%_)
              (for-each
               (lambda (_%formal349439%_ _%init349440%_ _%arg349441%_)
                 (let* ((_%i349443%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%formal349439%_)))
                        (_%$%g349444349456%_ (_%call349411%_ _%arg349441%_))
                        (_%$%else349446349464%_ (lambda () '#!void))
                        (_%$%K349448349478%_
                         (lambda (_%delta349467%_ _%index349468%_ _%op349469%_)
                           (if (eq? _%index349468%_ _%i349443%_)
                               (let ((_%base349471%_
                                      (gxc#loop-index-base
                                       _%i349443%_
                                       _%init349440%_
                                       _%stable349407%_
                                       _%operand349410%_
                                       _%call349411%_))
                                     (_%step349472%_
                                      (cons (let ((__tmp355057
                                                   (cons 'index-update
                                                         (cons _%i349443%_
                                                               (cons _%op349469%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%delta349467%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%fact349437%_
                                               __tmp355057
                                               _%arg349441%_))
                                            _%edge349408%_)))
                                 (if (and (let ((__tmp355058
                                                 (cons 'index-floor-base
                                                       (cons _%i349443%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?349436%_
                                             _%base349471%_
                                             __tmp355058))
                                          (let ((__tmp355059
                                                 (cons 'index-floor-step
                                                       (cons _%i349443%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?349436%_
                                             _%step349472%_
                                             __tmp355059)))
                                     (set! _%facts349432%_
                                           (cons (let ((__tmp355060
                                                        (cons 'fixnum
                                                              (cons _%i349443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%fact349437%_
                                                    __tmp355060
                                                    _%formal349439%_))
                                                 (cons (let ((__tmp355061
                                                              (cons 'index-natural
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%i349443%_ '()))))
                 (declare (not safe))
                 (_%fact349437%_ __tmp355061 _%formal349439%_))
               _%facts349432%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (let ((__tmp355062
                                                (cons 'index-ceiling-step
                                                      (cons _%i349443%_ '()))))
                                           (declare (not safe))
                                           (_%proven?349436%_
                                            _%step349472%_
                                            __tmp355062))
                                         (for-each
                                          (lambda (_%v349476%_)
                                            (if (let ((__tmp355063
                                                       (cons 'index-ceiling-base
                                                             (cons _%i349443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%v349476%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%proven?349436%_
                                                   _%base349471%_
                                                   __tmp355063))
                                                (set! _%facts349432%_
                                                      (cons (let ((__tmp355064
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'fixnum (cons _%i349443%_ '()))))
                      (declare (not safe))
                      (_%fact349437%_ __tmp355064 _%formal349439%_))
                    (cons (let ((__tmp355065
                                 (cons 'before-end
                                       (cons _%v349476%_
                                             (cons _%i349443%_ '())))))
                            (declare (not safe))
                            (_%fact349437%_ __tmp355065 _%formal349439%_))
                          _%facts349432%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void))
                                          _%extents349435%_)
                                         '#!void)))
                               '#!void))))
                   (if (pair? _%$%g349444349456%_)
                       (let ((_%$%hd349449349481%_ (##car _%$%g349444349456%_))
                             (_%$%tl349450349483%_
                              (##cdr _%$%g349444349456%_)))
                         (let ((_%op349486%_ _%$%hd349449349481%_))
                           (if (pair? _%$%tl349450349483%_)
                               (let ((_%$%hd349451349488%_
                                      (##car _%$%tl349450349483%_))
                                     (_%$%tl349452349490%_
                                      (##cdr _%$%tl349450349483%_)))
                                 (let ((_%index349493%_ _%$%hd349451349488%_))
                                   (if (pair? _%$%tl349452349490%_)
                                       (let ((_%$%hd349453349495%_
                                              (##car _%$%tl349452349490%_))
                                             (_%$%tl349454349497%_
                                              (##cdr _%$%tl349452349490%_)))
                                         (if (exact-integer?
                                              _%$%hd349453349495%_)
                                             (let ((_%delta349500%_
                                                    _%$%hd349453349495%_))
                                               (if (null? _%$%tl349454349497%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K349448349478%_
                                                      _%delta349500%_
                                                      _%index349493%_
                                                      _%op349486%_))
                                                   '#!void))
                                             '#!void))
                                       '#!void)))
                               '#!void)))
                       '#!void)))
               _%formals349404%_
               _%init349405%_
               _%args349406%_)
              '#!void)
          _%facts349432%_))))
  (define gxc#loop-index-invariants
    (lambda (_%formals349376%_
             _%init349377%_
             _%args349378%_
             _%stable349379%_
             _%edge349380%_
             _%rules349381%_
             _%operand349382%_
             _%call349383%_)
      (let ((_%rules349392%_
             (let ((_g354846_ _%rules349381%_))
               (if (##structure-direct-instance-of? _g354846_ 'HashTable::t)
                   _g354846_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g354846_))))))
        (gxc#__loop-index-invariants
         _%formals349376%_
         _%init349377%_
         _%args349378%_
         _%stable349379%_
         _%edge349380%_
         _%rules349392%_
         _%operand349382%_
         _%call349383%_))))
  (define gxc#specialize-loop-body
    (lambda (_%expr349151%_
             _%id349152%_
             _%formals349153%_
             _%body349154%_
             _%init349155%_
             _%stable349156%_
             _%transfer349157%_
             _%split349158%_
             _%join349159%_
             _%after-args349160%_
             _%improve349161%_
             _%induct349162%_
             _%copy?349163%_
             _%lower349164%_)
      (letrec* ((_%graph349166%_
                 (let () (##fast-call gxc#lower-flow-graph _%body349154%_)))
                (_%analyze349169%_
                 (lambda (_%graph349308%_ _%facts349309%_)
                   (let* ((_%graph349311%_ _%graph349308%_)
                          (_%incoming349314%_ _%facts349309%_)
                          (_%transfer349317%_ _%transfer349157%_)
                          (_%split349320%_ _%split349158%_)
                          (_%join349323%_ _%join349159%_)
                          (_%visit349326%_ '#f)
                          (_%graph349333%_
                           (let ((_%val349330%_ _%graph349311%_))
                             (if (##structure-direct-instance-of?
                                  _%val349330%_
                                  'gxc#flow-graph::t)
                                 _%val349330%_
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
                                      _%val349330%_))
                                   '#!void))))
                          (_%incoming349354%_
                           (let ((_%val349344%_ _%incoming349314%_))
                             (if (or (not _%val349344%_)
                                     (let ()
                                       (##fast-call
                                        list-of?__1
                                        true
                                        _%val349344%_)))
                                 _%val349344%_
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
                                      _%val349344%_))
                                   '#!void))))
                          (_%transfer349360%_
                           (let ((_%val349357%_ _%transfer349317%_))
                             (if (procedure? _%val349357%_)
                                 _%val349357%_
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
                                      _%val349357%_))
                                   '#!void))))
                          (_%split349366%_
                           (let ((_%val349363%_ _%split349320%_))
                             (if (procedure? _%val349363%_)
                                 _%val349363%_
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
                                      _%val349363%_))
                                   '#!void))))
                          (_%join349372%_
                           (let ((_%val349369%_ _%join349323%_))
                             (if (procedure? _%val349369%_)
                                 _%val349369%_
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
                                      _%val349369%_))
                                   '#!void)))))
                     (##fast-call
                      gxc#__analyze-flow-graph__%
                      _%graph349333%_
                      _%incoming349354%_
                      _%transfer349360%_
                      _%split349366%_
                      _%join349372%_
                      _%visit349326%_)))))
        (let ((_%$%_349170349172%_
               (##fx<= (##length
                        (##unchecked-structure-ref _%graph349166%_ '2 '#f '#f))
                       '24)))
          (if _%$%_349170349172%_
              (let* ((_%_349174%_ _%$%_349170349172%_)
                     (_%$%back349175349177%_
                      (gxc#loop-back-edge
                       _%graph349166%_
                       _%id349152%_
                       _%formals349153%_)))
                (if _%$%back349175349177%_
                    (let* ((_%back349179%_ _%$%back349175349177%_)
                           (_%edge349182%_ (##car _%back349179%_))
                           (_%args349184%_
                            (let ((__tmp355066
                                   (let ((__tmp355067 (##cdr _%back349179%_)))
                                     (##fast-call gx#stx-cdr __tmp355067))))
                              (##fast-call gx#stx-cdr __tmp355066)))
                           (_%baseline349186%_
                            (if _%copy?349163%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze349169%_ _%graph349166%_ '()))
                                '#f))
                           (_%initial349188%_
                            (if (and _%baseline349186%_
                                     (null? _%stable349156%_))
                                _%baseline349186%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze349169%_
                                   _%graph349166%_
                                   _%stable349156%_))))
                           (_%edge-in349230%_
                            (if _%initial349188%_
                                (let* ((_%h349204%_
                                        (##unchecked-structure-ref
                                         _%initial349188%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%key349207%_
                                        (##direct-structure-ref
                                         _%edge349182%_
                                         '1
                                         gxc#flow-block::t
                                         '#f))
                                       (_%key349228%_
                                        (let ((_%owner349220%_ _%h349204%_)
                                              (_%candidate349222%_
                                               _%key349207%_))
                                          _%candidate349222%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h349204%_
                                   _%key349228%_))
                                '#f))
                           (_%edge-facts349232%_
                            (if _%edge-in349230%_
                                (_%after-args349160%_
                                 _%edge-in349230%_
                                 (if _%copy?349163%_
                                     _%args349184%_
                                     (cons (##direct-structure-ref
                                            _%edge349182%_
                                            '2
                                            gxc#flow-block::t
                                            '#f)
                                           '())))
                                '#f))
                           (_%invariants349234%_
                            (_%induct349162%_
                             _%formals349153%_
                             _%init349155%_
                             _%args349184%_
                             _%stable349156%_
                             _%edge-facts349232%_)))
                      (if _%copy?349163%_
                          (let* ((_%first349237%_
                                  (if (eq? _%stable349156%_
                                           _%invariants349234%_)
                                      _%initial349188%_
                                      (let ()
                                        (declare (not safe))
                                        (_%analyze349169%_
                                         _%graph349166%_
                                         _%invariants349234%_))))
                                 (_%in349275%_
                                  (let* ((_%h349249%_
                                          (##unchecked-structure-ref
                                           _%first349237%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%key349252%_
                                          (##direct-structure-ref
                                           _%edge349182%_
                                           '1
                                           gxc#flow-block::t
                                           '#f))
                                         (_%key349273%_
                                          (let ((_%owner349265%_ _%h349249%_)
                                                (_%candidate349267%_
                                                 _%key349252%_))
                                            _%candidate349267%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h349249%_
                                     _%key349273%_)))
                                 (_%facts349278%_
                                  (if _%in349275%_
                                      (gxc#loop-carried-facts
                                       (_%after-args349160%_
                                        _%in349275%_
                                        _%args349184%_)
                                       _%formals349153%_
                                       _%args349184%_)
                                      '#f))
                                 (_%hot349280%_
                                  (if (pair? _%facts349278%_)
                                      (let ()
                                        (##fast-call
                                         gxc#lower-flow-graph
                                         _%body349154%_))
                                      '#f))
                                 (_%peel?349282%_
                                  (if _%hot349280%_
                                      (gxc#rewrite-loop-checks!__%
                                       _%hot349280%_
                                       _%baseline349186%_
                                       (let ()
                                         (declare (not safe))
                                         (_%analyze349169%_
                                          _%hot349280%_
                                          _%facts349278%_))
                                       _%improve349161%_
                                       _%first349237%_)
                                      '#f))
                                 (_%entry-changed?349284%_
                                  (if (pair? _%invariants349234%_)
                                      (gxc#rewrite-loop-checks!__0
                                       _%graph349166%_
                                       _%baseline349186%_
                                       _%first349237%_
                                       _%improve349161%_)
                                      '#f)))
                            (if _%peel?349282%_
                                (gxc#install-peeled-worker!
                                 _%edge349182%_
                                 _%hot349280%_
                                 _%id349152%_
                                 _%formals349153%_
                                 _%args349184%_)
                                '#!void)
                            (if (or _%peel?349282%_ _%entry-changed?349284%_)
                                (_%lower349164%_
                                 (let ((__tmp355068
                                        (cons '%#call
                                              (cons (gxc#loop-operator
                                                     _%id349152%_
                                                     _%formals349153%_
                                                     (let* ((_%graph349290%_
                                                             _%graph349166%_)
                                                            (_%graph349297%_
                                                             (let ((_%val349294%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%graph349290%_))
                       _%val349294%_)))
               (##fast-call gxc#__flow-graph->syntax _%graph349297%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%init349155%_))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp355068
                                    _%expr349151%_))
                                 '#f)
                                '#f))
                          (if (eq? _%stable349156%_ _%invariants349234%_)
                              '#f
                              (_%lower349164%_
                               _%expr349151%_
                               _%invariants349234%_))))
                    '#f))
              '#f)))))
  (define gxc#__peel-proof-loop
    (lambda (_%expr348632%_
             _%entry-facts348633%_
             _%transfer348634%_
             _%split348635%_
             _%join348636%_
             _%after-args348637%_
             _%improve348638%_
             _%rules348639%_
             _%operand348640%_
             _%call348641%_
             _%lower348642%_)
      (let* ((_%rules348651%_ _%rules348639%_)
             (_%__stx354318354319%_ _%expr348632%_)
             (_%$%g348664348735%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354318354319%_)))))
        (let ((_%__kont354320354321%_
               (lambda (_%$%g348666348903%_
                        _%$%g348667348904%_
                        _%$%g348668348905%_
                        _%$%g348669348906%_
                        _%$%g348670348907%_)
                 (let* ((_%formals348984%_
                         (let ((__tmp355069
                                (lambda (_%$%g348976348979%_
                                         _%$%g348977348981%_)
                                  (cons _%$%g348976348979%_
                                        _%$%g348977348981%_))))
                           (##fast-call
                            foldr__0
                            __tmp355069
                            '()
                            _%$%g348669348906%_)))
                        (_%init348993%_
                         (let ((__tmp355070
                                (lambda (_%$%g348985348988%_
                                         _%$%g348986348990%_)
                                  (cons _%$%g348985348988%_
                                        _%$%g348986348990%_))))
                           (##fast-call
                            foldr__0
                            __tmp355070
                            '()
                            _%$%g348666348903%_)))
                        (_%copy?348995%_
                         (not (gxc#apply-loop-copy-barrier
                               _%$%g348668348905%_)))
                        (_%indexed?348997%_
                         (gxc#has-loop-extent? _%entry-facts348633%_)))
                   (if (or _%copy?348995%_
                           _%indexed?348997%_
                           (eq? (let ()
                                  (##fast-call
                                   gxc#stx-car-e
                                   _%$%g348668348905%_))
                                '%#if))
                       (let* ((_%stable349006%_
                               (if (pair? _%entry-facts348633%_)
                                   (_%after-args348637%_
                                    _%entry-facts348633%_
                                    (cons _%$%g348668348905%_ _%init348993%_))
                                   '()))
                              (_%related349079%_
                               (if _%indexed?348997%_
                                   (if (pair? _%formals348984%_)
                                       (if (pair? (##cdr _%formals348984%_))
                                           (let ((_%edges349008%_ '()))
                                             (letrec ((_%record349010%_
                                                       (lambda (_%args349076%_
                                                                _%_349077%_)
                                                         (set! _%edges349008%_
                                                               (cons _%args349076%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%edges349008%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let* ((_%stx349012%_
                                                           _%$%g348668348905%_)
                                                          (_%id349015%_
                                                           _%$%g348670348907%_)
                                                          (_%record349018%_
                                                           _%record349010%_)
                                                          (_%record349025%_
                                                           (let ((_%val349022%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%record349018%_))
                     _%val349022%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (gxc#__find-loop-uses__%
                                                      '#f
                                                      _%id349015%_
                                                      _%record349025%_
                                                      _%stx349012%_))
                                                   '#f
                                                   (let* ((_%formals349042%_
                                                           _%formals348984%_)
                                                          (_%init349045%_
                                                           _%init348993%_)
                                                          (_%edges349048%_
                                                           _%edges349008%_)
                                                          (_%rules349051%_
                                                           _%rules348651%_)
                                                          (_%operand349058%_
                                                           (lambda (_%$%g349053349055%_)
                                                             (_%operand348640%_
                                                              _%$%g349053349055%_
                                                              _%stable349006%_)))
                                                          (_%call349061%_
                                                           _%call348641%_)
                                                          (_%rules349065%_
                                                           _%rules349051%_))
                                                     (gxc#__loop-index-relations
                                                      _%formals349042%_
                                                      _%init349045%_
                                                      _%edges349048%_
                                                      _%rules349065%_
                                                      _%operand349058%_
                                                      _%call349061%_)))))
                                           '#f)
                                       '#f)
                                   '#f))
                              (_%facts349081%_
                               (if _%related349079%_
                                   (append _%related349079%_ _%stable349006%_)
                                   _%stable349006%_))
                              (_%$e349145%_
                               (if (or _%copy?348995%_ (not _%related349079%_))
                                   (gxc#specialize-loop-body
                                    _%expr348632%_
                                    _%$%g348670348907%_
                                    _%formals348984%_
                                    _%$%g348668348905%_
                                    _%init348993%_
                                    _%facts349081%_
                                    _%transfer348634%_
                                    _%split348635%_
                                    _%join348636%_
                                    _%after-args348637%_
                                    _%improve348638%_
                                    (lambda (_%$%g349086349092%_
                                             _%$%g349087349094%_
                                             _%$%g349088349096%_
                                             _%$%g349089349098%_
                                             _%$%g349090349100%_)
                                      (let* ((_%formals349103%_
                                              _%$%g349086349092%_)
                                             (_%init349106%_
                                              _%$%g349087349094%_)
                                             (_%args349109%_
                                              _%$%g349088349096%_)
                                             (_%stable349112%_
                                              _%$%g349089349098%_)
                                             (_%edge349115%_
                                              _%$%g349090349100%_)
                                             (_%rules349118%_ _%rules348651%_)
                                             (_%operand349121%_
                                              _%operand348640%_)
                                             (_%call349124%_ _%call348641%_)
                                             (_%rules349128%_ _%rules349118%_))
                                        (gxc#__loop-index-invariants
                                         _%formals349103%_
                                         _%init349106%_
                                         _%args349109%_
                                         _%stable349112%_
                                         _%edge349115%_
                                         _%rules349128%_
                                         _%operand349121%_
                                         _%call349124%_)))
                                    _%copy?348995%_
                                    _%lower348642%_)
                                   '#f)))
                         (if _%$e349145%_
                             _%$e349145%_
                             (if _%related349079%_
                                 (_%lower348642%_
                                  _%expr348632%_
                                  _%facts349081%_)
                                 '#f)))
                       '#f))))
              (_%__kont354326354327%_ (lambda () '#f)))
          (let ((_%__match354409354410%_
                 (lambda (_%$%e348671348747%_
                          _%$%hd348672348750%_
                          _%$%tl348673348752%_
                          _%$%e348674348755%_
                          _%$%hd348675348758%_
                          _%$%tl348676348760%_
                          _%$%e348677348763%_
                          _%$%hd348678348766%_
                          _%$%tl348679348768%_
                          _%$%e348680348771%_
                          _%$%hd348681348774%_
                          _%$%tl348682348776%_
                          _%$%e348683348779%_
                          _%$%hd348684348782%_
                          _%$%tl348685348784%_
                          _%$%e348686348787%_
                          _%$%hd348687348790%_
                          _%$%tl348688348792%_
                          _%$%e348689348795%_
                          _%$%hd348690348798%_
                          _%$%tl348691348800%_
                          _%$%e348692348803%_
                          _%$%hd348693348806%_
                          _%$%tl348694348808%_
                          _%$%e348695348811%_
                          _%$%hd348696348814%_
                          _%$%tl348697348816%_
                          _%$%e348698348819%_
                          _%$%hd348699348822%_
                          _%$%tl348700348824%_
                          _%__splice354322354323%_
                          _%$%target348701348827%_
                          _%$%tl348703348829%_)
                   (letrec ((_%$%loop348704348832%_
                             (lambda (_%$%hd348702348835%_
                                      _%$%formal348708348837%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd348702348835%_))
                                   (let ((_%$%e348705348839%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd348702348835%_))))
                                     (let ((_%$%lp-tl348707348844%_
                                            (##cdr _%$%e348705348839%_))
                                           (_%$%lp-hd348706348842%_
                                            (##car _%$%e348705348839%_)))
                                       (let ((__tmp355071
                                              (cons _%$%lp-hd348706348842%_
                                                    _%$%formal348708348837%_)))
                                         (declare (not safe))
                                         (_%$%loop348704348832%_
                                          _%$%lp-tl348707348844%_
                                          __tmp355071))))
                                   (let ((_%$%formal348709348847%_
                                          (reverse _%$%formal348708348837%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348700348824%_))
                                         (let ((_%$%e348710348849%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348700348824%_))))
                                           (let ((_%$%tl348712348854%_
                                                  (##cdr _%$%e348710348849%_))
                                                 (_%$%hd348711348852%_
                                                  (##car _%$%e348710348849%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl348712348854%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348694348808%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348685348784%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl348682348776%_))
                                                             (let ((_%$%e348713348857%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl348682348776%_))))
                       (let ((_%$%tl348715348862%_ (##cdr _%$%e348713348857%_))
                             (_%$%hd348714348860%_
                              (##car _%$%e348713348857%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd348714348860%_))
                             (let ((_%$%e348716348865%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd348714348860%_))))
                               (let ((_%$%tl348718348870%_
                                      (##cdr _%$%e348716348865%_))
                                     (_%$%hd348717348868%_
                                      (##car _%$%e348716348865%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd348717348868%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd348717348868%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl348718348870%_))
                                             (let ((_%$%e348719348873%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl348718348870%_))))
                                               (let ((_%$%tl348721348878%_
                                                      (##cdr _%$%e348719348873%_))
                                                     (_%$%hd348720348876%_
                                                      (##car _%$%e348719348873%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348721348878%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348715348862%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl348676348760%_))
                                                             (let ((_%__splice354324354325%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl348676348760%_
                               '0))))
                       (let ((_%$%tl348724348883%_
                              (##vector-ref _%__splice354324354325%_ '1))
                             (_%$%target348722348881%_
                              (##vector-ref _%__splice354324354325%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl348724348883%_))
                             (letrec ((_%$%loop348725348886%_
                                       (lambda (_%$%hd348723348889%_
                                                _%$%init348729348891%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd348723348889%_))
                                             (let ((_%$%e348726348893%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd348723348889%_))))
                                               (let ((_%$%lp-tl348728348898%_
                                                      (##cdr _%$%e348726348893%_))
                                                     (_%$%lp-hd348727348896%_
                                                      (##car _%$%e348726348893%_)))
                                                 (let ((__tmp355072
                                                        (cons _%$%lp-hd348727348896%_
                                                              _%$%init348729348891%_)))
                                                   (declare (not safe))
                                                   (_%$%loop348725348886%_
                                                    _%$%lp-tl348728348898%_
                                                    __tmp355072))))
                                             (let ((_%$%init348730348901%_
                                                    (reverse _%$%init348729348891%_)))
                                               (let ((_%$%g348666348903%_
                                                      _%$%init348730348901%_)
                                                     (_%$%g348667348904%_
                                                      _%$%hd348720348876%_)
                                                     (_%$%g348668348905%_
                                                      _%$%hd348711348852%_)
                                                     (_%$%g348669348906%_
                                                      _%$%formal348709348847%_)
                                                     (_%$%g348670348907%_
                                                      _%$%hd348690348798%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g348670348907%_
                                                             _%$%g348667348904%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g348670348907%_))
                      '#f
                      (and (##fx= (length (let ((__tmp355073
                                                 (lambda (_%$%g348955348958%_
                                                          _%$%g348956348960%_)
                                                   (cons _%$%g348955348958%_
                                                         _%$%g348956348960%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp355073
                                             '()
                                             _%$%g348669348906%_)))
                                  (length (let ((__tmp355074
                                                 (lambda (_%$%g348962348965%_
                                                          _%$%g348963348967%_)
                                                   (cons _%$%g348962348965%_
                                                         _%$%g348963348967%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp355074
                                             '()
                                             _%$%g348666348903%_))))
                           (not (let ((__tmp355075
                                       (let ((__tmp355076
                                              (lambda (_%$%g348969348972%_
                                                       _%$%g348970348974%_)
                                                (cons _%$%g348969348972%_
                                                      _%$%g348970348974%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355076
                                          '()
                                          _%$%g348669348906%_))))
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   __tmp355075))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354320354321%_
                                                      _%$%g348666348903%_
                                                      _%$%g348667348904%_
                                                      _%$%g348668348905%_
                                                      _%$%g348669348906%_
                                                      _%$%g348670348907%_)
                                                     (_%__kont354326354327%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop348725348886%_
                                  _%$%target348722348881%_
                                  '())))
                             (_%__kont354326354327%_))))
                     (_%__kont354326354327%_))
                 (_%__kont354326354327%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354326354327%_))))
                                             (_%__kont354326354327%_))
                                         (_%__kont354326354327%_))
                                     (_%__kont354326354327%_))))
                             (_%__kont354326354327%_))))
                     (_%__kont354326354327%_))
                 (_%__kont354326354327%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354326354327%_))
                                                 (_%__kont354326354327%_))))
                                         (_%__kont354326354327%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop348704348832%_
                        _%$%target348701348827%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354318354319%_))
                (let ((_%$%e348671348747%_
                       (let () (##fast-call gx#stx-e _%__stx354318354319%_))))
                  (let ((_%$%tl348673348752%_ (##cdr _%$%e348671348747%_))
                        (_%$%hd348672348750%_ (##car _%$%e348671348747%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd348672348750%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd348672348750%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl348673348752%_))
                                (let ((_%$%e348674348755%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl348673348752%_))))
                                  (let ((_%$%tl348676348760%_
                                         (##cdr _%$%e348674348755%_))
                                        (_%$%hd348675348758%_
                                         (##car _%$%e348674348755%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd348675348758%_))
                                        (let ((_%$%e348677348763%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd348675348758%_))))
                                          (let ((_%$%tl348679348768%_
                                                 (##cdr _%$%e348677348763%_))
                                                (_%$%hd348678348766%_
                                                 (##car _%$%e348677348763%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd348678348766%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd348678348766%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl348679348768%_))
                                                        (let ((_%$%e348680348771%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl348679348768%_))))
                  (let ((_%$%tl348682348776%_ (##cdr _%$%e348680348771%_))
                        (_%$%hd348681348774%_ (##car _%$%e348680348771%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd348681348774%_))
                        (let ((_%$%e348683348779%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd348681348774%_))))
                          (let ((_%$%tl348685348784%_
                                 (##cdr _%$%e348683348779%_))
                                (_%$%hd348684348782%_
                                 (##car _%$%e348683348779%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd348684348782%_))
                                (let ((_%$%e348686348787%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd348684348782%_))))
                                  (let ((_%$%tl348688348792%_
                                         (##cdr _%$%e348686348787%_))
                                        (_%$%hd348687348790%_
                                         (##car _%$%e348686348787%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd348687348790%_))
                                        (let ((_%$%e348689348795%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd348687348790%_))))
                                          (let ((_%$%tl348691348800%_
                                                 (##cdr _%$%e348689348795%_))
                                                (_%$%hd348690348798%_
                                                 (##car _%$%e348689348795%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl348691348800%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl348688348792%_))
                                                    (let ((_%$%e348692348803%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl348688348792%_))))
                                                      (let ((_%$%tl348694348808%_
                                                             (##cdr _%$%e348692348803%_))
                                                            (_%$%hd348693348806%_
                                                             (##car _%$%e348692348803%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd348693348806%_))
                                                            (let ((_%$%e348695348811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd348693348806%_))))
                      (let ((_%$%tl348697348816%_ (##cdr _%$%e348695348811%_))
                            (_%$%hd348696348814%_ (##car _%$%e348695348811%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd348696348814%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd348696348814%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl348697348816%_))
                                    (let ((_%$%e348698348819%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl348697348816%_))))
                                      (let ((_%$%tl348700348824%_
                                             (##cdr _%$%e348698348819%_))
                                            (_%$%hd348699348822%_
                                             (##car _%$%e348698348819%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd348699348822%_))
                                            (let ((_%__splice354322354323%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd348699348822%_
                                                      '0))))
                                              (let ((_%$%tl348703348829%_
                                                     (##vector-ref
                                                      _%__splice354322354323%_
                                                      '1))
                                                    (_%$%target348701348827%_
                                                     (##vector-ref
                                                      _%__splice354322354323%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl348703348829%_))
                                                    (_%__match354409354410%_
                                                     _%$%e348671348747%_
                                                     _%$%hd348672348750%_
                                                     _%$%tl348673348752%_
                                                     _%$%e348674348755%_
                                                     _%$%hd348675348758%_
                                                     _%$%tl348676348760%_
                                                     _%$%e348677348763%_
                                                     _%$%hd348678348766%_
                                                     _%$%tl348679348768%_
                                                     _%$%e348680348771%_
                                                     _%$%hd348681348774%_
                                                     _%$%tl348682348776%_
                                                     _%$%e348683348779%_
                                                     _%$%hd348684348782%_
                                                     _%$%tl348685348784%_
                                                     _%$%e348686348787%_
                                                     _%$%hd348687348790%_
                                                     _%$%tl348688348792%_
                                                     _%$%e348689348795%_
                                                     _%$%hd348690348798%_
                                                     _%$%tl348691348800%_
                                                     _%$%e348692348803%_
                                                     _%$%hd348693348806%_
                                                     _%$%tl348694348808%_
                                                     _%$%e348695348811%_
                                                     _%$%hd348696348814%_
                                                     _%$%tl348697348816%_
                                                     _%$%e348698348819%_
                                                     _%$%hd348699348822%_
                                                     _%$%tl348700348824%_
                                                     _%__splice354322354323%_
                                                     _%$%target348701348827%_
                                                     _%$%tl348703348829%_)
                                                    (_%__kont354326354327%_))))
                                            (_%__kont354326354327%_))))
                                    (_%__kont354326354327%_))
                                (_%__kont354326354327%_))
                            (_%__kont354326354327%_))))
                    (_%__kont354326354327%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354326354327%_))
                                                (_%__kont354326354327%_))))
                                        (_%__kont354326354327%_))))
                                (_%__kont354326354327%_))))
                        (_%__kont354326354327%_))))
                (_%__kont354326354327%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354326354327%_))
                                                (_%__kont354326354327%_))))
                                        (_%__kont354326354327%_))))
                                (_%__kont354326354327%_))
                            (_%__kont354326354327%_))
                        (_%__kont354326354327%_))))
                (_%__kont354326354327%_)))))))
  (define gxc#peel-proof-loop
    (lambda (_%expr348601%_
             _%entry-facts348602%_
             _%transfer348603%_
             _%split348604%_
             _%join348605%_
             _%after-args348606%_
             _%improve348607%_
             _%rules348608%_
             _%operand348609%_
             _%call348610%_
             _%lower348611%_)
      (let ((_%rules348620%_
             (let ((_g354847_ _%rules348608%_))
               (if (##structure-direct-instance-of? _g354847_ 'HashTable::t)
                   _g354847_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g354847_))))))
        (gxc#__peel-proof-loop
         _%expr348601%_
         _%entry-facts348602%_
         _%transfer348603%_
         _%split348604%_
         _%join348605%_
         _%after-args348606%_
         _%improve348607%_
         _%rules348620%_
         _%operand348609%_
         _%call348610%_
         _%lower348611%_))))
  (define gxc#::spine-builder::t
    (let ((__tmp355077 (list gxc#::false::t)))
      (##fast-call
       make-class-type
       'gxc#::spine-builder::t
       '::spine-builder
       __tmp355077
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
    (lambda (_%@@keywords348517%_
             _%$%loop348505348518%_
             _%$%acc348506348520%_
             _%$%position348507348522%_
             _%$%arity348508348524%_
             _%$%seed348509348526%_
             _%$%family348510348528%_
             _%$%element-type348511348530%_
             _%$%helpers348512348532%_
             _%$%protected348513348534%_
             _%$%result348514348536%_)
      (let* ((_%loop348539%_
              (if (eq? _%$%loop348505348518%_ absent-value)
                  '#f
                  _%$%loop348505348518%_))
             (_%acc348541%_
              (if (eq? _%$%acc348506348520%_ absent-value)
                  '#f
                  _%$%acc348506348520%_))
             (_%position348543%_
              (if (eq? _%$%position348507348522%_ absent-value)
                  '#f
                  _%$%position348507348522%_))
             (_%arity348545%_
              (if (eq? _%$%arity348508348524%_ absent-value)
                  '#f
                  _%$%arity348508348524%_))
             (_%seed348547%_
              (if (eq? _%$%seed348509348526%_ absent-value)
                  '#f
                  _%$%seed348509348526%_))
             (_%family348549%_
              (if (eq? _%$%family348510348528%_ absent-value)
                  '#f
                  _%$%family348510348528%_))
             (_%element-type348551%_
              (if (eq? _%$%element-type348511348530%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type348511348530%_))
             (_%helpers348553%_
              (if (eq? _%$%helpers348512348532%_ absent-value)
                  '()
                  _%$%helpers348512348532%_))
             (_%protected348555%_
              (if (eq? _%$%protected348513348534%_ absent-value)
                  '()
                  _%$%protected348513348534%_))
             (_%result348557%_
              (if (eq? _%$%result348514348536%_ absent-value)
                  '#f
                  _%$%result348514348536%_))
             (_%element-type348576%_ _%element-type348551%_))
        (##structure
         gxc#::spine-builder::t
         _%loop348539%_
         _%acc348541%_
         _%position348543%_
         _%arity348545%_
         _%seed348547%_
         _%family348549%_
         _%element-type348576%_
         _%helpers348553%_
         _%protected348555%_
         _%result348557%_))))
  (define gxc#__make-::spine-builder__@
    (letrec ((_g355088_
              (lambda (_g355089_
                       #!optional
                       (_g355091_ '#!missing-argument)
                       #!rest
                       _g355090_)
                (if (##vector? _g355089_)
                    (let _g355092_ ((_g355094_ _g355091_) (_g355095_ #f))
                      (cond ((##not (##pair? _g355094_))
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
                                      _g355091_))
                            ((##keyword? (##car _g355094_))
                             (let _g355093_ ((_g355094_ _g355094_)
                                             (_g355078_ absent-value)
                                             (_g355079_ absent-value)
                                             (_g355080_ absent-value)
                                             (_g355081_ absent-value)
                                             (_g355082_ absent-value)
                                             (_g355083_ absent-value)
                                             (_g355084_ absent-value)
                                             (_g355085_ absent-value)
                                             (_g355086_ absent-value)
                                             (_g355087_ absent-value))
                               (if (##pair? _g355094_)
                                   (let ((_g355096_ (##car _g355094_))
                                         (_g355097_ (##cdr _g355094_)))
                                     (cond ((##not (##pair? _g355097_))
                                            (##apply keyword-dispatch
                                                     _g355089_
                                                     _g355088_
                                                     _g355091_))
                                           ((and (##eq? _g355096_ 'loop:)
                                                 (##eq? _g355078_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             (##car _g355097_)
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'acc:)
                                                 (##eq? _g355079_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             (##car _g355097_)
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'position:)
                                                 (##eq? _g355080_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             (##car _g355097_)
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'arity:)
                                                 (##eq? _g355081_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             (##car _g355097_)
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'seed:)
                                                 (##eq? _g355082_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             (##car _g355097_)
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'family:)
                                                 (##eq? _g355083_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             (##car _g355097_)
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_
                                                        'element-type:)
                                                 (##eq? _g355084_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             (##car _g355097_)
                                             _g355085_
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'helpers:)
                                                 (##eq? _g355085_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             (##car _g355097_)
                                             _g355086_
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'protected:)
                                                 (##eq? _g355086_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             (##car _g355097_)
                                             _g355087_))
                                           ((and (##eq? _g355096_ 'result:)
                                                 (##eq? _g355087_
                                                        absent-value))
                                            (_g355093_
                                             (##cdr _g355097_)
                                             _g355078_
                                             _g355079_
                                             _g355080_
                                             _g355081_
                                             _g355082_
                                             _g355083_
                                             _g355084_
                                             _g355085_
                                             _g355086_
                                             (##car _g355097_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355089_
                                                     _g355088_
                                                     _g355091_))))
                                   (if _g355095_
                                       (begin
                                         (##set-cdr! _g355095_ '())
                                         (##apply gxc#__make-::spine-builder__%
                                                  #f
                                                  _g355078_
                                                  _g355079_
                                                  _g355080_
                                                  _g355081_
                                                  _g355082_
                                                  _g355083_
                                                  _g355084_
                                                  _g355085_
                                                  _g355086_
                                                  _g355087_
                                                  _g355091_))
                                       (gxc#__make-::spine-builder__%
                                        #f
                                        _g355078_
                                        _g355079_
                                        _g355080_
                                        _g355081_
                                        _g355082_
                                        _g355083_
                                        _g355084_
                                        _g355085_
                                        _g355086_
                                        _g355087_)))))
                            ((or (##eq? (##car _g355094_) '#!key)
                                 (##eq? (##car _g355094_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355089_
                                      _g355088_
                                      _g355091_))
                            (else (_g355092_ (##cdr _g355094_) _g355094_))))
                    (##apply gxc#__make-::spine-builder__%
                             _g355089_
                             (symbolic-table-ref _g355089_ 'loop: absent-value)
                             (symbolic-table-ref _g355089_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g355089_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g355089_
                              'result:
                              absent-value)
                             (if (##eq? _g355091_ '#!missing-argument)
                                 _g355090_
                                 (##cons _g355091_ _g355090_)))))))
      _g355088_))
  (define gxc#__make-::spine-builder
    (lambda _%$%args348515348598%_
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
       _%$%args348515348598%_)))
  (define gxc#make-::spine-builder__%
    (lambda (_%@@keywords348408%_
             _%$%loop348396348409%_
             _%$%acc348397348411%_
             _%$%position348398348413%_
             _%$%arity348399348415%_
             _%$%seed348400348417%_
             _%$%family348401348419%_
             _%$%element-type348402348421%_
             _%$%helpers348403348423%_
             _%$%protected348404348425%_
             _%$%result348405348427%_)
      (let* ((_%loop348430%_
              (if (eq? _%$%loop348396348409%_ absent-value)
                  '#f
                  _%$%loop348396348409%_))
             (_%acc348433%_
              (if (eq? _%$%acc348397348411%_ absent-value)
                  '#f
                  _%$%acc348397348411%_))
             (_%position348436%_
              (if (eq? _%$%position348398348413%_ absent-value)
                  '#f
                  _%$%position348398348413%_))
             (_%arity348439%_
              (if (eq? _%$%arity348399348415%_ absent-value)
                  '#f
                  _%$%arity348399348415%_))
             (_%seed348442%_
              (if (eq? _%$%seed348400348417%_ absent-value)
                  '#f
                  _%$%seed348400348417%_))
             (_%family348445%_
              (if (eq? _%$%family348401348419%_ absent-value)
                  '#f
                  _%$%family348401348419%_))
             (_%element-type348448%_
              (if (eq? _%$%element-type348402348421%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type348402348421%_))
             (_%helpers348450%_
              (if (eq? _%$%helpers348403348423%_ absent-value)
                  '()
                  _%$%helpers348403348423%_))
             (_%protected348453%_
              (if (eq? _%$%protected348404348425%_ absent-value)
                  '()
                  _%$%protected348404348425%_))
             (_%result348456%_
              (if (eq? _%$%result348405348427%_ absent-value)
                  '#f
                  _%$%result348405348427%_))
             (_%element-type348479%_
              (let ((_%val348476%_ _%element-type348448%_))
                (if (procedure? _%val348476%_)
                    _%val348476%_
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
                         _%val348476%_))
                      '#!void)))))
        (gxc#__make-::spine-builder__%
         '#f
         _%loop348430%_
         _%acc348433%_
         _%position348436%_
         _%arity348439%_
         _%seed348442%_
         _%family348445%_
         _%element-type348479%_
         _%helpers348450%_
         _%protected348453%_
         _%result348456%_))))
  (define gxc#make-::spine-builder__@
    (letrec ((_g355108_
              (lambda (_g355109_
                       #!optional
                       (_g355111_ '#!missing-argument)
                       #!rest
                       _g355110_)
                (if (##vector? _g355109_)
                    (let _g355112_ ((_g355114_ _g355111_) (_g355115_ #f))
                      (cond ((##not (##pair? _g355114_))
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
                                      _g355111_))
                            ((##keyword? (##car _g355114_))
                             (let _g355113_ ((_g355114_ _g355114_)
                                             (_g355098_ absent-value)
                                             (_g355099_ absent-value)
                                             (_g355100_ absent-value)
                                             (_g355101_ absent-value)
                                             (_g355102_ absent-value)
                                             (_g355103_ absent-value)
                                             (_g355104_ absent-value)
                                             (_g355105_ absent-value)
                                             (_g355106_ absent-value)
                                             (_g355107_ absent-value))
                               (if (##pair? _g355114_)
                                   (let ((_g355116_ (##car _g355114_))
                                         (_g355117_ (##cdr _g355114_)))
                                     (cond ((##not (##pair? _g355117_))
                                            (##apply keyword-dispatch
                                                     _g355109_
                                                     _g355108_
                                                     _g355111_))
                                           ((and (##eq? _g355116_ 'loop:)
                                                 (##eq? _g355098_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             (##car _g355117_)
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'acc:)
                                                 (##eq? _g355099_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             (##car _g355117_)
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'position:)
                                                 (##eq? _g355100_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             (##car _g355117_)
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'arity:)
                                                 (##eq? _g355101_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             (##car _g355117_)
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'seed:)
                                                 (##eq? _g355102_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             (##car _g355117_)
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'family:)
                                                 (##eq? _g355103_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             (##car _g355117_)
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_
                                                        'element-type:)
                                                 (##eq? _g355104_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             (##car _g355117_)
                                             _g355105_
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'helpers:)
                                                 (##eq? _g355105_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             (##car _g355117_)
                                             _g355106_
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'protected:)
                                                 (##eq? _g355106_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             (##car _g355117_)
                                             _g355107_))
                                           ((and (##eq? _g355116_ 'result:)
                                                 (##eq? _g355107_
                                                        absent-value))
                                            (_g355113_
                                             (##cdr _g355117_)
                                             _g355098_
                                             _g355099_
                                             _g355100_
                                             _g355101_
                                             _g355102_
                                             _g355103_
                                             _g355104_
                                             _g355105_
                                             _g355106_
                                             (##car _g355117_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355109_
                                                     _g355108_
                                                     _g355111_))))
                                   (if _g355115_
                                       (begin
                                         (##set-cdr! _g355115_ '())
                                         (##apply gxc#make-::spine-builder__%
                                                  #f
                                                  _g355098_
                                                  _g355099_
                                                  _g355100_
                                                  _g355101_
                                                  _g355102_
                                                  _g355103_
                                                  _g355104_
                                                  _g355105_
                                                  _g355106_
                                                  _g355107_
                                                  _g355111_))
                                       (gxc#make-::spine-builder__%
                                        #f
                                        _g355098_
                                        _g355099_
                                        _g355100_
                                        _g355101_
                                        _g355102_
                                        _g355103_
                                        _g355104_
                                        _g355105_
                                        _g355106_
                                        _g355107_)))))
                            ((or (##eq? (##car _g355114_) '#!key)
                                 (##eq? (##car _g355114_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355109_
                                      _g355108_
                                      _g355111_))
                            (else (_g355112_ (##cdr _g355114_) _g355114_))))
                    (##apply gxc#make-::spine-builder__%
                             _g355109_
                             (symbolic-table-ref _g355109_ 'loop: absent-value)
                             (symbolic-table-ref _g355109_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g355109_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g355109_
                              'result:
                              absent-value)
                             (if (##eq? _g355111_ '#!missing-argument)
                                 _g355110_
                                 (##cons _g355111_ _g355110_)))))))
      _g355108_))
  (define gxc#make-::spine-builder
    (lambda _%$%args348406348501%_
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
       _%$%args348406348501%_)))
  (define gxc#__::spine-builder-element-type-set!
    (lambda (_%$obj348370%_ _%element-type348371%_)
      (let* ((_%$obj348380%_ _%$obj348370%_)
             (_%element-type348385%_ _%element-type348371%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj348380%_
         'element-type
         _%element-type348385%_))))
  (define gxc#::spine-builder-element-type-set!
    (lambda (_%$obj348337%_ _%element-type348339%_)
      (let* ((_%$obj348352%_
              (let ((_%val348349%_ _%$obj348337%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::spine-builder::t
                       _%val348349%_))
                    _%val348349%_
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
                         _%val348349%_))
                      '#!void))))
             (_%element-type348360%_
              (let ((_%val348357%_ _%element-type348339%_))
                (if (procedure? _%val348357%_)
                    _%val348357%_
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
                         _%val348357%_))
                      '#!void)))))
        (gxc#__::spine-builder-element-type-set!
         _%$obj348352%_
         _%element-type348360%_))))
  (define gxc#::spine-builder-bind-methods!
    (let ((__tmp355118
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
      (##fast-call make-atomic-promise __tmp355118)))
  (define gxc#__spine-independent?
    (lambda (_%self348314%_ _%expr348315%_)
      (let ((_%self348324%_ _%self348314%_))
        (not (let ((__tmp355119
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self348324%_
                       'protected))))
               (##fast-call
                gxc#apply-find-var-refs__%
                '#f
                __tmp355119
                _%expr348315%_))))))
  (define gxc#spine-independent?
    (lambda (_%self348292%_ _%expr348293%_)
      (let ((_%self348302%_ _%self348292%_))
        (gxc#__spine-independent? _%self348302%_ _%expr348293%_))))
  (define gxc#__spine-builder-let%
    (lambda (_%self347946%_ _%stx347947%_)
      (let ((_%self347956%_ _%self347946%_))
        (letrec ((_%register!347968%_
                  (lambda (_%id348141%_ _%expr348142%_)
                    (let* ((_%__stx354412354413%_ _%expr348142%_)
                           (_%$%g348146348172%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354412354413%_)))))
                      (let ((_%__kont354414354415%_
                             (lambda (_%$%g348148348276%_)
                               (let ()
                                 (declare (not safe))
                                 (_%register!347968%_
                                  _%id348141%_
                                  _%$%g348148348276%_))))
                            (_%__kont354416354417%_
                             (lambda (_%$%g348158348227%_)
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%id348141%_))
                                   '#f
                                   (let* ((_%path348240%_
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-path-type)))
                                          (_%result348244%_
                                           (let ((__tmp355120
                                                  (lambda ()
                                                    (let ((__tmp355121
                                                           (lambda ()
                                                             (let ()
                                                               (##fast-call
                                                                gxc#compile-e__1
                                                                _%self347956%_
                                                                _%$%g348158348227%_)))))
                                                      (##fast-call
                                                       call-with-parameters__1
                                                       __tmp355121
                                                       gxc#current-compile-path-type
                                                       _%path348240%_)))))
                                             (##fast-call
                                              make-promise
                                              __tmp355120))))
                                     (let ((__tmp355122
                                            (cons (cons (let ()
                                                          (##fast-call
                                                           gxc#identifier-symbol
                                                           _%id348141%_))
                                                        _%result348244%_)
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self347956%_
                                                     'helpers)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self347956%_
                                        'helpers
                                        __tmp355122))
                                     (let ((__tmp355123
                                            (cons _%id348141%_
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self347956%_
                                                     'protected)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self347956%_
                                        'protected
                                        __tmp355123))
                                     '#t))))
                            (_%__kont354418354419%_
                             (lambda ()
                               (let* ((_%self348179%_ _%self347956%_)
                                      (_%expr348182%_ _%expr348142%_)
                                      (_%self348186%_ _%self348179%_))
                                 (gxc#__spine-independent?
                                  _%self348186%_
                                  _%expr348182%_)))))
                        (let ((_%__match354451354452%_
                               (lambda (_%$%e348159348203%_
                                        _%$%hd348160348206%_
                                        _%$%tl348161348208%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd348160348206%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348161348208%_))
                                         (let ((_%$%e348162348211%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348161348208%_))))
                                           (let ((_%$%tl348164348216%_
                                                  (##cdr _%$%e348162348211%_))
                                                 (_%$%hd348163348214%_
                                                  (##car _%$%e348162348211%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl348164348216%_))
                                                 (let ((_%$%e348165348219%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl348164348216%_))))
                                                   (let ((_%$%tl348167348224%_
                                                          (##cdr _%$%e348165348219%_))
                                                         (_%$%hd348166348222%_
                                                          (##car _%$%e348165348219%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348167348224%_))
                                                         (_%__kont354416354417%_
                                                          _%$%hd348166348222%_)
                                                         (_%__kont354418354419%_))))
                                                 (_%__kont354418354419%_))))
                                         (_%__kont354418354419%_))
                                     (_%__kont354418354419%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354412354413%_))
                              (let ((_%$%e348149348252%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354412354413%_))))
                                (let ((_%$%tl348151348257%_
                                       (##cdr _%$%e348149348252%_))
                                      (_%$%hd348150348255%_
                                       (##car _%$%e348149348252%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd348150348255%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin-annotation
                                             _%$%hd348150348255%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348151348257%_))
                                              (let ((_%$%e348152348260%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348151348257%_))))
                                                (let ((_%$%tl348154348265%_
                                                       (##cdr _%$%e348152348260%_))
                                                      (_%$%hd348153348263%_
                                                       (##car _%$%e348152348260%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl348154348265%_))
                                                      (let ((_%$%e348155348268%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl348154348265%_))))
                                                        (let ((_%$%tl348157348273%_
                                                               (##cdr _%$%e348155348268%_))
                                                              (_%$%hd348156348271%_
                                                               (##car _%$%e348155348268%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl348157348273%_))
                      (_%__kont354414354415%_ _%$%hd348156348271%_)
                      (_%__kont354418354419%_))))
              (_%__kont354418354419%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont354418354419%_))
                                          (_%__match354451354452%_
                                           _%$%e348149348252%_
                                           _%$%hd348150348255%_
                                           _%$%tl348151348257%_))
                                      (_%__kont354418354419%_))))
                              (_%__kont354418354419%_))))))))
          (let* ((_%__stx354470354471%_ _%stx347947%_)
                 (_%$%g347971348009%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx354470354471%_)))))
            (let ((_%__kont354472354473%_
                   (lambda (_%$%g347973348093%_
                            _%$%g347974348094%_
                            _%$%g347975348095%_)
                     (if (let ((__tmp355124
                                (let ((__tmp355125
                                       (lambda (_%$%g348116348119%_
                                                _%$%g348117348121%_)
                                         (cons _%$%g348116348119%_
                                               _%$%g348117348121%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355125
                                   '()
                                   _%$%g347975348095%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp355124))
                         (if (let ((__tmp355128
                                    (let ((__tmp355129
                                           (lambda (_%$%g348123348126%_
                                                    _%$%g348124348128%_)
                                             (cons _%$%g348123348126%_
                                                   _%$%g348124348128%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp355129
                                       '()
                                       _%$%g347975348095%_)))
                                   (__tmp355126
                                    (let ((__tmp355127
                                           (lambda (_%$%g348130348133%_
                                                    _%$%g348131348135%_)
                                             (cons _%$%g348130348133%_
                                                   _%$%g348131348135%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp355127
                                       '()
                                       _%$%g347974348094%_))))
                               (##fast-call
                                andmap__1
                                _%register!347968%_
                                __tmp355128
                                __tmp355126))
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self347956%_
                                _%$%g347973348093%_))
                             '#f)
                         '#f)))
                  (_%__kont354476354477%_ (lambda () '#f)))
              (let ((_%__match354497354498%_
                     (lambda (_%$%e347976348021%_
                              _%$%hd347977348024%_
                              _%$%tl347978348026%_
                              _%$%e347979348029%_
                              _%$%hd347980348032%_
                              _%$%tl347981348034%_
                              _%__splice354474354475%_
                              _%$%target347982348037%_
                              _%$%tl347984348039%_)
                       (letrec ((_%$%loop347985348042%_
                                 (lambda (_%$%hd347983348045%_
                                          _%$%value347989348047%_
                                          _%$%id347990348048%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd347983348045%_))
                                       (let ((_%$%e347986348050%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd347983348045%_))))
                                         (let ((_%$%lp-tl347988348055%_
                                                (##cdr _%$%e347986348050%_))
                                               (_%$%lp-hd347987348053%_
                                                (##car _%$%e347986348050%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%lp-hd347987348053%_))
                                               (let ((_%$%e347993348058%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%lp-hd347987348053%_))))
                                                 (let ((_%$%tl347995348063%_
                                                        (##cdr _%$%e347993348058%_))
                                                       (_%$%hd347994348061%_
                                                        (##car _%$%e347993348058%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd347994348061%_))
                                                       (let ((_%$%e347996348066%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd347994348061%_))))
                 (let ((_%$%tl347998348071%_ (##cdr _%$%e347996348066%_))
                       (_%$%hd347997348069%_ (##car _%$%e347996348066%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl347998348071%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl347995348063%_))
                           (let ((_%$%e347999348074%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl347995348063%_))))
                             (let ((_%$%tl348001348079%_
                                    (##cdr _%$%e347999348074%_))
                                   (_%$%hd348000348077%_
                                    (##car _%$%e347999348074%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl348001348079%_))
                                   (let ((__tmp355131
                                          (cons _%$%hd348000348077%_
                                                _%$%value347989348047%_))
                                         (__tmp355130
                                          (cons _%$%hd347997348069%_
                                                _%$%id347990348048%_)))
                                     (declare (not safe))
                                     (_%$%loop347985348042%_
                                      _%$%lp-tl347988348055%_
                                      __tmp355131
                                      __tmp355130))
                                   (_%__kont354476354477%_))))
                           (_%__kont354476354477%_))
                       (_%__kont354476354477%_))))
               (_%__kont354476354477%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont354476354477%_))))
                                       (let ((_%$%id347992348083%_
                                              (reverse _%$%id347990348048%_))
                                             (_%$%value347991348082%_
                                              (reverse _%$%value347989348047%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl347981348034%_))
                                             (let ((_%$%e348002348085%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl347981348034%_))))
                                               (let ((_%$%tl348004348090%_
                                                      (##cdr _%$%e348002348085%_))
                                                     (_%$%hd348003348088%_
                                                      (##car _%$%e348002348085%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348004348090%_))
                                                     (_%__kont354472354473%_
                                                      _%$%hd348003348088%_
                                                      _%$%value347991348082%_
                                                      _%$%id347992348083%_)
                                                     (_%__kont354476354477%_))))
                                             (_%__kont354476354477%_)))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop347985348042%_
                            _%$%target347982348037%_
                            '()
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx354470354471%_))
                    (let ((_%$%e347976348021%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx354470354471%_))))
                      (let ((_%$%tl347978348026%_ (##cdr _%$%e347976348021%_))
                            (_%$%hd347977348024%_ (##car _%$%e347976348021%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl347978348026%_))
                            (let ((_%$%e347979348029%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl347978348026%_))))
                              (let ((_%$%tl347981348034%_
                                     (##cdr _%$%e347979348029%_))
                                    (_%$%hd347980348032%_
                                     (##car _%$%e347979348029%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd347980348032%_))
                                    (let ((_%__splice354474354475%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd347980348032%_
                                              '0))))
                                      (let ((_%$%tl347984348039%_
                                             (##vector-ref
                                              _%__splice354474354475%_
                                              '1))
                                            (_%$%target347982348037%_
                                             (##vector-ref
                                              _%__splice354474354475%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl347984348039%_))
                                            (_%__match354497354498%_
                                             _%$%e347976348021%_
                                             _%$%hd347977348024%_
                                             _%$%tl347978348026%_
                                             _%$%e347979348029%_
                                             _%$%hd347980348032%_
                                             _%$%tl347981348034%_
                                             _%__splice354474354475%_
                                             _%$%target347982348037%_
                                             _%$%tl347984348039%_)
                                            (_%__kont354476354477%_))))
                                    (_%__kont354476354477%_))))
                            (_%__kont354476354477%_))))
                    (_%__kont354476354477%_)))))))))
  (define gxc#spine-builder-let%
    (lambda (_%self347924%_ _%stx347925%_)
      (let ((_%self347934%_ _%self347924%_))
        (gxc#__spine-builder-let% _%self347934%_ _%stx347925%_))))
  (define gxc#spine-builder-if%
    (lambda (_%self347788%_ _%stx347789%_)
      (letrec ((_%check347791%_
                (lambda (_%arm347917%_ _%path347918%_)
                  (let ((_%$e347920%_ (not _%path347918%_)))
                    (if _%$e347920%_
                        _%$e347920%_
                        (let ((__tmp355132
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self347788%_
                                    _%arm347917%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp355132
                           gxc#current-compile-path-type
                           _%path347918%_)))))))
        (let* ((_%$%g347793347814%_
                (lambda (_%$%g347794347811%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g347794347811%_))))
               (_%$%g347792347914%_
                (lambda (_%$%g347794347817%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g347794347817%_))
                      (let ((_%$%e347798347819%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g347794347817%_))))
                        (let ((_%$%hd347799347822%_
                               (##car _%$%e347798347819%_))
                              (_%$%tl347800347824%_
                               (##cdr _%$%e347798347819%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl347800347824%_))
                              (let ((_%$%e347801347827%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl347800347824%_))))
                                (let ((_%$%hd347802347830%_
                                       (##car _%$%e347801347827%_))
                                      (_%$%tl347803347832%_
                                       (##cdr _%$%e347801347827%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl347803347832%_))
                                      (let ((_%$%e347804347835%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl347803347832%_))))
                                        (let ((_%$%hd347805347838%_
                                               (##car _%$%e347804347835%_))
                                              (_%$%tl347806347840%_
                                               (##cdr _%$%e347804347835%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347806347840%_))
                                              (let ((_%$%e347807347843%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347806347840%_))))
                                                (let ((_%$%hd347808347846%_
                                                       (##car _%$%e347807347843%_))
                                                      (_%$%tl347809347848%_
                                                       (##cdr _%$%e347807347843%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347809347848%_))
                                                      (if (let* ((_%self347872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self347788%_)
                         (_%expr347875%_ _%$%hd347802347830%_)
                         (_%self347879%_ _%self347872%_))
                    (gxc#__spine-independent? _%self347879%_ _%expr347875%_))
                  (let ((_g355133_
                         (let* ((_%test347887%_ _%$%hd347802347830%_)
                                (_%path347890%_
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-path-type)))
                                (_%path347904%_
                                 (let ((_%val347894%_ _%path347890%_))
                                   (if (or (not _%val347894%_)
                                           (let ()
                                             (##fast-call
                                              list-of?__1
                                              true
                                              _%val347894%_)))
                                       _%val347894%_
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
                                            _%val347894%_))
                                         '#!void)))))
                           (##fast-call
                            gxc#__expression-flow-split
                            _%test347887%_
                            _%path347904%_))))
                    (begin
                      #!void
                      (let ((_%then347911%_ (##values-ref _g355133_ 0))
                            (_%else347912%_ (##values-ref _g355133_ 1)))
                        (if (let ()
                              (declare (not safe))
                              (_%check347791%_
                               _%$%hd347805347838%_
                               _%then347911%_))
                            (let ()
                              (declare (not safe))
                              (_%check347791%_
                               _%$%hd347808347846%_
                               _%else347912%_))
                            '#f))))
                  '#f)
              (let ()
                (declare (not safe))
                (_%$%g347793347814%_ _%$%g347794347817%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g347793347814%_
                                                 _%$%g347794347817%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g347793347814%_
                                         _%$%g347794347817%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g347793347814%_ _%$%g347794347817%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g347793347814%_ _%$%g347794347817%_))))))
          (declare (not safe))
          (_%$%g347792347914%_ _%stx347789%_)))))
  (define gxc#__spine-builder-ref%
    (lambda (_%self347717%_ _%stx347718%_)
      (let* ((_%self347727%_ _%self347717%_)
             (_%$%g347739347752%_
              (lambda (_%$%g347740347749%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g347740347749%_))))
             (_%$%g347738347785%_
              (lambda (_%$%g347740347755%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g347740347755%_))
                    (let ((_%$%e347742347757%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g347740347755%_))))
                      (let ((_%$%hd347743347760%_ (##car _%$%e347742347757%_))
                            (_%$%tl347744347762%_ (##cdr _%$%e347742347757%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl347744347762%_))
                            (let ((_%$%e347745347765%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl347744347762%_))))
                              (let ((_%$%hd347746347768%_
                                     (##car _%$%e347745347765%_))
                                    (_%$%tl347747347770%_
                                     (##cdr _%$%e347745347765%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl347747347770%_))
                                    (let ((__tmp355134
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self347727%_
                                              'acc))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       _%$%hd347746347768%_
                                       __tmp355134))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g347739347752%_
                                       _%$%g347740347755%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g347739347752%_ _%$%g347740347755%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g347739347752%_ _%$%g347740347755%_))))))
        (declare (not safe))
        (_%$%g347738347785%_ _%stx347718%_))))
  (define gxc#spine-builder-ref%
    (lambda (_%self347695%_ _%stx347696%_)
      (let ((_%self347705%_ _%self347695%_))
        (gxc#__spine-builder-ref% _%self347705%_ _%stx347696%_))))
  (define gxc#__spine-include!
    (lambda (_%self347668%_ _%type347669%_)
      (let* ((_%self347678%_ _%self347668%_)
             (_%prior347690%_
              (let ()
                (##fast-call unchecked-slot-ref _%self347678%_ 'result))))
        (if (##structure-instance-of? _%type347669%_ 'gxc#!application::t)
            (if (or (not _%prior347690%_)
                    (eq? (##structure-ref
                          _%prior347690%_
                          '2
                          gxc#!application::t
                          '#f)
                         (##unchecked-structure-ref
                          _%type347669%_
                          '2
                          '#f
                          '#f)))
                (begin
                  (let ((__tmp355135
                         (if _%prior347690%_
                             (let ((__tmp355138
                                    (##unchecked-structure-ref
                                     _%type347669%_
                                     '2
                                     '#f
                                     '#f))
                                   (__tmp355137
                                    (##unchecked-structure-ref
                                     _%type347669%_
                                     '3
                                     '#f
                                     '#f))
                                   (__tmp355136
                                    (map gxc#join-element-types
                                         (##structure-ref
                                          _%prior347690%_
                                          '4
                                          gxc#!application::t
                                          '#f)
                                         (##unchecked-structure-ref
                                          _%type347669%_
                                          '4
                                          '#f
                                          '#f))))
                               (##fast-call
                                gxc#application-type
                                __tmp355138
                                __tmp355137
                                __tmp355136))
                             _%type347669%_)))
                    (##fast-call
                     unchecked-slot-set!
                     _%self347678%_
                     'result
                     __tmp355135))
                  '#t)
                '#f)
            '#f))))
  (define gxc#spine-include!
    (lambda (_%self347646%_ _%type347647%_)
      (let ((_%self347656%_ _%self347646%_))
        (gxc#__spine-include! _%self347656%_ _%type347647%_))))
  (define gxc#__spine-builder-call%
    (lambda (_%self346966%_ _%stx346967%_)
      (let ((_%self346976%_ _%self346966%_))
        (letrec ((_%extension346988%_
                  (lambda (_%expr347448%_)
                    (let* ((_%__stx354500354501%_ _%expr347448%_)
                           (_%$%g347452347486%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354500354501%_)))))
                      (let ((_%__kont354502354503%_
                             (lambda (_%$%g347454347632%_)
                               (if (let ((__tmp355139
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self346976%_
                                             'acc))))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g347454347632%_
                                      __tmp355139))
                                   (let ((__tmp355140
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self346976%_
                                             'seed))))
                                     (##fast-call
                                      gxc#apply-basic-expression-type
                                      __tmp355140))
                                   '#f)))
                            (_%__kont354504354505%_
                             (lambda (_%$%g347461347546%_
                                      _%$%g347462347547%_
                                      _%$%g347463347548%_)
                               (let ((_%$%_347570347572%_
                                      (not (let ((__tmp355141
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self346976%_
                                                     'loop))))
                                             (##fast-call
                                              gxc#compile-free-identifier=?
                                              _%$%g347463347548%_
                                              __tmp355141)))))
                                 (if _%$%_347570347572%_
                                     (let* ((_%_347574%_ _%$%_347570347572%_)
                                            (_%$%_347575347594%_
                                             (let* ((_%self347577%_
                                                     _%self346976%_)
                                                    (_%expr347580%_
                                                     _%$%g347462347547%_)
                                                    (_%self347584%_
                                                     _%self347577%_))
                                               (gxc#__spine-independent?
                                                _%self347584%_
                                                _%expr347580%_))))
                                       (if _%$%_347575347594%_
                                           (let* ((_%_347596%_
                                                   _%$%_347575347594%_)
                                                  (_%$%tail347597347599%_
                                                   _%$%g347461347546%_))
                                             (if _%$%tail347597347599%_
                                                 (let* ((_%tail347601%_
                                                         _%$%tail347597347599%_)
                                                        (_%$%rest347602347604%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%extension346988%_
                                                            _%tail347601%_))))
                                                   (if _%$%rest347602347604%_
                                                       (let ((_%rest347606%_
                                                              _%$%rest347602347604%_))
                                                         (let ((__tmp355144
                                                                (cons _%$%g347462347547%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%tail347601%_ '())))
                       (__tmp355142
                        (lambda (_%field347609%_)
                          (if (eq? _%field347609%_ _%tail347601%_)
                              _%rest347606%_
                              (let ((__tmp355143
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self346976%_
                                        'element-type))))
                                (declare (not safe))
                                (__tmp355143 _%field347609%_))))))
                   (##fast-call
                    gxc#fresh-product-type__%
                    _%$%g347463347548%_
                    __tmp355144
                    __tmp355142)))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f))))
                            (_%__kont354506354507%_ (lambda () '#f)))
                        (let ((_%__match354533354534%_
                               (lambda (_%$%e347464347498%_
                                        _%$%hd347465347501%_
                                        _%$%tl347466347503%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd347465347501%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347466347503%_))
                                         (let ((_%$%e347467347506%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347466347503%_))))
                                           (let ((_%$%tl347469347511%_
                                                  (##cdr _%$%e347467347506%_))
                                                 (_%$%hd347468347509%_
                                                  (##car _%$%e347467347506%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd347468347509%_))
                                                 (let ((_%$%e347470347514%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd347468347509%_))))
                                                   (let ((_%$%tl347472347519%_
                                                          (##cdr _%$%e347470347514%_))
                                                         (_%$%hd347471347517%_
                                                          (##car _%$%e347470347514%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd347471347517%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd347471347517%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl347472347519%_))
                         (let ((_%$%e347473347522%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl347472347519%_))))
                           (let ((_%$%tl347475347527%_
                                  (##cdr _%$%e347473347522%_))
                                 (_%$%hd347474347525%_
                                  (##car _%$%e347473347522%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl347475347527%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl347469347511%_))
                                     (let ((_%$%e347476347530%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl347469347511%_))))
                                       (let ((_%$%tl347478347535%_
                                              (##cdr _%$%e347476347530%_))
                                             (_%$%hd347477347533%_
                                              (##car _%$%e347476347530%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl347478347535%_))
                                             (let ((_%$%e347479347538%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl347478347535%_))))
                                               (let ((_%$%tl347481347543%_
                                                      (##cdr _%$%e347479347538%_))
                                                     (_%$%hd347480347541%_
                                                      (##car _%$%e347479347538%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347481347543%_))
                                                     (_%__kont354504354505%_
                                                      _%$%hd347480347541%_
                                                      _%$%hd347477347533%_
                                                      _%$%hd347474347525%_)
                                                     (_%__kont354506354507%_))))
                                             (_%__kont354506354507%_))))
                                     (_%__kont354506354507%_))
                                 (_%__kont354506354507%_))))
                         (_%__kont354506354507%_))
                     (_%__kont354506354507%_))
                 (_%__kont354506354507%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354506354507%_))))
                                         (_%__kont354506354507%_))
                                     (_%__kont354506354507%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354500354501%_))
                              (let ((_%$%e347455347616%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354500354501%_))))
                                (let ((_%$%tl347457347621%_
                                       (##cdr _%$%e347455347616%_))
                                      (_%$%hd347456347619%_
                                       (##car _%$%e347455347616%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd347456347619%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd347456347619%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347457347621%_))
                                              (let ((_%$%e347458347624%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347457347621%_))))
                                                (let ((_%$%tl347460347629%_
                                                       (##cdr _%$%e347458347624%_))
                                                      (_%$%hd347459347627%_
                                                       (##car _%$%e347458347624%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347460347629%_))
                                                      (_%__kont354502354503%_
                                                       _%$%hd347459347627%_)
                                                      (_%__kont354506354507%_))))
                                              (_%__kont354506354507%_))
                                          (_%__match354533354534%_
                                           _%$%e347455347616%_
                                           _%$%hd347456347619%_
                                           _%$%tl347457347621%_))
                                      (_%__kont354506354507%_))))
                              (_%__kont354506354507%_)))))))
                 (_%step?346989%_
                  (lambda (_%arg347291%_)
                    (let* ((_%__stx354576354577%_ _%arg347291%_)
                           (_%$%g347295347320%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354576354577%_)))))
                      (let ((_%__kont354578354579%_
                             (lambda ()
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self346976%_
                                  _%arg347291%_))))
                            (_%__kont354580354581%_
                             (lambda (_%$%g347303347407%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self346976%_
                                  _%arg347291%_))))
                            (_%__kont354582354583%_
                             (lambda ()
                               (let ((_%$%product347326347328%_
                                      (let ()
                                        (declare (not safe))
                                        (_%extension346988%_ _%arg347291%_))))
                                 (if _%$%product347326347328%_
                                     (let* ((_%product347330%_
                                             _%$%product347326347328%_)
                                            (_%$%family347331347341%_
                                             (let ((_%$e347333%_
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self346976%_
                                                       'family))))
                                               (if _%$e347333%_
                                                   _%$e347333%_
                                                   (let ((_%$%rule347335347337%_
                                                          (let ((__tmp355145
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##structure-ref
                          _%product347330%_
                          '2
                          gxc#!application::t
                          '#f)))
                    (##fast-call
                     gxc#structural-rule
                     __tmp355145
                     'spine-extension))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$%rule347335347337%_
                                                         (let ((_%rule347339%_
                                                                _%$%rule347335347337%_))
                                                           (car _%rule347339%_))
                                                         '#f))))))
                                       (if _%$%family347331347341%_
                                           (let* ((_%family347343%_
                                                   _%$%family347331347341%_)
                                                  (_%self347346%_
                                                   _%self346976%_)
                                                  (_%type347349%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-view
                                                      _%arg347291%_
                                                      _%product347330%_
                                                      _%family347343%_)))
                                                  (_%self347353%_
                                                   _%self347346%_))
                                             (gxc#__spine-include!
                                              _%self347353%_
                                              _%type347349%_))
                                           '#f))
                                     '#f)))))
                        (let* ((_%__match354635354636%_
                                (lambda (_%$%e347304347375%_
                                         _%$%hd347305347378%_
                                         _%$%tl347306347380%_
                                         _%$%e347307347383%_
                                         _%$%hd347308347386%_
                                         _%$%tl347309347388%_
                                         _%$%e347310347391%_
                                         _%$%hd347311347394%_
                                         _%$%tl347312347396%_
                                         _%$%e347313347399%_
                                         _%$%hd347314347402%_
                                         _%$%tl347315347404%_)
                                  (let ((_%$%g347303347407%_
                                         _%$%hd347314347402%_))
                                    (if (let ((__tmp355146
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self346976%_
                                                  'loop))))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%g347303347407%_
                                           __tmp355146))
                                        (_%__kont354580354581%_
                                         _%$%g347303347407%_)
                                        (_%__kont354582354583%_)))))
                               (_%__match354609354610%_
                                (lambda (_%$%e347304347375%_
                                         _%$%hd347305347378%_
                                         _%$%tl347306347380%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#call
                                         _%$%hd347305347378%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl347306347380%_))
                                          (let ((_%$%e347307347383%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl347306347380%_))))
                                            (let ((_%$%tl347309347388%_
                                                   (##cdr _%$%e347307347383%_))
                                                  (_%$%hd347308347386%_
                                                   (##car _%$%e347307347383%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd347308347386%_))
                                                  (let ((_%$%e347310347391%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd347308347386%_))))
                                                    (let ((_%$%tl347312347396%_
                                                           (##cdr _%$%e347310347391%_))
                                                          (_%$%hd347311347394%_
                                                           (##car _%$%e347310347391%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd347311347394%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#ref
                         _%$%hd347311347394%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl347312347396%_))
                          (let ((_%$%e347313347399%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl347312347396%_))))
                            (let ((_%$%tl347315347404%_
                                   (##cdr _%$%e347313347399%_))
                                  (_%$%hd347314347402%_
                                   (##car _%$%e347313347399%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl347315347404%_))
                                  (_%__match354635354636%_
                                   _%$%e347304347375%_
                                   _%$%hd347305347378%_
                                   _%$%tl347306347380%_
                                   _%$%e347307347383%_
                                   _%$%hd347308347386%_
                                   _%$%tl347309347388%_
                                   _%$%e347310347391%_
                                   _%$%hd347311347394%_
                                   _%$%tl347312347396%_
                                   _%$%e347313347399%_
                                   _%$%hd347314347402%_
                                   _%$%tl347315347404%_)
                                  (_%__kont354582354583%_))))
                          (_%__kont354582354583%_))
                      (_%__kont354582354583%_))
                  (_%__kont354582354583%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354582354583%_))))
                                          (_%__kont354582354583%_))
                                      (_%__kont354582354583%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354576354577%_))
                              (let ((_%$%e347297347427%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354576354577%_))))
                                (let ((_%$%tl347299347432%_
                                       (##cdr _%$%e347297347427%_))
                                      (_%$%hd347298347430%_
                                       (##car _%$%e347297347427%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd347298347430%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd347298347430%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347299347432%_))
                                              (let ((_%$%e347300347435%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347299347432%_))))
                                                (let ((_%$%tl347302347440%_
                                                       (##cdr _%$%e347300347435%_))
                                                      (_%$%hd347301347438%_
                                                       (##car _%$%e347300347435%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347302347440%_))
                                                      (_%__kont354578354579%_)
                                                      (_%__kont354582354583%_))))
                                              (_%__kont354582354583%_))
                                          (_%__match354609354610%_
                                           _%$%e347297347427%_
                                           _%$%hd347298347430%_
                                           _%$%tl347299347432%_))
                                      (_%__kont354582354583%_))))
                              (_%__kont354582354583%_))))))))
          (let* ((_%__stx354672354673%_ _%stx346967%_)
                 (_%$%g346992347012%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx354672354673%_)))))
            (let ((_%__kont354674354675%_
                   (lambda (_%$%g346994347056%_ _%$%g346995347057%_)
                     (let ((_%args347076%_ _%$%g346994347056%_))
                       (if (let ((__tmp355147
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self346976%_
                                     'loop))))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%g346995347057%_
                              __tmp355147))
                           (if (= (length _%args347076%_)
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self346976%_
                                     'arity)))
                               (let ((__tmp355149
                                      (lambda (_%arg347079%_ _%i347080%_)
                                        (if (= _%i347080%_
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self346976%_
                                                  'position)))
                                            (let ()
                                              (declare (not safe))
                                              (_%step?346989%_ _%arg347079%_))
                                            (let* ((_%self347082%_
                                                    _%self346976%_)
                                                   (_%expr347085%_
                                                    _%arg347079%_)
                                                   (_%self347089%_
                                                    _%self347082%_))
                                              (gxc#__spine-independent?
                                               _%self347089%_
                                               _%expr347085%_)))))
                                     (__tmp355148
                                      (iota (let ()
                                              (##fast-call
                                               unchecked-slot-ref
                                               _%self346976%_
                                               'arity)))))
                                 (##fast-call
                                  andmap__1
                                  __tmp355149
                                  _%args347076%_
                                  __tmp355148))
                               '#f)
                           (let ((_%$e347100%_
                                  (let ((__tmp355151
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g346995347057%_)))
                                        (__tmp355150
                                         (let ()
                                           (##fast-call
                                            unchecked-slot-ref
                                            _%self346976%_
                                            'helpers))))
                                    (##fast-call
                                     agetq__0
                                     __tmp355151
                                     __tmp355150))))
                             (if _%$e347100%_
                                 (let ((_%result347103%_ _%$e347100%_))
                                   (if (let ((__tmp355152
                                              (lambda (_%$%g347104347106%_)
                                                (let* ((_%self347109%_
                                                        _%self346976%_)
                                                       (_%expr347112%_
                                                        _%$%g347104347106%_)
                                                       (_%self347116%_
                                                        _%self347109%_))
                                                  (gxc#__spine-independent?
                                                   _%self347116%_
                                                   _%expr347112%_)))))
                                         (##fast-call
                                          andmap__0
                                          __tmp355152
                                          _%args347076%_))
                                       (force _%result347103%_)
                                       '#f))
                                 (if (##structure-instance-of?
                                      (let ()
                                        (##fast-call
                                         gxc#apply-basic-expression-type
                                         _%stx346967%_))
                                      'gxc#!abort::t)
                                     (let* ((_%self347127%_ _%self346976%_)
                                            (_%expr347130%_ _%stx346967%_)
                                            (_%self347134%_ _%self347127%_))
                                       (gxc#__spine-independent?
                                        _%self347134%_
                                        _%expr347130%_))
                                     (if (let ()
                                           (##fast-call
                                            gxc#mutable-binding?
                                            _%$%g346995347057%_))
                                         '#f
                                         (if (##fx= (length _%args347076%_) '1)
                                             (if (let* ((_%__stx354638354639%_
                                                         _%args347076%_)
                                                        (_%$%g347144347160%_
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%__stx354638354639%_)))))
                                                   (let ((_%__kont354640354641%_
                                                          (lambda (_%$%g347146347196%_)
                                                            (let ((__tmp355153
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%self346976%_
                              'acc))))
                      (##fast-call
                       gxc#compile-free-identifier=?
                       _%$%g347146347196%_
                       __tmp355153))))
                 (_%__kont354642354643%_ (lambda () '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%__stx354638354639%_))
                                                         (let ((_%$%e347147347172%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%__stx354638354639%_))))
                   (let ((_%$%tl347149347177%_ (##cdr _%$%e347147347172%_))
                         (_%$%hd347148347175%_ (##car _%$%e347147347172%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd347148347175%_))
                         (let ((_%$%e347150347180%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd347148347175%_))))
                           (let ((_%$%tl347152347185%_
                                  (##cdr _%$%e347150347180%_))
                                 (_%$%hd347151347183%_
                                  (##car _%$%e347150347180%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#identifier?
                                    _%$%hd347151347183%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd347151347183%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347152347185%_))
                                         (let ((_%$%e347153347188%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347152347185%_))))
                                           (let ((_%$%tl347155347193%_
                                                  (##cdr _%$%e347153347188%_))
                                                 (_%$%hd347154347191%_
                                                  (##car _%$%e347153347188%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl347155347193%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347149347177%_))
                                                     (_%__kont354640354641%_
                                                      _%$%hd347154347191%_)
                                                     (_%__kont354642354643%_))
                                                 (_%__kont354642354643%_))))
                                         (_%__kont354642354643%_))
                                     (_%__kont354642354643%_))
                                 (_%__kont354642354643%_))))
                         (_%__kont354642354643%_))))
                 (_%__kont354642354643%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((__tmp355154
                                                        (lambda (_%$%e347213347215%_)
                                                          (let* ((_%$%$%e347213347217347229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%e347213347215%_)
                         (_%$%else347219347237%_ (lambda () '#f))
                         (_%$%K347221347268%_
                          (lambda (_%family347240%_)
                            (let ((_%$%shape347241347243%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%family347240%_
                                      'spine-shape))))
                              (if _%$%shape347241347243%_
                                  (let* ((_%shape347245%_
                                          _%$%shape347241347243%_)
                                         (_%self347247%_ _%self346976%_)
                                         (_%type347250%_
                                          (let ((__tmp355156
                                                 (let ((__tmp355157
                                                        (cadddr _%shape347245%_)))
                                                   (##fast-call
                                                    gxc#optimizer-resolve-class
                                                    _%stx346967%_
                                                    __tmp355157)))
                                                (__tmp355155
                                                 (cons (let ((__obj354849
                                                              (##structure
                                                               gxc#!abort::t
                                                               '#f)))
                                                         (let ()
                                                           (##fast-call
                                                            gxc#!abort:::init!
                                                            __obj354849))
                                                         __obj354849)
                                                       '())))
                                            (##fast-call
                                             gxc#application-type
                                             _%family347240%_
                                             __tmp355156
                                             __tmp355155)))
                                         (_%self347254%_ _%self347247%_))
                                    (gxc#__spine-include!
                                     _%self347254%_
                                     _%type347250%_))
                                  '#f)))))
                    (if (pair? _%$%$%e347213347217347229%_)
                        (let ((_%$%hd347222347271%_
                               (##car _%$%$%e347213347217347229%_))
                              (_%$%tl347223347273%_
                               (##cdr _%$%$%e347213347217347229%_)))
                          (if (##eq? _%$%hd347222347271%_ 'element-union)
                              (if (pair? _%$%tl347223347273%_)
                                  (let ((_%$%hd347224347276%_
                                         (##car _%$%tl347223347273%_))
                                        (_%$%tl347225347278%_
                                         (##cdr _%$%tl347223347273%_)))
                                    (let ((_%family347281%_
                                           _%$%hd347224347276%_))
                                      (if (pair? _%$%tl347225347278%_)
                                          (let ((_%$%hd347226347283%_
                                                 (##car _%$%tl347225347278%_))
                                                (_%$%tl347227347285%_
                                                 (##cdr _%$%tl347225347278%_)))
                                            (if (##eq? _%$%hd347226347283%_ '0)
                                                (if (null? _%$%tl347227347285%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K347221347268%_
                                                       _%family347281%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else347219347237%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else347219347237%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else347219347237%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else347219347237%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else347219347237%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else347219347237%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#apply-call-rule
                                                    _%$%g346995347057%_
                                                    'call-result
                                                    _%args347076%_
                                                    gxc#soft-operand-type
                                                    __tmp355154))
                                                 '#f)
                                             '#f)))))))))
                  (_%__kont354676354677%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx354672354673%_))
                  (let ((_%$%e346996347024%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx354672354673%_))))
                    (let ((_%$%tl346998347029%_ (##cdr _%$%e346996347024%_))
                          (_%$%hd346997347027%_ (##car _%$%e346996347024%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl346998347029%_))
                          (let ((_%$%e346999347032%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl346998347029%_))))
                            (let ((_%$%tl347001347037%_
                                   (##cdr _%$%e346999347032%_))
                                  (_%$%hd347000347035%_
                                   (##car _%$%e346999347032%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd347000347035%_))
                                  (let ((_%$%e347002347040%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd347000347035%_))))
                                    (let ((_%$%tl347004347045%_
                                           (##cdr _%$%e347002347040%_))
                                          (_%$%hd347003347043%_
                                           (##car _%$%e347002347040%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd347003347043%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#ref
                                                 _%$%hd347003347043%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl347004347045%_))
                                                  (let ((_%$%e347005347048%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl347004347045%_))))
                                                    (let ((_%$%tl347007347053%_
                                                           (##cdr _%$%e347005347048%_))
                                                          (_%$%hd347006347051%_
                                                           (##car _%$%e347005347048%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl347007347053%_))
                                                          (_%__kont354674354675%_
                                                           _%$%tl347001347037%_
                                                           _%$%hd347006347051%_)
                                                          (_%__kont354676354677%_))))
                                                  (_%__kont354676354677%_))
                                              (_%__kont354676354677%_))
                                          (_%__kont354676354677%_))))
                                  (_%__kont354676354677%_))))
                          (_%__kont354676354677%_))))
                  (_%__kont354676354677%_))))))))
  (define gxc#spine-builder-call%
    (lambda (_%self346944%_ _%stx346945%_)
      (let ((_%self346954%_ _%self346944%_))
        (gxc#__spine-builder-call% _%self346954%_ _%stx346945%_))))
  (define gxc#loop-spine-result
    (lambda (_%expr346493%_ _%family346494%_ _%element-type346495%_)
      (let* ((_%__stx354738354739%_ _%expr346493%_)
             (_%$%g346498346569%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354738354739%_)))))
        (let ((_%__kont354740354741%_
               (lambda (_%$%g346500346737%_
                        _%$%g346501346738%_
                        _%$%g346502346739%_
                        _%$%g346503346740%_
                        _%$%g346504346741%_)
                 (let ((_%arity346811%_
                        (length (let ((__tmp355158
                                       (lambda (_%$%g346803346806%_
                                                _%$%g346804346808%_)
                                         (cons _%$%g346803346806%_
                                               _%$%g346804346808%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355158
                                   '()
                                   _%$%g346503346740%_)))))
                   (let ((__tmp355164
                          (lambda (_%acc346813%_ _%seed346814%_ _%i346815%_)
                            (let* ((_%__stx354710354711%_ _%seed346814%_)
                                   (_%$%g346818346830%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx354710354711%_)))))
                              (let ((_%__kont354712354713%_
                                     (lambda ()
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%acc346813%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gxc#mutable-binding?
                                                  _%acc346813%_))
                                               '#f
                                               (begin
                                                 (force gxc#::spine-builder-bind-methods!)
                                                 (let ((_%pass346921%_
                                                        (let* ((_%loop346860%_
                                                                _%$%g346504346741%_)
                                                               (_%acc346863%_
                                                                _%acc346813%_)
                                                               (_%seed346866%_
                                                                _%seed346814%_)
                                                               (_%family346869%_
                                                                _%family346494%_)
                                                               (_%position346872%_
                                                                _%i346815%_)
                                                               (_%arity346875%_
                                                                _%arity346811%_)
                                                               (_%element-type346878%_
                                                                _%element-type346495%_)
                                                               (_%protected346881%_
                                                                (cons _%$%g346504346741%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%acc346813%_ '())))
                       (_%helpers346884%_ '())
                       (_%result346887%_ '#f)
                       (_%element-type346894%_
                        (let ((_%val346891%_ _%element-type346878%_))
                          (if (procedure? _%val346891%_)
                              _%val346891%_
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
                                   _%val346891%_))
                                '#!void)))))
                  (gxc#__make-::spine-builder__%
                   '#f
                   _%loop346860%_
                   _%acc346863%_
                   _%position346872%_
                   _%arity346875%_
                   _%seed346866%_
                   _%family346869%_
                   _%element-type346894%_
                   _%helpers346884%_
                   _%protected346881%_
                   _%result346887%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%pass346921%_
                                                          _%$%g346502346739%_))
                                                       (let ()
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          _%pass346921%_
                                                          'result))
                                                       '#f))))
                                           '#f)))
                                    (_%__kont354714354715%_ (lambda () '#f)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%__stx354710354711%_))
                                    (let ((_%$%e346820346842%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%__stx354710354711%_))))
                                      (let ((_%$%tl346822346847%_
                                             (##cdr _%$%e346820346842%_))
                                            (_%$%hd346821346845%_
                                             (##car _%$%e346820346842%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd346821346845%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#quote
                                                   _%$%hd346821346845%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl346822346847%_))
                                                    (let ((_%$%e346823346850%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl346822346847%_))))
                                                      (let ((_%$%tl346825346855%_
                                                             (##cdr _%$%e346823346850%_))
                                                            (_%$%hd346824346853%_
                                                             (##car _%$%e346823346850%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%hd346824346853%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl346825346855%_))
                        (_%__kont354712354713%_)
                        (_%__kont354714354715%_))
                    (_%__kont354714354715%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354714354715%_))
                                                (_%__kont354714354715%_))
                                            (_%__kont354714354715%_))))
                                    (_%__kont354714354715%_))))))
                         (__tmp355162
                          (let ((__tmp355163
                                 (lambda (_%$%g346926346929%_
                                          _%$%g346927346931%_)
                                   (cons _%$%g346926346929%_
                                         _%$%g346927346931%_))))
                            (##fast-call
                             foldr__0
                             __tmp355163
                             '()
                             _%$%g346503346740%_)))
                         (__tmp355160
                          (let ((__tmp355161
                                 (lambda (_%$%g346933346936%_
                                          _%$%g346934346938%_)
                                   (cons _%$%g346933346936%_
                                         _%$%g346934346938%_))))
                            (##fast-call
                             foldr__0
                             __tmp355161
                             '()
                             _%$%g346500346737%_)))
                         (__tmp355159 (##iota _%arity346811%_)))
                     (declare (not safe))
                     (ormap__2
                      __tmp355164
                      __tmp355162
                      __tmp355160
                      __tmp355159)))))
              (_%__kont354746354747%_ (lambda () '#f)))
          (let ((_%__match354829354830%_
                 (lambda (_%$%e346505346581%_
                          _%$%hd346506346584%_
                          _%$%tl346507346586%_
                          _%$%e346508346589%_
                          _%$%hd346509346592%_
                          _%$%tl346510346594%_
                          _%$%e346511346597%_
                          _%$%hd346512346600%_
                          _%$%tl346513346602%_
                          _%$%e346514346605%_
                          _%$%hd346515346608%_
                          _%$%tl346516346610%_
                          _%$%e346517346613%_
                          _%$%hd346518346616%_
                          _%$%tl346519346618%_
                          _%$%e346520346621%_
                          _%$%hd346521346624%_
                          _%$%tl346522346626%_
                          _%$%e346523346629%_
                          _%$%hd346524346632%_
                          _%$%tl346525346634%_
                          _%$%e346526346637%_
                          _%$%hd346527346640%_
                          _%$%tl346528346642%_
                          _%$%e346529346645%_
                          _%$%hd346530346648%_
                          _%$%tl346531346650%_
                          _%$%e346532346653%_
                          _%$%hd346533346656%_
                          _%$%tl346534346658%_
                          _%__splice354742354743%_
                          _%$%target346535346661%_
                          _%$%tl346537346663%_)
                   (letrec ((_%$%loop346538346666%_
                             (lambda (_%$%hd346536346669%_
                                      _%$%formal346542346671%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd346536346669%_))
                                   (let ((_%$%e346539346673%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd346536346669%_))))
                                     (let ((_%$%lp-tl346541346678%_
                                            (##cdr _%$%e346539346673%_))
                                           (_%$%lp-hd346540346676%_
                                            (##car _%$%e346539346673%_)))
                                       (let ((__tmp355165
                                              (cons _%$%lp-hd346540346676%_
                                                    _%$%formal346542346671%_)))
                                         (declare (not safe))
                                         (_%$%loop346538346666%_
                                          _%$%lp-tl346541346678%_
                                          __tmp355165))))
                                   (let ((_%$%formal346543346681%_
                                          (reverse _%$%formal346542346671%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl346534346658%_))
                                         (let ((_%$%e346544346683%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl346534346658%_))))
                                           (let ((_%$%tl346546346688%_
                                                  (##cdr _%$%e346544346683%_))
                                                 (_%$%hd346545346686%_
                                                  (##car _%$%e346544346683%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl346546346688%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl346528346642%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl346519346618%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl346516346610%_))
                                                             (let ((_%$%e346547346691%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl346516346610%_))))
                       (let ((_%$%tl346549346696%_ (##cdr _%$%e346547346691%_))
                             (_%$%hd346548346694%_
                              (##car _%$%e346547346691%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd346548346694%_))
                             (let ((_%$%e346550346699%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd346548346694%_))))
                               (let ((_%$%tl346552346704%_
                                      (##cdr _%$%e346550346699%_))
                                     (_%$%hd346551346702%_
                                      (##car _%$%e346550346699%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd346551346702%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd346551346702%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl346552346704%_))
                                             (let ((_%$%e346553346707%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl346552346704%_))))
                                               (let ((_%$%tl346555346712%_
                                                      (##cdr _%$%e346553346707%_))
                                                     (_%$%hd346554346710%_
                                                      (##car _%$%e346553346707%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl346555346712%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl346549346696%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl346510346594%_))
                                                             (let ((_%__splice354744354745%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl346510346594%_
                               '0))))
                       (let ((_%$%tl346558346717%_
                              (##vector-ref _%__splice354744354745%_ '1))
                             (_%$%target346556346715%_
                              (##vector-ref _%__splice354744354745%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl346558346717%_))
                             (letrec ((_%$%loop346559346720%_
                                       (lambda (_%$%hd346557346723%_
                                                _%$%init346563346725%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd346557346723%_))
                                             (let ((_%$%e346560346727%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd346557346723%_))))
                                               (let ((_%$%lp-tl346562346732%_
                                                      (##cdr _%$%e346560346727%_))
                                                     (_%$%lp-hd346561346730%_
                                                      (##car _%$%e346560346727%_)))
                                                 (let ((__tmp355166
                                                        (cons _%$%lp-hd346561346730%_
                                                              _%$%init346563346725%_)))
                                                   (declare (not safe))
                                                   (_%$%loop346559346720%_
                                                    _%$%lp-tl346562346732%_
                                                    __tmp355166))))
                                             (let ((_%$%init346564346735%_
                                                    (reverse _%$%init346563346725%_)))
                                               (let ((_%$%g346500346737%_
                                                      _%$%init346564346735%_)
                                                     (_%$%g346501346738%_
                                                      _%$%hd346554346710%_)
                                                     (_%$%g346502346739%_
                                                      _%$%hd346545346686%_)
                                                     (_%$%g346503346740%_
                                                      _%$%formal346543346681%_)
                                                     (_%$%g346504346741%_
                                                      _%$%hd346524346632%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g346504346741%_
                                                             _%$%g346501346738%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g346504346741%_))
                      '#f
                      (##fx= (length (let ((__tmp355167
                                            (lambda (_%$%g346789346792%_
                                                     _%$%g346790346794%_)
                                              (cons _%$%g346789346792%_
                                                    _%$%g346790346794%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp355167
                                        '()
                                        _%$%g346503346740%_)))
                             (length (let ((__tmp355168
                                            (lambda (_%$%g346796346799%_
                                                     _%$%g346797346801%_)
                                              (cons _%$%g346796346799%_
                                                    _%$%g346797346801%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp355168
                                        '()
                                        _%$%g346500346737%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354740354741%_
                                                      _%$%g346500346737%_
                                                      _%$%g346501346738%_
                                                      _%$%g346502346739%_
                                                      _%$%g346503346740%_
                                                      _%$%g346504346741%_)
                                                     (_%__kont354746354747%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop346559346720%_
                                  _%$%target346556346715%_
                                  '())))
                             (_%__kont354746354747%_))))
                     (_%__kont354746354747%_))
                 (_%__kont354746354747%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354746354747%_))))
                                             (_%__kont354746354747%_))
                                         (_%__kont354746354747%_))
                                     (_%__kont354746354747%_))))
                             (_%__kont354746354747%_))))
                     (_%__kont354746354747%_))
                 (_%__kont354746354747%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354746354747%_))
                                                 (_%__kont354746354747%_))))
                                         (_%__kont354746354747%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop346538346666%_
                        _%$%target346535346661%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354738354739%_))
                (let ((_%$%e346505346581%_
                       (let () (##fast-call gx#stx-e _%__stx354738354739%_))))
                  (let ((_%$%tl346507346586%_ (##cdr _%$%e346505346581%_))
                        (_%$%hd346506346584%_ (##car _%$%e346505346581%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd346506346584%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd346506346584%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl346507346586%_))
                                (let ((_%$%e346508346589%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl346507346586%_))))
                                  (let ((_%$%tl346510346594%_
                                         (##cdr _%$%e346508346589%_))
                                        (_%$%hd346509346592%_
                                         (##car _%$%e346508346589%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd346509346592%_))
                                        (let ((_%$%e346511346597%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd346509346592%_))))
                                          (let ((_%$%tl346513346602%_
                                                 (##cdr _%$%e346511346597%_))
                                                (_%$%hd346512346600%_
                                                 (##car _%$%e346511346597%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd346512346600%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd346512346600%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl346513346602%_))
                                                        (let ((_%$%e346514346605%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl346513346602%_))))
                  (let ((_%$%tl346516346610%_ (##cdr _%$%e346514346605%_))
                        (_%$%hd346515346608%_ (##car _%$%e346514346605%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd346515346608%_))
                        (let ((_%$%e346517346613%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd346515346608%_))))
                          (let ((_%$%tl346519346618%_
                                 (##cdr _%$%e346517346613%_))
                                (_%$%hd346518346616%_
                                 (##car _%$%e346517346613%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd346518346616%_))
                                (let ((_%$%e346520346621%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd346518346616%_))))
                                  (let ((_%$%tl346522346626%_
                                         (##cdr _%$%e346520346621%_))
                                        (_%$%hd346521346624%_
                                         (##car _%$%e346520346621%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd346521346624%_))
                                        (let ((_%$%e346523346629%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd346521346624%_))))
                                          (let ((_%$%tl346525346634%_
                                                 (##cdr _%$%e346523346629%_))
                                                (_%$%hd346524346632%_
                                                 (##car _%$%e346523346629%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl346525346634%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl346522346626%_))
                                                    (let ((_%$%e346526346637%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl346522346626%_))))
                                                      (let ((_%$%tl346528346642%_
                                                             (##cdr _%$%e346526346637%_))
                                                            (_%$%hd346527346640%_
                                                             (##car _%$%e346526346637%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd346527346640%_))
                                                            (let ((_%$%e346529346645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd346527346640%_))))
                      (let ((_%$%tl346531346650%_ (##cdr _%$%e346529346645%_))
                            (_%$%hd346530346648%_ (##car _%$%e346529346645%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd346530346648%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd346530346648%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl346531346650%_))
                                    (let ((_%$%e346532346653%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl346531346650%_))))
                                      (let ((_%$%tl346534346658%_
                                             (##cdr _%$%e346532346653%_))
                                            (_%$%hd346533346656%_
                                             (##car _%$%e346532346653%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd346533346656%_))
                                            (let ((_%__splice354742354743%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd346533346656%_
                                                      '0))))
                                              (let ((_%$%tl346537346663%_
                                                     (##vector-ref
                                                      _%__splice354742354743%_
                                                      '1))
                                                    (_%$%target346535346661%_
                                                     (##vector-ref
                                                      _%__splice354742354743%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl346537346663%_))
                                                    (_%__match354829354830%_
                                                     _%$%e346505346581%_
                                                     _%$%hd346506346584%_
                                                     _%$%tl346507346586%_
                                                     _%$%e346508346589%_
                                                     _%$%hd346509346592%_
                                                     _%$%tl346510346594%_
                                                     _%$%e346511346597%_
                                                     _%$%hd346512346600%_
                                                     _%$%tl346513346602%_
                                                     _%$%e346514346605%_
                                                     _%$%hd346515346608%_
                                                     _%$%tl346516346610%_
                                                     _%$%e346517346613%_
                                                     _%$%hd346518346616%_
                                                     _%$%tl346519346618%_
                                                     _%$%e346520346621%_
                                                     _%$%hd346521346624%_
                                                     _%$%tl346522346626%_
                                                     _%$%e346523346629%_
                                                     _%$%hd346524346632%_
                                                     _%$%tl346525346634%_
                                                     _%$%e346526346637%_
                                                     _%$%hd346527346640%_
                                                     _%$%tl346528346642%_
                                                     _%$%e346529346645%_
                                                     _%$%hd346530346648%_
                                                     _%$%tl346531346650%_
                                                     _%$%e346532346653%_
                                                     _%$%hd346533346656%_
                                                     _%$%tl346534346658%_
                                                     _%__splice354742354743%_
                                                     _%$%target346535346661%_
                                                     _%$%tl346537346663%_)
                                                    (_%__kont354746354747%_))))
                                            (_%__kont354746354747%_))))
                                    (_%__kont354746354747%_))
                                (_%__kont354746354747%_))
                            (_%__kont354746354747%_))))
                    (_%__kont354746354747%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354746354747%_))
                                                (_%__kont354746354747%_))))
                                        (_%__kont354746354747%_))))
                                (_%__kont354746354747%_))))
                        (_%__kont354746354747%_))))
                (_%__kont354746354747%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354746354747%_))
                                                (_%__kont354746354747%_))))
                                        (_%__kont354746354747%_))))
                                (_%__kont354746354747%_))
                            (_%__kont354746354747%_))
                        (_%__kont354746354747%_))))
                (_%__kont354746354747%_))))))))
