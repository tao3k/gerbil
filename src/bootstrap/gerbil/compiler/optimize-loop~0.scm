(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::loop-uses::t
    (let ((__tmp355046 (list gxc#::find-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::loop-uses::t
       '::loop-uses
       __tmp355046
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
    (lambda (_%@@keywords353901%_
             _%$%id353896353902%_
             _%$%record353897353904%_
             _%$%tests353898353906%_)
      (let* ((_%id353909%_
              (if (eq? _%$%id353896353902%_ absent-value)
                  '#f
                  _%$%id353896353902%_))
             (_%record353911%_
              (if (eq? _%$%record353897353904%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353897353904%_))
             (_%tests353913%_
              (if (eq? _%$%tests353898353906%_ absent-value)
                  '()
                  _%$%tests353898353906%_))
             (_%record353925%_ _%record353911%_))
        (##structure
         gxc#::loop-uses::t
         _%id353909%_
         _%record353925%_
         _%tests353913%_))))
  (define gxc#__make-::loop-uses__@
    (letrec ((_g355050_
              (lambda (_g355051_
                       #!optional
                       (_g355053_ '#!missing-argument)
                       #!rest
                       _g355052_)
                (if (##vector? _g355051_)
                    (let _g355054_ ((_g355056_ _g355053_) (_g355057_ #f))
                      (cond ((##not (##pair? _g355056_))
                             (##apply gxc#__make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355053_))
                            ((##keyword? (##car _g355056_))
                             (let _g355055_ ((_g355056_ _g355056_)
                                             (_g355047_ absent-value)
                                             (_g355048_ absent-value)
                                             (_g355049_ absent-value))
                               (if (##pair? _g355056_)
                                   (let ((_g355058_ (##car _g355056_))
                                         (_g355059_ (##cdr _g355056_)))
                                     (cond ((##not (##pair? _g355059_))
                                            (##apply keyword-dispatch
                                                     _g355051_
                                                     _g355050_
                                                     _g355053_))
                                           ((and (##eq? _g355058_ 'id:)
                                                 (##eq? _g355047_
                                                        absent-value))
                                            (_g355055_
                                             (##cdr _g355059_)
                                             (##car _g355059_)
                                             _g355048_
                                             _g355049_))
                                           ((and (##eq? _g355058_ 'record:)
                                                 (##eq? _g355048_
                                                        absent-value))
                                            (_g355055_
                                             (##cdr _g355059_)
                                             _g355047_
                                             (##car _g355059_)
                                             _g355049_))
                                           ((and (##eq? _g355058_ 'tests:)
                                                 (##eq? _g355049_
                                                        absent-value))
                                            (_g355055_
                                             (##cdr _g355059_)
                                             _g355047_
                                             _g355048_
                                             (##car _g355059_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355051_
                                                     _g355050_
                                                     _g355053_))))
                                   (if _g355057_
                                       (begin
                                         (##set-cdr! _g355057_ '())
                                         (##apply gxc#__make-::loop-uses__%
                                                  #f
                                                  _g355047_
                                                  _g355048_
                                                  _g355049_
                                                  _g355053_))
                                       (gxc#__make-::loop-uses__%
                                        #f
                                        _g355047_
                                        _g355048_
                                        _g355049_)))))
                            ((or (##eq? (##car _g355056_) '#!key)
                                 (##eq? (##car _g355056_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355051_
                                      _g355050_
                                      _g355053_))
                            (else (_g355054_ (##cdr _g355056_) _g355056_))))
                    (##apply gxc#__make-::loop-uses__%
                             _g355051_
                             (symbolic-table-ref _g355051_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355051_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355051_
                              'tests:
                              absent-value)
                             (if (##eq? _g355053_ '#!missing-argument)
                                 _g355052_
                                 (##cons _g355053_ _g355052_)))))))
      _g355050_))
  (define gxc#__make-::loop-uses
    (lambda _%$%args353899353947%_
      (gxc#__make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args353899353947%_)))
  (define gxc#make-::loop-uses__%
    (lambda (_%@@keywords353841%_
             _%$%id353836353842%_
             _%$%record353837353844%_
             _%$%tests353838353846%_)
      (let* ((_%id353849%_
              (if (eq? _%$%id353836353842%_ absent-value)
                  '#f
                  _%$%id353836353842%_))
             (_%record353852%_
              (if (eq? _%$%record353837353844%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353837353844%_))
             (_%tests353854%_
              (if (eq? _%$%tests353838353846%_ absent-value)
                  '()
                  _%$%tests353838353846%_))
             (_%record353870%_
              (let ((_%val353867%_ _%record353852%_))
                (if (procedure? _%val353867%_)
                    _%val353867%_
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
                         _%val353867%_))
                      '#!void)))))
        (gxc#__make-::loop-uses__%
         '#f
         _%id353849%_
         _%record353870%_
         _%tests353854%_))))
  (define gxc#make-::loop-uses__@
    (letrec ((_g355063_
              (lambda (_g355064_
                       #!optional
                       (_g355066_ '#!missing-argument)
                       #!rest
                       _g355065_)
                (if (##vector? _g355064_)
                    (let _g355067_ ((_g355069_ _g355066_) (_g355070_ #f))
                      (cond ((##not (##pair? _g355069_))
                             (##apply gxc#make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355066_))
                            ((##keyword? (##car _g355069_))
                             (let _g355068_ ((_g355069_ _g355069_)
                                             (_g355060_ absent-value)
                                             (_g355061_ absent-value)
                                             (_g355062_ absent-value))
                               (if (##pair? _g355069_)
                                   (let ((_g355071_ (##car _g355069_))
                                         (_g355072_ (##cdr _g355069_)))
                                     (cond ((##not (##pair? _g355072_))
                                            (##apply keyword-dispatch
                                                     _g355064_
                                                     _g355063_
                                                     _g355066_))
                                           ((and (##eq? _g355071_ 'id:)
                                                 (##eq? _g355060_
                                                        absent-value))
                                            (_g355068_
                                             (##cdr _g355072_)
                                             (##car _g355072_)
                                             _g355061_
                                             _g355062_))
                                           ((and (##eq? _g355071_ 'record:)
                                                 (##eq? _g355061_
                                                        absent-value))
                                            (_g355068_
                                             (##cdr _g355072_)
                                             _g355060_
                                             (##car _g355072_)
                                             _g355062_))
                                           ((and (##eq? _g355071_ 'tests:)
                                                 (##eq? _g355062_
                                                        absent-value))
                                            (_g355068_
                                             (##cdr _g355072_)
                                             _g355060_
                                             _g355061_
                                             (##car _g355072_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355064_
                                                     _g355063_
                                                     _g355066_))))
                                   (if _g355070_
                                       (begin
                                         (##set-cdr! _g355070_ '())
                                         (##apply gxc#make-::loop-uses__%
                                                  #f
                                                  _g355060_
                                                  _g355061_
                                                  _g355062_
                                                  _g355066_))
                                       (gxc#make-::loop-uses__%
                                        #f
                                        _g355060_
                                        _g355061_
                                        _g355062_)))))
                            ((or (##eq? (##car _g355069_) '#!key)
                                 (##eq? (##car _g355069_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355064_
                                      _g355063_
                                      _g355066_))
                            (else (_g355067_ (##cdr _g355069_) _g355069_))))
                    (##apply gxc#make-::loop-uses__%
                             _g355064_
                             (symbolic-table-ref _g355064_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355064_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355064_
                              'tests:
                              absent-value)
                             (if (##eq? _g355066_ '#!missing-argument)
                                 _g355065_
                                 (##cons _g355066_ _g355065_)))))))
      _g355063_))
  (define gxc#make-::loop-uses
    (lambda _%$%args353839353892%_
      (gxc#make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args353839353892%_)))
  (define gxc#__::loop-uses-record-set!
    (lambda (_%$obj353810%_ _%record353811%_)
      (let* ((_%$obj353820%_ _%$obj353810%_)
             (_%record353825%_ _%record353811%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj353820%_
         'record
         _%record353825%_))))
  (define gxc#::loop-uses-record-set!
    (lambda (_%$obj353777%_ _%record353779%_)
      (let* ((_%$obj353792%_
              (let ((_%val353789%_ _%$obj353777%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::loop-uses::t
                       _%val353789%_))
                    _%val353789%_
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
                         _%val353789%_))
                      '#!void))))
             (_%record353800%_
              (let ((_%val353797%_ _%record353779%_))
                (if (procedure? _%val353797%_)
                    _%val353797%_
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
                         _%val353797%_))
                      '#!void)))))
        (gxc#__::loop-uses-record-set! _%$obj353792%_ _%record353800%_))))
  (define gxc#::loop-uses-bind-methods!
    (let ((__tmp355073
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
      (##fast-call make-atomic-promise __tmp355073)))
  (define gxc#__find-loop-uses__%
    (lambda (_%@@keywords353706%_
             _%$%id353702353707%_
             _%$%record353703353708%_
             _%stx353709%_)
      (let* ((_%id353711%_
              (if (eq? _%$%id353702353707%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353702353707%_))
             (_%record353713%_
              (if (eq? _%$%record353703353708%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353703353708%_))
             (_%record353724%_ _%record353713%_))
        (force gxc#::loop-uses-bind-methods!)
        (let* ((_%self353758%_
                (let* ((_%id353736%_ _%id353711%_)
                       (_%record353739%_ _%record353724%_)
                       (_%tests353742%_ '())
                       (_%record353749%_
                        (let ((_%val353746%_ _%record353739%_))
                          _%val353746%_)))
                  (gxc#__make-::loop-uses__%
                   '#f
                   _%id353736%_
                   _%record353749%_
                   _%tests353742%_)))
               (__tmp355074
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self353758%_
                     _%stx353709%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp355074
           gxc#current-compile-method
           _%self353758%_)))))
  (define gxc#__find-loop-uses__@
    (letrec ((_g355077_
              (lambda (_g355078_
                       #!optional
                       (_g355080_ '#!missing-argument)
                       #!rest
                       _g355079_)
                (if (##vector? _g355078_)
                    (let _g355081_ ((_g355083_ _g355080_) (_g355084_ #f))
                      (cond ((##not (##pair? _g355083_))
                             (##apply gxc#__find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g355080_))
                            ((##keyword? (##car _g355083_))
                             (let _g355082_ ((_g355083_ _g355083_)
                                             (_g355075_ absent-value)
                                             (_g355076_ absent-value))
                               (if (##pair? _g355083_)
                                   (let ((_g355085_ (##car _g355083_))
                                         (_g355086_ (##cdr _g355083_)))
                                     (cond ((##not (##pair? _g355086_))
                                            (##apply keyword-dispatch
                                                     _g355078_
                                                     _g355077_
                                                     _g355080_))
                                           ((and (##eq? _g355085_ 'id:)
                                                 (##eq? _g355075_
                                                        absent-value))
                                            (_g355082_
                                             (##cdr _g355086_)
                                             (##car _g355086_)
                                             _g355076_))
                                           ((and (##eq? _g355085_ 'record:)
                                                 (##eq? _g355076_
                                                        absent-value))
                                            (_g355082_
                                             (##cdr _g355086_)
                                             _g355075_
                                             (##car _g355086_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355078_
                                                     _g355077_
                                                     _g355080_))))
                                   (if _g355084_
                                       (begin
                                         (##set-cdr! _g355084_ '())
                                         (##apply gxc#__find-loop-uses__%
                                                  #f
                                                  _g355075_
                                                  _g355076_
                                                  _g355080_))
                                       (gxc#__find-loop-uses__%
                                        #f
                                        _g355075_
                                        _g355076_)))))
                            ((or (##eq? (##car _g355083_) '#!key)
                                 (##eq? (##car _g355083_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355078_
                                      _g355077_
                                      _g355080_))
                            (else (_g355081_ (##cdr _g355083_) _g355083_))))
                    (##apply gxc#__find-loop-uses__%
                             _g355078_
                             (symbolic-table-ref _g355078_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355078_
                              'record:
                              absent-value)
                             (if (##eq? _g355080_ '#!missing-argument)
                                 _g355079_
                                 (##cons _g355080_ _g355079_)))))))
      _g355077_))
  (define gxc#__find-loop-uses
    (lambda _%$%args353704353773%_
      (gxc#__find-loop-uses__@ '#(#f id: record:) _%$%args353704353773%_)))
  (define gxc#find-loop-uses__%
    (lambda (_%@@keywords353654%_
             _%$%id353650353655%_
             _%$%record353651353656%_
             _%stx353657%_)
      (let* ((_%id353660%_
              (if (eq? _%$%id353650353655%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id353650353655%_))
             (_%record353662%_
              (if (eq? _%$%record353651353656%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353651353656%_))
             (_%record353676%_
              (let ((_%val353673%_ _%record353662%_))
                (if (procedure? _%val353673%_)
                    _%val353673%_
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
                         _%val353673%_))
                      '#!void)))))
        (gxc#__find-loop-uses__%
         '#f
         _%id353660%_
         _%record353676%_
         _%stx353657%_))))
  (define gxc#find-loop-uses__@
    (letrec ((_g355089_
              (lambda (_g355090_
                       #!optional
                       (_g355092_ '#!missing-argument)
                       #!rest
                       _g355091_)
                (if (##vector? _g355090_)
                    (let _g355093_ ((_g355095_ _g355092_) (_g355096_ #f))
                      (cond ((##not (##pair? _g355095_))
                             (##apply gxc#find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g355092_))
                            ((##keyword? (##car _g355095_))
                             (let _g355094_ ((_g355095_ _g355095_)
                                             (_g355087_ absent-value)
                                             (_g355088_ absent-value))
                               (if (##pair? _g355095_)
                                   (let ((_g355097_ (##car _g355095_))
                                         (_g355098_ (##cdr _g355095_)))
                                     (cond ((##not (##pair? _g355098_))
                                            (##apply keyword-dispatch
                                                     _g355090_
                                                     _g355089_
                                                     _g355092_))
                                           ((and (##eq? _g355097_ 'id:)
                                                 (##eq? _g355087_
                                                        absent-value))
                                            (_g355094_
                                             (##cdr _g355098_)
                                             (##car _g355098_)
                                             _g355088_))
                                           ((and (##eq? _g355097_ 'record:)
                                                 (##eq? _g355088_
                                                        absent-value))
                                            (_g355094_
                                             (##cdr _g355098_)
                                             _g355087_
                                             (##car _g355098_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355090_
                                                     _g355089_
                                                     _g355092_))))
                                   (if _g355096_
                                       (begin
                                         (##set-cdr! _g355096_ '())
                                         (##apply gxc#find-loop-uses__%
                                                  #f
                                                  _g355087_
                                                  _g355088_
                                                  _g355092_))
                                       (gxc#find-loop-uses__%
                                        #f
                                        _g355087_
                                        _g355088_)))))
                            ((or (##eq? (##car _g355095_) '#!key)
                                 (##eq? (##car _g355095_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355090_
                                      _g355089_
                                      _g355092_))
                            (else (_g355093_ (##cdr _g355095_) _g355095_))))
                    (##apply gxc#find-loop-uses__%
                             _g355090_
                             (symbolic-table-ref _g355090_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355090_
                              'record:
                              absent-value)
                             (if (##eq? _g355092_ '#!missing-argument)
                                 _g355091_
                                 (##cons _g355092_ _g355091_)))))))
      _g355089_))
  (define gxc#find-loop-uses
    (lambda _%$%args353652353698%_
      (gxc#find-loop-uses__@ '#(#f id: record:) _%$%args353652353698%_)))
  (define gxc#__loop-use-ref%
    (lambda (_%self353578%_ _%stx353579%_)
      (let* ((_%self353588%_ _%self353578%_)
             (_%$%g353600353613%_
              (lambda (_%$%g353601353610%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g353601353610%_))))
             (_%$%g353599353646%_
              (lambda (_%$%g353601353616%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g353601353616%_))
                    (let ((_%$%e353603353618%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g353601353616%_))))
                      (let ((_%$%hd353604353621%_ (##car _%$%e353603353618%_))
                            (_%$%tl353605353623%_ (##cdr _%$%e353603353618%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl353605353623%_))
                            (let ((_%$%e353606353626%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl353605353623%_))))
                              (let ((_%$%hd353607353629%_
                                     (##car _%$%e353606353626%_))
                                    (_%$%tl353608353631%_
                                     (##cdr _%$%e353606353626%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl353608353631%_))
                                    (let ((__tmp355099
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self353588%_
                                              'id))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       __tmp355099
                                       _%$%hd353607353629%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g353600353613%_
                                       _%$%g353601353616%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g353600353613%_ _%$%g353601353616%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g353600353613%_ _%$%g353601353616%_))))))
        (declare (not safe))
        (_%$%g353599353646%_ _%stx353579%_))))
  (define gxc#loop-use-ref%
    (lambda (_%self353556%_ _%stx353557%_)
      (let ((_%self353566%_ _%self353556%_))
        (gxc#__loop-use-ref% _%self353566%_ _%stx353557%_))))
  (define gxc#__loop-use-call%
    (lambda (_%self353443%_ _%stx353444%_)
      (let* ((_%self353453%_ _%self353443%_)
             (_%__stx353966353967%_ _%stx353444%_)
             (_%$%g353466353486%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx353966353967%_)))))
        (let ((_%__kont353968353969%_
               (lambda (_%$%g353468353530%_ _%$%g353469353531%_)
                 (let ((__tmp355101
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self353453%_
                           'record)))
                       (__tmp355100
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self353453%_
                           'tests))))
                   (declare (not safe))
                   (__tmp355101 _%$%g353468353530%_ __tmp355100))
                 (let ((__tmp355102
                        (lambda (_%$%g353548353550%_)
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self353453%_
                             _%$%g353548353550%_)))))
                   (##fast-call ormap__0 __tmp355102 _%$%g353468353530%_))))
              (_%__kont353970353971%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#find-body%
                    _%self353453%_
                    _%stx353444%_)))))
          (let ((_%__match354001354002%_
                 (lambda (_%$%e353470353498%_
                          _%$%hd353471353501%_
                          _%$%tl353472353503%_
                          _%$%e353473353506%_
                          _%$%hd353474353509%_
                          _%$%tl353475353511%_
                          _%$%e353476353514%_
                          _%$%hd353477353517%_
                          _%$%tl353478353519%_
                          _%$%e353479353522%_
                          _%$%hd353480353525%_
                          _%$%tl353481353527%_)
                   (let ((_%$%g353468353530%_ _%$%tl353475353511%_)
                         (_%$%g353469353531%_ _%$%hd353480353525%_))
                     (if (let ((__tmp355103
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self353453%_
                                   'id))))
                           (##fast-call
                            gxc#compile-free-identifier=?
                            __tmp355103
                            _%$%g353469353531%_))
                         (_%__kont353968353969%_
                          _%$%g353468353530%_
                          _%$%g353469353531%_)
                         (_%__kont353970353971%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx353966353967%_))
                (let ((_%$%e353470353498%_
                       (let () (##fast-call gx#stx-e _%__stx353966353967%_))))
                  (let ((_%$%tl353472353503%_ (##cdr _%$%e353470353498%_))
                        (_%$%hd353471353501%_ (##car _%$%e353470353498%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl353472353503%_))
                        (let ((_%$%e353473353506%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl353472353503%_))))
                          (let ((_%$%tl353475353511%_
                                 (##cdr _%$%e353473353506%_))
                                (_%$%hd353474353509%_
                                 (##car _%$%e353473353506%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd353474353509%_))
                                (let ((_%$%e353476353514%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd353474353509%_))))
                                  (let ((_%$%tl353478353519%_
                                         (##cdr _%$%e353476353514%_))
                                        (_%$%hd353477353517%_
                                         (##car _%$%e353476353514%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd353477353517%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd353477353517%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl353478353519%_))
                                                (let ((_%$%e353479353522%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl353478353519%_))))
                                                  (let ((_%$%tl353481353527%_
                                                         (##cdr _%$%e353479353522%_))
                                                        (_%$%hd353480353525%_
                                                         (##car _%$%e353479353522%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl353481353527%_))
                                                        (_%__match354001354002%_
                                                         _%$%e353470353498%_
                                                         _%$%hd353471353501%_
                                                         _%$%tl353472353503%_
                                                         _%$%e353473353506%_
                                                         _%$%hd353474353509%_
                                                         _%$%tl353475353511%_
                                                         _%$%e353476353514%_
                                                         _%$%hd353477353517%_
                                                         _%$%tl353478353519%_
                                                         _%$%e353479353522%_
                                                         _%$%hd353480353525%_
                                                         _%$%tl353481353527%_)
                                                        (_%__kont353970353971%_))))
                                                (_%__kont353970353971%_))
                                            (_%__kont353970353971%_))
                                        (_%__kont353970353971%_))))
                                (_%__kont353970353971%_))))
                        (_%__kont353970353971%_))))
                (_%__kont353970353971%_)))))))
  (define gxc#loop-use-call%
    (lambda (_%self353421%_ _%stx353422%_)
      (let ((_%self353431%_ _%self353421%_))
        (gxc#__loop-use-call% _%self353431%_ _%stx353422%_))))
  (define gxc#__loop-use-if%
    (lambda (_%self353307%_ _%stx353308%_)
      (let* ((_%self353317%_ _%self353307%_)
             (_%$%g353329353350%_
              (lambda (_%$%g353330353347%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g353330353347%_))))
             (_%$%g353328353418%_
              (lambda (_%$%g353330353353%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g353330353353%_))
                    (let ((_%$%e353334353355%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g353330353353%_))))
                      (let ((_%$%hd353335353358%_ (##car _%$%e353334353355%_))
                            (_%$%tl353336353360%_ (##cdr _%$%e353334353355%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl353336353360%_))
                            (let ((_%$%e353337353363%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl353336353360%_))))
                              (let ((_%$%hd353338353366%_
                                     (##car _%$%e353337353363%_))
                                    (_%$%tl353339353368%_
                                     (##cdr _%$%e353337353363%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl353339353368%_))
                                    (let ((_%$%e353340353371%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl353339353368%_))))
                                      (let ((_%$%hd353341353374%_
                                             (##car _%$%e353340353371%_))
                                            (_%$%tl353342353376%_
                                             (##cdr _%$%e353340353371%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl353342353376%_))
                                            (let ((_%$%e353343353379%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl353342353376%_))))
                                              (let ((_%$%hd353344353382%_
                                                     (##car _%$%e353343353379%_))
                                                    (_%$%tl353345353384%_
                                                     (##cdr _%$%e353343353379%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl353345353384%_))
                                                    (let ((_%$e353407%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self353317%_
                                                              _%$%hd353338353366%_))))
                                                      (if _%$e353407%_
                                                          _%$e353407%_
                                                          (let ((_%$e353415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((_%then353410%_
                                (let ()
                                  (##fast-call __struct-copy _%self353317%_))))
                           (let ((__tmp355104
                                  (cons _%$%hd353338353366%_
                                        (let ()
                                          (##fast-call
                                           unchecked-slot-ref
                                           _%self353317%_
                                           'tests)))))
                             (##fast-call
                              unchecked-slot-set!
                              _%then353410%_
                              'tests
                              __tmp355104))
                           (let ()
                             (##fast-call
                              gxc#compile-e__1
                              _%then353410%_
                              _%$%hd353341353374%_)))))
                    (if _%$e353415%_
                        _%$e353415%_
                        (let ()
                          (##fast-call
                           gxc#compile-e__1
                           _%self353317%_
                           _%$%hd353344353382%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g353329353350%_
                                                       _%$%g353330353353%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g353329353350%_
                                               _%$%g353330353353%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g353329353350%_
                                       _%$%g353330353353%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g353329353350%_ _%$%g353330353353%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g353329353350%_ _%$%g353330353353%_))))))
        (declare (not safe))
        (_%$%g353328353418%_ _%stx353308%_))))
  (define gxc#loop-use-if%
    (lambda (_%self353285%_ _%stx353286%_)
      (let ((_%self353295%_ _%self353285%_))
        (gxc#__loop-use-if% _%self353295%_ _%stx353286%_))))
  (define gxc#::spine-uses::t
    (let ((__tmp355106 (list gxc#::loop-uses::t))
          (__tmp355105 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::spine-uses::t
       '::spine-uses
       __tmp355106
       '(locals links)
       __tmp355105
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
    (lambda (_%@@keywords353220%_
             _%$%id353213353221%_
             _%$%record353214353223%_
             _%$%tests353215353225%_
             _%$%locals353216353227%_
             _%$%links353217353229%_)
      (let* ((_%id353232%_
              (if (eq? _%$%id353213353221%_ absent-value)
                  '#f
                  _%$%id353213353221%_))
             (_%record353234%_
              (if (eq? _%$%record353214353223%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353214353223%_))
             (_%tests353236%_
              (if (eq? _%$%tests353215353225%_ absent-value)
                  '()
                  _%$%tests353215353225%_))
             (_%locals353238%_
              (if (eq? _%$%locals353216353227%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals353216353227%_))
             (_%links353240%_
              (if (eq? _%$%links353217353229%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353217353229%_))
             (_%record353254%_ _%record353234%_)
             (_%locals353259%_ _%locals353238%_)
             (_%links353262%_ _%links353240%_))
        (##structure
         gxc#::spine-uses::t
         _%id353232%_
         _%record353254%_
         _%tests353236%_
         _%locals353259%_
         _%links353262%_))))
  (define gxc#__make-::spine-uses__@
    (letrec ((_g355112_
              (lambda (_g355113_
                       #!optional
                       (_g355115_ '#!missing-argument)
                       #!rest
                       _g355114_)
                (if (##vector? _g355113_)
                    (let _g355116_ ((_g355118_ _g355115_) (_g355119_ #f))
                      (cond ((##not (##pair? _g355118_))
                             (##apply gxc#__make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355115_))
                            ((##keyword? (##car _g355118_))
                             (let _g355117_ ((_g355118_ _g355118_)
                                             (_g355107_ absent-value)
                                             (_g355108_ absent-value)
                                             (_g355109_ absent-value)
                                             (_g355110_ absent-value)
                                             (_g355111_ absent-value))
                               (if (##pair? _g355118_)
                                   (let ((_g355120_ (##car _g355118_))
                                         (_g355121_ (##cdr _g355118_)))
                                     (cond ((##not (##pair? _g355121_))
                                            (##apply keyword-dispatch
                                                     _g355113_
                                                     _g355112_
                                                     _g355115_))
                                           ((and (##eq? _g355120_ 'id:)
                                                 (##eq? _g355107_
                                                        absent-value))
                                            (_g355117_
                                             (##cdr _g355121_)
                                             (##car _g355121_)
                                             _g355108_
                                             _g355109_
                                             _g355110_
                                             _g355111_))
                                           ((and (##eq? _g355120_ 'record:)
                                                 (##eq? _g355108_
                                                        absent-value))
                                            (_g355117_
                                             (##cdr _g355121_)
                                             _g355107_
                                             (##car _g355121_)
                                             _g355109_
                                             _g355110_
                                             _g355111_))
                                           ((and (##eq? _g355120_ 'tests:)
                                                 (##eq? _g355109_
                                                        absent-value))
                                            (_g355117_
                                             (##cdr _g355121_)
                                             _g355107_
                                             _g355108_
                                             (##car _g355121_)
                                             _g355110_
                                             _g355111_))
                                           ((and (##eq? _g355120_ 'locals:)
                                                 (##eq? _g355110_
                                                        absent-value))
                                            (_g355117_
                                             (##cdr _g355121_)
                                             _g355107_
                                             _g355108_
                                             _g355109_
                                             (##car _g355121_)
                                             _g355111_))
                                           ((and (##eq? _g355120_ 'links:)
                                                 (##eq? _g355111_
                                                        absent-value))
                                            (_g355117_
                                             (##cdr _g355121_)
                                             _g355107_
                                             _g355108_
                                             _g355109_
                                             _g355110_
                                             (##car _g355121_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355113_
                                                     _g355112_
                                                     _g355115_))))
                                   (if _g355119_
                                       (begin
                                         (##set-cdr! _g355119_ '())
                                         (##apply gxc#__make-::spine-uses__%
                                                  #f
                                                  _g355107_
                                                  _g355108_
                                                  _g355109_
                                                  _g355110_
                                                  _g355111_
                                                  _g355115_))
                                       (gxc#__make-::spine-uses__%
                                        #f
                                        _g355107_
                                        _g355108_
                                        _g355109_
                                        _g355110_
                                        _g355111_)))))
                            ((or (##eq? (##car _g355118_) '#!key)
                                 (##eq? (##car _g355118_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355113_
                                      _g355112_
                                      _g355115_))
                            (else (_g355116_ (##cdr _g355118_) _g355118_))))
                    (##apply gxc#__make-::spine-uses__%
                             _g355113_
                             (symbolic-table-ref _g355113_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355113_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355113_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g355113_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g355113_
                              'links:
                              absent-value)
                             (if (##eq? _g355115_ '#!missing-argument)
                                 _g355114_
                                 (##cons _g355115_ _g355114_)))))))
      _g355112_))
  (define gxc#__make-::spine-uses
    (lambda _%$%args353218353282%_
      (gxc#__make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args353218353282%_)))
  (define gxc#make-::spine-uses__%
    (lambda (_%@@keywords353142%_
             _%$%id353135353143%_
             _%$%record353136353145%_
             _%$%tests353137353147%_
             _%$%locals353138353149%_
             _%$%links353139353151%_)
      (let* ((_%id353154%_
              (if (eq? _%$%id353135353143%_ absent-value)
                  '#f
                  _%$%id353135353143%_))
             (_%record353157%_
              (if (eq? _%$%record353136353145%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record353136353145%_))
             (_%tests353159%_
              (if (eq? _%$%tests353137353147%_ absent-value)
                  '()
                  _%$%tests353137353147%_))
             (_%locals353162%_
              (if (eq? _%$%locals353138353149%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals353138353149%_))
             (_%links353164%_
              (if (eq? _%$%links353139353151%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links353139353151%_))
             (_%record353181%_
              (let ((_%val353178%_ _%record353157%_))
                (if (procedure? _%val353178%_)
                    _%val353178%_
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
                         _%val353178%_))
                      '#!void))))
             (_%locals353186%_
              (let ((_g355029_ _%locals353162%_))
                (if (##structure-direct-instance-of? _g355029_ 'HashTable::t)
                    _g355029_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355029_)))))
             (_%links353189%_
              (let ((_g355030_ _%links353164%_))
                (if (##structure-direct-instance-of? _g355030_ 'HashTable::t)
                    _g355030_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355030_))))))
        (gxc#__make-::spine-uses__%
         '#f
         _%id353154%_
         _%record353181%_
         _%tests353159%_
         _%locals353186%_
         _%links353189%_))))
  (define gxc#make-::spine-uses__@
    (letrec ((_g355127_
              (lambda (_g355128_
                       #!optional
                       (_g355130_ '#!missing-argument)
                       #!rest
                       _g355129_)
                (if (##vector? _g355128_)
                    (let _g355131_ ((_g355133_ _g355130_) (_g355134_ #f))
                      (cond ((##not (##pair? _g355133_))
                             (##apply gxc#make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355130_))
                            ((##keyword? (##car _g355133_))
                             (let _g355132_ ((_g355133_ _g355133_)
                                             (_g355122_ absent-value)
                                             (_g355123_ absent-value)
                                             (_g355124_ absent-value)
                                             (_g355125_ absent-value)
                                             (_g355126_ absent-value))
                               (if (##pair? _g355133_)
                                   (let ((_g355135_ (##car _g355133_))
                                         (_g355136_ (##cdr _g355133_)))
                                     (cond ((##not (##pair? _g355136_))
                                            (##apply keyword-dispatch
                                                     _g355128_
                                                     _g355127_
                                                     _g355130_))
                                           ((and (##eq? _g355135_ 'id:)
                                                 (##eq? _g355122_
                                                        absent-value))
                                            (_g355132_
                                             (##cdr _g355136_)
                                             (##car _g355136_)
                                             _g355123_
                                             _g355124_
                                             _g355125_
                                             _g355126_))
                                           ((and (##eq? _g355135_ 'record:)
                                                 (##eq? _g355123_
                                                        absent-value))
                                            (_g355132_
                                             (##cdr _g355136_)
                                             _g355122_
                                             (##car _g355136_)
                                             _g355124_
                                             _g355125_
                                             _g355126_))
                                           ((and (##eq? _g355135_ 'tests:)
                                                 (##eq? _g355124_
                                                        absent-value))
                                            (_g355132_
                                             (##cdr _g355136_)
                                             _g355122_
                                             _g355123_
                                             (##car _g355136_)
                                             _g355125_
                                             _g355126_))
                                           ((and (##eq? _g355135_ 'locals:)
                                                 (##eq? _g355125_
                                                        absent-value))
                                            (_g355132_
                                             (##cdr _g355136_)
                                             _g355122_
                                             _g355123_
                                             _g355124_
                                             (##car _g355136_)
                                             _g355126_))
                                           ((and (##eq? _g355135_ 'links:)
                                                 (##eq? _g355126_
                                                        absent-value))
                                            (_g355132_
                                             (##cdr _g355136_)
                                             _g355122_
                                             _g355123_
                                             _g355124_
                                             _g355125_
                                             (##car _g355136_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355128_
                                                     _g355127_
                                                     _g355130_))))
                                   (if _g355134_
                                       (begin
                                         (##set-cdr! _g355134_ '())
                                         (##apply gxc#make-::spine-uses__%
                                                  #f
                                                  _g355122_
                                                  _g355123_
                                                  _g355124_
                                                  _g355125_
                                                  _g355126_
                                                  _g355130_))
                                       (gxc#make-::spine-uses__%
                                        #f
                                        _g355122_
                                        _g355123_
                                        _g355124_
                                        _g355125_
                                        _g355126_)))))
                            ((or (##eq? (##car _g355133_) '#!key)
                                 (##eq? (##car _g355133_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355128_
                                      _g355127_
                                      _g355130_))
                            (else (_g355131_ (##cdr _g355133_) _g355133_))))
                    (##apply gxc#make-::spine-uses__%
                             _g355128_
                             (symbolic-table-ref _g355128_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355128_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355128_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g355128_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g355128_
                              'links:
                              absent-value)
                             (if (##eq? _g355130_ '#!missing-argument)
                                 _g355129_
                                 (##cons _g355130_ _g355129_)))))))
      _g355127_))
  (define gxc#make-::spine-uses
    (lambda _%$%args353140353209%_
      (gxc#make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args353140353209%_)))
  (define gxc#__::spine-uses-locals-set!
    (lambda (_%$obj353109%_ _%locals353110%_)
      (let* ((_%$obj353119%_ _%$obj353109%_)
             (_%locals353124%_ _%locals353110%_))
        (##unchecked-structure-set!
         _%$obj353119%_
         _%locals353124%_
         '4
         '#f
         '#f))))
  (define gxc#::spine-uses-locals-set!
    (lambda (_%$obj353080%_ _%locals353081%_)
      (let* ((_%$obj353094%_
              (let ((_%val353091%_ _%$obj353080%_))
                (if (##structure-direct-instance-of?
                     _%val353091%_
                     'gxc#::spine-uses::t)
                    _%val353091%_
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
                         _%val353091%_))
                      '#!void))))
             (_%locals353099%_
              (let ((_g355031_ _%locals353081%_))
                (if (##structure-direct-instance-of? _g355031_ 'HashTable::t)
                    _g355031_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355031_))))))
        (gxc#__::spine-uses-locals-set! _%$obj353094%_ _%locals353099%_))))
  (define gxc#__::spine-uses-links-set!
    (lambda (_%$obj353055%_ _%links353056%_)
      (let* ((_%$obj353065%_ _%$obj353055%_) (_%links353070%_ _%links353056%_))
        (##unchecked-structure-set!
         _%$obj353065%_
         _%links353070%_
         '5
         '#f
         '#f))))
  (define gxc#::spine-uses-links-set!
    (lambda (_%$obj353026%_ _%links353027%_)
      (let* ((_%$obj353040%_
              (let ((_%val353037%_ _%$obj353026%_))
                (if (##structure-direct-instance-of?
                     _%val353037%_
                     'gxc#::spine-uses::t)
                    _%val353037%_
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
                         _%val353037%_))
                      '#!void))))
             (_%links353045%_
              (let ((_g355032_ _%links353027%_))
                (if (##structure-direct-instance-of? _g355032_ 'HashTable::t)
                    _g355032_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355032_))))))
        (gxc#__::spine-uses-links-set! _%$obj353040%_ _%links353045%_))))
  (define gxc#__::spine-uses-record-set!
    (lambda (_%$obj353001%_ _%record353002%_)
      (let* ((_%$obj353011%_ _%$obj353001%_)
             (_%record353016%_ _%record353002%_))
        (##unchecked-structure-set!
         _%$obj353011%_
         _%record353016%_
         '2
         '#f
         '#f))))
  (define gxc#::spine-uses-record-set!
    (lambda (_%$obj352968%_ _%record352970%_)
      (let* ((_%$obj352983%_
              (let ((_%val352980%_ _%$obj352968%_))
                (if (##structure-direct-instance-of?
                     _%val352980%_
                     'gxc#::spine-uses::t)
                    _%val352980%_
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
                         _%val352980%_))
                      '#!void))))
             (_%record352991%_
              (let ((_%val352988%_ _%record352970%_))
                (if (procedure? _%val352988%_)
                    _%val352988%_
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
                         _%val352988%_))
                      '#!void)))))
        (gxc#__::spine-uses-record-set! _%$obj352983%_ _%record352991%_))))
  (define gxc#::spine-uses-bind-methods!
    (let ((__tmp355137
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
      (##fast-call make-atomic-promise __tmp355137)))
  (define gxc#__find-spine-uses__%
    (lambda (_%@@keywords352876%_
             _%$%id352871352877%_
             _%$%record352872352878%_
             _%$%links352873352879%_
             _%stx352880%_)
      (let* ((_%id352882%_
              (if (eq? _%$%id352871352877%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id352871352877%_))
             (_%record352884%_
              (if (eq? _%$%record352872352878%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record352872352878%_))
             (_%links352886%_
              (if (eq? _%$%links352873352879%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links352873352879%_))
             (_%record352898%_ _%record352884%_)
             (_%links352903%_ _%links352886%_))
        (force gxc#::spine-uses-bind-methods!)
        (let* ((_%self352949%_
                (let* ((_%id352913%_ _%id352882%_)
                       (_%record352916%_ _%record352898%_)
                       (_%links352919%_ _%links352903%_)
                       (_%tests352922%_ '())
                       (_%locals352925%_
                        (let () (declare (not safe)) (make-hash-table-eq)))
                       (_%record352932%_
                        (let ((_%val352929%_ _%record352916%_)) _%val352929%_))
                       (_%locals352942%_ _%locals352925%_)
                       (_%links352945%_ _%links352919%_))
                  (gxc#__make-::spine-uses__%
                   '#f
                   _%id352913%_
                   _%record352932%_
                   _%tests352922%_
                   _%locals352942%_
                   _%links352945%_)))
               (__tmp355138
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self352949%_
                     _%stx352880%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp355138
           gxc#current-compile-method
           _%self352949%_)))))
  (define gxc#__find-spine-uses__@
    (letrec ((_g355142_
              (lambda (_g355143_
                       #!optional
                       (_g355145_ '#!missing-argument)
                       #!rest
                       _g355144_)
                (if (##vector? _g355143_)
                    (let _g355146_ ((_g355148_ _g355145_) (_g355149_ #f))
                      (cond ((##not (##pair? _g355148_))
                             (##apply gxc#__find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355145_))
                            ((##keyword? (##car _g355148_))
                             (let _g355147_ ((_g355148_ _g355148_)
                                             (_g355139_ absent-value)
                                             (_g355140_ absent-value)
                                             (_g355141_ absent-value))
                               (if (##pair? _g355148_)
                                   (let ((_g355150_ (##car _g355148_))
                                         (_g355151_ (##cdr _g355148_)))
                                     (cond ((##not (##pair? _g355151_))
                                            (##apply keyword-dispatch
                                                     _g355143_
                                                     _g355142_
                                                     _g355145_))
                                           ((and (##eq? _g355150_ 'id:)
                                                 (##eq? _g355139_
                                                        absent-value))
                                            (_g355147_
                                             (##cdr _g355151_)
                                             (##car _g355151_)
                                             _g355140_
                                             _g355141_))
                                           ((and (##eq? _g355150_ 'record:)
                                                 (##eq? _g355140_
                                                        absent-value))
                                            (_g355147_
                                             (##cdr _g355151_)
                                             _g355139_
                                             (##car _g355151_)
                                             _g355141_))
                                           ((and (##eq? _g355150_ 'links:)
                                                 (##eq? _g355141_
                                                        absent-value))
                                            (_g355147_
                                             (##cdr _g355151_)
                                             _g355139_
                                             _g355140_
                                             (##car _g355151_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355143_
                                                     _g355142_
                                                     _g355145_))))
                                   (if _g355149_
                                       (begin
                                         (##set-cdr! _g355149_ '())
                                         (##apply gxc#__find-spine-uses__%
                                                  #f
                                                  _g355139_
                                                  _g355140_
                                                  _g355141_
                                                  _g355145_))
                                       (gxc#__find-spine-uses__%
                                        #f
                                        _g355139_
                                        _g355140_
                                        _g355141_)))))
                            ((or (##eq? (##car _g355148_) '#!key)
                                 (##eq? (##car _g355148_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355143_
                                      _g355142_
                                      _g355145_))
                            (else (_g355146_ (##cdr _g355148_) _g355148_))))
                    (##apply gxc#__find-spine-uses__%
                             _g355143_
                             (symbolic-table-ref _g355143_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355143_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355143_
                              'links:
                              absent-value)
                             (if (##eq? _g355145_ '#!missing-argument)
                                 _g355144_
                                 (##cons _g355145_ _g355144_)))))))
      _g355142_))
  (define gxc#__find-spine-uses
    (lambda _%$%args352874352964%_
      (gxc#__find-spine-uses__@
       '#(links: id: record:)
       _%$%args352874352964%_)))
  (define gxc#find-spine-uses__%
    (lambda (_%@@keywords352816%_
             _%$%id352811352817%_
             _%$%record352812352818%_
             _%$%links352813352819%_
             _%stx352820%_)
      (let* ((_%id352823%_
              (if (eq? _%$%id352811352817%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id352811352817%_))
             (_%record352825%_
              (if (eq? _%$%record352812352818%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record352812352818%_))
             (_%links352827%_
              (if (eq? _%$%links352813352819%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links352813352819%_))
             (_%record352842%_
              (let ((_%val352839%_ _%record352825%_))
                (if (procedure? _%val352839%_)
                    _%val352839%_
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
                         _%val352839%_))
                      '#!void))))
             (_%links352847%_
              (let ((_g355033_ _%links352827%_))
                (if (##structure-direct-instance-of? _g355033_ 'HashTable::t)
                    _g355033_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g355033_))))))
        (gxc#__find-spine-uses__%
         '#f
         _%id352823%_
         _%record352842%_
         _%links352847%_
         _%stx352820%_))))
  (define gxc#find-spine-uses__@
    (letrec ((_g355155_
              (lambda (_g355156_
                       #!optional
                       (_g355158_ '#!missing-argument)
                       #!rest
                       _g355157_)
                (if (##vector? _g355156_)
                    (let _g355159_ ((_g355161_ _g355158_) (_g355162_ #f))
                      (cond ((##not (##pair? _g355161_))
                             (##apply gxc#find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g355158_))
                            ((##keyword? (##car _g355161_))
                             (let _g355160_ ((_g355161_ _g355161_)
                                             (_g355152_ absent-value)
                                             (_g355153_ absent-value)
                                             (_g355154_ absent-value))
                               (if (##pair? _g355161_)
                                   (let ((_g355163_ (##car _g355161_))
                                         (_g355164_ (##cdr _g355161_)))
                                     (cond ((##not (##pair? _g355164_))
                                            (##apply keyword-dispatch
                                                     _g355156_
                                                     _g355155_
                                                     _g355158_))
                                           ((and (##eq? _g355163_ 'id:)
                                                 (##eq? _g355152_
                                                        absent-value))
                                            (_g355160_
                                             (##cdr _g355164_)
                                             (##car _g355164_)
                                             _g355153_
                                             _g355154_))
                                           ((and (##eq? _g355163_ 'record:)
                                                 (##eq? _g355153_
                                                        absent-value))
                                            (_g355160_
                                             (##cdr _g355164_)
                                             _g355152_
                                             (##car _g355164_)
                                             _g355154_))
                                           ((and (##eq? _g355163_ 'links:)
                                                 (##eq? _g355154_
                                                        absent-value))
                                            (_g355160_
                                             (##cdr _g355164_)
                                             _g355152_
                                             _g355153_
                                             (##car _g355164_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355156_
                                                     _g355155_
                                                     _g355158_))))
                                   (if _g355162_
                                       (begin
                                         (##set-cdr! _g355162_ '())
                                         (##apply gxc#find-spine-uses__%
                                                  #f
                                                  _g355152_
                                                  _g355153_
                                                  _g355154_
                                                  _g355158_))
                                       (gxc#find-spine-uses__%
                                        #f
                                        _g355152_
                                        _g355153_
                                        _g355154_)))))
                            ((or (##eq? (##car _g355161_) '#!key)
                                 (##eq? (##car _g355161_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355156_
                                      _g355155_
                                      _g355158_))
                            (else (_g355159_ (##cdr _g355161_) _g355161_))))
                    (##apply gxc#find-spine-uses__%
                             _g355156_
                             (symbolic-table-ref _g355156_ 'id: absent-value)
                             (symbolic-table-ref
                              _g355156_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g355156_
                              'links:
                              absent-value)
                             (if (##eq? _g355158_ '#!missing-argument)
                                 _g355157_
                                 (##cons _g355158_ _g355157_)))))))
      _g355155_))
  (define gxc#find-spine-uses
    (lambda _%$%args352814352867%_
      (gxc#find-spine-uses__@ '#(links: id: record:) _%$%args352814352867%_)))
  (define gxc#__spine-use-let%
    (lambda (_%self352243%_ _%expr352244%_)
      (let ((_%self352253%_ _%self352243%_))
        (let* ((_%$%g352265352299%_
                (lambda (_%$%g352266352296%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g352266352296%_))))
               (_%$%g352264352807%_
                (lambda (_%$%g352266352302%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g352266352302%_))
                      (let ((_%$%e352269352304%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g352266352302%_))))
                        (let ((_%$%hd352270352307%_
                               (##car _%$%e352269352304%_))
                              (_%$%tl352271352309%_
                               (##cdr _%$%e352269352304%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352271352309%_))
                              (let ((_%$%e352272352312%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352271352309%_))))
                                (let ((_%$%hd352273352315%_
                                       (##car _%$%e352272352312%_))
                                      (_%$%tl352274352317%_
                                       (##cdr _%$%e352272352312%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd352273352315%_))
                                      (let ((_g355165_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%hd352273352315%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target352275352320%_
                                                 (##values-ref _g355165_ 0))
                                                (_%$%tl352277352322%_
                                                 (##values-ref _g355165_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl352277352322%_))
                                                (letrec ((_%$%loop352278352325%_
                                                          (lambda (_%$%hd352276352328%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rhs352282352330%_
                           _%$%hd352283352331%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd352276352328%_))
                        (let ((_%$%e352279352333%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd352276352328%_))))
                          (let ((_%$%lp-hd352280352336%_
                                 (##car _%$%e352279352333%_))
                                (_%$%lp-tl352281352338%_
                                 (##cdr _%$%e352279352333%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%lp-hd352280352336%_))
                                (let ((_%$%e352286352341%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%lp-hd352280352336%_))))
                                  (let ((_%$%hd352287352344%_
                                         (##car _%$%e352286352341%_))
                                        (_%$%tl352288352346%_
                                         (##cdr _%$%e352286352341%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl352288352346%_))
                                        (let ((_%$%e352289352349%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl352288352346%_))))
                                          (let ((_%$%hd352290352352%_
                                                 (##car _%$%e352289352349%_))
                                                (_%$%tl352291352354%_
                                                 (##cdr _%$%e352289352349%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl352291352354%_))
                                                (let ((__tmp355167
                                                       (cons _%$%hd352290352352%_
                                                             _%$%rhs352282352330%_))
                                                      (__tmp355166
                                                       (cons _%$%hd352287352344%_
                                                             _%$%hd352283352331%_)))
                                                  (declare (not safe))
                                                  (_%$%loop352278352325%_
                                                   _%$%lp-tl352281352338%_
                                                   __tmp355167
                                                   __tmp355166))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g352265352299%_
                                                   _%$%g352266352302%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g352265352299%_
                                           _%$%g352266352302%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g352265352299%_ _%$%g352266352302%_)))))
                        (let ((_%$%rhs352284352357%_
                               (reverse _%$%rhs352282352330%_))
                              (_%$%hd352285352358%_
                               (reverse _%$%hd352283352331%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352274352317%_))
                              (let ((_%$%e352292352360%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352274352317%_))))
                                (let ((_%$%hd352293352363%_
                                       (##car _%$%e352292352360%_))
                                      (_%$%tl352294352365%_
                                       (##cdr _%$%e352292352360%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl352294352365%_))
                                      (for-each
                                       (lambda (_%hd352388%_ _%rhs352389%_)
                                         (let* ((_%__stx354038354039%_
                                                 _%hd352388%_)
                                                (_%$%g352393352411%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%__stx354038354039%_)))))
                                           (let ((_%__kont354040354041%_
                                                  (lambda (_%$%g352395352567%_)
                                                    (if (and (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%g352395352567%_))
                                                             (not (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             gxc#mutable-binding?
                             _%$%g352395352567%_))))
                (let* ((_%__stx354004354005%_ _%rhs352389%_)
                       (_%$%g352577352602%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx354004354005%_)))))
                  (let ((_%__kont354006354007%_
                         (lambda (_%$%g352579352710%_)
                           (let* ((_%h352740%_
                                   (##unchecked-structure-ref
                                    _%self352253%_
                                    '4
                                    '#f
                                    '#f))
                                  (_%key352743%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g352395352567%_)))
                                  (_%value352753%_
                                   (map gxc#compile-resolve-identifier
                                        (let ((__tmp355168
                                               (lambda (_%$%g352745352748%_
                                                        _%$%g352746352750%_)
                                                 (cons _%$%g352745352748%_
                                                       _%$%g352746352750%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp355168
                                           '()
                                           _%$%g352579352710%_))))
                                  (_%key352775%_
                                   (let ((_%owner352767%_ _%h352740%_)
                                         (_%candidate352769%_ _%key352743%_))
                                     _%candidate352769%_))
                                  (_%value352785%_
                                   (let ((_%owner352777%_ _%h352740%_)
                                         (_%candidate352779%_ _%value352753%_))
                                     _%candidate352779%_)))
                             (##fast-call
                              __hash-put!
                              _%h352740%_
                              _%key352775%_
                              _%value352785%_))))
                        (_%__kont354010354011%_
                         (lambda ()
                           (let* ((_%h352619%_
                                   (##unchecked-structure-ref
                                    _%self352253%_
                                    '5
                                    '#f
                                    '#f))
                                  (_%key352622%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g352395352567%_)))
                                  (_%value352625%_ (cons _%rhs352389%_ '()))
                                  (_%key352647%_
                                   (let ((_%owner352639%_ _%h352619%_)
                                         (_%candidate352641%_ _%key352622%_))
                                     _%candidate352641%_))
                                  (_%value352657%_
                                   (let ((_%owner352649%_ _%h352619%_)
                                         (_%candidate352651%_ _%value352625%_))
                                     _%candidate352651%_)))
                             (##fast-call
                              __hash-put!
                              _%h352619%_
                              _%key352647%_
                              _%value352657%_)))))
                    (let ((_%__match354035354036%_
                           (lambda (_%$%e352580352664%_
                                    _%$%hd352581352667%_
                                    _%$%tl352582352669%_
                                    _%$%e352583352672%_
                                    _%$%hd352584352675%_
                                    _%$%tl352585352677%_
                                    _%__splice354008354009%_
                                    _%$%target352586352680%_
                                    _%$%tl352588352682%_)
                             (letrec ((_%$%loop352589352685%_
                                       (lambda (_%$%hd352587352688%_
                                                _%$%formal352593352690%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd352587352688%_))
                                             (let ((_%$%e352590352692%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd352587352688%_))))
                                               (let ((_%$%lp-tl352592352697%_
                                                      (##cdr _%$%e352590352692%_))
                                                     (_%$%lp-hd352591352695%_
                                                      (##car _%$%e352590352692%_)))
                                                 (let ((__tmp355169
                                                        (cons _%$%lp-hd352591352695%_
                                                              _%$%formal352593352690%_)))
                                                   (declare (not safe))
                                                   (_%$%loop352589352685%_
                                                    _%$%lp-tl352592352697%_
                                                    __tmp355169))))
                                             (let ((_%$%formal352594352700%_
                                                    (reverse _%$%formal352593352690%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl352585352677%_))
                                                   (let ((_%$%e352595352702%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl352585352677%_))))
                                                     (let ((_%$%tl352597352707%_
                                                            (##cdr _%$%e352595352702%_))
                                                           (_%$%hd352596352705%_
                                                            (##car _%$%e352595352702%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl352597352707%_))
                                                           (let ((_%$%g352579352710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%formal352594352700%_))
                     (if (let ((__tmp355170
                                (let ((__tmp355171
                                       (lambda (_%$%g352726352729%_
                                                _%$%g352727352731%_)
                                         (cons _%$%g352726352729%_
                                               _%$%g352727352731%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355171
                                   '()
                                   _%$%g352579352710%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp355170))
                         (let ()
                           (declare (not safe))
                           (_%__kont354006354007%_ _%$%g352579352710%_))
                         (let ()
                           (declare (not safe))
                           (_%__kont354010354011%_))))
                   (let () (declare (not safe)) (_%__kont354010354011%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont354010354011%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop352589352685%_
                                  _%$%target352586352680%_
                                  '()))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx354004354005%_))
                          (let ((_%$%e352580352664%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx354004354005%_))))
                            (let ((_%$%tl352582352669%_
                                   (##cdr _%$%e352580352664%_))
                                  (_%$%hd352581352667%_
                                   (##car _%$%e352580352664%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd352581352667%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#lambda
                                         _%$%hd352581352667%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl352582352669%_))
                                          (let ((_%$%e352583352672%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl352582352669%_))))
                                            (let ((_%$%tl352585352677%_
                                                   (##cdr _%$%e352583352672%_))
                                                  (_%$%hd352584352675%_
                                                   (##car _%$%e352583352672%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd352584352675%_))
                                                  (let ((_%__splice354008354009%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd352584352675%_
                                                            '0))))
                                                    (let ((_%$%tl352588352682%_
                                                           (##vector-ref
                                                            _%__splice354008354009%_
                                                            '1))
                                                          (_%$%target352586352680%_
                                                           (##vector-ref
                                                            _%__splice354008354009%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl352588352682%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match354035354036%_
                                                             _%$%e352580352664%_
                                                             _%$%hd352581352667%_
                                                             _%$%tl352582352669%_
                                                             _%$%e352583352672%_
                                                             _%$%hd352584352675%_
                                                             _%$%tl352585352677%_
                                                             _%__splice354008354009%_
                                                             _%$%target352586352680%_
                                                             _%$%tl352588352682%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont354010354011%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont354010354011%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont354010354011%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont354010354011%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont354010354011%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont354010354011%_))))))
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354042354043%_
                                                  (lambda (_%$%g352399352439%_
                                                           _%$%g352400352440%_)
                                                    (let ((__tmp355173
                                                           (lambda (_%id352455%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg352456%_)
                     (let* ((_%h352465%_
                             (##unchecked-structure-ref
                              _%self352253%_
                              '5
                              '#f
                              '#f))
                            (_%key352468%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id352455%_)))
                            (_%value352471%_ (cons _%arg352456%_ '()))
                            (_%key352493%_
                             (let ((_%owner352485%_ _%h352465%_)
                                   (_%candidate352487%_ _%key352468%_))
                               _%candidate352487%_))
                            (_%value352503%_
                             (let ((_%owner352495%_ _%h352465%_)
                                   (_%candidate352497%_ _%value352471%_))
                               _%candidate352497%_)))
                       (##fast-call
                        __hash-put!
                        _%h352465%_
                        _%key352493%_
                        _%value352503%_))))
                  (__tmp355172
                   (lambda (_%id352505%_ _%type352506%_)
                     (let* ((_%h352514%_
                             (##unchecked-structure-ref
                              _%self352253%_
                              '5
                              '#f
                              '#f))
                            (_%key352517%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id352505%_)))
                            (_%value352520%_ _%type352506%_)
                            (_%key352542%_
                             (let ((_%owner352534%_ _%h352514%_)
                                   (_%candidate352536%_ _%key352517%_))
                               _%candidate352536%_))
                            (_%value352552%_
                             (let ((_%owner352544%_ _%h352514%_)
                                   (_%candidate352546%_ _%value352520%_))
                               _%candidate352546%_)))
                       (##fast-call
                        __hash-put!
                        _%h352514%_
                        _%key352542%_
                        _%value352552%_)))))
              (##fast-call
               gxc#for-each-values-input
               _%hd352388%_
               _%rhs352389%_
               __tmp355173
               __tmp355172))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354044354045%_
                                                  (lambda () '#!void)))
                                             (let ((_%__match354059354060%_
                                                    (lambda (_%$%e352401352423%_
                                                             _%$%hd352402352426%_
                                                             _%$%tl352403352428%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl352403352428%_))
                                                          (let ((_%$%e352404352431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl352403352428%_))))
                    (let ((_%$%tl352406352436%_ (##cdr _%$%e352404352431%_))
                          (_%$%hd352405352434%_ (##car _%$%e352404352431%_)))
                      (let ()
                        (declare (not safe))
                        (_%__kont354042354043%_
                         _%$%hd352405352434%_
                         _%$%hd352402352426%_))))
                  '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%__stx354038354039%_))
                                                   (let ((_%$%e352396352559%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%__stx354038354039%_))))
                                                     (let ((_%$%tl352398352564%_
                                                            (##cdr _%$%e352396352559%_))
                                                           (_%$%hd352397352562%_
                                                            (##car _%$%e352396352559%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl352398352564%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont354040354041%_
                                                              _%$%hd352397352562%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__match354059354060%_
                                                              _%$%e352396352559%_
                                                              _%$%hd352397352562%_
                                                              _%$%tl352398352564%_)))))
                                                   '#!void)))))
                                       (let ((__tmp355174
                                              (lambda (_%$%g352792352795%_
                                                       _%$%g352793352797%_)
                                                (cons _%$%g352792352795%_
                                                      _%$%g352793352797%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355174
                                          '()
                                          _%$%hd352285352358%_))
                                       (let ((__tmp355175
                                              (lambda (_%$%g352799352802%_
                                                       _%$%g352800352804%_)
                                                (cons _%$%g352799352802%_
                                                      _%$%g352800352804%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355175
                                          '()
                                          _%$%rhs352284352357%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352265352299%_
                                         _%$%g352266352302%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352265352299%_
                                 _%$%g352266352302%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop352278352325%_
                                                     _%$%target352275352320%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g352265352299%_
                                                   _%$%g352266352302%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352265352299%_
                                         _%$%g352266352302%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352265352299%_ _%$%g352266352302%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g352265352299%_ _%$%g352266352302%_))))))
          (declare (not safe))
          (_%$%g352264352807%_ _%expr352244%_))
        (let ()
          (##fast-call gxc#find-let-values% _%self352253%_ _%expr352244%_)))))
  (define gxc#spine-use-let%
    (lambda (_%self352221%_ _%expr352222%_)
      (let ((_%self352231%_ _%self352221%_))
        (gxc#__spine-use-let% _%self352231%_ _%expr352222%_))))
  (define gxc#__spine-use-ref%
    (lambda (_%self352047%_ _%expr352048%_)
      (let ((_%self352057%_ _%self352047%_))
        (let* ((_%$%g352069352082%_
                (lambda (_%$%g352070352079%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g352070352079%_))))
               (_%$%g352068352204%_
                (lambda (_%$%g352070352085%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g352070352085%_))
                      (let ((_%$%e352072352087%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g352070352085%_))))
                        (let ((_%$%hd352073352090%_
                               (##car _%$%e352072352087%_))
                              (_%$%tl352074352092%_
                               (##cdr _%$%e352072352087%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352074352092%_))
                              (let ((_%$%e352075352095%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352074352092%_))))
                                (let ((_%$%hd352076352098%_
                                       (##car _%$%e352075352095%_))
                                      (_%$%tl352077352100%_
                                       (##cdr _%$%e352075352095%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl352077352100%_))
                                      (let ((_%$%formals352114352148%_
                                             (let* ((_%h352122%_
                                                     (##unchecked-structure-ref
                                                      _%self352057%_
                                                      '4
                                                      '#f
                                                      '#f))
                                                    (_%key352125%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-resolve-identifier
                                                        _%$%hd352076352098%_)))
                                                    (_%key352146%_
                                                     (let ((_%owner352138%_
                                                            _%h352122%_)
                                                           (_%candidate352140%_
                                                            _%key352125%_))
                                                       _%candidate352140%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h352122%_
                                                _%key352146%_))))
                                        (if _%$%formals352114352148%_
                                            (let ((_%formals352151%_
                                                   _%$%formals352114352148%_))
                                              (for-each
                                               (lambda (_%$%g352153352155%_)
                                                 (let* ((_%h352164%_
                                                         (##unchecked-structure-ref
                                                          _%self352057%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%key352167%_
                                                         _%$%g352153352155%_)
                                                        (_%value352170%_
                                                         (cons '#f '()))
                                                        (_%key352192%_
                                                         (let ((_%owner352184%_
                                                                _%h352164%_)
                                                               (_%candidate352186%_
                                                                _%key352167%_))
                                                           _%candidate352186%_))
                                                        (_%value352202%_
                                                         (let ((_%owner352194%_
                                                                _%h352164%_)
                                                               (_%candidate352196%_
                                                                _%value352170%_))
                                                           _%candidate352196%_)))
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h352164%_
                                                    _%key352192%_
                                                    _%value352202%_)))
                                               _%formals352151%_))
                                            '#f))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352069352082%_
                                         _%$%g352070352085%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352069352082%_ _%$%g352070352085%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g352069352082%_ _%$%g352070352085%_))))))
          (declare (not safe))
          (_%$%g352068352204%_ _%expr352048%_))
        (let* ((_%self352207%_ _%self352057%_)
               (_%stx352210%_ _%expr352048%_)
               (_%self352214%_ _%self352207%_))
          (gxc#__loop-use-ref% _%self352214%_ _%stx352210%_)))))
  (define gxc#spine-use-ref%
    (lambda (_%self352025%_ _%expr352026%_)
      (let ((_%self352035%_ _%self352025%_))
        (gxc#__spine-use-ref% _%self352035%_ _%expr352026%_))))
  (define gxc#__spine-use-call%
    (lambda (_%self351779%_ _%expr351780%_)
      (let* ((_%self351789%_ _%self351779%_)
             (_%__stx354068354069%_ _%expr351780%_)
             (_%$%g351802351822%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354068354069%_)))))
        (let ((_%__kont354070354071%_
               (lambda (_%$%g351804351885%_ _%$%g351805351886%_)
                 (let ((_%formals351934%_
                        (let* ((_%h351908%_
                                (##unchecked-structure-ref
                                 _%self351789%_
                                 '4
                                 '#f
                                 '#f))
                               (_%key351911%_
                                (let ()
                                  (##fast-call
                                   gxc#compile-resolve-identifier
                                   _%$%g351805351886%_)))
                               (_%key351932%_
                                (let ((_%owner351924%_ _%h351908%_)
                                      (_%candidate351926%_ _%key351911%_))
                                  _%candidate351926%_)))
                          (##fast-call __hash-get _%h351908%_ _%key351932%_))))
                   (if (and _%formals351934%_
                            (##fx= (length _%formals351934%_)
                                   (length _%$%g351804351885%_)))
                       (begin
                         (for-each
                          (lambda (_%formal351937%_ _%arg351938%_)
                            (let* ((_%h351948%_
                                    (##unchecked-structure-ref
                                     _%self351789%_
                                     '5
                                     '#f
                                     '#f))
                                   (_%key351951%_ _%formal351937%_)
                                   (_%update351958%_
                                    (lambda (_%$%g351953351955%_)
                                      (cons _%arg351938%_
                                            _%$%g351953351955%_)))
                                   (_%default351961%_ '())
                                   (_%key351986%_
                                    (let ((_%owner351978%_ _%h351948%_)
                                          (_%candidate351980%_ _%key351951%_))
                                      _%candidate351980%_))
                                   (_%update352002%_
                                    (let ((_%owner351988%_ _%h351948%_)
                                          (_%candidate351990%_
                                           _%update351958%_))
                                      _%candidate351990%_)))
                              (##fast-call
                               __hash-update!__case1
                               _%h351948%_
                               _%key351986%_
                               _%update352002%_
                               _%default351961%_)))
                          _%formals351934%_
                          _%$%g351804351885%_)
                         (let ((__tmp355176
                                (lambda (_%$%g352003352005%_)
                                  (let ()
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self351789%_
                                     _%$%g352003352005%_)))))
                           (##fast-call
                            ormap__0
                            __tmp355176
                            _%$%g351804351885%_)))
                       (let* ((_%self352008%_ _%self351789%_)
                              (_%stx352011%_ _%expr351780%_)
                              (_%self352015%_ _%self352008%_))
                         (gxc#__loop-use-call%
                          _%self352015%_
                          _%stx352011%_))))))
              (_%__kont354072354073%_
               (lambda ()
                 (let* ((_%self351829%_ _%self351789%_)
                        (_%stx351832%_ _%expr351780%_)
                        (_%self351836%_ _%self351829%_))
                   (gxc#__loop-use-call% _%self351836%_ _%stx351832%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx354068354069%_))
              (let ((_%$%e351806351853%_
                     (let () (##fast-call gx#stx-e _%__stx354068354069%_))))
                (let ((_%$%tl351808351858%_ (##cdr _%$%e351806351853%_))
                      (_%$%hd351807351856%_ (##car _%$%e351806351853%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl351808351858%_))
                      (let ((_%$%e351809351861%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl351808351858%_))))
                        (let ((_%$%tl351811351866%_
                               (##cdr _%$%e351809351861%_))
                              (_%$%hd351810351864%_
                               (##car _%$%e351809351861%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd351810351864%_))
                              (let ((_%$%e351812351869%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd351810351864%_))))
                                (let ((_%$%tl351814351874%_
                                       (##cdr _%$%e351812351869%_))
                                      (_%$%hd351813351872%_
                                       (##car _%$%e351812351869%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd351813351872%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd351813351872%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl351814351874%_))
                                              (let ((_%$%e351815351877%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl351814351874%_))))
                                                (let ((_%$%tl351817351882%_
                                                       (##cdr _%$%e351815351877%_))
                                                      (_%$%hd351816351880%_
                                                       (##car _%$%e351815351877%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl351817351882%_))
                                                      (_%__kont354070354071%_
                                                       _%$%tl351811351866%_
                                                       _%$%hd351816351880%_)
                                                      (_%__kont354072354073%_))))
                                              (_%__kont354072354073%_))
                                          (_%__kont354072354073%_))
                                      (_%__kont354072354073%_))))
                              (_%__kont354072354073%_))))
                      (_%__kont354072354073%_))))
              (_%__kont354072354073%_))))))
  (define gxc#spine-use-call%
    (lambda (_%self351757%_ _%expr351758%_)
      (let ((_%self351767%_ _%self351757%_))
        (gxc#__spine-use-call% _%self351767%_ _%expr351758%_))))
  (define gxc#loop-spine-inputs
    (lambda (_%expr351046%_
             _%seed-type351047%_
             _%operator351048%_
             _%matches?351049%_)
      (letrec* ((_%edges351051%_ '())
                (_%record351054%_
                 (lambda (_%args351754%_ _%_351755%_)
                   (set! _%edges351051%_
                         (cons _%args351754%_ _%edges351051%_))))
                (_%origin351055%_
                 (lambda (_%links351462%_
                          _%expr351463%_
                          _%binding351464%_
                          _%type351465%_
                          _%seen351466%_)
                   (let* ((_%__stx354106354107%_ _%expr351463%_)
                          (_%$%g351471351515%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx354106354107%_)))))
                     (let ((_%__kont354108354109%_
                            (lambda (_%$%g351473351687%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g351473351687%_))
                                  '#f
                                  (let ((_%source351698%_
                                         (let ()
                                           (##fast-call
                                            gxc#compile-resolve-identifier
                                            _%$%g351473351687%_))))
                                    (if (eq? _%source351698%_
                                             _%binding351464%_)
                                        _%type351465%_
                                        (if (memq _%source351698%_
                                                  _%seen351466%_)
                                            '#f
                                            (if (and _%source351698%_
                                                     (let ((__tmp355177
                                                            (or (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%source351698%_
                         '4
                         '#f
                         '#f)
                        '())))
               (##fast-call pgetq__0 'volatile: __tmp355177)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f
                                                (let ((_%$e351739%_
                                                       (let* ((_%h351713%_
                                                               _%links351462%_)
                                                              (_%key351716%_
                                                               _%source351698%_))
                                                         (if (##structure-instance-of?
                                                              _%h351713%_
                                                              'Table::template::t)
                                                             (let ((_%key351737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((_%owner351729%_ _%h351713%_)
                                  (_%candidate351731%_ _%key351716%_))
                              ((let* ((_%obj351734%_ _%owner351729%_)
                                      (__method355034
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%obj351734%_
                                          '|[:0:]#Table::check-argument-0|))))
                                 (if __method355034
                                     (let ()
                                       (declare (not safe))
                                       (__method355034 _%obj351734%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (error '"Missing method"
                                                _%obj351734%_
                                                '|[:0:]#Table::check-argument-0|))
                                       '#!void)))
                               _%candidate351731%_))))
                       (##fast-call __hash-get _%h351713%_ _%key351737%_))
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
                          _%h351713%_))
                       '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if _%$e351739%_
                                                      (let ((_%inputs351742%_
                                                             _%$e351739%_))
                                                        (if (##structure-instance-of?
                                                             _%inputs351742%_
                                                             'gxc#!application::t)
                                                            _%inputs351742%_
                                                            (if (null? (cdr _%inputs351742%_))
                                                                (if (car _%inputs351742%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((__tmp355179 (car _%inputs351742%_))
                                  (__tmp355178
                                   (cons _%source351698%_ _%seen351466%_)))
                              (declare (not safe))
                              (_%origin351055%_
                               _%links351462%_
                               __tmp355179
                               _%binding351464%_
                               _%type351465%_
                               __tmp355178))
                            '#f)
                        (if (let ((__tmp355180
                                   (lambda (_%arg351746%_)
                                     (and _%arg351746%_
                                          (_%matches?351049%_
                                           _%arg351746%_
                                           (let ((__tmp355181
                                                  (cons _%source351698%_
                                                        _%seen351466%_)))
                                             (declare (not safe))
                                             (_%origin351055%_
                                              _%links351462%_
                                              _%arg351746%_
                                              _%binding351464%_
                                              _%type351465%_
                                              __tmp355181))
                                           _%type351465%_)))))
                              (##fast-call
                               andmap__0
                               __tmp355180
                               _%inputs351742%_))
                            _%type351465%_
                            '#f))))
              '#f)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont354110354111%_
                            (lambda (_%$%g351480351628%_ _%$%g351481351629%_)
                              (let ((_%$%name351646351648%_
                                     (_%operator351048%_ _%$%g351481351629%_)))
                                (if _%$%name351646351648%_
                                    (let* ((_%name351650%_
                                            _%$%name351646351648%_)
                                           (_%$%decl351651351653%_
                                            (let ()
                                              (##fast-call
                                               gxc#structural-rule
                                               _%name351650%_
                                               'project-path))))
                                      (if _%$%decl351651351653%_
                                          (let* ((_%decl351655%_
                                                  _%$%decl351651351653%_)
                                                 (_%$%source351656351658%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%origin351055%_
                                                     _%links351462%_
                                                     _%$%g351480351628%_
                                                     _%binding351464%_
                                                     _%type351465%_
                                                     _%seen351466%_))))
                                            (if _%$%source351656351658%_
                                                (let* ((_%source351660%_
                                                        _%$%source351656351658%_)
                                                       (__tmp355182
                                                        (lambda (_%result351663%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%_351664%_)
                  _%result351663%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#project-path
                                                   _%$%g351481351629%_
                                                   _%decl351655%_
                                                   _%source351660%_
                                                   __tmp355182))
                                                '#f))
                                          '#f))
                                    '#f))))
                           (_%__kont354112354113%_
                            (lambda (_%$%g351497351559%_ _%$%g351498351560%_)
                              (let ((__tmp355183
                                     (lambda (_%field351578%_)
                                       (let ((_%$e351580%_
                                              (let ()
                                                (declare (not safe))
                                                (_%origin351055%_
                                                 _%links351462%_
                                                 _%field351578%_
                                                 _%binding351464%_
                                                 _%type351465%_
                                                 _%seen351466%_))))
                                         (if _%$e351580%_
                                             _%$e351580%_
                                             (let ((__tmp355184
                                                    (let ()
                                                      (##fast-call
                                                       gxc#apply-basic-expression-type
                                                       _%field351578%_))))
                                               (##fast-call
                                                gxc#without-structure
                                                __tmp355184)))))))
                                (##fast-call
                                 gxc#fresh-product-type__%
                                 _%$%g351498351560%_
                                 _%$%g351497351559%_
                                 __tmp355183))))
                           (_%__kont354114354115%_ (lambda () '#f)))
                       (let ((_%__match354141354142%_
                              (lambda (_%$%e351482351588%_
                                       _%$%hd351483351591%_
                                       _%$%tl351484351593%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd351483351591%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl351484351593%_))
                                        (let ((_%$%e351485351596%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl351484351593%_))))
                                          (let ((_%$%tl351487351601%_
                                                 (##cdr _%$%e351485351596%_))
                                                (_%$%hd351486351599%_
                                                 (##car _%$%e351485351596%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd351486351599%_))
                                                (let ((_%$%e351488351604%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd351486351599%_))))
                                                  (let ((_%$%tl351490351609%_
                                                         (##cdr _%$%e351488351604%_))
                                                        (_%$%hd351489351607%_
                                                         (##car _%$%e351488351604%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd351489351607%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd351489351607%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl351490351609%_))
                        (let ((_%$%e351491351612%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl351490351609%_))))
                          (let ((_%$%tl351493351617%_
                                 (##cdr _%$%e351491351612%_))
                                (_%$%hd351492351615%_
                                 (##car _%$%e351491351612%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl351493351617%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl351487351601%_))
                                    (let ((_%$%e351494351620%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl351487351601%_))))
                                      (let ((_%$%tl351496351625%_
                                             (##cdr _%$%e351494351620%_))
                                            (_%$%hd351495351623%_
                                             (##car _%$%e351494351620%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl351496351625%_))
                                            (_%__kont354110354111%_
                                             _%$%hd351495351623%_
                                             _%$%hd351492351615%_)
                                            (_%__kont354112354113%_
                                             _%$%tl351487351601%_
                                             _%$%hd351492351615%_))))
                                    (_%__kont354112354113%_
                                     _%$%tl351487351601%_
                                     _%$%hd351492351615%_))
                                (_%__kont354114354115%_))))
                        (_%__kont354114354115%_))
                    (_%__kont354114354115%_))
                (_%__kont354114354115%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont354114354115%_))))
                                        (_%__kont354114354115%_))
                                    (_%__kont354114354115%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx354106354107%_))
                             (let ((_%$%e351474351671%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx354106354107%_))))
                               (let ((_%$%tl351476351676%_
                                      (##cdr _%$%e351474351671%_))
                                     (_%$%hd351475351674%_
                                      (##car _%$%e351474351671%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd351475351674%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd351475351674%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl351476351676%_))
                                             (let ((_%$%e351477351679%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl351476351676%_))))
                                               (let ((_%$%tl351479351684%_
                                                      (##cdr _%$%e351477351679%_))
                                                     (_%$%hd351478351682%_
                                                      (##car _%$%e351477351679%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl351479351684%_))
                                                     (_%__kont354108354109%_
                                                      _%$%hd351478351682%_)
                                                     (_%__kont354114354115%_))))
                                             (_%__kont354114354115%_))
                                         (_%__match354141354142%_
                                          _%$%e351474351671%_
                                          _%$%hd351475351674%_
                                          _%$%tl351476351676%_))
                                     (_%__kont354114354115%_))))
                             (_%__kont354114354115%_))))))))
        (let* ((_%__stx354212354213%_ _%expr351046%_)
               (_%$%g351058351129%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx354212354213%_)))))
          (let ((_%__kont354214354215%_
                 (lambda (_%$%g351060351297%_
                          _%$%g351061351298%_
                          _%$%g351062351299%_
                          _%$%g351063351300%_
                          _%$%g351064351301%_)
                   (let ((_%arity351377%_
                          (length (let ((__tmp355185
                                         (lambda (_%$%g351362351365%_
                                                  _%$%g351363351367%_)
                                           (cons _%$%g351362351365%_
                                                 _%$%g351363351367%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp355185
                                     '()
                                     _%$%g351063351300%_))))
                         (_%types351378%_
                          (map _%seed-type351047%_
                               (let ((__tmp355186
                                      (lambda (_%$%g351369351372%_
                                               _%$%g351370351374%_)
                                        (cons _%$%g351369351372%_
                                              _%$%g351370351374%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp355186
                                  '()
                                  _%$%g351060351297%_)))))
                     (let ((_%$%_351379351381%_
                            (let ()
                              (##fast-call
                               ormap__0
                               identity
                               _%types351378%_))))
                       (if _%$%_351379351381%_
                           (let* ((_%_351383%_ _%$%_351379351381%_)
                                  (_%$%links351384351386%_
                                   (let ()
                                     (declare (not safe))
                                     (make-hash-table-eq))))
                             (if _%$%links351384351386%_
                                 (let* ((_%links351388%_
                                         _%$%links351384351386%_)
                                        (_%$%_351389351425%_
                                         (not (let* ((_%stx351391%_
                                                      _%$%g351062351299%_)
                                                     (_%id351394%_
                                                      _%$%g351064351301%_)
                                                     (_%record351397%_
                                                      _%record351054%_)
                                                     (_%links351400%_
                                                      _%links351388%_)
                                                     (_%record351407%_
                                                      (let ((_%val351404%_
                                                             _%record351397%_))
                                                        _%val351404%_))
                                                     (_%links351421%_
                                                      _%links351400%_))
                                                (gxc#__find-spine-uses__%
                                                 '#f
                                                 _%id351394%_
                                                 _%record351407%_
                                                 _%links351421%_
                                                 _%stx351391%_)))))
                                   (if _%$%_351389351425%_
                                       (let* ((_%_351427%_ _%$%_351389351425%_)
                                              (_%$%_351428351432%_
                                               (let ((__tmp355187
                                                      (lambda (_%args351430%_)
                                                        (##fx= _%arity351377%_
                                                               (length _%args351430%_)))))
                                                 (##fast-call
                                                  andmap__0
                                                  __tmp355187
                                                  _%edges351051%_))))
                                         (if _%$%_351428351432%_
                                             (let ((_%_351434%_
                                                    _%$%_351428351432%_))
                                               (let ((__tmp355191
                                                      (lambda (_%formal351437%_
                                                               _%type351438%_
                                                               _%i351439%_)
                                                        (if _%type351438%_
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#identifier? _%formal351437%_))
                        (if (let ()
                              (##fast-call
                               gxc#mutable-binding?
                               _%formal351437%_))
                            '#f
                            (let ((_%binding351441%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%formal351437%_))))
                              (if (let ((__tmp355192
                                         (lambda (_%args351450%_)
                                           (_%matches?351049%_
                                            _%expr351046%_
                                            (let ((__tmp355193
                                                   (list-ref
                                                    _%args351450%_
                                                    _%i351439%_)))
                                              (declare (not safe))
                                              (_%origin351055%_
                                               _%links351388%_
                                               __tmp355193
                                               _%binding351441%_
                                               _%type351438%_
                                               '()))
                                            _%type351438%_))))
                                    (##fast-call
                                     andmap__0
                                     __tmp355192
                                     _%edges351051%_))
                                  (##structure
                                   gxc#inference-proof::t
                                   (cons 'product-shape
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal351437%_))
                                               (cons _%type351438%_ '())))
                                   _%expr351046%_
                                   '())
                                  '#f)))
                        '#f)
                    '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp355189
                                                      (let ((__tmp355190
                                                             (lambda (_%$%g351451351454%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g351452351456%_)
                       (cons _%$%g351451351454%_ _%$%g351452351456%_))))
                (##fast-call foldr__0 __tmp355190 '() _%$%g351063351300%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp355188
                                                      (##iota _%arity351377%_)))
                                                 (declare (not safe))
                                                 (filter-map__2
                                                  __tmp355191
                                                  __tmp355189
                                                  _%types351378%_
                                                  __tmp355188)))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
                (_%__kont354220354221%_ (lambda () '#f)))
            (let ((_%__match354303354304%_
                   (lambda (_%$%e351065351141%_
                            _%$%hd351066351144%_
                            _%$%tl351067351146%_
                            _%$%e351068351149%_
                            _%$%hd351069351152%_
                            _%$%tl351070351154%_
                            _%$%e351071351157%_
                            _%$%hd351072351160%_
                            _%$%tl351073351162%_
                            _%$%e351074351165%_
                            _%$%hd351075351168%_
                            _%$%tl351076351170%_
                            _%$%e351077351173%_
                            _%$%hd351078351176%_
                            _%$%tl351079351178%_
                            _%$%e351080351181%_
                            _%$%hd351081351184%_
                            _%$%tl351082351186%_
                            _%$%e351083351189%_
                            _%$%hd351084351192%_
                            _%$%tl351085351194%_
                            _%$%e351086351197%_
                            _%$%hd351087351200%_
                            _%$%tl351088351202%_
                            _%$%e351089351205%_
                            _%$%hd351090351208%_
                            _%$%tl351091351210%_
                            _%$%e351092351213%_
                            _%$%hd351093351216%_
                            _%$%tl351094351218%_
                            _%__splice354216354217%_
                            _%$%target351095351221%_
                            _%$%tl351097351223%_)
                     (letrec ((_%$%loop351098351226%_
                               (lambda (_%$%hd351096351229%_
                                        _%$%formal351102351231%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd351096351229%_))
                                     (let ((_%$%e351099351233%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd351096351229%_))))
                                       (let ((_%$%lp-tl351101351238%_
                                              (##cdr _%$%e351099351233%_))
                                             (_%$%lp-hd351100351236%_
                                              (##car _%$%e351099351233%_)))
                                         (let ((__tmp355194
                                                (cons _%$%lp-hd351100351236%_
                                                      _%$%formal351102351231%_)))
                                           (declare (not safe))
                                           (_%$%loop351098351226%_
                                            _%$%lp-tl351101351238%_
                                            __tmp355194))))
                                     (let ((_%$%formal351103351241%_
                                            (reverse _%$%formal351102351231%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl351094351218%_))
                                           (let ((_%$%e351104351243%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl351094351218%_))))
                                             (let ((_%$%tl351106351248%_
                                                    (##cdr _%$%e351104351243%_))
                                                   (_%$%hd351105351246%_
                                                    (##car _%$%e351104351243%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl351106351248%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl351088351202%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl351079351178%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl351076351170%_))
                       (let ((_%$%e351107351251%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl351076351170%_))))
                         (let ((_%$%tl351109351256%_
                                (##cdr _%$%e351107351251%_))
                               (_%$%hd351108351254%_
                                (##car _%$%e351107351251%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd351108351254%_))
                               (let ((_%$%e351110351259%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd351108351254%_))))
                                 (let ((_%$%tl351112351264%_
                                        (##cdr _%$%e351110351259%_))
                                       (_%$%hd351111351262%_
                                        (##car _%$%e351110351259%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd351111351262%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd351111351262%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl351112351264%_))
                                               (let ((_%$%e351113351267%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl351112351264%_))))
                                                 (let ((_%$%tl351115351272%_
                                                        (##cdr _%$%e351113351267%_))
                                                       (_%$%hd351114351270%_
                                                        (##car _%$%e351113351267%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl351115351272%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl351109351256%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair/null? _%$%tl351070351154%_))
                       (let ((_%__splice354218354219%_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice->vector
                                 _%$%tl351070351154%_
                                 '0))))
                         (let ((_%$%tl351118351277%_
                                (##vector-ref _%__splice354218354219%_ '1))
                               (_%$%target351116351275%_
                                (##vector-ref _%__splice354218354219%_ '0)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl351118351277%_))
                               (letrec ((_%$%loop351119351280%_
                                         (lambda (_%$%hd351117351283%_
                                                  _%$%init351123351285%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd351117351283%_))
                                               (let ((_%$%e351120351287%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd351117351283%_))))
                                                 (let ((_%$%lp-tl351122351292%_
                                                        (##cdr _%$%e351120351287%_))
                                                       (_%$%lp-hd351121351290%_
                                                        (##car _%$%e351120351287%_)))
                                                   (let ((__tmp355195
                                                          (cons _%$%lp-hd351121351290%_
                                                                _%$%init351123351285%_)))
                                                     (declare (not safe))
                                                     (_%$%loop351119351280%_
                                                      _%$%lp-tl351122351292%_
                                                      __tmp355195))))
                                               (let ((_%$%init351124351295%_
                                                      (reverse _%$%init351123351285%_)))
                                                 (let ((_%$%g351060351297%_
                                                        _%$%init351124351295%_)
                                                       (_%$%g351061351298%_
                                                        _%$%hd351114351270%_)
                                                       (_%$%g351062351299%_
                                                        _%$%hd351105351246%_)
                                                       (_%$%g351063351300%_
                                                        _%$%formal351103351241%_)
                                                       (_%$%g351064351301%_
                                                        _%$%hd351084351192%_))
                                                   (if (and (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%g351064351301%_
                                                               _%$%g351061351298%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gxc#mutable-binding?
                           _%$%g351064351301%_))
                        '#f
                        (##fx= (length (let ((__tmp355196
                                              (lambda (_%$%g351348351351%_
                                                       _%$%g351349351353%_)
                                                (cons _%$%g351348351351%_
                                                      _%$%g351349351353%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355196
                                          '()
                                          _%$%g351063351300%_)))
                               (length (let ((__tmp355197
                                              (lambda (_%$%g351355351358%_
                                                       _%$%g351356351360%_)
                                                (cons _%$%g351355351358%_
                                                      _%$%g351356351360%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355197
                                          '()
                                          _%$%g351060351297%_))))))
               (_%__kont354214354215%_
                _%$%g351060351297%_
                _%$%g351061351298%_
                _%$%g351062351299%_
                _%$%g351063351300%_
                _%$%g351064351301%_)
               (_%__kont354220354221%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop351119351280%_
                                    _%$%target351116351275%_
                                    '())))
                               (_%__kont354220354221%_))))
                       (_%__kont354220354221%_))
                   (_%__kont354220354221%_))
               (_%__kont354220354221%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont354220354221%_))
                                           (_%__kont354220354221%_))
                                       (_%__kont354220354221%_))))
                               (_%__kont354220354221%_))))
                       (_%__kont354220354221%_))
                   (_%__kont354220354221%_))
               (_%__kont354220354221%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont354220354221%_))))
                                           (_%__kont354220354221%_)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop351098351226%_
                          _%$%target351095351221%_
                          '()))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx354212354213%_))
                  (let ((_%$%e351065351141%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx354212354213%_))))
                    (let ((_%$%tl351067351146%_ (##cdr _%$%e351065351141%_))
                          (_%$%hd351066351144%_ (##car _%$%e351065351141%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd351066351144%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd351066351144%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl351067351146%_))
                                  (let ((_%$%e351068351149%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl351067351146%_))))
                                    (let ((_%$%tl351070351154%_
                                           (##cdr _%$%e351068351149%_))
                                          (_%$%hd351069351152%_
                                           (##car _%$%e351068351149%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd351069351152%_))
                                          (let ((_%$%e351071351157%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd351069351152%_))))
                                            (let ((_%$%tl351073351162%_
                                                   (##cdr _%$%e351071351157%_))
                                                  (_%$%hd351072351160%_
                                                   (##car _%$%e351071351157%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd351072351160%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#letrec-values
                                                         _%$%hd351072351160%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl351073351162%_))
                                                          (let ((_%$%e351074351165%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl351073351162%_))))
                    (let ((_%$%tl351076351170%_ (##cdr _%$%e351074351165%_))
                          (_%$%hd351075351168%_ (##car _%$%e351074351165%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd351075351168%_))
                          (let ((_%$%e351077351173%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd351075351168%_))))
                            (let ((_%$%tl351079351178%_
                                   (##cdr _%$%e351077351173%_))
                                  (_%$%hd351078351176%_
                                   (##car _%$%e351077351173%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd351078351176%_))
                                  (let ((_%$%e351080351181%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd351078351176%_))))
                                    (let ((_%$%tl351082351186%_
                                           (##cdr _%$%e351080351181%_))
                                          (_%$%hd351081351184%_
                                           (##car _%$%e351080351181%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd351081351184%_))
                                          (let ((_%$%e351083351189%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd351081351184%_))))
                                            (let ((_%$%tl351085351194%_
                                                   (##cdr _%$%e351083351189%_))
                                                  (_%$%hd351084351192%_
                                                   (##car _%$%e351083351189%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl351085351194%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl351082351186%_))
                                                      (let ((_%$%e351086351197%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl351082351186%_))))
                                                        (let ((_%$%tl351088351202%_
                                                               (##cdr _%$%e351086351197%_))
                                                              (_%$%hd351087351200%_
                                                               (##car _%$%e351086351197%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd351087351200%_))
                      (let ((_%$%e351089351205%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd351087351200%_))))
                        (let ((_%$%tl351091351210%_
                               (##cdr _%$%e351089351205%_))
                              (_%$%hd351090351208%_
                               (##car _%$%e351089351205%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd351090351208%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd351090351208%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl351091351210%_))
                                      (let ((_%$%e351092351213%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl351091351210%_))))
                                        (let ((_%$%tl351094351218%_
                                               (##cdr _%$%e351092351213%_))
                                              (_%$%hd351093351216%_
                                               (##car _%$%e351092351213%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd351093351216%_))
                                              (let ((_%__splice354216354217%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd351093351216%_
                                                        '0))))
                                                (let ((_%$%tl351097351223%_
                                                       (##vector-ref
                                                        _%__splice354216354217%_
                                                        '1))
                                                      (_%$%target351095351221%_
                                                       (##vector-ref
                                                        _%__splice354216354217%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl351097351223%_))
                                                      (_%__match354303354304%_
                                                       _%$%e351065351141%_
                                                       _%$%hd351066351144%_
                                                       _%$%tl351067351146%_
                                                       _%$%e351068351149%_
                                                       _%$%hd351069351152%_
                                                       _%$%tl351070351154%_
                                                       _%$%e351071351157%_
                                                       _%$%hd351072351160%_
                                                       _%$%tl351073351162%_
                                                       _%$%e351074351165%_
                                                       _%$%hd351075351168%_
                                                       _%$%tl351076351170%_
                                                       _%$%e351077351173%_
                                                       _%$%hd351078351176%_
                                                       _%$%tl351079351178%_
                                                       _%$%e351080351181%_
                                                       _%$%hd351081351184%_
                                                       _%$%tl351082351186%_
                                                       _%$%e351083351189%_
                                                       _%$%hd351084351192%_
                                                       _%$%tl351085351194%_
                                                       _%$%e351086351197%_
                                                       _%$%hd351087351200%_
                                                       _%$%tl351088351202%_
                                                       _%$%e351089351205%_
                                                       _%$%hd351090351208%_
                                                       _%$%tl351091351210%_
                                                       _%$%e351092351213%_
                                                       _%$%hd351093351216%_
                                                       _%$%tl351094351218%_
                                                       _%__splice354216354217%_
                                                       _%$%target351095351221%_
                                                       _%$%tl351097351223%_)
                                                      (_%__kont354220354221%_))))
                                              (_%__kont354220354221%_))))
                                      (_%__kont354220354221%_))
                                  (_%__kont354220354221%_))
                              (_%__kont354220354221%_))))
                      (_%__kont354220354221%_))))
              (_%__kont354220354221%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354220354221%_))))
                                          (_%__kont354220354221%_))))
                                  (_%__kont354220354221%_))))
                          (_%__kont354220354221%_))))
                  (_%__kont354220354221%_))
              (_%__kont354220354221%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354220354221%_))))
                                          (_%__kont354220354221%_))))
                                  (_%__kont354220354221%_))
                              (_%__kont354220354221%_))
                          (_%__kont354220354221%_))))
                  (_%__kont354220354221%_))))))))
  (define gxc#__loop-index-relations
    (lambda (_%formals350810%_
             _%init350811%_
             _%edges350812%_
             _%rules350813%_
             _%operand350814%_
             _%call350815%_)
      (let ((_%rules350824%_ _%rules350813%_))
        (letrec* ((_%additions350836%_
                   (let ((__tmp355199
                          (lambda (_%rule350947%_)
                            (let* ((_%$%rule350948350966%_ _%rule350947%_)
                                   (_%$%else350950350974%_ (lambda () '#f))
                                   (_%$%K350952350979%_
                                    (lambda (_%op350977%_) _%op350977%_)))
                              (if (pair? _%$%rule350948350966%_)
                                  (let ((_%$%tl350954350982%_
                                         (##cdr _%$%rule350948350966%_)))
                                    (if (pair? _%$%tl350954350982%_)
                                        (let ((_%$%hd350955350985%_
                                               (##car _%$%tl350954350982%_))
                                              (_%$%tl350956350987%_
                                               (##cdr _%$%tl350954350982%_)))
                                          (if (pair? _%$%hd350955350985%_)
                                              (let ((_%$%hd350959350990%_
                                                     (##car _%$%hd350955350985%_))
                                                    (_%$%tl350960350992%_
                                                     (##cdr _%$%hd350955350985%_)))
                                                (if (##eq? _%$%hd350959350990%_
                                                           'result-operation)
                                                    (if (pair? _%$%tl350960350992%_)
                                                        (let ((_%$%hd350961350995%_
                                                               (##car _%$%tl350960350992%_))
                                                              (_%$%tl350962350997%_
                                                               (##cdr _%$%tl350960350992%_)))
                                                          (let ((_%op351000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd350961350995%_))
                    (if (pair? _%$%tl350962350997%_)
                        (let ((_%$%hd350963351002%_
                               (##car _%$%tl350962350997%_))
                              (_%$%tl350964351004%_
                               (##cdr _%$%tl350962350997%_)))
                          (if (##eq? _%$%hd350963351002%_ 'index-sum)
                              (if (null? _%$%tl350964351004%_)
                                  (if (pair? _%$%tl350956350987%_)
                                      (let ((_%$%hd350957351007%_
                                             (##car _%$%tl350956350987%_))
                                            (_%$%tl350958351009%_
                                             (##cdr _%$%tl350956350987%_)))
                                        (if (null? _%$%hd350957351007%_)
                                            (if (null? _%$%tl350958351009%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K350952350979%_
                                                   _%op351000%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else350950350974%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else350950350974%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else350950350974%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else350950350974%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else350950350974%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else350950350974%_)))))
                (let () (declare (not safe)) (_%$%else350950350974%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else350950350974%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else350950350974%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else350950350974%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else350950350974%_))))))
                         (__tmp355198
                          (let ((_%$e351043%_
                                 (let* ((_%h351017%_ _%rules350824%_)
                                        (_%key351020%_ 'result-operation)
                                        (_%key351041%_
                                         (let ((_%owner351033%_ _%h351017%_)
                                               (_%candidate351035%_
                                                _%key351020%_))
                                           _%candidate351035%_)))
                                   (##fast-call
                                    __hash-get
                                    _%h351017%_
                                    _%key351041%_))))
                            (if _%$e351043%_ _%$e351043%_ '()))))
                     (##fast-call filter-map__0 __tmp355199 __tmp355198)))
                  (_%stride350839%_
                   (lambda (_%i350894%_ _%arg350895%_)
                     (if (eq? (_%operand350814%_ _%arg350895%_) _%i350894%_)
                         '0
                         (let* ((_%$%g350896350908%_
                                 (_%call350815%_ _%arg350895%_))
                                (_%$%else350898350916%_ (lambda () '#f))
                                (_%$%K350900350923%_
                                 (lambda (_%d350919%_ _%x350920%_ _%op350921%_)
                                   (if (eq? _%x350920%_ _%i350894%_)
                                       (if (>= _%d350919%_ '0)
                                           (if (memq _%op350921%_
                                                     _%additions350836%_)
                                               _%d350919%_
                                               '#f)
                                           '#f)
                                       '#f))))
                           (if (pair? _%$%g350896350908%_)
                               (let ((_%$%hd350901350926%_
                                      (##car _%$%g350896350908%_))
                                     (_%$%tl350902350928%_
                                      (##cdr _%$%g350896350908%_)))
                                 (let ((_%op350931%_ _%$%hd350901350926%_))
                                   (if (pair? _%$%tl350902350928%_)
                                       (let ((_%$%hd350903350933%_
                                              (##car _%$%tl350902350928%_))
                                             (_%$%tl350904350935%_
                                              (##cdr _%$%tl350902350928%_)))
                                         (let ((_%x350938%_
                                                _%$%hd350903350933%_))
                                           (if (pair? _%$%tl350904350935%_)
                                               (let ((_%$%hd350905350940%_
                                                      (##car _%$%tl350904350935%_))
                                                     (_%$%tl350906350942%_
                                                      (##cdr _%$%tl350904350935%_)))
                                                 (if (exact-integer?
                                                      _%$%hd350905350940%_)
                                                     (let ((_%d350945%_
                                                            _%$%hd350905350940%_))
                                                       (if (null? _%$%tl350906350942%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K350900350923%_
                                                              _%d350945%_
                                                              _%x350938%_
                                                              _%op350931%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%else350898350916%_))))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else350898350916%_))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else350898350916%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else350898350916%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else350898350916%_)))))))
                  (_%progression350840%_
                   (lambda (_%formal350855%_ _%seed350856%_ . _%args350857%_)
                     (let ((_%$%start350858350860%_
                            (_%operand350814%_ _%seed350856%_)))
                       (if _%$%start350858350860%_
                           (let* ((_%start350862%_ _%$%start350858350860%_)
                                  (_%$%_350863350865%_
                                   (exact-integer? _%start350862%_)))
                             (if _%$%_350863350865%_
                                 (let* ((_%_350867%_ _%$%_350863350865%_)
                                        (_%$%_350868350870%_
                                         (>= _%start350862%_ '0)))
                                   (if _%$%_350868350870%_
                                       (let* ((_%_350872%_ _%$%_350868350870%_)
                                              (_%$%i350873350875%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal350855%_))))
                                         (if _%$%i350873350875%_
                                             (let* ((_%i350877%_
                                                     _%$%i350873350875%_)
                                                    (_%$%steps350878350884%_
                                                     (map (lambda (_%$%g350879350881%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%stride350839%_
                                                               _%i350877%_
                                                               _%$%g350879350881%_)))
                                                          _%args350857%_)))
                                               (if _%$%steps350878350884%_
                                                   (let* ((_%steps350886%_
                                                           _%$%steps350878350884%_)
                                                          (_%$%_350887350889%_
                                                           (let ()
                                                             (##fast-call
                                                              andmap__0
                                                              identity
                                                              _%steps350886%_))))
                                                     (if _%$%_350887350889%_
                                                         (let ((_%_350891%_
                                                                _%$%_350887350889%_))
                                                           (cons _%i350877%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%start350862%_ _%steps350886%_)))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
          (if (pair? _%additions350836%_)
              (if (pair? _%edges350812%_)
                  (if (let ((__tmp355200
                             (lambda (_%args350842%_)
                               (##fx= (length _%args350842%_)
                                      (length _%formals350810%_)))))
                        (##fast-call andmap__0 __tmp355200 _%edges350812%_))
                      (let ((_%indices350844%_
                             (let ((_g355035_ filter-map)
                                   (_g355036_ _%progression350840%_)
                                   (_g355037_ _%formals350810%_)
                                   (_g355038_ _%init350811%_)
                                   (_g355039_ _%edges350812%_))
                               (if (list? _g355039_)
                                   (##apply _g355035_
                                            _g355036_
                                            _g355037_
                                            _g355038_
                                            _g355039_)
                                   (apply _g355035_
                                          _g355036_
                                          _g355037_
                                          _g355038_
                                          _g355039_))))
                            (_%facts350845%_ '()))
                        (letrec ((_%record!350847%_
                                  (lambda (_%goal350853%_)
                                    (set! _%facts350845%_
                                          (cons (##structure
                                                 gxc#inference-proof::t
                                                 _%goal350853%_
                                                 'induction
                                                 '())
                                                _%facts350845%_)))))
                          (if (and (pair? _%indices350844%_)
                                   (pair? (##cdr _%indices350844%_)))
                              (for-each
                               (lambda (_%a350849%_)
                                 (let ((__tmp355201
                                        (cons 'index-natural
                                              (cons (car _%a350849%_) '()))))
                                   (declare (not safe))
                                   (_%record!350847%_ __tmp355201))
                                 (for-each
                                  (lambda (_%b350851%_)
                                    (if (if (eq? _%a350849%_ _%b350851%_)
                                            '#f
                                            (let ((__tmp355203
                                                   (cdr _%a350849%_))
                                                  (__tmp355202
                                                   (cdr _%b350851%_)))
                                              (##fast-call
                                               andmap__1
                                               <=
                                               __tmp355203
                                               __tmp355202)))
                                        (let ((__tmp355204
                                               (cons 'index-ordered
                                                     (cons (car _%a350849%_)
                                                           (cons (car _%b350851%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%record!350847%_ __tmp355204))
                                        '#!void))
                                  _%indices350844%_))
                               _%indices350844%_)
                              '#!void)
                          (if (pair? _%facts350845%_) _%facts350845%_ '#f)))
                      '#f)
                  '#f)
              '#f)))))
  (define gxc#loop-index-relations
    (lambda (_%formals350784%_
             _%init350785%_
             _%edges350786%_
             _%rules350787%_
             _%operand350788%_
             _%call350789%_)
      (let ((_%rules350798%_
             (let ((_g355040_ _%rules350787%_))
               (if (##structure-direct-instance-of? _g355040_ 'HashTable::t)
                   _g355040_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355040_))))))
        (gxc#__loop-index-relations
         _%formals350784%_
         _%init350785%_
         _%edges350786%_
         _%rules350798%_
         _%operand350788%_
         _%call350789%_))))
  (define gxc#::loop-copy-barrier::t
    (let ((__tmp355206 (list gxc#::find-expression::t))
          (__tmp355205 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::loop-copy-barrier::t
       '::loop-copy-barrier
       __tmp355206
       '(calls)
       __tmp355205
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
    (lambda (_%@@keywords350763%_ _%$%calls350760350764%_)
      (let ((_%calls350767%_
             (if (eq? _%$%calls350760350764%_ absent-value)
                 '0
                 _%$%calls350760350764%_)))
        (##structure gxc#::loop-copy-barrier::t _%calls350767%_))))
  (define gxc#make-::loop-copy-barrier__@
    (letrec ((_g355208_
              (lambda (_g355209_
                       #!optional
                       (_g355211_ '#!missing-argument)
                       #!rest
                       _g355210_)
                (if (##vector? _g355209_)
                    (let _g355212_ ((_g355214_ _g355211_) (_g355215_ #f))
                      (cond ((##not (##pair? _g355214_))
                             (##apply gxc#make-::loop-copy-barrier__%
                                      #f
                                      absent-value
                                      _g355211_))
                            ((##keyword? (##car _g355214_))
                             (let _g355213_ ((_g355214_ _g355214_)
                                             (_g355207_ absent-value))
                               (if (##pair? _g355214_)
                                   (let ((_g355216_ (##car _g355214_))
                                         (_g355217_ (##cdr _g355214_)))
                                     (cond ((##not (##pair? _g355217_))
                                            (##apply keyword-dispatch
                                                     _g355209_
                                                     _g355208_
                                                     _g355211_))
                                           ((and (##eq? _g355216_ 'calls:)
                                                 (##eq? _g355207_
                                                        absent-value))
                                            (_g355213_
                                             (##cdr _g355217_)
                                             (##car _g355217_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355209_
                                                     _g355208_
                                                     _g355211_))))
                                   (if _g355215_
                                       (begin
                                         (##set-cdr! _g355215_ '())
                                         (##apply gxc#make-::loop-copy-barrier__%
                                                  #f
                                                  _g355207_
                                                  _g355211_))
                                       (gxc#make-::loop-copy-barrier__%
                                        #f
                                        _g355207_)))))
                            ((or (##eq? (##car _g355214_) '#!key)
                                 (##eq? (##car _g355214_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355209_
                                      _g355208_
                                      _g355211_))
                            (else (_g355212_ (##cdr _g355214_) _g355214_))))
                    (##apply gxc#make-::loop-copy-barrier__%
                             _g355209_
                             (symbolic-table-ref
                              _g355209_
                              'calls:
                              absent-value)
                             (if (##eq? _g355211_ '#!missing-argument)
                                 _g355210_
                                 (##cons _g355211_ _g355210_)))))))
      _g355208_))
  (define gxc#make-::loop-copy-barrier
    (lambda _%$%args350761350781%_
      (gxc#make-::loop-copy-barrier__@ '#(calls:) _%$%args350761350781%_)))
  (define gxc#::loop-copy-barrier-bind-methods!
    (let ((__tmp355218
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
      (##fast-call make-atomic-promise __tmp355218)))
  (define gxc#apply-loop-copy-barrier
    (lambda (_%stx350749%_)
      (force gxc#::loop-copy-barrier-bind-methods!)
      (let* ((_%self350752%_
              (gxc#make-::loop-copy-barrier__% '#f absent-value))
             (__tmp355219
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self350752%_
                   _%stx350749%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp355219
         gxc#current-compile-method
         _%self350752%_))))
  (define gxc#loop-copy-annotation%
    (lambda (_%self350596%_ _%expr350597%_)
      (let* ((_%__stx354306354307%_ _%expr350597%_)
             (_%$%g350601350633%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354306354307%_)))))
        (let ((_%__kont354308354309%_
               (lambda (_%$%g350603350731%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self350596%_
                    _%$%g350603350731%_))))
              (_%__kont354310354311%_
               (lambda (_%$%g350616350677%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self350596%_
                    _%$%g350616350677%_))))
              (_%__kont354312354313%_ (lambda () '#t)))
          (let ((_%__match354365354366%_
                 (lambda (_%$%e350617350645%_
                          _%$%hd350618350648%_
                          _%$%tl350619350650%_
                          _%$%e350620350653%_
                          _%$%hd350621350656%_
                          _%$%tl350622350658%_
                          _%$%e350623350661%_
                          _%$%hd350624350664%_
                          _%$%tl350625350666%_)
                   (if (let ()
                         (##fast-call
                          gx#stx-eq?
                          '@effect
                          _%$%hd350624350664%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl350622350658%_))
                           (let ((_%$%e350626350669%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl350622350658%_))))
                             (let ((_%$%tl350628350674%_
                                    (##cdr _%$%e350626350669%_))
                                   (_%$%hd350627350672%_
                                    (##car _%$%e350626350669%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl350628350674%_))
                                   (_%__kont354310354311%_
                                    _%$%hd350627350672%_)
                                   (_%__kont354312354313%_))))
                           (_%__kont354312354313%_))
                       (_%__kont354312354313%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354306354307%_))
                (let ((_%$%e350604350699%_
                       (let () (##fast-call gx#stx-e _%__stx354306354307%_))))
                  (let ((_%$%tl350606350704%_ (##cdr _%$%e350604350699%_))
                        (_%$%hd350605350702%_ (##car _%$%e350604350699%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl350606350704%_))
                        (let ((_%$%e350607350707%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl350606350704%_))))
                          (let ((_%$%tl350609350712%_
                                 (##cdr _%$%e350607350707%_))
                                (_%$%hd350608350710%_
                                 (##car _%$%e350607350707%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd350608350710%_))
                                (let ((_%$%e350610350715%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd350608350710%_))))
                                  (let ((_%$%tl350612350720%_
                                         (##cdr _%$%e350610350715%_))
                                        (_%$%hd350611350718%_
                                         (##car _%$%e350610350715%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd350611350718%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd350611350718%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl350612350720%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl350609350712%_))
                                                    (let ((_%$%e350613350723%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl350609350712%_))))
                                                      (let ((_%$%tl350615350728%_
                                                             (##cdr _%$%e350613350723%_))
                                                            (_%$%hd350614350726%_
                                                             (##car _%$%e350613350723%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl350615350728%_))
                                                            (_%__kont354308354309%_
                                                             _%$%hd350614350726%_)
                                                            (_%__kont354312354313%_))))
                                                    (_%__kont354312354313%_))
                                                (_%__kont354312354313%_))
                                            (_%__match354365354366%_
                                             _%$%e350604350699%_
                                             _%$%hd350605350702%_
                                             _%$%tl350606350704%_
                                             _%$%e350607350707%_
                                             _%$%hd350608350710%_
                                             _%$%tl350609350712%_
                                             _%$%e350610350715%_
                                             _%$%hd350611350718%_
                                             _%$%tl350612350720%_))
                                        (_%__kont354312354313%_))))
                                (_%__kont354312354313%_))))
                        (_%__kont354312354313%_))))
                (_%__kont354312354313%_)))))))
  (define gxc#__loop-copy-call%
    (lambda (_%self350571%_ _%expr350572%_)
      (let ((_%self350581%_ _%self350571%_))
        (##unchecked-structure-set!
         _%self350581%_
         (+ (##unchecked-structure-ref _%self350581%_ '1 '#f '#f) '1)
         '1
         '#f
         '#f)
        (let ((_%$e350593%_
               (> (##unchecked-structure-ref _%self350581%_ '1 '#f '#f) '24)))
          (if _%$e350593%_
              _%$e350593%_
              (let ()
                (##fast-call
                 gxc#find-body%
                 _%self350581%_
                 _%expr350572%_)))))))
  (define gxc#loop-copy-call%
    (lambda (_%self350549%_ _%expr350550%_)
      (let ((_%self350559%_ _%self350549%_))
        (gxc#__loop-copy-call% _%self350559%_ _%expr350550%_))))
  (define gxc#loop-back-edge
    (lambda (_%graph350162%_ _%id350163%_ _%formals350164%_)
      (letrec* ((_%edge350166%_ '#f)
                (_%mentions-id?350167%_
                 (lambda (_%expr350547%_)
                   (let ((__tmp355220 (cons _%id350163%_ '())))
                     (##fast-call
                      gxc#apply-find-var-refs__%
                      '#f
                      __tmp355220
                      _%expr350547%_))))
                (_%tail-call350168%_
                 (lambda (_%expr350204%_)
                   (let* ((_%__stx354378354379%_ _%expr350204%_)
                          (_%$%g350209350281%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx354378354379%_)))))
                     (let ((_%__kont354380354381%_
                            (lambda (_%$%g350211350509%_ _%$%g350212350510%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#compile-free-identifier=?
                                     _%$%g350212350510%_
                                     _%id350163%_))
                                  (if (##fx= (length (let ((__tmp355221
                                                            (lambda (_%$%g350529350532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g350530350534%_)
                      (cons _%$%g350529350532%_ _%$%g350530350534%_))))
               (##fast-call foldr__0 __tmp355221 '() _%$%g350211350509%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (length _%formals350164%_))
                                      (if (let ((__tmp355222
                                                 (let ((__tmp355223
                                                        (lambda (_%$%g350536350539%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g350537350541%_)
                  (cons _%$%g350536350539%_ _%$%g350537350541%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp355223
                                                    '()
                                                    _%$%g350211350509%_))))
                                            (##fast-call
                                             ormap__0
                                             _%mentions-id?350167%_
                                             __tmp355222))
                                          '#f
                                          _%expr350204%_)
                                      '#f)
                                  '#f)))
                           (_%__kont354384354385%_
                            (lambda (_%$%g350234350424%_ _%$%g350235350425%_)
                              (if (let ((__tmp355224
                                         (let ((__tmp355225
                                                (lambda (_%$%g350442350445%_
                                                         _%$%g350443350447%_)
                                                  (cons _%$%g350442350445%_
                                                        _%$%g350443350447%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp355225
                                            '()
                                            _%$%g350235350425%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?350167%_
                                     __tmp355224))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call350168%_
                                     _%$%g350234350424%_)))))
                           (_%__kont354388354389%_
                            (lambda (_%$%g350260350331%_ _%$%g350261350332%_)
                              (if (let ((__tmp355226
                                         (let ((__tmp355227
                                                (lambda (_%$%g350349350352%_
                                                         _%$%g350350350354%_)
                                                  (cons _%$%g350349350352%_
                                                        _%$%g350350350354%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp355227
                                            '()
                                            _%$%g350261350332%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?350167%_
                                     __tmp355226))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call350168%_
                                     _%$%g350260350331%_)))))
                           (_%__kont354392354393%_ (lambda () '#f)))
                       (let* ((_%__match354485354486%_
                               (lambda (_%$%e350262350293%_
                                        _%$%hd350263350296%_
                                        _%$%tl350264350298%_
                                        _%__splice354390354391%_
                                        _%$%target350265350301%_
                                        _%$%tl350267350303%_
                                        _%$%e350274350306%_
                                        _%$%hd350275350309%_
                                        _%$%tl350276350311%_)
                                 (letrec ((_%$%loop350268350314%_
                                           (lambda (_%$%hd350266350317%_
                                                    _%$%item350272350319%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350266350317%_))
                                                 (let ((_%$%e350269350321%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350266350317%_))))
                                                   (let ((_%$%lp-tl350271350326%_
                                                          (##cdr _%$%e350269350321%_))
                                                         (_%$%lp-hd350270350324%_
                                                          (##car _%$%e350269350321%_)))
                                                     (let ((__tmp355228
                                                            (cons _%$%lp-hd350270350324%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%item350272350319%_)))
               (declare (not safe))
               (_%$%loop350268350314%_ _%$%lp-tl350271350326%_ __tmp355228))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%item350273350329%_
                                                        (reverse _%$%item350272350319%_)))
                                                   (_%__kont354388354389%_
                                                    _%$%hd350275350309%_
                                                    _%$%item350273350329%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350268350314%_
                                      _%$%target350265350301%_
                                      '())))))
                              (_%__match354467354468%_
                               (lambda (_%$%e350262350293%_
                                        _%$%hd350263350296%_
                                        _%$%tl350264350298%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin
                                        _%$%hd350263350296%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl350264350298%_))
                                         (if (fx>= (let ()
                                                     (##fast-call
                                                      gx#stx-length
                                                      _%$%tl350264350298%_))
                                                   '1)
                                             (let ((_%__splice354390354391%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#syntax-split-splice->vector
                                                       _%$%tl350264350298%_
                                                       '1))))
                                               (let ((_%$%tl350267350303%_
                                                      (##vector-ref
                                                       _%__splice354390354391%_
                                                       '1))
                                                     (_%$%target350265350301%_
                                                      (##vector-ref
                                                       _%__splice354390354391%_
                                                       '0)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl350267350303%_))
                                                     (let ((_%$%e350274350306%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl350267350303%_))))
                                                       (let ((_%$%tl350276350311%_
                                                              (##cdr _%$%e350274350306%_))
                                                             (_%$%hd350275350309%_
                                                              (##car _%$%e350274350306%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl350276350311%_))
                                                             (_%__match354485354486%_
                                                              _%$%e350262350293%_
                                                              _%$%hd350263350296%_
                                                              _%$%tl350264350298%_
                                                              _%__splice354390354391%_
                                                              _%$%target350265350301%_
                                                              _%$%tl350267350303%_
                                                              _%$%e350274350306%_
                                                              _%$%hd350275350309%_
                                                              _%$%tl350276350311%_)
                                                             (_%__kont354392354393%_))))
                                                     (_%__kont354392354393%_))))
                                             (_%__kont354392354393%_))
                                         (_%__kont354392354393%_))
                                     (_%__kont354392354393%_))))
                              (_%__match354459354460%_
                               (lambda (_%$%e350236350362%_
                                        _%$%hd350237350365%_
                                        _%$%tl350238350367%_
                                        _%$%e350239350370%_
                                        _%$%hd350240350373%_
                                        _%$%tl350241350375%_
                                        _%__splice354386354387%_
                                        _%$%target350242350378%_
                                        _%$%tl350244350380%_)
                                 (letrec ((_%$%loop350245350383%_
                                           (lambda (_%$%hd350243350386%_
                                                    _%$%rhs350249350388%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350243350386%_))
                                                 (let ((_%$%e350246350390%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350243350386%_))))
                                                   (let ((_%$%lp-tl350248350395%_
                                                          (##cdr _%$%e350246350390%_))
                                                         (_%$%lp-hd350247350393%_
                                                          (##car _%$%e350246350390%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd350247350393%_))
                                                         (let ((_%$%e350251350398%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd350247350393%_))))
                   (let ((_%$%tl350253350403%_ (##cdr _%$%e350251350398%_))
                         (_%$%hd350252350401%_ (##car _%$%e350251350398%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl350253350403%_))
                         (let ((_%$%e350254350406%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl350253350403%_))))
                           (let ((_%$%tl350256350411%_
                                  (##cdr _%$%e350254350406%_))
                                 (_%$%hd350255350409%_
                                  (##car _%$%e350254350406%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl350256350411%_))
                                 (let ((__tmp355229
                                        (cons _%$%hd350255350409%_
                                              _%$%rhs350249350388%_)))
                                   (declare (not safe))
                                   (_%$%loop350245350383%_
                                    _%$%lp-tl350248350395%_
                                    __tmp355229))
                                 (_%__kont354392354393%_))))
                         (_%__kont354392354393%_))))
                 (_%__kont354392354393%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rhs350250350414%_
                                                        (reverse _%$%rhs350249350388%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl350241350375%_))
                                                       (let ((_%$%e350257350416%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl350241350375%_))))
                 (let ((_%$%tl350259350421%_ (##cdr _%$%e350257350416%_))
                       (_%$%hd350258350419%_ (##car _%$%e350257350416%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl350259350421%_))
                       (_%__kont354384354385%_
                        _%$%hd350258350419%_
                        _%$%rhs350250350414%_)
                       (_%__kont354392354393%_))))
               (_%__kont354392354393%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350245350383%_
                                      _%$%target350242350378%_
                                      '())))))
                              (_%__match354443354444%_
                               (lambda (_%$%e350236350362%_
                                        _%$%hd350237350365%_
                                        _%$%tl350238350367%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd350237350365%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl350238350367%_))
                                         (let ((_%$%e350239350370%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl350238350367%_))))
                                           (let ((_%$%tl350241350375%_
                                                  (##cdr _%$%e350239350370%_))
                                                 (_%$%hd350240350373%_
                                                  (##car _%$%e350239350370%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd350240350373%_))
                                                 (let ((_%__splice354386354387%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd350240350373%_
                                                           '0))))
                                                   (let ((_%$%tl350244350380%_
                                                          (##vector-ref
                                                           _%__splice354386354387%_
                                                           '1))
                                                         (_%$%target350242350378%_
                                                          (##vector-ref
                                                           _%__splice354386354387%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl350244350380%_))
                                                         (_%__match354459354460%_
                                                          _%$%e350236350362%_
                                                          _%$%hd350237350365%_
                                                          _%$%tl350238350367%_
                                                          _%$%e350239350370%_
                                                          _%$%hd350240350373%_
                                                          _%$%tl350241350375%_
                                                          _%__splice354386354387%_
                                                          _%$%target350242350378%_
                                                          _%$%tl350244350380%_)
                                                         (_%__kont354392354393%_))))
                                                 (_%__kont354392354393%_))))
                                         (_%__kont354392354393%_))
                                     (_%__match354467354468%_
                                      _%$%e350236350362%_
                                      _%$%hd350237350365%_
                                      _%$%tl350238350367%_))))
                              (_%__match354435354436%_
                               (lambda (_%$%e350213350455%_
                                        _%$%hd350214350458%_
                                        _%$%tl350215350460%_
                                        _%$%e350216350463%_
                                        _%$%hd350217350466%_
                                        _%$%tl350218350468%_
                                        _%$%e350219350471%_
                                        _%$%hd350220350474%_
                                        _%$%tl350221350476%_
                                        _%$%e350222350479%_
                                        _%$%hd350223350482%_
                                        _%$%tl350224350484%_
                                        _%__splice354382354383%_
                                        _%$%target350225350487%_
                                        _%$%tl350227350489%_)
                                 (letrec ((_%$%loop350228350492%_
                                           (lambda (_%$%hd350226350495%_
                                                    _%$%arg350232350497%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd350226350495%_))
                                                 (let ((_%$%e350229350499%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd350226350495%_))))
                                                   (let ((_%$%lp-tl350231350504%_
                                                          (##cdr _%$%e350229350499%_))
                                                         (_%$%lp-hd350230350502%_
                                                          (##car _%$%e350229350499%_)))
                                                     (let ((__tmp355230
                                                            (cons _%$%lp-hd350230350502%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%arg350232350497%_)))
               (declare (not safe))
               (_%$%loop350228350492%_ _%$%lp-tl350231350504%_ __tmp355230))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%arg350233350507%_
                                                        (reverse _%$%arg350232350497%_)))
                                                   (_%__kont354380354381%_
                                                    _%$%arg350233350507%_
                                                    _%$%hd350223350482%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop350228350492%_
                                      _%$%target350225350487%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx354378354379%_))
                             (let ((_%$%e350213350455%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx354378354379%_))))
                               (let ((_%$%tl350215350460%_
                                      (##cdr _%$%e350213350455%_))
                                     (_%$%hd350214350458%_
                                      (##car _%$%e350213350455%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd350214350458%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd350214350458%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl350215350460%_))
                                             (let ((_%$%e350216350463%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl350215350460%_))))
                                               (let ((_%$%tl350218350468%_
                                                      (##cdr _%$%e350216350463%_))
                                                     (_%$%hd350217350466%_
                                                      (##car _%$%e350216350463%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd350217350466%_))
                                                     (let ((_%$%e350219350471%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd350217350466%_))))
                                                       (let ((_%$%tl350221350476%_
                                                              (##cdr _%$%e350219350471%_))
                                                             (_%$%hd350220350474%_
                                                              (##car _%$%e350219350471%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd350220350474%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd350220350474%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl350221350476%_))
                             (let ((_%$%e350222350479%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl350221350476%_))))
                               (let ((_%$%tl350224350484%_
                                      (##cdr _%$%e350222350479%_))
                                     (_%$%hd350223350482%_
                                      (##car _%$%e350222350479%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl350224350484%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl350218350468%_))
                                         (let ((_%__splice354382354383%_
                                                (let ()
                                                  (##fast-call
                                                   gx#syntax-split-splice->vector
                                                   _%$%tl350218350468%_
                                                   '0))))
                                           (let ((_%$%tl350227350489%_
                                                  (##vector-ref
                                                   _%__splice354382354383%_
                                                   '1))
                                                 (_%$%target350225350487%_
                                                  (##vector-ref
                                                   _%__splice354382354383%_
                                                   '0)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl350227350489%_))
                                                 (_%__match354435354436%_
                                                  _%$%e350213350455%_
                                                  _%$%hd350214350458%_
                                                  _%$%tl350215350460%_
                                                  _%$%e350216350463%_
                                                  _%$%hd350217350466%_
                                                  _%$%tl350218350468%_
                                                  _%$%e350219350471%_
                                                  _%$%hd350220350474%_
                                                  _%$%tl350221350476%_
                                                  _%$%e350222350479%_
                                                  _%$%hd350223350482%_
                                                  _%$%tl350224350484%_
                                                  _%__splice354382354383%_
                                                  _%$%target350225350487%_
                                                  _%$%tl350227350489%_)
                                                 (_%__kont354392354393%_))))
                                         (_%__kont354392354393%_))
                                     (_%__kont354392354393%_))))
                             (_%__kont354392354393%_))
                         (_%__kont354392354393%_))
                     (_%__kont354392354393%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354392354393%_))))
                                             (_%__kont354392354393%_))
                                         (_%__match354443354444%_
                                          _%$%e350213350455%_
                                          _%$%hd350214350458%_
                                          _%$%tl350215350460%_))
                                     (_%__kont354392354393%_))))
                             (_%__kont354392354393%_))))))))
        (if (let ((__tmp355232
                   (lambda (_%block350170%_)
                     (let* ((_%block350181%_ _%block350170%_)
                            (_%exit350193%_
                             (##unchecked-structure-ref
                              _%block350181%_
                              '3
                              '#f
                              '#f))
                            (_%expr350195%_
                             (if (##structure-direct-instance-of?
                                  _%exit350193%_
                                  'gxc#flow-branch::t)
                                 (##unchecked-structure-ref
                                  _%exit350193%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%block350181%_
                                  '2
                                  '#f
                                  '#f)))
                            (_%$e350198%_
                             (if _%edge350166%_
                                 '#f
                                 (and (##structure-direct-instance-of?
                                       _%exit350193%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (declare (not safe))
                                        (_%tail-call350168%_
                                         _%expr350195%_))))))
                       (if _%$e350198%_
                           (let ((_%call350201%_ _%$e350198%_))
                             (set! _%edge350166%_
                                   (cons _%block350181%_ _%call350201%_))
                             '#t)
                           (not (let ()
                                  (declare (not safe))
                                  (_%mentions-id?350167%_ _%expr350195%_)))))))
                  (__tmp355231
                   (##direct-structure-ref
                    _%graph350162%_
                    '2
                    gxc#flow-graph::t
                    '#f)))
              (##fast-call andmap__0 __tmp355232 __tmp355231))
            _%edge350166%_
            '#f))))
  (define gxc#loop-carried-facts
    (lambda (_%facts350085%_ _%formals350086%_ _%args350087%_)
      (letrec* ((_%varying350089%_
                 (let ((__tmp355233
                        (lambda (_%id350101%_ _%arg350102%_)
                          (if (let* ((_%__stx354488354489%_ _%arg350102%_)
                                     (_%$%g350105350118%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx354488354489%_)))))
                                (let ((_%__kont354490354491%_
                                       (lambda (_%$%g350107350146%_)
                                         (let ()
                                           (##fast-call
                                            gxc#compile-free-identifier=?
                                            _%id350101%_
                                            _%$%g350107350146%_))))
                                      (_%__kont354492354493%_ (lambda () '#f)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx354488354489%_))
                                      (let ((_%$%e350108350130%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx354488354489%_))))
                                        (let ((_%$%tl350110350135%_
                                               (##cdr _%$%e350108350130%_))
                                              (_%$%hd350109350133%_
                                               (##car _%$%e350108350130%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd350109350133%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd350109350133%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl350110350135%_))
                                                      (let ((_%$%e350111350138%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl350110350135%_))))
                                                        (let ((_%$%tl350113350143%_
                                                               (##cdr _%$%e350111350138%_))
                                                              (_%$%hd350112350141%_
                                                               (##car _%$%e350111350138%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl350113350143%_))
                      (_%__kont354490354491%_ _%$%hd350112350141%_)
                      (_%__kont354492354493%_))))
              (_%__kont354492354493%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354492354493%_))
                                              (_%__kont354492354493%_))))
                                      (_%__kont354492354493%_))))
                              '#f
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id350101%_))))))
                   (##fast-call
                    filter-map__1
                    __tmp355233
                    _%formals350086%_
                    _%args350087%_)))
                (_%varies?350092%_
                 (lambda (_%term350096%_)
                   (if (pair? _%term350096%_)
                       (let ((_%$e350098%_
                              (let ((__tmp355234 (##car _%term350096%_)))
                                (declare (not safe))
                                (_%varies?350092%_ __tmp355234))))
                         (if _%$e350098%_
                             _%$e350098%_
                             (let ((__tmp355235 (##cdr _%term350096%_)))
                               (declare (not safe))
                               (_%varies?350092%_ __tmp355235))))
                       (memq _%term350096%_ _%varying350089%_)))))
        (filter (lambda (_%proof350094%_)
                  (not (let ((__tmp355236
                              (##direct-structure-ref
                               _%proof350094%_
                               '1
                               gxc#inference-proof::t
                               '#f)))
                         (declare (not safe))
                         (_%varies?350092%_ __tmp355236))))
                _%facts350085%_))))
  (define gxc#rewrite-loop-checks!__%
    (lambda (_%graph349906%_
             _%baseline349907%_
             _%analysis349908%_
             _%improve349909%_
             _%first349910%_)
      (letrec* ((_%changed?349912%_ '#f))
        (for-each
         (lambda (_%block349914%_)
           (let* ((_%block349925%_ _%block349914%_)
                  (_%exit349937%_
                   (##unchecked-structure-ref _%block349925%_ '3 '#f '#f))
                  (_%test?349939%_
                   (##structure-direct-instance-of?
                    _%exit349937%_
                    'gxc#flow-branch::t))
                  (_%site349944%_
                   (if _%test?349939%_
                       (##direct-structure-ref
                        _%exit349937%_
                        '1
                        gxc#flow-branch::t
                        '#f)
                       (##unchecked-structure-ref _%block349925%_ '2 '#f '#f)))
                  (_%$%before349946349981%_
                   (let* ((_%h349955%_
                           (##direct-structure-ref
                            _%baseline349907%_
                            '1
                            gxc#flow-analysis::t
                            '#f))
                          (_%key349958%_
                           (##unchecked-structure-ref
                            _%block349925%_
                            '1
                            '#f
                            '#f))
                          (_%key349979%_
                           (let ((_%owner349971%_ _%h349955%_)
                                 (_%candidate349973%_ _%key349958%_))
                             _%candidate349973%_)))
                     (##fast-call __hash-get _%h349955%_ _%key349979%_))))
             (if _%$%before349946349981%_
                 (let* ((_%before349984%_ _%$%before349946349981%_)
                        (_%$%after349986350019%_
                         (let* ((_%h349993%_
                                 (##direct-structure-ref
                                  _%analysis349908%_
                                  '1
                                  gxc#flow-analysis::t
                                  '#f))
                                (_%key349996%_
                                 (##unchecked-structure-ref
                                  _%block349925%_
                                  '1
                                  '#f
                                  '#f))
                                (_%key350017%_
                                 (let ((_%owner350009%_ _%h349993%_)
                                       (_%candidate350011%_ _%key349996%_))
                                   _%candidate350011%_)))
                           (##fast-call
                            __hash-get
                            _%h349993%_
                            _%key350017%_))))
                   (if _%$%after349986350019%_
                       (let* ((_%after350022%_ _%$%after349986350019%_)
                              (_%$%replacement350024350026%_
                               (_%improve349909%_
                                _%site349944%_
                                _%test?349939%_
                                _%before349984%_
                                _%after350022%_)))
                         (if _%$%replacement350024350026%_
                             (let ((_%replacement350028%_
                                    _%$%replacement350024350026%_))
                               (if (or (eq? _%first349910%_ _%baseline349907%_)
                                       (_%improve349909%_
                                        _%site349944%_
                                        _%test?349939%_
                                        (let* ((_%h350043%_
                                                (##direct-structure-ref
                                                 _%first349910%_
                                                 '1
                                                 gxc#flow-analysis::t
                                                 '#f))
                                               (_%key350046%_
                                                (##unchecked-structure-ref
                                                 _%block349925%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%key350067%_
                                                (let ((_%owner350059%_
                                                       _%h350043%_)
                                                      (_%candidate350061%_
                                                       _%key350046%_))
                                                  _%candidate350061%_)))
                                          (##fast-call
                                           __hash-get
                                           _%h350043%_
                                           _%key350067%_))
                                        _%after350022%_))
                                   (set! _%changed?349912%_ '#t)
                                   '#!void)
                               (if _%test?349939%_
                                   (##direct-structure-set!
                                    _%exit349937%_
                                    _%replacement350028%_
                                    '1
                                    gxc#flow-branch::t
                                    '#f)
                                   (##unchecked-structure-set!
                                    _%block349925%_
                                    _%replacement350028%_
                                    '2
                                    '#f
                                    '#f)))
                             '#f))
                       '#f))
                 '#f)))
         (##direct-structure-ref _%graph349906%_ '2 gxc#flow-graph::t '#f))
        _%changed?349912%_)))
  (define gxc#rewrite-loop-checks!__0
    (lambda (_%graph350072%_
             _%baseline350073%_
             _%analysis350074%_
             _%improve350075%_)
      (let ((_%first350077%_ _%baseline350073%_))
        (gxc#rewrite-loop-checks!__%
         _%graph350072%_
         _%baseline350073%_
         _%analysis350074%_
         _%improve350075%_
         _%first350077%_))))
  (define gxc#rewrite-loop-checks!
    (lambda (_g355237_
             _g355238_
             _g355239_
             _g355240_
             #!optional
             (_g355241_ '#!missing-argument))
      (cond ((##eq? _g355241_ '#!missing-argument)
             (gxc#rewrite-loop-checks!__0
              _g355237_
              _g355238_
              _g355239_
              _g355240_))
            (else
             (gxc#rewrite-loop-checks!__%
              _g355237_
              _g355238_
              _g355239_
              _g355240_
              _g355241_)))))
  (define gxc#improve-loop-region
    (lambda (_%expr349810%_
             _%before349811%_
             _%after349812%_
             _%transfer349813%_
             _%split349814%_
             _%join349815%_
             _%improve349816%_)
      (let ((_%graph349818%_
             (let () (##fast-call gxc#lower-flow-graph _%expr349810%_))))
        (letrec ((_%analyze349822%_
                  (lambda (_%facts349838%_)
                    (let* ((_%graph349840%_ _%graph349818%_)
                           (_%incoming349843%_ _%facts349838%_)
                           (_%transfer349846%_ _%transfer349813%_)
                           (_%split349849%_ _%split349814%_)
                           (_%join349852%_ _%join349815%_)
                           (_%visit349855%_ '#f)
                           (_%graph349862%_
                            (let ((_%val349859%_ _%graph349840%_))
                              _%val349859%_))
                           (_%incoming349883%_
                            (let ((_%val349873%_ _%incoming349843%_))
                              (if (or (not _%val349873%_)
                                      (let ()
                                        (##fast-call
                                         list-of?__1
                                         true
                                         _%val349873%_)))
                                  _%val349873%_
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
                                       _%val349873%_))
                                    '#!void))))
                           (_%transfer349889%_
                            (let ((_%val349886%_ _%transfer349846%_))
                              (if (procedure? _%val349886%_)
                                  _%val349886%_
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
                                       _%val349886%_))
                                    '#!void))))
                           (_%split349895%_
                            (let ((_%val349892%_ _%split349849%_))
                              (if (procedure? _%val349892%_)
                                  _%val349892%_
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
                                       _%val349892%_))
                                    '#!void))))
                           (_%join349901%_
                            (let ((_%val349898%_ _%join349852%_))
                              (if (procedure? _%val349898%_)
                                  _%val349898%_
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
                                       _%val349898%_))
                                    '#!void)))))
                      (##fast-call
                       gxc#__analyze-flow-graph__%
                       _%graph349862%_
                       _%incoming349883%_
                       _%transfer349889%_
                       _%split349895%_
                       _%join349901%_
                       _%visit349855%_)))))
          (if (gxc#rewrite-loop-checks!__0
               _%graph349818%_
               (let ()
                 (declare (not safe))
                 (_%analyze349822%_ _%before349811%_))
               (let ()
                 (declare (not safe))
                 (_%analyze349822%_ _%after349812%_))
               _%improve349816%_)
              (let* ((_%graph349824%_ _%graph349818%_)
                     (_%graph349831%_
                      (let ((_%val349828%_ _%graph349824%_)) _%val349828%_)))
                (##fast-call gxc#__flow-graph->syntax _%graph349831%_))
              '#f)))))
  (define gxc#loop-operator
    (lambda (_%id349806%_ _%formals349807%_ _%body349808%_)
      (cons '%#letrec-values
            (cons (cons (cons (cons _%id349806%_ '())
                              (cons (cons '%#lambda
                                          (cons _%formals349807%_
                                                (cons _%body349808%_ '())))
                                    '()))
                        '())
                  (cons (cons '%#ref (cons _%id349806%_ '())) '())))))
  (define gxc#install-peeled-worker!
    (lambda (_%edge349776%_
             _%hot349777%_
             _%id349778%_
             _%formals349779%_
             _%args349780%_)
      (let* ((_%fresh349784%_
              (map (lambda (_%_349782%_)
                     (let () (##fast-call gxc#generate-runtime-temporary__0)))
                   (cons _%id349778%_ _%formals349779%_)))
             (_%body349801%_
              (let ((__tmp355243
                     (map cons
                          (cons _%id349778%_ _%formals349779%_)
                          _%fresh349784%_))
                    (__tmp355242
                     (let* ((_%graph349786%_ _%hot349777%_)
                            (_%graph349793%_
                             (let ((_%val349790%_ _%graph349786%_))
                               (if (##structure-direct-instance-of?
                                    _%val349790%_
                                    'gxc#flow-graph::t)
                                   _%val349790%_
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
                                        _%val349790%_))
                                     '#!void)))))
                       (##fast-call
                        gxc#__flow-graph->syntax
                        _%graph349793%_))))
                (##fast-call
                 gxc#apply-expression-subst*__%
                 '#f
                 __tmp355243
                 __tmp355242)))
             (_%worker349803%_
              (gxc#loop-operator
               (car _%fresh349784%_)
               (cdr _%fresh349784%_)
               _%body349801%_)))
        (##direct-structure-set!
         _%edge349776%_
         (let ((__tmp355245
                (cons '%#call (cons _%worker349803%_ _%args349780%_)))
               (__tmp355244
                (##direct-structure-ref
                 _%edge349776%_
                 '2
                 gxc#flow-block::t
                 '#f)))
           (##fast-call gxc#xform-wrap-source __tmp355245 __tmp355244))
         '2
         gxc#flow-block::t
         '#f))))
  (define gxc#has-loop-extent?
    (lambda (_%facts349772%_)
      (if _%facts349772%_
          (let ((__tmp355246
                 (lambda (_%p349774%_)
                   (eq? (car (##direct-structure-ref
                              _%p349774%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        'extent))))
            (##fast-call ormap__0 __tmp355246 _%facts349772%_))
          '#f)))
  (define gxc#loop-index-base
    (lambda (_%i349748%_
             _%init349749%_
             _%stable349750%_
             _%operand349751%_
             _%call349752%_)
      (letrec ((_%record349754%_
                (lambda (_%goal349769%_ _%facts349770%_)
                  (cons (##structure
                         gxc#inference-proof::t
                         _%goal349769%_
                         _%init349749%_
                         '())
                        _%facts349770%_))))
        (let ((_%$e349756%_
               (_%operand349751%_ _%init349749%_ _%stable349750%_)))
          (if _%$e349756%_
              (let* ((_%seed349759%_ _%$e349756%_)
                     (_%base349761%_
                      (let ((__tmp355247
                             (cons 'index-start
                                   (cons _%i349748%_
                                         (cons _%seed349759%_ '())))))
                        (declare (not safe))
                        (_%record349754%_ __tmp355247 _%stable349750%_))))
                (if (let ()
                      (##fast-call gxc#compile-target-fixnum? _%seed349759%_))
                    (let ((__tmp355250
                           (cons (if (< _%seed349759%_ '0)
                                     'negative
                                     'nonnegative)
                                 (cons _%seed349759%_ '())))
                          (__tmp355248
                           (let ((__tmp355249
                                  (cons 'fixnum (cons _%seed349759%_ '()))))
                             (declare (not safe))
                             (_%record349754%_ __tmp355249 _%base349761%_))))
                      (declare (not safe))
                      (_%record349754%_ __tmp355250 __tmp355248))
                    _%base349761%_))
              (let ((_%$e349763%_
                     (_%call349752%_ _%init349749%_ _%stable349750%_)))
                (if _%$e349763%_
                    (let* ((_%term349766%_ _%$e349763%_)
                           (__tmp355251
                            (cons 'index-start-call
                                  (cons _%i349748%_ _%term349766%_))))
                      (declare (not safe))
                      (_%record349754%_ __tmp355251 _%stable349750%_))
                    '())))))))
  (define gxc#__loop-index-invariants
    (lambda (_%formals349600%_
             _%init349601%_
             _%args349602%_
             _%stable349603%_
             _%edge349604%_
             _%rules349605%_
             _%operand349606%_
             _%call349607%_)
      (let ((_%rules349616%_ _%rules349605%_))
        (letrec* ((_%facts349628%_ _%stable349603%_)
                  (_%extents349631%_
                   (let ((__tmp355252
                          (lambda (_%p349704%_)
                            (let* ((_%$%g349705349717%_
                                    (##direct-structure-ref
                                     _%p349704%_
                                     '1
                                     gxc#inference-proof::t
                                     '#f))
                                   (_%$%else349707349725%_ (lambda () '#f))
                                   (_%$%K349709349730%_
                                    (lambda (_%container349728%_)
                                      _%container349728%_)))
                              (if (pair? _%$%g349705349717%_)
                                  (let ((_%$%hd349710349733%_
                                         (##car _%$%g349705349717%_))
                                        (_%$%tl349711349735%_
                                         (##cdr _%$%g349705349717%_)))
                                    (if (##eq? _%$%hd349710349733%_ 'extent)
                                        (if (pair? _%$%tl349711349735%_)
                                            (let ((_%$%hd349712349738%_
                                                   (##car _%$%tl349711349735%_))
                                                  (_%$%tl349713349740%_
                                                   (##cdr _%$%tl349711349735%_)))
                                              (let ((_%container349743%_
                                                     _%$%hd349712349738%_))
                                                (if (pair? _%$%tl349713349740%_)
                                                    (let ((_%$%tl349715349745%_
                                                           (##cdr _%$%tl349713349740%_)))
                                                      (if (null? _%$%tl349715349745%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K349709349730%_
                                                             _%container349743%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%else349707349725%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else349707349725%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else349707349725%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else349707349725%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else349707349725%_)))))))
                     (##fast-call filter-map__0 __tmp355252 _%stable349603%_)))
                  (_%proven?349632%_
                   (lambda (_%in349701%_ _%goal349702%_)
                     (eq? (##direct-structure-ref
                           (let ()
                             (##fast-call
                              gxc#inference-query__0
                              _%rules349616%_
                              _%in349701%_
                              _%goal349702%_))
                           '1
                           gxc#inference-answer::t
                           '#f)
                          'proven)))
                  (_%fact349633%_
                   (lambda (_%goal349698%_ _%site349699%_)
                     (##structure
                      gxc#inference-proof::t
                      _%goal349698%_
                      _%site349699%_
                      '()))))
          (if (gxc#has-loop-extent? _%edge349604%_)
              (for-each
               (lambda (_%formal349635%_ _%init349636%_ _%arg349637%_)
                 (let* ((_%i349639%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%formal349635%_)))
                        (_%$%g349640349652%_ (_%call349607%_ _%arg349637%_))
                        (_%$%else349642349660%_ (lambda () '#!void))
                        (_%$%K349644349674%_
                         (lambda (_%delta349663%_ _%index349664%_ _%op349665%_)
                           (if (eq? _%index349664%_ _%i349639%_)
                               (let ((_%base349667%_
                                      (gxc#loop-index-base
                                       _%i349639%_
                                       _%init349636%_
                                       _%stable349603%_
                                       _%operand349606%_
                                       _%call349607%_))
                                     (_%step349668%_
                                      (cons (let ((__tmp355253
                                                   (cons 'index-update
                                                         (cons _%i349639%_
                                                               (cons _%op349665%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%delta349663%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%fact349633%_
                                               __tmp355253
                                               _%arg349637%_))
                                            _%edge349604%_)))
                                 (if (and (let ((__tmp355254
                                                 (cons 'index-floor-base
                                                       (cons _%i349639%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?349632%_
                                             _%base349667%_
                                             __tmp355254))
                                          (let ((__tmp355255
                                                 (cons 'index-floor-step
                                                       (cons _%i349639%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?349632%_
                                             _%step349668%_
                                             __tmp355255)))
                                     (set! _%facts349628%_
                                           (cons (let ((__tmp355256
                                                        (cons 'fixnum
                                                              (cons _%i349639%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%fact349633%_
                                                    __tmp355256
                                                    _%formal349635%_))
                                                 (cons (let ((__tmp355257
                                                              (cons 'index-natural
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%i349639%_ '()))))
                 (declare (not safe))
                 (_%fact349633%_ __tmp355257 _%formal349635%_))
               _%facts349628%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (let ((__tmp355258
                                                (cons 'index-ceiling-step
                                                      (cons _%i349639%_ '()))))
                                           (declare (not safe))
                                           (_%proven?349632%_
                                            _%step349668%_
                                            __tmp355258))
                                         (for-each
                                          (lambda (_%v349672%_)
                                            (if (let ((__tmp355259
                                                       (cons 'index-ceiling-base
                                                             (cons _%i349639%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%v349672%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%proven?349632%_
                                                   _%base349667%_
                                                   __tmp355259))
                                                (set! _%facts349628%_
                                                      (cons (let ((__tmp355260
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'fixnum (cons _%i349639%_ '()))))
                      (declare (not safe))
                      (_%fact349633%_ __tmp355260 _%formal349635%_))
                    (cons (let ((__tmp355261
                                 (cons 'before-end
                                       (cons _%v349672%_
                                             (cons _%i349639%_ '())))))
                            (declare (not safe))
                            (_%fact349633%_ __tmp355261 _%formal349635%_))
                          _%facts349628%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void))
                                          _%extents349631%_)
                                         '#!void)))
                               '#!void))))
                   (if (pair? _%$%g349640349652%_)
                       (let ((_%$%hd349645349677%_ (##car _%$%g349640349652%_))
                             (_%$%tl349646349679%_
                              (##cdr _%$%g349640349652%_)))
                         (let ((_%op349682%_ _%$%hd349645349677%_))
                           (if (pair? _%$%tl349646349679%_)
                               (let ((_%$%hd349647349684%_
                                      (##car _%$%tl349646349679%_))
                                     (_%$%tl349648349686%_
                                      (##cdr _%$%tl349646349679%_)))
                                 (let ((_%index349689%_ _%$%hd349647349684%_))
                                   (if (pair? _%$%tl349648349686%_)
                                       (let ((_%$%hd349649349691%_
                                              (##car _%$%tl349648349686%_))
                                             (_%$%tl349650349693%_
                                              (##cdr _%$%tl349648349686%_)))
                                         (if (exact-integer?
                                              _%$%hd349649349691%_)
                                             (let ((_%delta349696%_
                                                    _%$%hd349649349691%_))
                                               (if (null? _%$%tl349650349693%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K349644349674%_
                                                      _%delta349696%_
                                                      _%index349689%_
                                                      _%op349682%_))
                                                   '#!void))
                                             '#!void))
                                       '#!void)))
                               '#!void)))
                       '#!void)))
               _%formals349600%_
               _%init349601%_
               _%args349602%_)
              '#!void)
          _%facts349628%_))))
  (define gxc#loop-index-invariants
    (lambda (_%formals349572%_
             _%init349573%_
             _%args349574%_
             _%stable349575%_
             _%edge349576%_
             _%rules349577%_
             _%operand349578%_
             _%call349579%_)
      (let ((_%rules349588%_
             (let ((_g355042_ _%rules349577%_))
               (if (##structure-direct-instance-of? _g355042_ 'HashTable::t)
                   _g355042_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355042_))))))
        (gxc#__loop-index-invariants
         _%formals349572%_
         _%init349573%_
         _%args349574%_
         _%stable349575%_
         _%edge349576%_
         _%rules349588%_
         _%operand349578%_
         _%call349579%_))))
  (define gxc#specialize-loop-body
    (lambda (_%expr349347%_
             _%id349348%_
             _%formals349349%_
             _%body349350%_
             _%init349351%_
             _%stable349352%_
             _%transfer349353%_
             _%split349354%_
             _%join349355%_
             _%after-args349356%_
             _%improve349357%_
             _%induct349358%_
             _%copy?349359%_
             _%lower349360%_)
      (letrec* ((_%graph349362%_
                 (let () (##fast-call gxc#lower-flow-graph _%body349350%_)))
                (_%analyze349365%_
                 (lambda (_%graph349504%_ _%facts349505%_)
                   (let* ((_%graph349507%_ _%graph349504%_)
                          (_%incoming349510%_ _%facts349505%_)
                          (_%transfer349513%_ _%transfer349353%_)
                          (_%split349516%_ _%split349354%_)
                          (_%join349519%_ _%join349355%_)
                          (_%visit349522%_ '#f)
                          (_%graph349529%_
                           (let ((_%val349526%_ _%graph349507%_))
                             (if (##structure-direct-instance-of?
                                  _%val349526%_
                                  'gxc#flow-graph::t)
                                 _%val349526%_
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
                                      _%val349526%_))
                                   '#!void))))
                          (_%incoming349550%_
                           (let ((_%val349540%_ _%incoming349510%_))
                             (if (or (not _%val349540%_)
                                     (let ()
                                       (##fast-call
                                        list-of?__1
                                        true
                                        _%val349540%_)))
                                 _%val349540%_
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
                                      _%val349540%_))
                                   '#!void))))
                          (_%transfer349556%_
                           (let ((_%val349553%_ _%transfer349513%_))
                             (if (procedure? _%val349553%_)
                                 _%val349553%_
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
                                      _%val349553%_))
                                   '#!void))))
                          (_%split349562%_
                           (let ((_%val349559%_ _%split349516%_))
                             (if (procedure? _%val349559%_)
                                 _%val349559%_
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
                                      _%val349559%_))
                                   '#!void))))
                          (_%join349568%_
                           (let ((_%val349565%_ _%join349519%_))
                             (if (procedure? _%val349565%_)
                                 _%val349565%_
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
                                      _%val349565%_))
                                   '#!void)))))
                     (##fast-call
                      gxc#__analyze-flow-graph__%
                      _%graph349529%_
                      _%incoming349550%_
                      _%transfer349556%_
                      _%split349562%_
                      _%join349568%_
                      _%visit349522%_)))))
        (let ((_%$%_349366349368%_
               (##fx<= (##length
                        (##unchecked-structure-ref _%graph349362%_ '2 '#f '#f))
                       '24)))
          (if _%$%_349366349368%_
              (let* ((_%_349370%_ _%$%_349366349368%_)
                     (_%$%back349371349373%_
                      (gxc#loop-back-edge
                       _%graph349362%_
                       _%id349348%_
                       _%formals349349%_)))
                (if _%$%back349371349373%_
                    (let* ((_%back349375%_ _%$%back349371349373%_)
                           (_%edge349378%_ (##car _%back349375%_))
                           (_%args349380%_
                            (let ((__tmp355262
                                   (let ((__tmp355263 (##cdr _%back349375%_)))
                                     (##fast-call gx#stx-cdr __tmp355263))))
                              (##fast-call gx#stx-cdr __tmp355262)))
                           (_%baseline349382%_
                            (if _%copy?349359%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze349365%_ _%graph349362%_ '()))
                                '#f))
                           (_%initial349384%_
                            (if (and _%baseline349382%_
                                     (null? _%stable349352%_))
                                _%baseline349382%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze349365%_
                                   _%graph349362%_
                                   _%stable349352%_))))
                           (_%edge-in349426%_
                            (if _%initial349384%_
                                (let* ((_%h349400%_
                                        (##unchecked-structure-ref
                                         _%initial349384%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%key349403%_
                                        (##direct-structure-ref
                                         _%edge349378%_
                                         '1
                                         gxc#flow-block::t
                                         '#f))
                                       (_%key349424%_
                                        (let ((_%owner349416%_ _%h349400%_)
                                              (_%candidate349418%_
                                               _%key349403%_))
                                          _%candidate349418%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h349400%_
                                   _%key349424%_))
                                '#f))
                           (_%edge-facts349428%_
                            (if _%edge-in349426%_
                                (_%after-args349356%_
                                 _%edge-in349426%_
                                 (if _%copy?349359%_
                                     _%args349380%_
                                     (cons (##direct-structure-ref
                                            _%edge349378%_
                                            '2
                                            gxc#flow-block::t
                                            '#f)
                                           '())))
                                '#f))
                           (_%invariants349430%_
                            (_%induct349358%_
                             _%formals349349%_
                             _%init349351%_
                             _%args349380%_
                             _%stable349352%_
                             _%edge-facts349428%_)))
                      (if _%copy?349359%_
                          (let* ((_%first349433%_
                                  (if (eq? _%stable349352%_
                                           _%invariants349430%_)
                                      _%initial349384%_
                                      (let ()
                                        (declare (not safe))
                                        (_%analyze349365%_
                                         _%graph349362%_
                                         _%invariants349430%_))))
                                 (_%in349471%_
                                  (let* ((_%h349445%_
                                          (##unchecked-structure-ref
                                           _%first349433%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%key349448%_
                                          (##direct-structure-ref
                                           _%edge349378%_
                                           '1
                                           gxc#flow-block::t
                                           '#f))
                                         (_%key349469%_
                                          (let ((_%owner349461%_ _%h349445%_)
                                                (_%candidate349463%_
                                                 _%key349448%_))
                                            _%candidate349463%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h349445%_
                                     _%key349469%_)))
                                 (_%facts349474%_
                                  (if _%in349471%_
                                      (gxc#loop-carried-facts
                                       (_%after-args349356%_
                                        _%in349471%_
                                        _%args349380%_)
                                       _%formals349349%_
                                       _%args349380%_)
                                      '#f))
                                 (_%hot349476%_
                                  (if (pair? _%facts349474%_)
                                      (let ()
                                        (##fast-call
                                         gxc#lower-flow-graph
                                         _%body349350%_))
                                      '#f))
                                 (_%peel?349478%_
                                  (if _%hot349476%_
                                      (gxc#rewrite-loop-checks!__%
                                       _%hot349476%_
                                       _%baseline349382%_
                                       (let ()
                                         (declare (not safe))
                                         (_%analyze349365%_
                                          _%hot349476%_
                                          _%facts349474%_))
                                       _%improve349357%_
                                       _%first349433%_)
                                      '#f))
                                 (_%entry-changed?349480%_
                                  (if (pair? _%invariants349430%_)
                                      (gxc#rewrite-loop-checks!__0
                                       _%graph349362%_
                                       _%baseline349382%_
                                       _%first349433%_
                                       _%improve349357%_)
                                      '#f)))
                            (if _%peel?349478%_
                                (gxc#install-peeled-worker!
                                 _%edge349378%_
                                 _%hot349476%_
                                 _%id349348%_
                                 _%formals349349%_
                                 _%args349380%_)
                                '#!void)
                            (if (or _%peel?349478%_ _%entry-changed?349480%_)
                                (_%lower349360%_
                                 (let ((__tmp355264
                                        (cons '%#call
                                              (cons (gxc#loop-operator
                                                     _%id349348%_
                                                     _%formals349349%_
                                                     (let* ((_%graph349486%_
                                                             _%graph349362%_)
                                                            (_%graph349493%_
                                                             (let ((_%val349490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%graph349486%_))
                       _%val349490%_)))
               (##fast-call gxc#__flow-graph->syntax _%graph349493%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%init349351%_))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp355264
                                    _%expr349347%_))
                                 '#f)
                                '#f))
                          (if (eq? _%stable349352%_ _%invariants349430%_)
                              '#f
                              (_%lower349360%_
                               _%expr349347%_
                               _%invariants349430%_))))
                    '#f))
              '#f)))))
  (define gxc#__peel-proof-loop
    (lambda (_%expr348828%_
             _%entry-facts348829%_
             _%transfer348830%_
             _%split348831%_
             _%join348832%_
             _%after-args348833%_
             _%improve348834%_
             _%rules348835%_
             _%operand348836%_
             _%call348837%_
             _%lower348838%_)
      (let* ((_%rules348847%_ _%rules348835%_)
             (_%__stx354514354515%_ _%expr348828%_)
             (_%$%g348860348931%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354514354515%_)))))
        (let ((_%__kont354516354517%_
               (lambda (_%$%g348862349099%_
                        _%$%g348863349100%_
                        _%$%g348864349101%_
                        _%$%g348865349102%_
                        _%$%g348866349103%_)
                 (let* ((_%formals349180%_
                         (let ((__tmp355265
                                (lambda (_%$%g349172349175%_
                                         _%$%g349173349177%_)
                                  (cons _%$%g349172349175%_
                                        _%$%g349173349177%_))))
                           (##fast-call
                            foldr__0
                            __tmp355265
                            '()
                            _%$%g348865349102%_)))
                        (_%init349189%_
                         (let ((__tmp355266
                                (lambda (_%$%g349181349184%_
                                         _%$%g349182349186%_)
                                  (cons _%$%g349181349184%_
                                        _%$%g349182349186%_))))
                           (##fast-call
                            foldr__0
                            __tmp355266
                            '()
                            _%$%g348862349099%_)))
                        (_%copy?349191%_
                         (not (gxc#apply-loop-copy-barrier
                               _%$%g348864349101%_)))
                        (_%indexed?349193%_
                         (gxc#has-loop-extent? _%entry-facts348829%_)))
                   (if (or _%copy?349191%_
                           _%indexed?349193%_
                           (eq? (let ()
                                  (##fast-call
                                   gxc#stx-car-e
                                   _%$%g348864349101%_))
                                '%#if))
                       (let* ((_%stable349202%_
                               (if (pair? _%entry-facts348829%_)
                                   (_%after-args348833%_
                                    _%entry-facts348829%_
                                    (cons _%$%g348864349101%_ _%init349189%_))
                                   '()))
                              (_%related349275%_
                               (if _%indexed?349193%_
                                   (if (pair? _%formals349180%_)
                                       (if (pair? (##cdr _%formals349180%_))
                                           (let ((_%edges349204%_ '()))
                                             (letrec ((_%record349206%_
                                                       (lambda (_%args349272%_
                                                                _%_349273%_)
                                                         (set! _%edges349204%_
                                                               (cons _%args349272%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%edges349204%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let* ((_%stx349208%_
                                                           _%$%g348864349101%_)
                                                          (_%id349211%_
                                                           _%$%g348866349103%_)
                                                          (_%record349214%_
                                                           _%record349206%_)
                                                          (_%record349221%_
                                                           (let ((_%val349218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%record349214%_))
                     _%val349218%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (gxc#__find-loop-uses__%
                                                      '#f
                                                      _%id349211%_
                                                      _%record349221%_
                                                      _%stx349208%_))
                                                   '#f
                                                   (let* ((_%formals349238%_
                                                           _%formals349180%_)
                                                          (_%init349241%_
                                                           _%init349189%_)
                                                          (_%edges349244%_
                                                           _%edges349204%_)
                                                          (_%rules349247%_
                                                           _%rules348847%_)
                                                          (_%operand349254%_
                                                           (lambda (_%$%g349249349251%_)
                                                             (_%operand348836%_
                                                              _%$%g349249349251%_
                                                              _%stable349202%_)))
                                                          (_%call349257%_
                                                           _%call348837%_)
                                                          (_%rules349261%_
                                                           _%rules349247%_))
                                                     (gxc#__loop-index-relations
                                                      _%formals349238%_
                                                      _%init349241%_
                                                      _%edges349244%_
                                                      _%rules349261%_
                                                      _%operand349254%_
                                                      _%call349257%_)))))
                                           '#f)
                                       '#f)
                                   '#f))
                              (_%facts349277%_
                               (if _%related349275%_
                                   (append _%related349275%_ _%stable349202%_)
                                   _%stable349202%_))
                              (_%$e349341%_
                               (if (or _%copy?349191%_ (not _%related349275%_))
                                   (gxc#specialize-loop-body
                                    _%expr348828%_
                                    _%$%g348866349103%_
                                    _%formals349180%_
                                    _%$%g348864349101%_
                                    _%init349189%_
                                    _%facts349277%_
                                    _%transfer348830%_
                                    _%split348831%_
                                    _%join348832%_
                                    _%after-args348833%_
                                    _%improve348834%_
                                    (lambda (_%$%g349282349288%_
                                             _%$%g349283349290%_
                                             _%$%g349284349292%_
                                             _%$%g349285349294%_
                                             _%$%g349286349296%_)
                                      (let* ((_%formals349299%_
                                              _%$%g349282349288%_)
                                             (_%init349302%_
                                              _%$%g349283349290%_)
                                             (_%args349305%_
                                              _%$%g349284349292%_)
                                             (_%stable349308%_
                                              _%$%g349285349294%_)
                                             (_%edge349311%_
                                              _%$%g349286349296%_)
                                             (_%rules349314%_ _%rules348847%_)
                                             (_%operand349317%_
                                              _%operand348836%_)
                                             (_%call349320%_ _%call348837%_)
                                             (_%rules349324%_ _%rules349314%_))
                                        (gxc#__loop-index-invariants
                                         _%formals349299%_
                                         _%init349302%_
                                         _%args349305%_
                                         _%stable349308%_
                                         _%edge349311%_
                                         _%rules349324%_
                                         _%operand349317%_
                                         _%call349320%_)))
                                    _%copy?349191%_
                                    _%lower348838%_)
                                   '#f)))
                         (if _%$e349341%_
                             _%$e349341%_
                             (if _%related349275%_
                                 (_%lower348838%_
                                  _%expr348828%_
                                  _%facts349277%_)
                                 '#f)))
                       '#f))))
              (_%__kont354522354523%_ (lambda () '#f)))
          (let ((_%__match354605354606%_
                 (lambda (_%$%e348867348943%_
                          _%$%hd348868348946%_
                          _%$%tl348869348948%_
                          _%$%e348870348951%_
                          _%$%hd348871348954%_
                          _%$%tl348872348956%_
                          _%$%e348873348959%_
                          _%$%hd348874348962%_
                          _%$%tl348875348964%_
                          _%$%e348876348967%_
                          _%$%hd348877348970%_
                          _%$%tl348878348972%_
                          _%$%e348879348975%_
                          _%$%hd348880348978%_
                          _%$%tl348881348980%_
                          _%$%e348882348983%_
                          _%$%hd348883348986%_
                          _%$%tl348884348988%_
                          _%$%e348885348991%_
                          _%$%hd348886348994%_
                          _%$%tl348887348996%_
                          _%$%e348888348999%_
                          _%$%hd348889349002%_
                          _%$%tl348890349004%_
                          _%$%e348891349007%_
                          _%$%hd348892349010%_
                          _%$%tl348893349012%_
                          _%$%e348894349015%_
                          _%$%hd348895349018%_
                          _%$%tl348896349020%_
                          _%__splice354518354519%_
                          _%$%target348897349023%_
                          _%$%tl348899349025%_)
                   (letrec ((_%$%loop348900349028%_
                             (lambda (_%$%hd348898349031%_
                                      _%$%formal348904349033%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd348898349031%_))
                                   (let ((_%$%e348901349035%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd348898349031%_))))
                                     (let ((_%$%lp-tl348903349040%_
                                            (##cdr _%$%e348901349035%_))
                                           (_%$%lp-hd348902349038%_
                                            (##car _%$%e348901349035%_)))
                                       (let ((__tmp355267
                                              (cons _%$%lp-hd348902349038%_
                                                    _%$%formal348904349033%_)))
                                         (declare (not safe))
                                         (_%$%loop348900349028%_
                                          _%$%lp-tl348903349040%_
                                          __tmp355267))))
                                   (let ((_%$%formal348905349043%_
                                          (reverse _%$%formal348904349033%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348896349020%_))
                                         (let ((_%$%e348906349045%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348896349020%_))))
                                           (let ((_%$%tl348908349050%_
                                                  (##cdr _%$%e348906349045%_))
                                                 (_%$%hd348907349048%_
                                                  (##car _%$%e348906349045%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl348908349050%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348890349004%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348881348980%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl348878348972%_))
                                                             (let ((_%$%e348909349053%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl348878348972%_))))
                       (let ((_%$%tl348911349058%_ (##cdr _%$%e348909349053%_))
                             (_%$%hd348910349056%_
                              (##car _%$%e348909349053%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd348910349056%_))
                             (let ((_%$%e348912349061%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd348910349056%_))))
                               (let ((_%$%tl348914349066%_
                                      (##cdr _%$%e348912349061%_))
                                     (_%$%hd348913349064%_
                                      (##car _%$%e348912349061%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd348913349064%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd348913349064%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl348914349066%_))
                                             (let ((_%$%e348915349069%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl348914349066%_))))
                                               (let ((_%$%tl348917349074%_
                                                      (##cdr _%$%e348915349069%_))
                                                     (_%$%hd348916349072%_
                                                      (##car _%$%e348915349069%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348917349074%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348911349058%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl348872348956%_))
                                                             (let ((_%__splice354520354521%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl348872348956%_
                               '0))))
                       (let ((_%$%tl348920349079%_
                              (##vector-ref _%__splice354520354521%_ '1))
                             (_%$%target348918349077%_
                              (##vector-ref _%__splice354520354521%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl348920349079%_))
                             (letrec ((_%$%loop348921349082%_
                                       (lambda (_%$%hd348919349085%_
                                                _%$%init348925349087%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd348919349085%_))
                                             (let ((_%$%e348922349089%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd348919349085%_))))
                                               (let ((_%$%lp-tl348924349094%_
                                                      (##cdr _%$%e348922349089%_))
                                                     (_%$%lp-hd348923349092%_
                                                      (##car _%$%e348922349089%_)))
                                                 (let ((__tmp355268
                                                        (cons _%$%lp-hd348923349092%_
                                                              _%$%init348925349087%_)))
                                                   (declare (not safe))
                                                   (_%$%loop348921349082%_
                                                    _%$%lp-tl348924349094%_
                                                    __tmp355268))))
                                             (let ((_%$%init348926349097%_
                                                    (reverse _%$%init348925349087%_)))
                                               (let ((_%$%g348862349099%_
                                                      _%$%init348926349097%_)
                                                     (_%$%g348863349100%_
                                                      _%$%hd348916349072%_)
                                                     (_%$%g348864349101%_
                                                      _%$%hd348907349048%_)
                                                     (_%$%g348865349102%_
                                                      _%$%formal348905349043%_)
                                                     (_%$%g348866349103%_
                                                      _%$%hd348886348994%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g348866349103%_
                                                             _%$%g348863349100%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g348866349103%_))
                      '#f
                      (and (##fx= (length (let ((__tmp355269
                                                 (lambda (_%$%g349151349154%_
                                                          _%$%g349152349156%_)
                                                   (cons _%$%g349151349154%_
                                                         _%$%g349152349156%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp355269
                                             '()
                                             _%$%g348865349102%_)))
                                  (length (let ((__tmp355270
                                                 (lambda (_%$%g349158349161%_
                                                          _%$%g349159349163%_)
                                                   (cons _%$%g349158349161%_
                                                         _%$%g349159349163%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp355270
                                             '()
                                             _%$%g348862349099%_))))
                           (not (let ((__tmp355271
                                       (let ((__tmp355272
                                              (lambda (_%$%g349165349168%_
                                                       _%$%g349166349170%_)
                                                (cons _%$%g349165349168%_
                                                      _%$%g349166349170%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp355272
                                          '()
                                          _%$%g348865349102%_))))
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   __tmp355271))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354516354517%_
                                                      _%$%g348862349099%_
                                                      _%$%g348863349100%_
                                                      _%$%g348864349101%_
                                                      _%$%g348865349102%_
                                                      _%$%g348866349103%_)
                                                     (_%__kont354522354523%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop348921349082%_
                                  _%$%target348918349077%_
                                  '())))
                             (_%__kont354522354523%_))))
                     (_%__kont354522354523%_))
                 (_%__kont354522354523%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354522354523%_))))
                                             (_%__kont354522354523%_))
                                         (_%__kont354522354523%_))
                                     (_%__kont354522354523%_))))
                             (_%__kont354522354523%_))))
                     (_%__kont354522354523%_))
                 (_%__kont354522354523%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354522354523%_))
                                                 (_%__kont354522354523%_))))
                                         (_%__kont354522354523%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop348900349028%_
                        _%$%target348897349023%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354514354515%_))
                (let ((_%$%e348867348943%_
                       (let () (##fast-call gx#stx-e _%__stx354514354515%_))))
                  (let ((_%$%tl348869348948%_ (##cdr _%$%e348867348943%_))
                        (_%$%hd348868348946%_ (##car _%$%e348867348943%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd348868348946%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd348868348946%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl348869348948%_))
                                (let ((_%$%e348870348951%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl348869348948%_))))
                                  (let ((_%$%tl348872348956%_
                                         (##cdr _%$%e348870348951%_))
                                        (_%$%hd348871348954%_
                                         (##car _%$%e348870348951%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd348871348954%_))
                                        (let ((_%$%e348873348959%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd348871348954%_))))
                                          (let ((_%$%tl348875348964%_
                                                 (##cdr _%$%e348873348959%_))
                                                (_%$%hd348874348962%_
                                                 (##car _%$%e348873348959%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd348874348962%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd348874348962%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl348875348964%_))
                                                        (let ((_%$%e348876348967%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl348875348964%_))))
                  (let ((_%$%tl348878348972%_ (##cdr _%$%e348876348967%_))
                        (_%$%hd348877348970%_ (##car _%$%e348876348967%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd348877348970%_))
                        (let ((_%$%e348879348975%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd348877348970%_))))
                          (let ((_%$%tl348881348980%_
                                 (##cdr _%$%e348879348975%_))
                                (_%$%hd348880348978%_
                                 (##car _%$%e348879348975%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd348880348978%_))
                                (let ((_%$%e348882348983%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd348880348978%_))))
                                  (let ((_%$%tl348884348988%_
                                         (##cdr _%$%e348882348983%_))
                                        (_%$%hd348883348986%_
                                         (##car _%$%e348882348983%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd348883348986%_))
                                        (let ((_%$%e348885348991%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd348883348986%_))))
                                          (let ((_%$%tl348887348996%_
                                                 (##cdr _%$%e348885348991%_))
                                                (_%$%hd348886348994%_
                                                 (##car _%$%e348885348991%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl348887348996%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl348884348988%_))
                                                    (let ((_%$%e348888348999%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl348884348988%_))))
                                                      (let ((_%$%tl348890349004%_
                                                             (##cdr _%$%e348888348999%_))
                                                            (_%$%hd348889349002%_
                                                             (##car _%$%e348888348999%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd348889349002%_))
                                                            (let ((_%$%e348891349007%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd348889349002%_))))
                      (let ((_%$%tl348893349012%_ (##cdr _%$%e348891349007%_))
                            (_%$%hd348892349010%_ (##car _%$%e348891349007%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd348892349010%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd348892349010%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl348893349012%_))
                                    (let ((_%$%e348894349015%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl348893349012%_))))
                                      (let ((_%$%tl348896349020%_
                                             (##cdr _%$%e348894349015%_))
                                            (_%$%hd348895349018%_
                                             (##car _%$%e348894349015%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd348895349018%_))
                                            (let ((_%__splice354518354519%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd348895349018%_
                                                      '0))))
                                              (let ((_%$%tl348899349025%_
                                                     (##vector-ref
                                                      _%__splice354518354519%_
                                                      '1))
                                                    (_%$%target348897349023%_
                                                     (##vector-ref
                                                      _%__splice354518354519%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl348899349025%_))
                                                    (_%__match354605354606%_
                                                     _%$%e348867348943%_
                                                     _%$%hd348868348946%_
                                                     _%$%tl348869348948%_
                                                     _%$%e348870348951%_
                                                     _%$%hd348871348954%_
                                                     _%$%tl348872348956%_
                                                     _%$%e348873348959%_
                                                     _%$%hd348874348962%_
                                                     _%$%tl348875348964%_
                                                     _%$%e348876348967%_
                                                     _%$%hd348877348970%_
                                                     _%$%tl348878348972%_
                                                     _%$%e348879348975%_
                                                     _%$%hd348880348978%_
                                                     _%$%tl348881348980%_
                                                     _%$%e348882348983%_
                                                     _%$%hd348883348986%_
                                                     _%$%tl348884348988%_
                                                     _%$%e348885348991%_
                                                     _%$%hd348886348994%_
                                                     _%$%tl348887348996%_
                                                     _%$%e348888348999%_
                                                     _%$%hd348889349002%_
                                                     _%$%tl348890349004%_
                                                     _%$%e348891349007%_
                                                     _%$%hd348892349010%_
                                                     _%$%tl348893349012%_
                                                     _%$%e348894349015%_
                                                     _%$%hd348895349018%_
                                                     _%$%tl348896349020%_
                                                     _%__splice354518354519%_
                                                     _%$%target348897349023%_
                                                     _%$%tl348899349025%_)
                                                    (_%__kont354522354523%_))))
                                            (_%__kont354522354523%_))))
                                    (_%__kont354522354523%_))
                                (_%__kont354522354523%_))
                            (_%__kont354522354523%_))))
                    (_%__kont354522354523%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354522354523%_))
                                                (_%__kont354522354523%_))))
                                        (_%__kont354522354523%_))))
                                (_%__kont354522354523%_))))
                        (_%__kont354522354523%_))))
                (_%__kont354522354523%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354522354523%_))
                                                (_%__kont354522354523%_))))
                                        (_%__kont354522354523%_))))
                                (_%__kont354522354523%_))
                            (_%__kont354522354523%_))
                        (_%__kont354522354523%_))))
                (_%__kont354522354523%_)))))))
  (define gxc#peel-proof-loop
    (lambda (_%expr348797%_
             _%entry-facts348798%_
             _%transfer348799%_
             _%split348800%_
             _%join348801%_
             _%after-args348802%_
             _%improve348803%_
             _%rules348804%_
             _%operand348805%_
             _%call348806%_
             _%lower348807%_)
      (let ((_%rules348816%_
             (let ((_g355043_ _%rules348804%_))
               (if (##structure-direct-instance-of? _g355043_ 'HashTable::t)
                   _g355043_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g355043_))))))
        (gxc#__peel-proof-loop
         _%expr348797%_
         _%entry-facts348798%_
         _%transfer348799%_
         _%split348800%_
         _%join348801%_
         _%after-args348802%_
         _%improve348803%_
         _%rules348816%_
         _%operand348805%_
         _%call348806%_
         _%lower348807%_))))
  (define gxc#::spine-builder::t
    (let ((__tmp355273 (list gxc#::false::t)))
      (##fast-call
       make-class-type
       'gxc#::spine-builder::t
       '::spine-builder
       __tmp355273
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
    (lambda (_%@@keywords348713%_
             _%$%loop348701348714%_
             _%$%acc348702348716%_
             _%$%position348703348718%_
             _%$%arity348704348720%_
             _%$%seed348705348722%_
             _%$%family348706348724%_
             _%$%element-type348707348726%_
             _%$%helpers348708348728%_
             _%$%protected348709348730%_
             _%$%result348710348732%_)
      (let* ((_%loop348735%_
              (if (eq? _%$%loop348701348714%_ absent-value)
                  '#f
                  _%$%loop348701348714%_))
             (_%acc348737%_
              (if (eq? _%$%acc348702348716%_ absent-value)
                  '#f
                  _%$%acc348702348716%_))
             (_%position348739%_
              (if (eq? _%$%position348703348718%_ absent-value)
                  '#f
                  _%$%position348703348718%_))
             (_%arity348741%_
              (if (eq? _%$%arity348704348720%_ absent-value)
                  '#f
                  _%$%arity348704348720%_))
             (_%seed348743%_
              (if (eq? _%$%seed348705348722%_ absent-value)
                  '#f
                  _%$%seed348705348722%_))
             (_%family348745%_
              (if (eq? _%$%family348706348724%_ absent-value)
                  '#f
                  _%$%family348706348724%_))
             (_%element-type348747%_
              (if (eq? _%$%element-type348707348726%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type348707348726%_))
             (_%helpers348749%_
              (if (eq? _%$%helpers348708348728%_ absent-value)
                  '()
                  _%$%helpers348708348728%_))
             (_%protected348751%_
              (if (eq? _%$%protected348709348730%_ absent-value)
                  '()
                  _%$%protected348709348730%_))
             (_%result348753%_
              (if (eq? _%$%result348710348732%_ absent-value)
                  '#f
                  _%$%result348710348732%_))
             (_%element-type348772%_ _%element-type348747%_))
        (##structure
         gxc#::spine-builder::t
         _%loop348735%_
         _%acc348737%_
         _%position348739%_
         _%arity348741%_
         _%seed348743%_
         _%family348745%_
         _%element-type348772%_
         _%helpers348749%_
         _%protected348751%_
         _%result348753%_))))
  (define gxc#__make-::spine-builder__@
    (letrec ((_g355284_
              (lambda (_g355285_
                       #!optional
                       (_g355287_ '#!missing-argument)
                       #!rest
                       _g355286_)
                (if (##vector? _g355285_)
                    (let _g355288_ ((_g355290_ _g355287_) (_g355291_ #f))
                      (cond ((##not (##pair? _g355290_))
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
                                      _g355287_))
                            ((##keyword? (##car _g355290_))
                             (let _g355289_ ((_g355290_ _g355290_)
                                             (_g355274_ absent-value)
                                             (_g355275_ absent-value)
                                             (_g355276_ absent-value)
                                             (_g355277_ absent-value)
                                             (_g355278_ absent-value)
                                             (_g355279_ absent-value)
                                             (_g355280_ absent-value)
                                             (_g355281_ absent-value)
                                             (_g355282_ absent-value)
                                             (_g355283_ absent-value))
                               (if (##pair? _g355290_)
                                   (let ((_g355292_ (##car _g355290_))
                                         (_g355293_ (##cdr _g355290_)))
                                     (cond ((##not (##pair? _g355293_))
                                            (##apply keyword-dispatch
                                                     _g355285_
                                                     _g355284_
                                                     _g355287_))
                                           ((and (##eq? _g355292_ 'loop:)
                                                 (##eq? _g355274_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             (##car _g355293_)
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'acc:)
                                                 (##eq? _g355275_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             (##car _g355293_)
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'position:)
                                                 (##eq? _g355276_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             (##car _g355293_)
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'arity:)
                                                 (##eq? _g355277_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             (##car _g355293_)
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'seed:)
                                                 (##eq? _g355278_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             (##car _g355293_)
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'family:)
                                                 (##eq? _g355279_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             (##car _g355293_)
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_
                                                        'element-type:)
                                                 (##eq? _g355280_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             (##car _g355293_)
                                             _g355281_
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'helpers:)
                                                 (##eq? _g355281_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             (##car _g355293_)
                                             _g355282_
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'protected:)
                                                 (##eq? _g355282_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             (##car _g355293_)
                                             _g355283_))
                                           ((and (##eq? _g355292_ 'result:)
                                                 (##eq? _g355283_
                                                        absent-value))
                                            (_g355289_
                                             (##cdr _g355293_)
                                             _g355274_
                                             _g355275_
                                             _g355276_
                                             _g355277_
                                             _g355278_
                                             _g355279_
                                             _g355280_
                                             _g355281_
                                             _g355282_
                                             (##car _g355293_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355285_
                                                     _g355284_
                                                     _g355287_))))
                                   (if _g355291_
                                       (begin
                                         (##set-cdr! _g355291_ '())
                                         (##apply gxc#__make-::spine-builder__%
                                                  #f
                                                  _g355274_
                                                  _g355275_
                                                  _g355276_
                                                  _g355277_
                                                  _g355278_
                                                  _g355279_
                                                  _g355280_
                                                  _g355281_
                                                  _g355282_
                                                  _g355283_
                                                  _g355287_))
                                       (gxc#__make-::spine-builder__%
                                        #f
                                        _g355274_
                                        _g355275_
                                        _g355276_
                                        _g355277_
                                        _g355278_
                                        _g355279_
                                        _g355280_
                                        _g355281_
                                        _g355282_
                                        _g355283_)))))
                            ((or (##eq? (##car _g355290_) '#!key)
                                 (##eq? (##car _g355290_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355285_
                                      _g355284_
                                      _g355287_))
                            (else (_g355288_ (##cdr _g355290_) _g355290_))))
                    (##apply gxc#__make-::spine-builder__%
                             _g355285_
                             (symbolic-table-ref _g355285_ 'loop: absent-value)
                             (symbolic-table-ref _g355285_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g355285_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g355285_
                              'result:
                              absent-value)
                             (if (##eq? _g355287_ '#!missing-argument)
                                 _g355286_
                                 (##cons _g355287_ _g355286_)))))))
      _g355284_))
  (define gxc#__make-::spine-builder
    (lambda _%$%args348711348794%_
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
       _%$%args348711348794%_)))
  (define gxc#make-::spine-builder__%
    (lambda (_%@@keywords348604%_
             _%$%loop348592348605%_
             _%$%acc348593348607%_
             _%$%position348594348609%_
             _%$%arity348595348611%_
             _%$%seed348596348613%_
             _%$%family348597348615%_
             _%$%element-type348598348617%_
             _%$%helpers348599348619%_
             _%$%protected348600348621%_
             _%$%result348601348623%_)
      (let* ((_%loop348626%_
              (if (eq? _%$%loop348592348605%_ absent-value)
                  '#f
                  _%$%loop348592348605%_))
             (_%acc348629%_
              (if (eq? _%$%acc348593348607%_ absent-value)
                  '#f
                  _%$%acc348593348607%_))
             (_%position348632%_
              (if (eq? _%$%position348594348609%_ absent-value)
                  '#f
                  _%$%position348594348609%_))
             (_%arity348635%_
              (if (eq? _%$%arity348595348611%_ absent-value)
                  '#f
                  _%$%arity348595348611%_))
             (_%seed348638%_
              (if (eq? _%$%seed348596348613%_ absent-value)
                  '#f
                  _%$%seed348596348613%_))
             (_%family348641%_
              (if (eq? _%$%family348597348615%_ absent-value)
                  '#f
                  _%$%family348597348615%_))
             (_%element-type348644%_
              (if (eq? _%$%element-type348598348617%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type348598348617%_))
             (_%helpers348646%_
              (if (eq? _%$%helpers348599348619%_ absent-value)
                  '()
                  _%$%helpers348599348619%_))
             (_%protected348649%_
              (if (eq? _%$%protected348600348621%_ absent-value)
                  '()
                  _%$%protected348600348621%_))
             (_%result348652%_
              (if (eq? _%$%result348601348623%_ absent-value)
                  '#f
                  _%$%result348601348623%_))
             (_%element-type348675%_
              (let ((_%val348672%_ _%element-type348644%_))
                (if (procedure? _%val348672%_)
                    _%val348672%_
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
                         _%val348672%_))
                      '#!void)))))
        (gxc#__make-::spine-builder__%
         '#f
         _%loop348626%_
         _%acc348629%_
         _%position348632%_
         _%arity348635%_
         _%seed348638%_
         _%family348641%_
         _%element-type348675%_
         _%helpers348646%_
         _%protected348649%_
         _%result348652%_))))
  (define gxc#make-::spine-builder__@
    (letrec ((_g355304_
              (lambda (_g355305_
                       #!optional
                       (_g355307_ '#!missing-argument)
                       #!rest
                       _g355306_)
                (if (##vector? _g355305_)
                    (let _g355308_ ((_g355310_ _g355307_) (_g355311_ #f))
                      (cond ((##not (##pair? _g355310_))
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
                                      _g355307_))
                            ((##keyword? (##car _g355310_))
                             (let _g355309_ ((_g355310_ _g355310_)
                                             (_g355294_ absent-value)
                                             (_g355295_ absent-value)
                                             (_g355296_ absent-value)
                                             (_g355297_ absent-value)
                                             (_g355298_ absent-value)
                                             (_g355299_ absent-value)
                                             (_g355300_ absent-value)
                                             (_g355301_ absent-value)
                                             (_g355302_ absent-value)
                                             (_g355303_ absent-value))
                               (if (##pair? _g355310_)
                                   (let ((_g355312_ (##car _g355310_))
                                         (_g355313_ (##cdr _g355310_)))
                                     (cond ((##not (##pair? _g355313_))
                                            (##apply keyword-dispatch
                                                     _g355305_
                                                     _g355304_
                                                     _g355307_))
                                           ((and (##eq? _g355312_ 'loop:)
                                                 (##eq? _g355294_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             (##car _g355313_)
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'acc:)
                                                 (##eq? _g355295_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             (##car _g355313_)
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'position:)
                                                 (##eq? _g355296_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             (##car _g355313_)
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'arity:)
                                                 (##eq? _g355297_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             (##car _g355313_)
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'seed:)
                                                 (##eq? _g355298_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             (##car _g355313_)
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'family:)
                                                 (##eq? _g355299_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             (##car _g355313_)
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_
                                                        'element-type:)
                                                 (##eq? _g355300_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             (##car _g355313_)
                                             _g355301_
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'helpers:)
                                                 (##eq? _g355301_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             (##car _g355313_)
                                             _g355302_
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'protected:)
                                                 (##eq? _g355302_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             (##car _g355313_)
                                             _g355303_))
                                           ((and (##eq? _g355312_ 'result:)
                                                 (##eq? _g355303_
                                                        absent-value))
                                            (_g355309_
                                             (##cdr _g355313_)
                                             _g355294_
                                             _g355295_
                                             _g355296_
                                             _g355297_
                                             _g355298_
                                             _g355299_
                                             _g355300_
                                             _g355301_
                                             _g355302_
                                             (##car _g355313_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g355305_
                                                     _g355304_
                                                     _g355307_))))
                                   (if _g355311_
                                       (begin
                                         (##set-cdr! _g355311_ '())
                                         (##apply gxc#make-::spine-builder__%
                                                  #f
                                                  _g355294_
                                                  _g355295_
                                                  _g355296_
                                                  _g355297_
                                                  _g355298_
                                                  _g355299_
                                                  _g355300_
                                                  _g355301_
                                                  _g355302_
                                                  _g355303_
                                                  _g355307_))
                                       (gxc#make-::spine-builder__%
                                        #f
                                        _g355294_
                                        _g355295_
                                        _g355296_
                                        _g355297_
                                        _g355298_
                                        _g355299_
                                        _g355300_
                                        _g355301_
                                        _g355302_
                                        _g355303_)))))
                            ((or (##eq? (##car _g355310_) '#!key)
                                 (##eq? (##car _g355310_) '#!rest))
                             (##apply keyword-dispatch
                                      _g355305_
                                      _g355304_
                                      _g355307_))
                            (else (_g355308_ (##cdr _g355310_) _g355310_))))
                    (##apply gxc#make-::spine-builder__%
                             _g355305_
                             (symbolic-table-ref _g355305_ 'loop: absent-value)
                             (symbolic-table-ref _g355305_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g355305_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g355305_
                              'result:
                              absent-value)
                             (if (##eq? _g355307_ '#!missing-argument)
                                 _g355306_
                                 (##cons _g355307_ _g355306_)))))))
      _g355304_))
  (define gxc#make-::spine-builder
    (lambda _%$%args348602348697%_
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
       _%$%args348602348697%_)))
  (define gxc#__::spine-builder-element-type-set!
    (lambda (_%$obj348566%_ _%element-type348567%_)
      (let* ((_%$obj348576%_ _%$obj348566%_)
             (_%element-type348581%_ _%element-type348567%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj348576%_
         'element-type
         _%element-type348581%_))))
  (define gxc#::spine-builder-element-type-set!
    (lambda (_%$obj348533%_ _%element-type348535%_)
      (let* ((_%$obj348548%_
              (let ((_%val348545%_ _%$obj348533%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::spine-builder::t
                       _%val348545%_))
                    _%val348545%_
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
                         _%val348545%_))
                      '#!void))))
             (_%element-type348556%_
              (let ((_%val348553%_ _%element-type348535%_))
                (if (procedure? _%val348553%_)
                    _%val348553%_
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
                         _%val348553%_))
                      '#!void)))))
        (gxc#__::spine-builder-element-type-set!
         _%$obj348548%_
         _%element-type348556%_))))
  (define gxc#::spine-builder-bind-methods!
    (let ((__tmp355314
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
      (##fast-call make-atomic-promise __tmp355314)))
  (define gxc#__spine-independent?
    (lambda (_%self348510%_ _%expr348511%_)
      (let ((_%self348520%_ _%self348510%_))
        (not (let ((__tmp355315
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self348520%_
                       'protected))))
               (##fast-call
                gxc#apply-find-var-refs__%
                '#f
                __tmp355315
                _%expr348511%_))))))
  (define gxc#spine-independent?
    (lambda (_%self348488%_ _%expr348489%_)
      (let ((_%self348498%_ _%self348488%_))
        (gxc#__spine-independent? _%self348498%_ _%expr348489%_))))
  (define gxc#__spine-builder-let%
    (lambda (_%self348142%_ _%stx348143%_)
      (let ((_%self348152%_ _%self348142%_))
        (letrec ((_%register!348164%_
                  (lambda (_%id348337%_ _%expr348338%_)
                    (let* ((_%__stx354608354609%_ _%expr348338%_)
                           (_%$%g348342348368%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354608354609%_)))))
                      (let ((_%__kont354610354611%_
                             (lambda (_%$%g348344348472%_)
                               (let ()
                                 (declare (not safe))
                                 (_%register!348164%_
                                  _%id348337%_
                                  _%$%g348344348472%_))))
                            (_%__kont354612354613%_
                             (lambda (_%$%g348354348423%_)
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%id348337%_))
                                   '#f
                                   (let* ((_%path348436%_
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-path-type)))
                                          (_%result348440%_
                                           (let ((__tmp355316
                                                  (lambda ()
                                                    (let ((__tmp355317
                                                           (lambda ()
                                                             (let ()
                                                               (##fast-call
                                                                gxc#compile-e__1
                                                                _%self348152%_
                                                                _%$%g348354348423%_)))))
                                                      (##fast-call
                                                       call-with-parameters__1
                                                       __tmp355317
                                                       gxc#current-compile-path-type
                                                       _%path348436%_)))))
                                             (##fast-call
                                              make-promise
                                              __tmp355316))))
                                     (let ((__tmp355318
                                            (cons (cons (let ()
                                                          (##fast-call
                                                           gxc#identifier-symbol
                                                           _%id348337%_))
                                                        _%result348440%_)
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self348152%_
                                                     'helpers)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self348152%_
                                        'helpers
                                        __tmp355318))
                                     (let ((__tmp355319
                                            (cons _%id348337%_
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self348152%_
                                                     'protected)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self348152%_
                                        'protected
                                        __tmp355319))
                                     '#t))))
                            (_%__kont354614354615%_
                             (lambda ()
                               (let* ((_%self348375%_ _%self348152%_)
                                      (_%expr348378%_ _%expr348338%_)
                                      (_%self348382%_ _%self348375%_))
                                 (gxc#__spine-independent?
                                  _%self348382%_
                                  _%expr348378%_)))))
                        (let ((_%__match354647354648%_
                               (lambda (_%$%e348355348399%_
                                        _%$%hd348356348402%_
                                        _%$%tl348357348404%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd348356348402%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl348357348404%_))
                                         (let ((_%$%e348358348407%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl348357348404%_))))
                                           (let ((_%$%tl348360348412%_
                                                  (##cdr _%$%e348358348407%_))
                                                 (_%$%hd348359348410%_
                                                  (##car _%$%e348358348407%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl348360348412%_))
                                                 (let ((_%$%e348361348415%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl348360348412%_))))
                                                   (let ((_%$%tl348363348420%_
                                                          (##cdr _%$%e348361348415%_))
                                                         (_%$%hd348362348418%_
                                                          (##car _%$%e348361348415%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl348363348420%_))
                                                         (_%__kont354612354613%_
                                                          _%$%hd348362348418%_)
                                                         (_%__kont354614354615%_))))
                                                 (_%__kont354614354615%_))))
                                         (_%__kont354614354615%_))
                                     (_%__kont354614354615%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354608354609%_))
                              (let ((_%$%e348345348448%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354608354609%_))))
                                (let ((_%$%tl348347348453%_
                                       (##cdr _%$%e348345348448%_))
                                      (_%$%hd348346348451%_
                                       (##car _%$%e348345348448%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd348346348451%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin-annotation
                                             _%$%hd348346348451%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348347348453%_))
                                              (let ((_%$%e348348348456%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348347348453%_))))
                                                (let ((_%$%tl348350348461%_
                                                       (##cdr _%$%e348348348456%_))
                                                      (_%$%hd348349348459%_
                                                       (##car _%$%e348348348456%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl348350348461%_))
                                                      (let ((_%$%e348351348464%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl348350348461%_))))
                                                        (let ((_%$%tl348353348469%_
                                                               (##cdr _%$%e348351348464%_))
                                                              (_%$%hd348352348467%_
                                                               (##car _%$%e348351348464%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl348353348469%_))
                      (_%__kont354610354611%_ _%$%hd348352348467%_)
                      (_%__kont354614354615%_))))
              (_%__kont354614354615%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont354614354615%_))
                                          (_%__match354647354648%_
                                           _%$%e348345348448%_
                                           _%$%hd348346348451%_
                                           _%$%tl348347348453%_))
                                      (_%__kont354614354615%_))))
                              (_%__kont354614354615%_))))))))
          (let* ((_%__stx354666354667%_ _%stx348143%_)
                 (_%$%g348167348205%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx354666354667%_)))))
            (let ((_%__kont354668354669%_
                   (lambda (_%$%g348169348289%_
                            _%$%g348170348290%_
                            _%$%g348171348291%_)
                     (if (let ((__tmp355320
                                (let ((__tmp355321
                                       (lambda (_%$%g348312348315%_
                                                _%$%g348313348317%_)
                                         (cons _%$%g348312348315%_
                                               _%$%g348313348317%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355321
                                   '()
                                   _%$%g348171348291%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp355320))
                         (if (let ((__tmp355324
                                    (let ((__tmp355325
                                           (lambda (_%$%g348319348322%_
                                                    _%$%g348320348324%_)
                                             (cons _%$%g348319348322%_
                                                   _%$%g348320348324%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp355325
                                       '()
                                       _%$%g348171348291%_)))
                                   (__tmp355322
                                    (let ((__tmp355323
                                           (lambda (_%$%g348326348329%_
                                                    _%$%g348327348331%_)
                                             (cons _%$%g348326348329%_
                                                   _%$%g348327348331%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp355323
                                       '()
                                       _%$%g348170348290%_))))
                               (##fast-call
                                andmap__1
                                _%register!348164%_
                                __tmp355324
                                __tmp355322))
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self348152%_
                                _%$%g348169348289%_))
                             '#f)
                         '#f)))
                  (_%__kont354672354673%_ (lambda () '#f)))
              (let ((_%__match354693354694%_
                     (lambda (_%$%e348172348217%_
                              _%$%hd348173348220%_
                              _%$%tl348174348222%_
                              _%$%e348175348225%_
                              _%$%hd348176348228%_
                              _%$%tl348177348230%_
                              _%__splice354670354671%_
                              _%$%target348178348233%_
                              _%$%tl348180348235%_)
                       (letrec ((_%$%loop348181348238%_
                                 (lambda (_%$%hd348179348241%_
                                          _%$%value348185348243%_
                                          _%$%id348186348244%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd348179348241%_))
                                       (let ((_%$%e348182348246%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd348179348241%_))))
                                         (let ((_%$%lp-tl348184348251%_
                                                (##cdr _%$%e348182348246%_))
                                               (_%$%lp-hd348183348249%_
                                                (##car _%$%e348182348246%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%lp-hd348183348249%_))
                                               (let ((_%$%e348189348254%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%lp-hd348183348249%_))))
                                                 (let ((_%$%tl348191348259%_
                                                        (##cdr _%$%e348189348254%_))
                                                       (_%$%hd348190348257%_
                                                        (##car _%$%e348189348254%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd348190348257%_))
                                                       (let ((_%$%e348192348262%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd348190348257%_))))
                 (let ((_%$%tl348194348267%_ (##cdr _%$%e348192348262%_))
                       (_%$%hd348193348265%_ (##car _%$%e348192348262%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl348194348267%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl348191348259%_))
                           (let ((_%$%e348195348270%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl348191348259%_))))
                             (let ((_%$%tl348197348275%_
                                    (##cdr _%$%e348195348270%_))
                                   (_%$%hd348196348273%_
                                    (##car _%$%e348195348270%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl348197348275%_))
                                   (let ((__tmp355327
                                          (cons _%$%hd348196348273%_
                                                _%$%value348185348243%_))
                                         (__tmp355326
                                          (cons _%$%hd348193348265%_
                                                _%$%id348186348244%_)))
                                     (declare (not safe))
                                     (_%$%loop348181348238%_
                                      _%$%lp-tl348184348251%_
                                      __tmp355327
                                      __tmp355326))
                                   (_%__kont354672354673%_))))
                           (_%__kont354672354673%_))
                       (_%__kont354672354673%_))))
               (_%__kont354672354673%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont354672354673%_))))
                                       (let ((_%$%id348188348279%_
                                              (reverse _%$%id348186348244%_))
                                             (_%$%value348187348278%_
                                              (reverse _%$%value348185348243%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl348177348230%_))
                                             (let ((_%$%e348198348281%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl348177348230%_))))
                                               (let ((_%$%tl348200348286%_
                                                      (##cdr _%$%e348198348281%_))
                                                     (_%$%hd348199348284%_
                                                      (##car _%$%e348198348281%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl348200348286%_))
                                                     (_%__kont354668354669%_
                                                      _%$%hd348199348284%_
                                                      _%$%value348187348278%_
                                                      _%$%id348188348279%_)
                                                     (_%__kont354672354673%_))))
                                             (_%__kont354672354673%_)))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop348181348238%_
                            _%$%target348178348233%_
                            '()
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx354666354667%_))
                    (let ((_%$%e348172348217%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx354666354667%_))))
                      (let ((_%$%tl348174348222%_ (##cdr _%$%e348172348217%_))
                            (_%$%hd348173348220%_ (##car _%$%e348172348217%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl348174348222%_))
                            (let ((_%$%e348175348225%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl348174348222%_))))
                              (let ((_%$%tl348177348230%_
                                     (##cdr _%$%e348175348225%_))
                                    (_%$%hd348176348228%_
                                     (##car _%$%e348175348225%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd348176348228%_))
                                    (let ((_%__splice354670354671%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd348176348228%_
                                              '0))))
                                      (let ((_%$%tl348180348235%_
                                             (##vector-ref
                                              _%__splice354670354671%_
                                              '1))
                                            (_%$%target348178348233%_
                                             (##vector-ref
                                              _%__splice354670354671%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl348180348235%_))
                                            (_%__match354693354694%_
                                             _%$%e348172348217%_
                                             _%$%hd348173348220%_
                                             _%$%tl348174348222%_
                                             _%$%e348175348225%_
                                             _%$%hd348176348228%_
                                             _%$%tl348177348230%_
                                             _%__splice354670354671%_
                                             _%$%target348178348233%_
                                             _%$%tl348180348235%_)
                                            (_%__kont354672354673%_))))
                                    (_%__kont354672354673%_))))
                            (_%__kont354672354673%_))))
                    (_%__kont354672354673%_)))))))))
  (define gxc#spine-builder-let%
    (lambda (_%self348120%_ _%stx348121%_)
      (let ((_%self348130%_ _%self348120%_))
        (gxc#__spine-builder-let% _%self348130%_ _%stx348121%_))))
  (define gxc#spine-builder-if%
    (lambda (_%self347984%_ _%stx347985%_)
      (letrec ((_%check347987%_
                (lambda (_%arm348113%_ _%path348114%_)
                  (let ((_%$e348116%_ (not _%path348114%_)))
                    (if _%$e348116%_
                        _%$e348116%_
                        (let ((__tmp355328
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self347984%_
                                    _%arm348113%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp355328
                           gxc#current-compile-path-type
                           _%path348114%_)))))))
        (let* ((_%$%g347989348010%_
                (lambda (_%$%g347990348007%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g347990348007%_))))
               (_%$%g347988348110%_
                (lambda (_%$%g347990348013%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g347990348013%_))
                      (let ((_%$%e347994348015%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g347990348013%_))))
                        (let ((_%$%hd347995348018%_
                               (##car _%$%e347994348015%_))
                              (_%$%tl347996348020%_
                               (##cdr _%$%e347994348015%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl347996348020%_))
                              (let ((_%$%e347997348023%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl347996348020%_))))
                                (let ((_%$%hd347998348026%_
                                       (##car _%$%e347997348023%_))
                                      (_%$%tl347999348028%_
                                       (##cdr _%$%e347997348023%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl347999348028%_))
                                      (let ((_%$%e348000348031%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl347999348028%_))))
                                        (let ((_%$%hd348001348034%_
                                               (##car _%$%e348000348031%_))
                                              (_%$%tl348002348036%_
                                               (##cdr _%$%e348000348031%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl348002348036%_))
                                              (let ((_%$%e348003348039%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl348002348036%_))))
                                                (let ((_%$%hd348004348042%_
                                                       (##car _%$%e348003348039%_))
                                                      (_%$%tl348005348044%_
                                                       (##cdr _%$%e348003348039%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl348005348044%_))
                                                      (if (let* ((_%self348068%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self347984%_)
                         (_%expr348071%_ _%$%hd347998348026%_)
                         (_%self348075%_ _%self348068%_))
                    (gxc#__spine-independent? _%self348075%_ _%expr348071%_))
                  (let ((_g355329_
                         (let* ((_%test348083%_ _%$%hd347998348026%_)
                                (_%path348086%_
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-path-type)))
                                (_%path348100%_
                                 (let ((_%val348090%_ _%path348086%_))
                                   (if (or (not _%val348090%_)
                                           (let ()
                                             (##fast-call
                                              list-of?__1
                                              true
                                              _%val348090%_)))
                                       _%val348090%_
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
                                            _%val348090%_))
                                         '#!void)))))
                           (##fast-call
                            gxc#__expression-flow-split
                            _%test348083%_
                            _%path348100%_))))
                    (begin
                      #!void
                      (let ((_%then348107%_ (##values-ref _g355329_ 0))
                            (_%else348108%_ (##values-ref _g355329_ 1)))
                        (if (let ()
                              (declare (not safe))
                              (_%check347987%_
                               _%$%hd348001348034%_
                               _%then348107%_))
                            (let ()
                              (declare (not safe))
                              (_%check347987%_
                               _%$%hd348004348042%_
                               _%else348108%_))
                            '#f))))
                  '#f)
              (let ()
                (declare (not safe))
                (_%$%g347989348010%_ _%$%g347990348013%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g347989348010%_
                                                 _%$%g347990348013%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g347989348010%_
                                         _%$%g347990348013%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g347989348010%_ _%$%g347990348013%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g347989348010%_ _%$%g347990348013%_))))))
          (declare (not safe))
          (_%$%g347988348110%_ _%stx347985%_)))))
  (define gxc#__spine-builder-ref%
    (lambda (_%self347913%_ _%stx347914%_)
      (let* ((_%self347923%_ _%self347913%_)
             (_%$%g347935347948%_
              (lambda (_%$%g347936347945%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g347936347945%_))))
             (_%$%g347934347981%_
              (lambda (_%$%g347936347951%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g347936347951%_))
                    (let ((_%$%e347938347953%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g347936347951%_))))
                      (let ((_%$%hd347939347956%_ (##car _%$%e347938347953%_))
                            (_%$%tl347940347958%_ (##cdr _%$%e347938347953%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl347940347958%_))
                            (let ((_%$%e347941347961%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl347940347958%_))))
                              (let ((_%$%hd347942347964%_
                                     (##car _%$%e347941347961%_))
                                    (_%$%tl347943347966%_
                                     (##cdr _%$%e347941347961%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl347943347966%_))
                                    (let ((__tmp355330
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self347923%_
                                              'acc))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       _%$%hd347942347964%_
                                       __tmp355330))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g347935347948%_
                                       _%$%g347936347951%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g347935347948%_ _%$%g347936347951%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g347935347948%_ _%$%g347936347951%_))))))
        (declare (not safe))
        (_%$%g347934347981%_ _%stx347914%_))))
  (define gxc#spine-builder-ref%
    (lambda (_%self347891%_ _%stx347892%_)
      (let ((_%self347901%_ _%self347891%_))
        (gxc#__spine-builder-ref% _%self347901%_ _%stx347892%_))))
  (define gxc#__spine-include!
    (lambda (_%self347864%_ _%type347865%_)
      (let* ((_%self347874%_ _%self347864%_)
             (_%prior347886%_
              (let ()
                (##fast-call unchecked-slot-ref _%self347874%_ 'result))))
        (if (##structure-instance-of? _%type347865%_ 'gxc#!application::t)
            (if (or (not _%prior347886%_)
                    (eq? (##structure-ref
                          _%prior347886%_
                          '2
                          gxc#!application::t
                          '#f)
                         (##unchecked-structure-ref
                          _%type347865%_
                          '2
                          '#f
                          '#f)))
                (begin
                  (let ((__tmp355331
                         (if _%prior347886%_
                             (let ((__tmp355334
                                    (##unchecked-structure-ref
                                     _%type347865%_
                                     '2
                                     '#f
                                     '#f))
                                   (__tmp355333
                                    (##unchecked-structure-ref
                                     _%type347865%_
                                     '3
                                     '#f
                                     '#f))
                                   (__tmp355332
                                    (map gxc#join-element-types
                                         (##structure-ref
                                          _%prior347886%_
                                          '4
                                          gxc#!application::t
                                          '#f)
                                         (##unchecked-structure-ref
                                          _%type347865%_
                                          '4
                                          '#f
                                          '#f))))
                               (##fast-call
                                gxc#application-type
                                __tmp355334
                                __tmp355333
                                __tmp355332))
                             _%type347865%_)))
                    (##fast-call
                     unchecked-slot-set!
                     _%self347874%_
                     'result
                     __tmp355331))
                  '#t)
                '#f)
            '#f))))
  (define gxc#spine-include!
    (lambda (_%self347842%_ _%type347843%_)
      (let ((_%self347852%_ _%self347842%_))
        (gxc#__spine-include! _%self347852%_ _%type347843%_))))
  (define gxc#__spine-builder-call%
    (lambda (_%self347162%_ _%stx347163%_)
      (let ((_%self347172%_ _%self347162%_))
        (letrec ((_%extension347184%_
                  (lambda (_%expr347644%_)
                    (let* ((_%__stx354696354697%_ _%expr347644%_)
                           (_%$%g347648347682%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354696354697%_)))))
                      (let ((_%__kont354698354699%_
                             (lambda (_%$%g347650347828%_)
                               (if (let ((__tmp355335
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self347172%_
                                             'acc))))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g347650347828%_
                                      __tmp355335))
                                   (let ((__tmp355336
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self347172%_
                                             'seed))))
                                     (##fast-call
                                      gxc#apply-basic-expression-type
                                      __tmp355336))
                                   '#f)))
                            (_%__kont354700354701%_
                             (lambda (_%$%g347657347742%_
                                      _%$%g347658347743%_
                                      _%$%g347659347744%_)
                               (let ((_%$%_347766347768%_
                                      (not (let ((__tmp355337
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self347172%_
                                                     'loop))))
                                             (##fast-call
                                              gxc#compile-free-identifier=?
                                              _%$%g347659347744%_
                                              __tmp355337)))))
                                 (if _%$%_347766347768%_
                                     (let* ((_%_347770%_ _%$%_347766347768%_)
                                            (_%$%_347771347790%_
                                             (let* ((_%self347773%_
                                                     _%self347172%_)
                                                    (_%expr347776%_
                                                     _%$%g347658347743%_)
                                                    (_%self347780%_
                                                     _%self347773%_))
                                               (gxc#__spine-independent?
                                                _%self347780%_
                                                _%expr347776%_))))
                                       (if _%$%_347771347790%_
                                           (let* ((_%_347792%_
                                                   _%$%_347771347790%_)
                                                  (_%$%tail347793347795%_
                                                   _%$%g347657347742%_))
                                             (if _%$%tail347793347795%_
                                                 (let* ((_%tail347797%_
                                                         _%$%tail347793347795%_)
                                                        (_%$%rest347798347800%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%extension347184%_
                                                            _%tail347797%_))))
                                                   (if _%$%rest347798347800%_
                                                       (let ((_%rest347802%_
                                                              _%$%rest347798347800%_))
                                                         (let ((__tmp355340
                                                                (cons _%$%g347658347743%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%tail347797%_ '())))
                       (__tmp355338
                        (lambda (_%field347805%_)
                          (if (eq? _%field347805%_ _%tail347797%_)
                              _%rest347802%_
                              (let ((__tmp355339
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self347172%_
                                        'element-type))))
                                (declare (not safe))
                                (__tmp355339 _%field347805%_))))))
                   (##fast-call
                    gxc#fresh-product-type__%
                    _%$%g347659347744%_
                    __tmp355340
                    __tmp355338)))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f))))
                            (_%__kont354702354703%_ (lambda () '#f)))
                        (let ((_%__match354729354730%_
                               (lambda (_%$%e347660347694%_
                                        _%$%hd347661347697%_
                                        _%$%tl347662347699%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd347661347697%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347662347699%_))
                                         (let ((_%$%e347663347702%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347662347699%_))))
                                           (let ((_%$%tl347665347707%_
                                                  (##cdr _%$%e347663347702%_))
                                                 (_%$%hd347664347705%_
                                                  (##car _%$%e347663347702%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd347664347705%_))
                                                 (let ((_%$%e347666347710%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd347664347705%_))))
                                                   (let ((_%$%tl347668347715%_
                                                          (##cdr _%$%e347666347710%_))
                                                         (_%$%hd347667347713%_
                                                          (##car _%$%e347666347710%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd347667347713%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd347667347713%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl347668347715%_))
                         (let ((_%$%e347669347718%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl347668347715%_))))
                           (let ((_%$%tl347671347723%_
                                  (##cdr _%$%e347669347718%_))
                                 (_%$%hd347670347721%_
                                  (##car _%$%e347669347718%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl347671347723%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl347665347707%_))
                                     (let ((_%$%e347672347726%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl347665347707%_))))
                                       (let ((_%$%tl347674347731%_
                                              (##cdr _%$%e347672347726%_))
                                             (_%$%hd347673347729%_
                                              (##car _%$%e347672347726%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl347674347731%_))
                                             (let ((_%$%e347675347734%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl347674347731%_))))
                                               (let ((_%$%tl347677347739%_
                                                      (##cdr _%$%e347675347734%_))
                                                     (_%$%hd347676347737%_
                                                      (##car _%$%e347675347734%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347677347739%_))
                                                     (_%__kont354700354701%_
                                                      _%$%hd347676347737%_
                                                      _%$%hd347673347729%_
                                                      _%$%hd347670347721%_)
                                                     (_%__kont354702354703%_))))
                                             (_%__kont354702354703%_))))
                                     (_%__kont354702354703%_))
                                 (_%__kont354702354703%_))))
                         (_%__kont354702354703%_))
                     (_%__kont354702354703%_))
                 (_%__kont354702354703%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont354702354703%_))))
                                         (_%__kont354702354703%_))
                                     (_%__kont354702354703%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354696354697%_))
                              (let ((_%$%e347651347812%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354696354697%_))))
                                (let ((_%$%tl347653347817%_
                                       (##cdr _%$%e347651347812%_))
                                      (_%$%hd347652347815%_
                                       (##car _%$%e347651347812%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd347652347815%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd347652347815%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347653347817%_))
                                              (let ((_%$%e347654347820%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347653347817%_))))
                                                (let ((_%$%tl347656347825%_
                                                       (##cdr _%$%e347654347820%_))
                                                      (_%$%hd347655347823%_
                                                       (##car _%$%e347654347820%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347656347825%_))
                                                      (_%__kont354698354699%_
                                                       _%$%hd347655347823%_)
                                                      (_%__kont354702354703%_))))
                                              (_%__kont354702354703%_))
                                          (_%__match354729354730%_
                                           _%$%e347651347812%_
                                           _%$%hd347652347815%_
                                           _%$%tl347653347817%_))
                                      (_%__kont354702354703%_))))
                              (_%__kont354702354703%_)))))))
                 (_%step?347185%_
                  (lambda (_%arg347487%_)
                    (let* ((_%__stx354772354773%_ _%arg347487%_)
                           (_%$%g347491347516%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx354772354773%_)))))
                      (let ((_%__kont354774354775%_
                             (lambda ()
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self347172%_
                                  _%arg347487%_))))
                            (_%__kont354776354777%_
                             (lambda (_%$%g347499347603%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self347172%_
                                  _%arg347487%_))))
                            (_%__kont354778354779%_
                             (lambda ()
                               (let ((_%$%product347522347524%_
                                      (let ()
                                        (declare (not safe))
                                        (_%extension347184%_ _%arg347487%_))))
                                 (if _%$%product347522347524%_
                                     (let* ((_%product347526%_
                                             _%$%product347522347524%_)
                                            (_%$%family347527347537%_
                                             (let ((_%$e347529%_
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self347172%_
                                                       'family))))
                                               (if _%$e347529%_
                                                   _%$e347529%_
                                                   (let ((_%$%rule347531347533%_
                                                          (let ((__tmp355341
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##structure-ref
                          _%product347526%_
                          '2
                          gxc#!application::t
                          '#f)))
                    (##fast-call
                     gxc#structural-rule
                     __tmp355341
                     'spine-extension))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$%rule347531347533%_
                                                         (let ((_%rule347535%_
                                                                _%$%rule347531347533%_))
                                                           (car _%rule347535%_))
                                                         '#f))))))
                                       (if _%$%family347527347537%_
                                           (let* ((_%family347539%_
                                                   _%$%family347527347537%_)
                                                  (_%self347542%_
                                                   _%self347172%_)
                                                  (_%type347545%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-view
                                                      _%arg347487%_
                                                      _%product347526%_
                                                      _%family347539%_)))
                                                  (_%self347549%_
                                                   _%self347542%_))
                                             (gxc#__spine-include!
                                              _%self347549%_
                                              _%type347545%_))
                                           '#f))
                                     '#f)))))
                        (let* ((_%__match354831354832%_
                                (lambda (_%$%e347500347571%_
                                         _%$%hd347501347574%_
                                         _%$%tl347502347576%_
                                         _%$%e347503347579%_
                                         _%$%hd347504347582%_
                                         _%$%tl347505347584%_
                                         _%$%e347506347587%_
                                         _%$%hd347507347590%_
                                         _%$%tl347508347592%_
                                         _%$%e347509347595%_
                                         _%$%hd347510347598%_
                                         _%$%tl347511347600%_)
                                  (let ((_%$%g347499347603%_
                                         _%$%hd347510347598%_))
                                    (if (let ((__tmp355342
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self347172%_
                                                  'loop))))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%g347499347603%_
                                           __tmp355342))
                                        (_%__kont354776354777%_
                                         _%$%g347499347603%_)
                                        (_%__kont354778354779%_)))))
                               (_%__match354805354806%_
                                (lambda (_%$%e347500347571%_
                                         _%$%hd347501347574%_
                                         _%$%tl347502347576%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#call
                                         _%$%hd347501347574%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl347502347576%_))
                                          (let ((_%$%e347503347579%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl347502347576%_))))
                                            (let ((_%$%tl347505347584%_
                                                   (##cdr _%$%e347503347579%_))
                                                  (_%$%hd347504347582%_
                                                   (##car _%$%e347503347579%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd347504347582%_))
                                                  (let ((_%$%e347506347587%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd347504347582%_))))
                                                    (let ((_%$%tl347508347592%_
                                                           (##cdr _%$%e347506347587%_))
                                                          (_%$%hd347507347590%_
                                                           (##car _%$%e347506347587%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd347507347590%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#ref
                         _%$%hd347507347590%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl347508347592%_))
                          (let ((_%$%e347509347595%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl347508347592%_))))
                            (let ((_%$%tl347511347600%_
                                   (##cdr _%$%e347509347595%_))
                                  (_%$%hd347510347598%_
                                   (##car _%$%e347509347595%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl347511347600%_))
                                  (_%__match354831354832%_
                                   _%$%e347500347571%_
                                   _%$%hd347501347574%_
                                   _%$%tl347502347576%_
                                   _%$%e347503347579%_
                                   _%$%hd347504347582%_
                                   _%$%tl347505347584%_
                                   _%$%e347506347587%_
                                   _%$%hd347507347590%_
                                   _%$%tl347508347592%_
                                   _%$%e347509347595%_
                                   _%$%hd347510347598%_
                                   _%$%tl347511347600%_)
                                  (_%__kont354778354779%_))))
                          (_%__kont354778354779%_))
                      (_%__kont354778354779%_))
                  (_%__kont354778354779%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont354778354779%_))))
                                          (_%__kont354778354779%_))
                                      (_%__kont354778354779%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx354772354773%_))
                              (let ((_%$%e347493347623%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx354772354773%_))))
                                (let ((_%$%tl347495347628%_
                                       (##cdr _%$%e347493347623%_))
                                      (_%$%hd347494347626%_
                                       (##car _%$%e347493347623%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd347494347626%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd347494347626%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl347495347628%_))
                                              (let ((_%$%e347496347631%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl347495347628%_))))
                                                (let ((_%$%tl347498347636%_
                                                       (##cdr _%$%e347496347631%_))
                                                      (_%$%hd347497347634%_
                                                       (##car _%$%e347496347631%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl347498347636%_))
                                                      (_%__kont354774354775%_)
                                                      (_%__kont354778354779%_))))
                                              (_%__kont354778354779%_))
                                          (_%__match354805354806%_
                                           _%$%e347493347623%_
                                           _%$%hd347494347626%_
                                           _%$%tl347495347628%_))
                                      (_%__kont354778354779%_))))
                              (_%__kont354778354779%_))))))))
          (let* ((_%__stx354868354869%_ _%stx347163%_)
                 (_%$%g347188347208%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx354868354869%_)))))
            (let ((_%__kont354870354871%_
                   (lambda (_%$%g347190347252%_ _%$%g347191347253%_)
                     (let ((_%args347272%_ _%$%g347190347252%_))
                       (if (let ((__tmp355343
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self347172%_
                                     'loop))))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%g347191347253%_
                              __tmp355343))
                           (if (= (length _%args347272%_)
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self347172%_
                                     'arity)))
                               (let ((__tmp355345
                                      (lambda (_%arg347275%_ _%i347276%_)
                                        (if (= _%i347276%_
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self347172%_
                                                  'position)))
                                            (let ()
                                              (declare (not safe))
                                              (_%step?347185%_ _%arg347275%_))
                                            (let* ((_%self347278%_
                                                    _%self347172%_)
                                                   (_%expr347281%_
                                                    _%arg347275%_)
                                                   (_%self347285%_
                                                    _%self347278%_))
                                              (gxc#__spine-independent?
                                               _%self347285%_
                                               _%expr347281%_)))))
                                     (__tmp355344
                                      (iota (let ()
                                              (##fast-call
                                               unchecked-slot-ref
                                               _%self347172%_
                                               'arity)))))
                                 (##fast-call
                                  andmap__1
                                  __tmp355345
                                  _%args347272%_
                                  __tmp355344))
                               '#f)
                           (let ((_%$e347296%_
                                  (let ((__tmp355347
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g347191347253%_)))
                                        (__tmp355346
                                         (let ()
                                           (##fast-call
                                            unchecked-slot-ref
                                            _%self347172%_
                                            'helpers))))
                                    (##fast-call
                                     agetq__0
                                     __tmp355347
                                     __tmp355346))))
                             (if _%$e347296%_
                                 (let ((_%result347299%_ _%$e347296%_))
                                   (if (let ((__tmp355348
                                              (lambda (_%$%g347300347302%_)
                                                (let* ((_%self347305%_
                                                        _%self347172%_)
                                                       (_%expr347308%_
                                                        _%$%g347300347302%_)
                                                       (_%self347312%_
                                                        _%self347305%_))
                                                  (gxc#__spine-independent?
                                                   _%self347312%_
                                                   _%expr347308%_)))))
                                         (##fast-call
                                          andmap__0
                                          __tmp355348
                                          _%args347272%_))
                                       (force _%result347299%_)
                                       '#f))
                                 (if (##structure-instance-of?
                                      (let ()
                                        (##fast-call
                                         gxc#apply-basic-expression-type
                                         _%stx347163%_))
                                      'gxc#!abort::t)
                                     (let* ((_%self347323%_ _%self347172%_)
                                            (_%expr347326%_ _%stx347163%_)
                                            (_%self347330%_ _%self347323%_))
                                       (gxc#__spine-independent?
                                        _%self347330%_
                                        _%expr347326%_))
                                     (if (let ()
                                           (##fast-call
                                            gxc#mutable-binding?
                                            _%$%g347191347253%_))
                                         '#f
                                         (if (##fx= (length _%args347272%_) '1)
                                             (if (let* ((_%__stx354834354835%_
                                                         _%args347272%_)
                                                        (_%$%g347340347356%_
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%__stx354834354835%_)))))
                                                   (let ((_%__kont354836354837%_
                                                          (lambda (_%$%g347342347392%_)
                                                            (let ((__tmp355349
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%self347172%_
                              'acc))))
                      (##fast-call
                       gxc#compile-free-identifier=?
                       _%$%g347342347392%_
                       __tmp355349))))
                 (_%__kont354838354839%_ (lambda () '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%__stx354834354835%_))
                                                         (let ((_%$%e347343347368%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%__stx354834354835%_))))
                   (let ((_%$%tl347345347373%_ (##cdr _%$%e347343347368%_))
                         (_%$%hd347344347371%_ (##car _%$%e347343347368%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd347344347371%_))
                         (let ((_%$%e347346347376%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd347344347371%_))))
                           (let ((_%$%tl347348347381%_
                                  (##cdr _%$%e347346347376%_))
                                 (_%$%hd347347347379%_
                                  (##car _%$%e347346347376%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#identifier?
                                    _%$%hd347347347379%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd347347347379%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347348347381%_))
                                         (let ((_%$%e347349347384%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347348347381%_))))
                                           (let ((_%$%tl347351347389%_
                                                  (##cdr _%$%e347349347384%_))
                                                 (_%$%hd347350347387%_
                                                  (##car _%$%e347349347384%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl347351347389%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347345347373%_))
                                                     (_%__kont354836354837%_
                                                      _%$%hd347350347387%_)
                                                     (_%__kont354838354839%_))
                                                 (_%__kont354838354839%_))))
                                         (_%__kont354838354839%_))
                                     (_%__kont354838354839%_))
                                 (_%__kont354838354839%_))))
                         (_%__kont354838354839%_))))
                 (_%__kont354838354839%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((__tmp355350
                                                        (lambda (_%$%e347409347411%_)
                                                          (let* ((_%$%$%e347409347413347425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%e347409347411%_)
                         (_%$%else347415347433%_ (lambda () '#f))
                         (_%$%K347417347464%_
                          (lambda (_%family347436%_)
                            (let ((_%$%shape347437347439%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%family347436%_
                                      'spine-shape))))
                              (if _%$%shape347437347439%_
                                  (let* ((_%shape347441%_
                                          _%$%shape347437347439%_)
                                         (_%self347443%_ _%self347172%_)
                                         (_%type347446%_
                                          (let ((__tmp355352
                                                 (let ((__tmp355353
                                                        (cadddr _%shape347441%_)))
                                                   (##fast-call
                                                    gxc#optimizer-resolve-class
                                                    _%stx347163%_
                                                    __tmp355353)))
                                                (__tmp355351
                                                 (cons (let ((__obj355045
                                                              (##structure
                                                               gxc#!abort::t
                                                               '#f)))
                                                         (let ()
                                                           (##fast-call
                                                            gxc#!abort:::init!
                                                            __obj355045))
                                                         __obj355045)
                                                       '())))
                                            (##fast-call
                                             gxc#application-type
                                             _%family347436%_
                                             __tmp355352
                                             __tmp355351)))
                                         (_%self347450%_ _%self347443%_))
                                    (gxc#__spine-include!
                                     _%self347450%_
                                     _%type347446%_))
                                  '#f)))))
                    (if (pair? _%$%$%e347409347413347425%_)
                        (let ((_%$%hd347418347467%_
                               (##car _%$%$%e347409347413347425%_))
                              (_%$%tl347419347469%_
                               (##cdr _%$%$%e347409347413347425%_)))
                          (if (##eq? _%$%hd347418347467%_ 'element-union)
                              (if (pair? _%$%tl347419347469%_)
                                  (let ((_%$%hd347420347472%_
                                         (##car _%$%tl347419347469%_))
                                        (_%$%tl347421347474%_
                                         (##cdr _%$%tl347419347469%_)))
                                    (let ((_%family347477%_
                                           _%$%hd347420347472%_))
                                      (if (pair? _%$%tl347421347474%_)
                                          (let ((_%$%hd347422347479%_
                                                 (##car _%$%tl347421347474%_))
                                                (_%$%tl347423347481%_
                                                 (##cdr _%$%tl347421347474%_)))
                                            (if (##eq? _%$%hd347422347479%_ '0)
                                                (if (null? _%$%tl347423347481%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K347417347464%_
                                                       _%family347477%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else347415347433%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else347415347433%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else347415347433%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else347415347433%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else347415347433%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else347415347433%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#apply-call-rule
                                                    _%$%g347191347253%_
                                                    'call-result
                                                    _%args347272%_
                                                    gxc#soft-operand-type
                                                    __tmp355350))
                                                 '#f)
                                             '#f)))))))))
                  (_%__kont354872354873%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx354868354869%_))
                  (let ((_%$%e347192347220%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx354868354869%_))))
                    (let ((_%$%tl347194347225%_ (##cdr _%$%e347192347220%_))
                          (_%$%hd347193347223%_ (##car _%$%e347192347220%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl347194347225%_))
                          (let ((_%$%e347195347228%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl347194347225%_))))
                            (let ((_%$%tl347197347233%_
                                   (##cdr _%$%e347195347228%_))
                                  (_%$%hd347196347231%_
                                   (##car _%$%e347195347228%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd347196347231%_))
                                  (let ((_%$%e347198347236%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd347196347231%_))))
                                    (let ((_%$%tl347200347241%_
                                           (##cdr _%$%e347198347236%_))
                                          (_%$%hd347199347239%_
                                           (##car _%$%e347198347236%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd347199347239%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#ref
                                                 _%$%hd347199347239%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl347200347241%_))
                                                  (let ((_%$%e347201347244%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl347200347241%_))))
                                                    (let ((_%$%tl347203347249%_
                                                           (##cdr _%$%e347201347244%_))
                                                          (_%$%hd347202347247%_
                                                           (##car _%$%e347201347244%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl347203347249%_))
                                                          (_%__kont354870354871%_
                                                           _%$%tl347197347233%_
                                                           _%$%hd347202347247%_)
                                                          (_%__kont354872354873%_))))
                                                  (_%__kont354872354873%_))
                                              (_%__kont354872354873%_))
                                          (_%__kont354872354873%_))))
                                  (_%__kont354872354873%_))))
                          (_%__kont354872354873%_))))
                  (_%__kont354872354873%_))))))))
  (define gxc#spine-builder-call%
    (lambda (_%self347140%_ _%stx347141%_)
      (let ((_%self347150%_ _%self347140%_))
        (gxc#__spine-builder-call% _%self347150%_ _%stx347141%_))))
  (define gxc#loop-spine-result
    (lambda (_%expr346689%_ _%family346690%_ _%element-type346691%_)
      (let* ((_%__stx354934354935%_ _%expr346689%_)
             (_%$%g346694346765%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx354934354935%_)))))
        (let ((_%__kont354936354937%_
               (lambda (_%$%g346696346933%_
                        _%$%g346697346934%_
                        _%$%g346698346935%_
                        _%$%g346699346936%_
                        _%$%g346700346937%_)
                 (let ((_%arity347007%_
                        (length (let ((__tmp355354
                                       (lambda (_%$%g346999347002%_
                                                _%$%g347000347004%_)
                                         (cons _%$%g346999347002%_
                                               _%$%g347000347004%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp355354
                                   '()
                                   _%$%g346699346936%_)))))
                   (let ((__tmp355360
                          (lambda (_%acc347009%_ _%seed347010%_ _%i347011%_)
                            (let* ((_%__stx354906354907%_ _%seed347010%_)
                                   (_%$%g347014347026%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx354906354907%_)))))
                              (let ((_%__kont354908354909%_
                                     (lambda ()
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%acc347009%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gxc#mutable-binding?
                                                  _%acc347009%_))
                                               '#f
                                               (begin
                                                 (force gxc#::spine-builder-bind-methods!)
                                                 (let ((_%pass347117%_
                                                        (let* ((_%loop347056%_
                                                                _%$%g346700346937%_)
                                                               (_%acc347059%_
                                                                _%acc347009%_)
                                                               (_%seed347062%_
                                                                _%seed347010%_)
                                                               (_%family347065%_
                                                                _%family346690%_)
                                                               (_%position347068%_
                                                                _%i347011%_)
                                                               (_%arity347071%_
                                                                _%arity347007%_)
                                                               (_%element-type347074%_
                                                                _%element-type346691%_)
                                                               (_%protected347077%_
                                                                (cons _%$%g346700346937%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%acc347009%_ '())))
                       (_%helpers347080%_ '())
                       (_%result347083%_ '#f)
                       (_%element-type347090%_
                        (let ((_%val347087%_ _%element-type347074%_))
                          (if (procedure? _%val347087%_)
                              _%val347087%_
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
                                   _%val347087%_))
                                '#!void)))))
                  (gxc#__make-::spine-builder__%
                   '#f
                   _%loop347056%_
                   _%acc347059%_
                   _%position347068%_
                   _%arity347071%_
                   _%seed347062%_
                   _%family347065%_
                   _%element-type347090%_
                   _%helpers347080%_
                   _%protected347077%_
                   _%result347083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%pass347117%_
                                                          _%$%g346698346935%_))
                                                       (let ()
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          _%pass347117%_
                                                          'result))
                                                       '#f))))
                                           '#f)))
                                    (_%__kont354910354911%_ (lambda () '#f)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%__stx354906354907%_))
                                    (let ((_%$%e347016347038%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%__stx354906354907%_))))
                                      (let ((_%$%tl347018347043%_
                                             (##cdr _%$%e347016347038%_))
                                            (_%$%hd347017347041%_
                                             (##car _%$%e347016347038%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd347017347041%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#quote
                                                   _%$%hd347017347041%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl347018347043%_))
                                                    (let ((_%$%e347019347046%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl347018347043%_))))
                                                      (let ((_%$%tl347021347051%_
                                                             (##cdr _%$%e347019347046%_))
                                                            (_%$%hd347020347049%_
                                                             (##car _%$%e347019347046%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%hd347020347049%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl347021347051%_))
                        (_%__kont354908354909%_)
                        (_%__kont354910354911%_))
                    (_%__kont354910354911%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354910354911%_))
                                                (_%__kont354910354911%_))
                                            (_%__kont354910354911%_))))
                                    (_%__kont354910354911%_))))))
                         (__tmp355358
                          (let ((__tmp355359
                                 (lambda (_%$%g347122347125%_
                                          _%$%g347123347127%_)
                                   (cons _%$%g347122347125%_
                                         _%$%g347123347127%_))))
                            (##fast-call
                             foldr__0
                             __tmp355359
                             '()
                             _%$%g346699346936%_)))
                         (__tmp355356
                          (let ((__tmp355357
                                 (lambda (_%$%g347129347132%_
                                          _%$%g347130347134%_)
                                   (cons _%$%g347129347132%_
                                         _%$%g347130347134%_))))
                            (##fast-call
                             foldr__0
                             __tmp355357
                             '()
                             _%$%g346696346933%_)))
                         (__tmp355355 (##iota _%arity347007%_)))
                     (declare (not safe))
                     (ormap__2
                      __tmp355360
                      __tmp355358
                      __tmp355356
                      __tmp355355)))))
              (_%__kont354942354943%_ (lambda () '#f)))
          (let ((_%__match355025355026%_
                 (lambda (_%$%e346701346777%_
                          _%$%hd346702346780%_
                          _%$%tl346703346782%_
                          _%$%e346704346785%_
                          _%$%hd346705346788%_
                          _%$%tl346706346790%_
                          _%$%e346707346793%_
                          _%$%hd346708346796%_
                          _%$%tl346709346798%_
                          _%$%e346710346801%_
                          _%$%hd346711346804%_
                          _%$%tl346712346806%_
                          _%$%e346713346809%_
                          _%$%hd346714346812%_
                          _%$%tl346715346814%_
                          _%$%e346716346817%_
                          _%$%hd346717346820%_
                          _%$%tl346718346822%_
                          _%$%e346719346825%_
                          _%$%hd346720346828%_
                          _%$%tl346721346830%_
                          _%$%e346722346833%_
                          _%$%hd346723346836%_
                          _%$%tl346724346838%_
                          _%$%e346725346841%_
                          _%$%hd346726346844%_
                          _%$%tl346727346846%_
                          _%$%e346728346849%_
                          _%$%hd346729346852%_
                          _%$%tl346730346854%_
                          _%__splice354938354939%_
                          _%$%target346731346857%_
                          _%$%tl346733346859%_)
                   (letrec ((_%$%loop346734346862%_
                             (lambda (_%$%hd346732346865%_
                                      _%$%formal346738346867%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd346732346865%_))
                                   (let ((_%$%e346735346869%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd346732346865%_))))
                                     (let ((_%$%lp-tl346737346874%_
                                            (##cdr _%$%e346735346869%_))
                                           (_%$%lp-hd346736346872%_
                                            (##car _%$%e346735346869%_)))
                                       (let ((__tmp355361
                                              (cons _%$%lp-hd346736346872%_
                                                    _%$%formal346738346867%_)))
                                         (declare (not safe))
                                         (_%$%loop346734346862%_
                                          _%$%lp-tl346737346874%_
                                          __tmp355361))))
                                   (let ((_%$%formal346739346877%_
                                          (reverse _%$%formal346738346867%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl346730346854%_))
                                         (let ((_%$%e346740346879%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl346730346854%_))))
                                           (let ((_%$%tl346742346884%_
                                                  (##cdr _%$%e346740346879%_))
                                                 (_%$%hd346741346882%_
                                                  (##car _%$%e346740346879%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl346742346884%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl346724346838%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl346715346814%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl346712346806%_))
                                                             (let ((_%$%e346743346887%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl346712346806%_))))
                       (let ((_%$%tl346745346892%_ (##cdr _%$%e346743346887%_))
                             (_%$%hd346744346890%_
                              (##car _%$%e346743346887%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd346744346890%_))
                             (let ((_%$%e346746346895%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd346744346890%_))))
                               (let ((_%$%tl346748346900%_
                                      (##cdr _%$%e346746346895%_))
                                     (_%$%hd346747346898%_
                                      (##car _%$%e346746346895%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd346747346898%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd346747346898%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl346748346900%_))
                                             (let ((_%$%e346749346903%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl346748346900%_))))
                                               (let ((_%$%tl346751346908%_
                                                      (##cdr _%$%e346749346903%_))
                                                     (_%$%hd346750346906%_
                                                      (##car _%$%e346749346903%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl346751346908%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl346745346892%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl346706346790%_))
                                                             (let ((_%__splice354940354941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl346706346790%_
                               '0))))
                       (let ((_%$%tl346754346913%_
                              (##vector-ref _%__splice354940354941%_ '1))
                             (_%$%target346752346911%_
                              (##vector-ref _%__splice354940354941%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl346754346913%_))
                             (letrec ((_%$%loop346755346916%_
                                       (lambda (_%$%hd346753346919%_
                                                _%$%init346759346921%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd346753346919%_))
                                             (let ((_%$%e346756346923%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd346753346919%_))))
                                               (let ((_%$%lp-tl346758346928%_
                                                      (##cdr _%$%e346756346923%_))
                                                     (_%$%lp-hd346757346926%_
                                                      (##car _%$%e346756346923%_)))
                                                 (let ((__tmp355362
                                                        (cons _%$%lp-hd346757346926%_
                                                              _%$%init346759346921%_)))
                                                   (declare (not safe))
                                                   (_%$%loop346755346916%_
                                                    _%$%lp-tl346758346928%_
                                                    __tmp355362))))
                                             (let ((_%$%init346760346931%_
                                                    (reverse _%$%init346759346921%_)))
                                               (let ((_%$%g346696346933%_
                                                      _%$%init346760346931%_)
                                                     (_%$%g346697346934%_
                                                      _%$%hd346750346906%_)
                                                     (_%$%g346698346935%_
                                                      _%$%hd346741346882%_)
                                                     (_%$%g346699346936%_
                                                      _%$%formal346739346877%_)
                                                     (_%$%g346700346937%_
                                                      _%$%hd346720346828%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g346700346937%_
                                                             _%$%g346697346934%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g346700346937%_))
                      '#f
                      (##fx= (length (let ((__tmp355363
                                            (lambda (_%$%g346985346988%_
                                                     _%$%g346986346990%_)
                                              (cons _%$%g346985346988%_
                                                    _%$%g346986346990%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp355363
                                        '()
                                        _%$%g346699346936%_)))
                             (length (let ((__tmp355364
                                            (lambda (_%$%g346992346995%_
                                                     _%$%g346993346997%_)
                                              (cons _%$%g346992346995%_
                                                    _%$%g346993346997%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp355364
                                        '()
                                        _%$%g346696346933%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354936354937%_
                                                      _%$%g346696346933%_
                                                      _%$%g346697346934%_
                                                      _%$%g346698346935%_
                                                      _%$%g346699346936%_
                                                      _%$%g346700346937%_)
                                                     (_%__kont354942354943%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop346755346916%_
                                  _%$%target346752346911%_
                                  '())))
                             (_%__kont354942354943%_))))
                     (_%__kont354942354943%_))
                 (_%__kont354942354943%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354942354943%_))))
                                             (_%__kont354942354943%_))
                                         (_%__kont354942354943%_))
                                     (_%__kont354942354943%_))))
                             (_%__kont354942354943%_))))
                     (_%__kont354942354943%_))
                 (_%__kont354942354943%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont354942354943%_))
                                                 (_%__kont354942354943%_))))
                                         (_%__kont354942354943%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop346734346862%_
                        _%$%target346731346857%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx354934354935%_))
                (let ((_%$%e346701346777%_
                       (let () (##fast-call gx#stx-e _%__stx354934354935%_))))
                  (let ((_%$%tl346703346782%_ (##cdr _%$%e346701346777%_))
                        (_%$%hd346702346780%_ (##car _%$%e346701346777%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd346702346780%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd346702346780%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl346703346782%_))
                                (let ((_%$%e346704346785%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl346703346782%_))))
                                  (let ((_%$%tl346706346790%_
                                         (##cdr _%$%e346704346785%_))
                                        (_%$%hd346705346788%_
                                         (##car _%$%e346704346785%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd346705346788%_))
                                        (let ((_%$%e346707346793%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd346705346788%_))))
                                          (let ((_%$%tl346709346798%_
                                                 (##cdr _%$%e346707346793%_))
                                                (_%$%hd346708346796%_
                                                 (##car _%$%e346707346793%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd346708346796%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd346708346796%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl346709346798%_))
                                                        (let ((_%$%e346710346801%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl346709346798%_))))
                  (let ((_%$%tl346712346806%_ (##cdr _%$%e346710346801%_))
                        (_%$%hd346711346804%_ (##car _%$%e346710346801%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd346711346804%_))
                        (let ((_%$%e346713346809%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd346711346804%_))))
                          (let ((_%$%tl346715346814%_
                                 (##cdr _%$%e346713346809%_))
                                (_%$%hd346714346812%_
                                 (##car _%$%e346713346809%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd346714346812%_))
                                (let ((_%$%e346716346817%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd346714346812%_))))
                                  (let ((_%$%tl346718346822%_
                                         (##cdr _%$%e346716346817%_))
                                        (_%$%hd346717346820%_
                                         (##car _%$%e346716346817%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd346717346820%_))
                                        (let ((_%$%e346719346825%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd346717346820%_))))
                                          (let ((_%$%tl346721346830%_
                                                 (##cdr _%$%e346719346825%_))
                                                (_%$%hd346720346828%_
                                                 (##car _%$%e346719346825%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl346721346830%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl346718346822%_))
                                                    (let ((_%$%e346722346833%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl346718346822%_))))
                                                      (let ((_%$%tl346724346838%_
                                                             (##cdr _%$%e346722346833%_))
                                                            (_%$%hd346723346836%_
                                                             (##car _%$%e346722346833%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd346723346836%_))
                                                            (let ((_%$%e346725346841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd346723346836%_))))
                      (let ((_%$%tl346727346846%_ (##cdr _%$%e346725346841%_))
                            (_%$%hd346726346844%_ (##car _%$%e346725346841%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd346726346844%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd346726346844%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl346727346846%_))
                                    (let ((_%$%e346728346849%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl346727346846%_))))
                                      (let ((_%$%tl346730346854%_
                                             (##cdr _%$%e346728346849%_))
                                            (_%$%hd346729346852%_
                                             (##car _%$%e346728346849%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd346729346852%_))
                                            (let ((_%__splice354938354939%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd346729346852%_
                                                      '0))))
                                              (let ((_%$%tl346733346859%_
                                                     (##vector-ref
                                                      _%__splice354938354939%_
                                                      '1))
                                                    (_%$%target346731346857%_
                                                     (##vector-ref
                                                      _%__splice354938354939%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl346733346859%_))
                                                    (_%__match355025355026%_
                                                     _%$%e346701346777%_
                                                     _%$%hd346702346780%_
                                                     _%$%tl346703346782%_
                                                     _%$%e346704346785%_
                                                     _%$%hd346705346788%_
                                                     _%$%tl346706346790%_
                                                     _%$%e346707346793%_
                                                     _%$%hd346708346796%_
                                                     _%$%tl346709346798%_
                                                     _%$%e346710346801%_
                                                     _%$%hd346711346804%_
                                                     _%$%tl346712346806%_
                                                     _%$%e346713346809%_
                                                     _%$%hd346714346812%_
                                                     _%$%tl346715346814%_
                                                     _%$%e346716346817%_
                                                     _%$%hd346717346820%_
                                                     _%$%tl346718346822%_
                                                     _%$%e346719346825%_
                                                     _%$%hd346720346828%_
                                                     _%$%tl346721346830%_
                                                     _%$%e346722346833%_
                                                     _%$%hd346723346836%_
                                                     _%$%tl346724346838%_
                                                     _%$%e346725346841%_
                                                     _%$%hd346726346844%_
                                                     _%$%tl346727346846%_
                                                     _%$%e346728346849%_
                                                     _%$%hd346729346852%_
                                                     _%$%tl346730346854%_
                                                     _%__splice354938354939%_
                                                     _%$%target346731346857%_
                                                     _%$%tl346733346859%_)
                                                    (_%__kont354942354943%_))))
                                            (_%__kont354942354943%_))))
                                    (_%__kont354942354943%_))
                                (_%__kont354942354943%_))
                            (_%__kont354942354943%_))))
                    (_%__kont354942354943%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354942354943%_))
                                                (_%__kont354942354943%_))))
                                        (_%__kont354942354943%_))))
                                (_%__kont354942354943%_))))
                        (_%__kont354942354943%_))))
                (_%__kont354942354943%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont354942354943%_))
                                                (_%__kont354942354943%_))))
                                        (_%__kont354942354943%_))))
                                (_%__kont354942354943%_))
                            (_%__kont354942354943%_))
                        (_%__kont354942354943%_))))
                (_%__kont354942354943%_))))))))
