(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/interpreter#::interpreter-calls::t
    (let ((__tmp477023 (list gxc#::collect-proof-bindings::t))
          (__tmp477022 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-calls::t
       '::interpreter-calls
       __tmp477023
       '(record guards)
       __tmp477022
       '#f)))
  (define gerbil/interpreter#::interpreter-calls?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-calls::t)))
  (define gerbil/interpreter#::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#__make-::interpreter-calls__%
    (lambda (_%@@keywords476609%_
             _%$%visit476604476610%_
             _%$%record476605476612%_
             _%$%guards476606476614%_)
      (let* ((_%visit476617%_
              (if (eq? _%$%visit476604476610%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476604476610%_))
             (_%record476619%_
              (if (eq? _%$%record476605476612%_ absent-value)
                  '#f
                  _%$%record476605476612%_))
             (_%guards476621%_
              (if (eq? _%$%guards476606476614%_ absent-value)
                  '#f
                  _%$%guards476606476614%_))
             (_%visit476633%_ _%visit476617%_))
        (##structure
         gerbil/interpreter#::interpreter-calls::t
         _%visit476633%_
         _%record476619%_
         _%guards476621%_))))
  (define gerbil/interpreter#__make-::interpreter-calls__@
    (letrec ((_g477027_
              (lambda (_g477028_
                       #!optional
                       (_g477030_ '#!missing-argument)
                       #!rest
                       _g477029_)
                (if (##vector? _g477028_)
                    (let _g477031_ ((_g477033_ _g477030_) (_g477034_ #f))
                      (cond ((##not (##pair? _g477033_))
                             (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477030_))
                            ((##keyword? (##car _g477033_))
                             (let _g477032_ ((_g477033_ _g477033_)
                                             (_g477024_ absent-value)
                                             (_g477025_ absent-value)
                                             (_g477026_ absent-value))
                               (if (##pair? _g477033_)
                                   (let ((_g477035_ (##car _g477033_))
                                         (_g477036_ (##cdr _g477033_)))
                                     (cond ((##not (##pair? _g477036_))
                                            (##apply keyword-dispatch
                                                     _g477028_
                                                     _g477027_
                                                     _g477030_))
                                           ((and (##eq? _g477035_ 'visit:)
                                                 (##eq? _g477024_
                                                        absent-value))
                                            (_g477032_
                                             (##cdr _g477036_)
                                             (##car _g477036_)
                                             _g477025_
                                             _g477026_))
                                           ((and (##eq? _g477035_ 'record:)
                                                 (##eq? _g477025_
                                                        absent-value))
                                            (_g477032_
                                             (##cdr _g477036_)
                                             _g477024_
                                             (##car _g477036_)
                                             _g477026_))
                                           ((and (##eq? _g477035_ 'guards:)
                                                 (##eq? _g477026_
                                                        absent-value))
                                            (_g477032_
                                             (##cdr _g477036_)
                                             _g477024_
                                             _g477025_
                                             (##car _g477036_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477028_
                                                     _g477027_
                                                     _g477030_))))
                                   (if _g477034_
                                       (begin
                                         (##set-cdr! _g477034_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                                  #f
                                                  _g477024_
                                                  _g477025_
                                                  _g477026_
                                                  _g477030_))
                                       (gerbil/interpreter#__make-::interpreter-calls__%
                                        #f
                                        _g477024_
                                        _g477025_
                                        _g477026_)))))
                            ((or (##eq? (##car _g477033_) '#!key)
                                 (##eq? (##car _g477033_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477028_
                                      _g477027_
                                      _g477030_))
                            (else (_g477031_ (##cdr _g477033_) _g477033_))))
                    (##apply gerbil/interpreter#__make-::interpreter-calls__%
                             _g477028_
                             (symbolic-table-ref
                              _g477028_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477028_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477028_
                              'guards:
                              absent-value)
                             (if (##eq? _g477030_ '#!missing-argument)
                                 _g477029_
                                 (##cons _g477030_ _g477029_)))))))
      _g477027_))
  (define gerbil/interpreter#__make-::interpreter-calls
    (lambda _%$%args476607476655%_
      (gerbil/interpreter#__make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args476607476655%_)))
  (define gerbil/interpreter#make-::interpreter-calls__%
    (lambda (_%@@keywords476549%_
             _%$%visit476544476550%_
             _%$%record476545476552%_
             _%$%guards476546476554%_)
      (let* ((_%visit476557%_
              (if (eq? _%$%visit476544476550%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476544476550%_))
             (_%record476559%_
              (if (eq? _%$%record476545476552%_ absent-value)
                  '#f
                  _%$%record476545476552%_))
             (_%guards476562%_
              (if (eq? _%$%guards476546476554%_ absent-value)
                  '#f
                  _%$%guards476546476554%_))
             (_%visit476578%_
              (let ((_%val476575%_ _%visit476557%_))
                (if (procedure? _%val476575%_)
                    _%val476575%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val476575%_))
                      '#!void)))))
        (gerbil/interpreter#__make-::interpreter-calls__%
         '#f
         _%visit476578%_
         _%record476559%_
         _%guards476562%_))))
  (define gerbil/interpreter#make-::interpreter-calls__@
    (letrec ((_g477040_
              (lambda (_g477041_
                       #!optional
                       (_g477043_ '#!missing-argument)
                       #!rest
                       _g477042_)
                (if (##vector? _g477041_)
                    (let _g477044_ ((_g477046_ _g477043_) (_g477047_ #f))
                      (cond ((##not (##pair? _g477046_))
                             (##apply gerbil/interpreter#make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477043_))
                            ((##keyword? (##car _g477046_))
                             (let _g477045_ ((_g477046_ _g477046_)
                                             (_g477037_ absent-value)
                                             (_g477038_ absent-value)
                                             (_g477039_ absent-value))
                               (if (##pair? _g477046_)
                                   (let ((_g477048_ (##car _g477046_))
                                         (_g477049_ (##cdr _g477046_)))
                                     (cond ((##not (##pair? _g477049_))
                                            (##apply keyword-dispatch
                                                     _g477041_
                                                     _g477040_
                                                     _g477043_))
                                           ((and (##eq? _g477048_ 'visit:)
                                                 (##eq? _g477037_
                                                        absent-value))
                                            (_g477045_
                                             (##cdr _g477049_)
                                             (##car _g477049_)
                                             _g477038_
                                             _g477039_))
                                           ((and (##eq? _g477048_ 'record:)
                                                 (##eq? _g477038_
                                                        absent-value))
                                            (_g477045_
                                             (##cdr _g477049_)
                                             _g477037_
                                             (##car _g477049_)
                                             _g477039_))
                                           ((and (##eq? _g477048_ 'guards:)
                                                 (##eq? _g477039_
                                                        absent-value))
                                            (_g477045_
                                             (##cdr _g477049_)
                                             _g477037_
                                             _g477038_
                                             (##car _g477049_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477041_
                                                     _g477040_
                                                     _g477043_))))
                                   (if _g477047_
                                       (begin
                                         (##set-cdr! _g477047_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-calls__%
                                                  #f
                                                  _g477037_
                                                  _g477038_
                                                  _g477039_
                                                  _g477043_))
                                       (gerbil/interpreter#make-::interpreter-calls__%
                                        #f
                                        _g477037_
                                        _g477038_
                                        _g477039_)))))
                            ((or (##eq? (##car _g477046_) '#!key)
                                 (##eq? (##car _g477046_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477041_
                                      _g477040_
                                      _g477043_))
                            (else (_g477044_ (##cdr _g477046_) _g477046_))))
                    (##apply gerbil/interpreter#make-::interpreter-calls__%
                             _g477041_
                             (symbolic-table-ref
                              _g477041_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477041_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477041_
                              'guards:
                              absent-value)
                             (if (##eq? _g477043_ '#!missing-argument)
                                 _g477042_
                                 (##cons _g477043_ _g477042_)))))))
      _g477040_))
  (define gerbil/interpreter#make-::interpreter-calls
    (lambda _%$%args476547476600%_
      (gerbil/interpreter#make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args476547476600%_)))
  (define gerbil/interpreter#__::interpreter-calls-visit-set!
    (lambda (_%$obj476518%_ _%visit476519%_)
      (let* ((_%$obj476528%_ _%$obj476518%_) (_%visit476533%_ _%visit476519%_))
        (##unchecked-structure-set!
         _%$obj476528%_
         _%visit476533%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-calls-visit-set!
    (lambda (_%$obj476485%_ _%visit476487%_)
      (let* ((_%$obj476500%_
              (let ((_%val476497%_ _%$obj476485%_))
                (if (##structure-direct-instance-of?
                     _%val476497%_
                     'gerbil/interpreter#::interpreter-calls::t)
                    _%val476497%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(::interpreter-calls? val)
                         'value:
                         _%val476497%_))
                      '#!void))))
             (_%visit476508%_
              (let ((_%val476505%_ _%visit476487%_))
                (if (procedure? _%val476505%_)
                    _%val476505%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val476505%_))
                      '#!void)))))
        (gerbil/interpreter#__::interpreter-calls-visit-set!
         _%$obj476500%_
         _%visit476508%_))))
  (define gerbil/interpreter#::interpreter-calls-bind-methods!
    (let ((__tmp477050
           (lambda ()
             (force gxc#::collect-proof-bindings-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-annotation
                gerbil/interpreter#record-return%))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#call
                gerbil/interpreter#record-call%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-calls::t)))))
      (##fast-call make-atomic-promise __tmp477050)))
  (define gerbil/interpreter#__collect-interpreter-calls__%
    (lambda (_%@@keywords476410%_
             _%$%visit476405476411%_
             _%$%record476406476412%_
             _%$%guards476407476413%_
             _%stx476414%_)
      (let* ((_%visit476416%_
              (if (eq? _%$%visit476405476411%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476405476411%_))
             (_%record476418%_
              (if (eq? _%$%record476406476412%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record476406476412%_))
             (_%guards476420%_
              (if (eq? _%$%guards476407476413%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476407476413%_))
             (_%visit476432%_ _%visit476416%_))
        (force gerbil/interpreter#::interpreter-calls-bind-methods!)
        (let* ((_%self476466%_
                (let* ((_%visit476444%_ _%visit476432%_)
                       (_%record476447%_ _%record476418%_)
                       (_%guards476450%_ _%guards476420%_)
                       (_%visit476457%_
                        (let ((_%val476454%_ _%visit476444%_)) _%val476454%_)))
                  (gerbil/interpreter#__make-::interpreter-calls__%
                   '#f
                   _%visit476457%_
                   _%record476447%_
                   _%guards476450%_)))
               (__tmp477051
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self476466%_
                     _%stx476414%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp477051
           gxc#current-compile-method
           _%self476466%_)))))
  (define gerbil/interpreter#__collect-interpreter-calls__@
    (letrec ((_g477055_
              (lambda (_g477056_
                       #!optional
                       (_g477058_ '#!missing-argument)
                       #!rest
                       _g477057_)
                (if (##vector? _g477056_)
                    (let _g477059_ ((_g477061_ _g477058_) (_g477062_ #f))
                      (cond ((##not (##pair? _g477061_))
                             (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477058_))
                            ((##keyword? (##car _g477061_))
                             (let _g477060_ ((_g477061_ _g477061_)
                                             (_g477052_ absent-value)
                                             (_g477053_ absent-value)
                                             (_g477054_ absent-value))
                               (if (##pair? _g477061_)
                                   (let ((_g477063_ (##car _g477061_))
                                         (_g477064_ (##cdr _g477061_)))
                                     (cond ((##not (##pair? _g477064_))
                                            (##apply keyword-dispatch
                                                     _g477056_
                                                     _g477055_
                                                     _g477058_))
                                           ((and (##eq? _g477063_ 'visit:)
                                                 (##eq? _g477052_
                                                        absent-value))
                                            (_g477060_
                                             (##cdr _g477064_)
                                             (##car _g477064_)
                                             _g477053_
                                             _g477054_))
                                           ((and (##eq? _g477063_ 'record:)
                                                 (##eq? _g477053_
                                                        absent-value))
                                            (_g477060_
                                             (##cdr _g477064_)
                                             _g477052_
                                             (##car _g477064_)
                                             _g477054_))
                                           ((and (##eq? _g477063_ 'guards:)
                                                 (##eq? _g477054_
                                                        absent-value))
                                            (_g477060_
                                             (##cdr _g477064_)
                                             _g477052_
                                             _g477053_
                                             (##car _g477064_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477056_
                                                     _g477055_
                                                     _g477058_))))
                                   (if _g477062_
                                       (begin
                                         (##set-cdr! _g477062_ '())
                                         (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                                  #f
                                                  _g477052_
                                                  _g477053_
                                                  _g477054_
                                                  _g477058_))
                                       (gerbil/interpreter#__collect-interpreter-calls__%
                                        #f
                                        _g477052_
                                        _g477053_
                                        _g477054_)))))
                            ((or (##eq? (##car _g477061_) '#!key)
                                 (##eq? (##car _g477061_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477056_
                                      _g477055_
                                      _g477058_))
                            (else (_g477059_ (##cdr _g477061_) _g477061_))))
                    (##apply gerbil/interpreter#__collect-interpreter-calls__%
                             _g477056_
                             (symbolic-table-ref
                              _g477056_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477056_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477056_
                              'guards:
                              absent-value)
                             (if (##eq? _g477058_ '#!missing-argument)
                                 _g477057_
                                 (##cons _g477058_ _g477057_)))))))
      _g477055_))
  (define gerbil/interpreter#__collect-interpreter-calls
    (lambda _%$%args476408476481%_
      (gerbil/interpreter#__collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args476408476481%_)))
  (define gerbil/interpreter#collect-interpreter-calls__%
    (lambda (_%@@keywords476353%_
             _%$%visit476348476354%_
             _%$%record476349476355%_
             _%$%guards476350476356%_
             _%stx476357%_)
      (let* ((_%visit476360%_
              (if (eq? _%$%visit476348476354%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476348476354%_))
             (_%record476362%_
              (if (eq? _%$%record476349476355%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record476349476355%_))
             (_%guards476364%_
              (if (eq? _%$%guards476350476356%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476350476356%_))
             (_%visit476379%_
              (let ((_%val476376%_ _%visit476360%_))
                (if (procedure? _%val476376%_)
                    _%val476376%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val476376%_))
                      '#!void)))))
        (gerbil/interpreter#__collect-interpreter-calls__%
         '#f
         _%visit476379%_
         _%record476362%_
         _%guards476364%_
         _%stx476357%_))))
  (define gerbil/interpreter#collect-interpreter-calls__@
    (letrec ((_g477068_
              (lambda (_g477069_
                       #!optional
                       (_g477071_ '#!missing-argument)
                       #!rest
                       _g477070_)
                (if (##vector? _g477069_)
                    (let _g477072_ ((_g477074_ _g477071_) (_g477075_ #f))
                      (cond ((##not (##pair? _g477074_))
                             (##apply gerbil/interpreter#collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477071_))
                            ((##keyword? (##car _g477074_))
                             (let _g477073_ ((_g477074_ _g477074_)
                                             (_g477065_ absent-value)
                                             (_g477066_ absent-value)
                                             (_g477067_ absent-value))
                               (if (##pair? _g477074_)
                                   (let ((_g477076_ (##car _g477074_))
                                         (_g477077_ (##cdr _g477074_)))
                                     (cond ((##not (##pair? _g477077_))
                                            (##apply keyword-dispatch
                                                     _g477069_
                                                     _g477068_
                                                     _g477071_))
                                           ((and (##eq? _g477076_ 'visit:)
                                                 (##eq? _g477065_
                                                        absent-value))
                                            (_g477073_
                                             (##cdr _g477077_)
                                             (##car _g477077_)
                                             _g477066_
                                             _g477067_))
                                           ((and (##eq? _g477076_ 'record:)
                                                 (##eq? _g477066_
                                                        absent-value))
                                            (_g477073_
                                             (##cdr _g477077_)
                                             _g477065_
                                             (##car _g477077_)
                                             _g477067_))
                                           ((and (##eq? _g477076_ 'guards:)
                                                 (##eq? _g477067_
                                                        absent-value))
                                            (_g477073_
                                             (##cdr _g477077_)
                                             _g477065_
                                             _g477066_
                                             (##car _g477077_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477069_
                                                     _g477068_
                                                     _g477071_))))
                                   (if _g477075_
                                       (begin
                                         (##set-cdr! _g477075_ '())
                                         (##apply gerbil/interpreter#collect-interpreter-calls__%
                                                  #f
                                                  _g477065_
                                                  _g477066_
                                                  _g477067_
                                                  _g477071_))
                                       (gerbil/interpreter#collect-interpreter-calls__%
                                        #f
                                        _g477065_
                                        _g477066_
                                        _g477067_)))))
                            ((or (##eq? (##car _g477074_) '#!key)
                                 (##eq? (##car _g477074_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477069_
                                      _g477068_
                                      _g477071_))
                            (else (_g477072_ (##cdr _g477074_) _g477074_))))
                    (##apply gerbil/interpreter#collect-interpreter-calls__%
                             _g477069_
                             (symbolic-table-ref
                              _g477069_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477069_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477069_
                              'guards:
                              absent-value)
                             (if (##eq? _g477071_ '#!missing-argument)
                                 _g477070_
                                 (##cons _g477071_ _g477070_)))))))
      _g477068_))
  (define gerbil/interpreter#collect-interpreter-calls
    (lambda _%$%args476351476401%_
      (gerbil/interpreter#collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args476351476401%_)))
  (define gerbil/interpreter#__record-call%
    (lambda (_%self476325%_ _%stx476326%_)
      (let ((_%self476335%_ _%self476325%_))
        ((##unchecked-structure-ref _%self476335%_ '2 '#f '#f) _%stx476326%_)
        (let ()
          (##fast-call gxc#apply-operands _%self476335%_ _%stx476326%_)))))
  (define gerbil/interpreter#record-call%
    (lambda (_%self476303%_ _%stx476304%_)
      (let ((_%self476313%_ _%self476303%_))
        (gerbil/interpreter#__record-call% _%self476313%_ _%stx476304%_))))
  (define gerbil/interpreter#__record-return%
    (lambda (_%self476163%_ _%stx476164%_)
      (let ((_%self476173%_ _%self476163%_))
        (let* ((_%__stx476660476661%_ _%stx476164%_)
               (_%$%g476186476208%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx476660476661%_)))))
          (let ((_%__kont476662476663%_
                 (lambda (_%$%g476188476260%_)
                   (let ((_%$%meta476278476280%_
                          (let () (##fast-call gx#stx-e _%$%g476188476260%_))))
                     (if _%$%meta476278476280%_
                         (let* ((_%meta476282%_ _%$%meta476278476280%_)
                                (_%$%_476283476285%_
                                 (let ()
                                   (##fast-call object? _%meta476282%_))))
                           (if _%$%_476283476285%_
                               (let* ((_%_476287%_ _%$%_476283476285%_)
                                      (_%$%contract476288476290%_
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%meta476282%_
                                          ':return-contract))))
                                 (if _%$%contract476288476290%_
                                     (let* ((_%contract476292%_
                                             _%$%contract476288476290%_)
                                            (_%$%check476293476295%_
                                             (let ()
                                               (declare (not safe))
                                               (_%contract476292%_
                                                _%meta476282%_))))
                                       (if _%$%check476293476295%_
                                           (let ((_%check476297%_
                                                  _%$%check476293476295%_))
                                             (let ((__tmp477079
                                                    (##unchecked-structure-ref
                                                     _%self476173%_
                                                     '3
                                                     '#f
                                                     '#f))
                                                   (__tmp477078
                                                    (cons _%meta476282%_
                                                          _%check476297%_)))
                                               (##fast-call
                                                hash-put!
                                                __tmp477079
                                                _%stx476164%_
                                                __tmp477078)))
                                           '#f))
                                     '#f))
                               '#f))
                         '#f))))
                (_%__kont476664476665%_ (lambda () '#!void)))
            (if (let () (##fast-call gx#stx-pair? _%__stx476660476661%_))
                (let ((_%$%e476189476220%_
                       (let () (##fast-call gx#stx-e _%__stx476660476661%_))))
                  (let ((_%$%tl476191476225%_ (##cdr _%$%e476189476220%_))
                        (_%$%hd476190476223%_ (##car _%$%e476189476220%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl476191476225%_))
                        (let ((_%$%e476192476228%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl476191476225%_))))
                          (let ((_%$%tl476194476233%_
                                 (##cdr _%$%e476192476228%_))
                                (_%$%hd476193476231%_
                                 (##car _%$%e476192476228%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd476193476231%_))
                                (let ((_%$%e476195476236%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd476193476231%_))))
                                  (let ((_%$%tl476197476241%_
                                         (##cdr _%$%e476195476236%_))
                                        (_%$%hd476196476239%_
                                         (##car _%$%e476195476236%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd476196476239%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@return
                                               _%$%hd476196476239%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl476197476241%_))
                                                (let ((_%$%e476198476244%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl476197476241%_))))
                                                  (let ((_%$%tl476200476249%_
                                                         (##cdr _%$%e476198476244%_))
                                                        (_%$%hd476199476247%_
                                                         (##car _%$%e476198476244%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl476200476249%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl476194476233%_))
                                                            (let ((_%$%e476201476252%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl476194476233%_))))
                      (let ((_%$%tl476203476257%_ (##cdr _%$%e476201476252%_))
                            (_%$%hd476202476255%_ (##car _%$%e476201476252%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl476203476257%_))
                            (_%__kont476662476663%_ _%$%hd476199476247%_)
                            (_%__kont476664476665%_))))
                    (_%__kont476664476665%_))
                (_%__kont476664476665%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont476664476665%_))
                                            (_%__kont476664476665%_))
                                        (_%__kont476664476665%_))))
                                (_%__kont476664476665%_))))
                        (_%__kont476664476665%_))))
                (_%__kont476664476665%_))))
        (let ()
          (##fast-call
           gxc#apply-begin-annotation%
           _%self476173%_
           _%stx476164%_)))))
  (define gerbil/interpreter#record-return%
    (lambda (_%self476141%_ _%stx476142%_)
      (let ((_%self476151%_ _%self476141%_))
        (gerbil/interpreter#__record-return% _%self476151%_ _%stx476142%_))))
  (define gerbil/interpreter#::interpreter-guards::t
    (let ((__tmp477081 (list gxc#::component-guards::t))
          (__tmp477080 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-guards::t
       '::interpreter-guards
       __tmp477081
       '(result)
       __tmp477080
       '#f)))
  (define gerbil/interpreter#::interpreter-guards?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-guards::t)))
  (define gerbil/interpreter#::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#__make-::interpreter-guards__%
    (lambda (_%@@keywords476097%_
             _%$%guards476093476098%_
             _%$%result476094476100%_)
      (let* ((_%guards476103%_
              (if (eq? _%$%guards476093476098%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476093476098%_))
             (_%result476105%_
              (if (eq? _%$%result476094476100%_ absent-value)
                  '#f
                  _%$%result476094476100%_))
             (_%guards476116%_ _%guards476103%_))
        (##structure
         gerbil/interpreter#::interpreter-guards::t
         _%guards476116%_
         _%result476105%_))))
  (define gerbil/interpreter#__make-::interpreter-guards__@
    (letrec ((_g477084_
              (lambda (_g477085_
                       #!optional
                       (_g477087_ '#!missing-argument)
                       #!rest
                       _g477086_)
                (if (##vector? _g477085_)
                    (let _g477088_ ((_g477090_ _g477087_) (_g477091_ #f))
                      (cond ((##not (##pair? _g477090_))
                             (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477087_))
                            ((##keyword? (##car _g477090_))
                             (let _g477089_ ((_g477090_ _g477090_)
                                             (_g477082_ absent-value)
                                             (_g477083_ absent-value))
                               (if (##pair? _g477090_)
                                   (let ((_g477092_ (##car _g477090_))
                                         (_g477093_ (##cdr _g477090_)))
                                     (cond ((##not (##pair? _g477093_))
                                            (##apply keyword-dispatch
                                                     _g477085_
                                                     _g477084_
                                                     _g477087_))
                                           ((and (##eq? _g477092_ 'guards:)
                                                 (##eq? _g477082_
                                                        absent-value))
                                            (_g477089_
                                             (##cdr _g477093_)
                                             (##car _g477093_)
                                             _g477083_))
                                           ((and (##eq? _g477092_ 'result:)
                                                 (##eq? _g477083_
                                                        absent-value))
                                            (_g477089_
                                             (##cdr _g477093_)
                                             _g477082_
                                             (##car _g477093_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477085_
                                                     _g477084_
                                                     _g477087_))))
                                   (if _g477091_
                                       (begin
                                         (##set-cdr! _g477091_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                                  #f
                                                  _g477082_
                                                  _g477083_
                                                  _g477087_))
                                       (gerbil/interpreter#__make-::interpreter-guards__%
                                        #f
                                        _g477082_
                                        _g477083_)))))
                            ((or (##eq? (##car _g477090_) '#!key)
                                 (##eq? (##car _g477090_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477085_
                                      _g477084_
                                      _g477087_))
                            (else (_g477088_ (##cdr _g477090_) _g477090_))))
                    (##apply gerbil/interpreter#__make-::interpreter-guards__%
                             _g477085_
                             (symbolic-table-ref
                              _g477085_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477085_
                              'result:
                              absent-value)
                             (if (##eq? _g477087_ '#!missing-argument)
                                 _g477086_
                                 (##cons _g477087_ _g477086_)))))))
      _g477084_))
  (define gerbil/interpreter#__make-::interpreter-guards
    (lambda _%$%args476095476138%_
      (gerbil/interpreter#__make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args476095476138%_)))
  (define gerbil/interpreter#make-::interpreter-guards__%
    (lambda (_%@@keywords476047%_
             _%$%guards476043476048%_
             _%$%result476044476050%_)
      (let* ((_%guards476053%_
              (if (eq? _%$%guards476043476048%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476043476048%_))
             (_%result476055%_
              (if (eq? _%$%result476044476050%_ absent-value)
                  '#f
                  _%$%result476044476050%_))
             (_%guards476067%_
              (let ((_g477017_ _%guards476053%_))
                (if (##structure-direct-instance-of? _g477017_ 'HashTable::t)
                    _g477017_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477017_))))))
        (gerbil/interpreter#__make-::interpreter-guards__%
         '#f
         _%guards476067%_
         _%result476055%_))))
  (define gerbil/interpreter#make-::interpreter-guards__@
    (letrec ((_g477096_
              (lambda (_g477097_
                       #!optional
                       (_g477099_ '#!missing-argument)
                       #!rest
                       _g477098_)
                (if (##vector? _g477097_)
                    (let _g477100_ ((_g477102_ _g477099_) (_g477103_ #f))
                      (cond ((##not (##pair? _g477102_))
                             (##apply gerbil/interpreter#make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477099_))
                            ((##keyword? (##car _g477102_))
                             (let _g477101_ ((_g477102_ _g477102_)
                                             (_g477094_ absent-value)
                                             (_g477095_ absent-value))
                               (if (##pair? _g477102_)
                                   (let ((_g477104_ (##car _g477102_))
                                         (_g477105_ (##cdr _g477102_)))
                                     (cond ((##not (##pair? _g477105_))
                                            (##apply keyword-dispatch
                                                     _g477097_
                                                     _g477096_
                                                     _g477099_))
                                           ((and (##eq? _g477104_ 'guards:)
                                                 (##eq? _g477094_
                                                        absent-value))
                                            (_g477101_
                                             (##cdr _g477105_)
                                             (##car _g477105_)
                                             _g477095_))
                                           ((and (##eq? _g477104_ 'result:)
                                                 (##eq? _g477095_
                                                        absent-value))
                                            (_g477101_
                                             (##cdr _g477105_)
                                             _g477094_
                                             (##car _g477105_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477097_
                                                     _g477096_
                                                     _g477099_))))
                                   (if _g477103_
                                       (begin
                                         (##set-cdr! _g477103_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-guards__%
                                                  #f
                                                  _g477094_
                                                  _g477095_
                                                  _g477099_))
                                       (gerbil/interpreter#make-::interpreter-guards__%
                                        #f
                                        _g477094_
                                        _g477095_)))))
                            ((or (##eq? (##car _g477102_) '#!key)
                                 (##eq? (##car _g477102_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477097_
                                      _g477096_
                                      _g477099_))
                            (else (_g477100_ (##cdr _g477102_) _g477102_))))
                    (##apply gerbil/interpreter#make-::interpreter-guards__%
                             _g477097_
                             (symbolic-table-ref
                              _g477097_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477097_
                              'result:
                              absent-value)
                             (if (##eq? _g477099_ '#!missing-argument)
                                 _g477098_
                                 (##cons _g477099_ _g477098_)))))))
      _g477096_))
  (define gerbil/interpreter#make-::interpreter-guards
    (lambda _%$%args476045476089%_
      (gerbil/interpreter#make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args476045476089%_)))
  (define gerbil/interpreter#__::interpreter-guards-guards-set!
    (lambda (_%$obj476017%_ _%guards476018%_)
      (let* ((_%$obj476027%_ _%$obj476017%_)
             (_%guards476032%_ _%guards476018%_))
        (##unchecked-structure-set!
         _%$obj476027%_
         _%guards476032%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-guards-guards-set!
    (lambda (_%$obj475987%_ _%guards475989%_)
      (let* ((_%$obj476002%_
              (let ((_%val475999%_ _%$obj475987%_))
                (if (##structure-direct-instance-of?
                     _%val475999%_
                     'gerbil/interpreter#::interpreter-guards::t)
                    _%val475999%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(::interpreter-guards? val)
                         'value:
                         _%val475999%_))
                      '#!void))))
             (_%guards476007%_
              (let ((_g477018_ _%guards475989%_))
                (if (##structure-direct-instance-of? _g477018_ 'HashTable::t)
                    _g477018_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477018_))))))
        (gerbil/interpreter#__::interpreter-guards-guards-set!
         _%$obj476002%_
         _%guards476007%_))))
  (define gerbil/interpreter#::interpreter-guards-bind-methods!
    (let ((__tmp477106
           (lambda ()
             (force gxc#::component-guards-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-annotation
                gerbil/interpreter#guard-return%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-guards::t)))))
      (##fast-call make-atomic-promise __tmp477106)))
  (define gerbil/interpreter#__guard-interpreter-calls__%
    (lambda (_%@@keywords475923%_
             _%$%guards475919475924%_
             _%$%result475920475925%_
             _%stx475926%_)
      (let* ((_%guards475928%_
              (if (eq? _%$%guards475919475924%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards475919475924%_))
             (_%result475930%_
              (if (eq? _%$%result475920475925%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result475920475925%_))
             (_%guards475941%_ _%guards475928%_))
        (force gerbil/interpreter#::interpreter-guards-bind-methods!)
        (let* ((_%self475968%_
                (let* ((_%guards475953%_ _%guards475941%_)
                       (_%result475956%_ _%result475930%_)
                       (_%guards475960%_ _%guards475953%_))
                  (gerbil/interpreter#__make-::interpreter-guards__%
                   '#f
                   _%guards475960%_
                   _%result475956%_)))
               (__tmp477107
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self475968%_
                     _%stx475926%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp477107
           gxc#current-compile-method
           _%self475968%_)))))
  (define gerbil/interpreter#__guard-interpreter-calls__@
    (letrec ((_g477110_
              (lambda (_g477111_
                       #!optional
                       (_g477113_ '#!missing-argument)
                       #!rest
                       _g477112_)
                (if (##vector? _g477111_)
                    (let _g477114_ ((_g477116_ _g477113_) (_g477117_ #f))
                      (cond ((##not (##pair? _g477116_))
                             (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477113_))
                            ((##keyword? (##car _g477116_))
                             (let _g477115_ ((_g477116_ _g477116_)
                                             (_g477108_ absent-value)
                                             (_g477109_ absent-value))
                               (if (##pair? _g477116_)
                                   (let ((_g477118_ (##car _g477116_))
                                         (_g477119_ (##cdr _g477116_)))
                                     (cond ((##not (##pair? _g477119_))
                                            (##apply keyword-dispatch
                                                     _g477111_
                                                     _g477110_
                                                     _g477113_))
                                           ((and (##eq? _g477118_ 'guards:)
                                                 (##eq? _g477108_
                                                        absent-value))
                                            (_g477115_
                                             (##cdr _g477119_)
                                             (##car _g477119_)
                                             _g477109_))
                                           ((and (##eq? _g477118_ 'result:)
                                                 (##eq? _g477109_
                                                        absent-value))
                                            (_g477115_
                                             (##cdr _g477119_)
                                             _g477108_
                                             (##car _g477119_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477111_
                                                     _g477110_
                                                     _g477113_))))
                                   (if _g477117_
                                       (begin
                                         (##set-cdr! _g477117_ '())
                                         (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                                  #f
                                                  _g477108_
                                                  _g477109_
                                                  _g477113_))
                                       (gerbil/interpreter#__guard-interpreter-calls__%
                                        #f
                                        _g477108_
                                        _g477109_)))))
                            ((or (##eq? (##car _g477116_) '#!key)
                                 (##eq? (##car _g477116_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477111_
                                      _g477110_
                                      _g477113_))
                            (else (_g477114_ (##cdr _g477116_) _g477116_))))
                    (##apply gerbil/interpreter#__guard-interpreter-calls__%
                             _g477111_
                             (symbolic-table-ref
                              _g477111_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477111_
                              'result:
                              absent-value)
                             (if (##eq? _g477113_ '#!missing-argument)
                                 _g477112_
                                 (##cons _g477113_ _g477112_)))))))
      _g477110_))
  (define gerbil/interpreter#__guard-interpreter-calls
    (lambda _%$%args475921475983%_
      (gerbil/interpreter#__guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args475921475983%_)))
  (define gerbil/interpreter#guard-interpreter-calls__%
    (lambda (_%@@keywords475874%_
             _%$%guards475870475875%_
             _%$%result475871475876%_
             _%stx475877%_)
      (let* ((_%guards475880%_
              (if (eq? _%$%guards475870475875%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards475870475875%_))
             (_%result475882%_
              (if (eq? _%$%result475871475876%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result475871475876%_))
             (_%guards475893%_
              (let ((_g477019_ _%guards475880%_))
                (if (##structure-direct-instance-of? _g477019_ 'HashTable::t)
                    _g477019_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477019_))))))
        (gerbil/interpreter#__guard-interpreter-calls__%
         '#f
         _%guards475893%_
         _%result475882%_
         _%stx475877%_))))
  (define gerbil/interpreter#guard-interpreter-calls__@
    (letrec ((_g477122_
              (lambda (_g477123_
                       #!optional
                       (_g477125_ '#!missing-argument)
                       #!rest
                       _g477124_)
                (if (##vector? _g477123_)
                    (let _g477126_ ((_g477128_ _g477125_) (_g477129_ #f))
                      (cond ((##not (##pair? _g477128_))
                             (##apply gerbil/interpreter#guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477125_))
                            ((##keyword? (##car _g477128_))
                             (let _g477127_ ((_g477128_ _g477128_)
                                             (_g477120_ absent-value)
                                             (_g477121_ absent-value))
                               (if (##pair? _g477128_)
                                   (let ((_g477130_ (##car _g477128_))
                                         (_g477131_ (##cdr _g477128_)))
                                     (cond ((##not (##pair? _g477131_))
                                            (##apply keyword-dispatch
                                                     _g477123_
                                                     _g477122_
                                                     _g477125_))
                                           ((and (##eq? _g477130_ 'guards:)
                                                 (##eq? _g477120_
                                                        absent-value))
                                            (_g477127_
                                             (##cdr _g477131_)
                                             (##car _g477131_)
                                             _g477121_))
                                           ((and (##eq? _g477130_ 'result:)
                                                 (##eq? _g477121_
                                                        absent-value))
                                            (_g477127_
                                             (##cdr _g477131_)
                                             _g477120_
                                             (##car _g477131_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477123_
                                                     _g477122_
                                                     _g477125_))))
                                   (if _g477129_
                                       (begin
                                         (##set-cdr! _g477129_ '())
                                         (##apply gerbil/interpreter#guard-interpreter-calls__%
                                                  #f
                                                  _g477120_
                                                  _g477121_
                                                  _g477125_))
                                       (gerbil/interpreter#guard-interpreter-calls__%
                                        #f
                                        _g477120_
                                        _g477121_)))))
                            ((or (##eq? (##car _g477128_) '#!key)
                                 (##eq? (##car _g477128_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477123_
                                      _g477122_
                                      _g477125_))
                            (else (_g477126_ (##cdr _g477128_) _g477128_))))
                    (##apply gerbil/interpreter#guard-interpreter-calls__%
                             _g477123_
                             (symbolic-table-ref
                              _g477123_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477123_
                              'result:
                              absent-value)
                             (if (##eq? _g477125_ '#!missing-argument)
                                 _g477124_
                                 (##cons _g477125_ _g477124_)))))))
      _g477122_))
  (define gerbil/interpreter#guard-interpreter-calls
    (lambda _%$%args475872475915%_
      (gerbil/interpreter#guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args475872475915%_)))
  (define gerbil/interpreter#__guard-return%
    (lambda (_%self475212%_ _%stx475213%_)
      (let ((_%self475222%_ _%self475212%_))
        (letrec ((_%rewrite475234%_
                  (lambda (_%expr475867%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self475222%_
                       _%expr475867%_))))
                 (_%guard475235%_
                  (lambda (_%meta475308%_ _%check475309%_ _%body475310%_)
                    (letrec ((_%matches?475312%_
                              (lambda (_%other475862%_)
                                (if _%other475862%_
                                    (let ((_%$e475864%_
                                           (eq? _%meta475308%_
                                                _%other475862%_)))
                                      (if _%$e475864%_
                                          _%$e475864%_
                                          (let ((__method477020
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%meta475308%_
                                                    ':same-type?))))
                                            (if __method477020
                                                (let ()
                                                  (declare (not safe))
                                                  (__method477020
                                                   _%meta475308%_
                                                   _%other475862%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%meta475308%_
                                                           ':same-type?))
                                                  '#!void)))))
                                    '#f))))
                      (let _%tail475314%_ ((_%expr475316%_ _%body475310%_))
                        (let* ((_%__stx476706476707%_ _%expr475316%_)
                               (_%$%g475323475419%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx476706476707%_)))))
                          (let ((_%__kont476708476709%_
                                 (lambda (_%$%g475325475840%_
                                          _%$%g475326475841%_
                                          _%$%g475327475842%_)
                                   (let ((__tmp477132
                                          (cons '%#if
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (_%rewrite475234%_
                                                         _%$%g475327475842%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail475314%_
                                                               _%$%g475326475841%_))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (_%tail475314%_ _%$%g475325475840%_))
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477132
                                      _%expr475316%_))))
                                (_%__kont476710476711%_
                                 (lambda (_%$%g475340475779%_
                                          _%$%g475341475780%_)
                                   (let ((__tmp477133
                                          (cons '%#begin
                                                (append (map _%rewrite475234%_
                                                             (let ((__tmp477134
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g475795475798%_ _%$%g475796475800%_)
                              (cons _%$%g475795475798%_ _%$%g475796475800%_))))
                       (##fast-call
                        foldr__0
                        __tmp477134
                        '()
                        _%$%g475341475780%_)))
                (cons (let ()
                        (declare (not safe))
                        (_%tail475314%_ _%$%g475340475779%_))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477133
                                      _%expr475316%_))))
                                (_%__kont476714476715%_
                                 (lambda (_%$%g475357475608%_
                                          _%$%g475358475609%_
                                          _%$%g475359475610%_
                                          _%$%g475360475611%_)
                                   (let* ((_%$%g475631475654%_
                                           (lambda (_%$%g475632475651%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g475632475651%_))))
                                          (_%$%g475630475726%_
                                           (lambda (_%$%g475632475657%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g475632475657%_))
                                                 (let ((_%$%e475635475659%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%g475632475657%_))))
                                                   (let ((_%$%hd475636475662%_
                                                          (##car _%$%e475635475659%_))
                                                         (_%$%tl475637475664%_
                                                          (##cdr _%$%e475635475659%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd475636475662%_))
                                                         (let ((_g477135_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd475636475662%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target475638475667%_
                            (##values-ref _g477135_ 0))
                           (_%$%tl475640475669%_ (##values-ref _g477135_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl475640475669%_))
                           (letrec ((_%$%loop475641475672%_
                                     (lambda (_%$%hd475639475675%_
                                              _%$%rhs475645475677%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd475639475675%_))
                                           (let ((_%$%e475642475679%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%hd475639475675%_))))
                                             (let ((_%$%lp-hd475643475682%_
                                                    (##car _%$%e475642475679%_))
                                                   (_%$%lp-tl475644475684%_
                                                    (##cdr _%$%e475642475679%_)))
                                               (let ((__tmp477136
                                                      (cons _%$%lp-hd475643475682%_
                                                            _%$%rhs475645475677%_)))
                                                 (declare (not safe))
                                                 (_%$%loop475641475672%_
                                                  _%$%lp-tl475644475684%_
                                                  __tmp477136))))
                                           (let ((_%$%rhs475646475687%_
                                                  (reverse _%$%rhs475645475677%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl475637475664%_))
                                                 (let ((_%$%e475647475689%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%tl475637475664%_))))
                                                   (let ((_%$%hd475648475692%_
                                                          (##car _%$%e475647475689%_))
                                                         (_%$%tl475649475694%_
                                                          (##cdr _%$%e475647475689%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl475649475694%_))
                                                         (let ((__tmp477137
                                                                (cons _%$%g475360475611%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%rhs475646475687%_
                                         _%$%g475359475610%_))
                                      (let ((__tmp477138
                                             (lambda (_%$%g475715475719%_
                                                      _%$%g475716475721%_
                                                      _%$%g475717475723%_)
                                               (cons (cons _%$%g475716475721%_
                                                           (cons _%$%g475715475719%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g475717475723%_))))
                                        (##fast-call
                                         foldr__1
                                         __tmp477138
                                         '()
                                         _%$%rhs475646475687%_
                                         _%$%g475359475610%_)))
                                    (cons _%$%hd475648475692%_ '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp477137
                    _%expr475316%_))
                 (let ()
                   (declare (not safe))
                   (_%$%g475631475654%_ _%$%g475632475657%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g475631475654%_
                                                    _%$%g475632475657%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop475641475672%_
                                _%$%target475638475667%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g475631475654%_ _%$%g475632475657%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g475631475654%_ _%$%g475632475657%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g475631475654%_
                                                    _%$%g475632475657%_)))))
                                          (__tmp477139
                                           (list (map _%rewrite475234%_
                                                      (let ((__tmp477140
                                                             (lambda (_%$%g475728475731%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g475729475733%_)
                       (cons _%$%g475728475731%_ _%$%g475729475733%_))))
                (##fast-call foldr__0 __tmp477140 '() _%$%g475358475609%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tail475314%_
                                                    _%$%g475357475608%_)))))
                                     (declare (not safe))
                                     (_%$%g475630475726%_ __tmp477139))))
                                (_%__kont476718476719%_
                                 (lambda (_%$%g475387475520%_
                                          _%$%g475388475521%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%rewrite475234%_ _%expr475316%_))))
                                (_%__kont476720476721%_
                                 (lambda (_%$%g475404475455%_
                                          _%$%g475405475456%_)
                                   (let ((__tmp477141
                                          (cons '%#begin-annotation
                                                (cons _%$%g475405475456%_
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail475314%_
                                                               _%$%g475404475455%_))
                                                            '())))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477141
                                      _%expr475316%_))))
                                (_%__kont476722476723%_
                                 (lambda ()
                                   (if (let ((__tmp477142
                                              ((##unchecked-structure-ref
                                                _%self475222%_
                                                '2
                                                '#f
                                                '#f)
                                               _%expr475316%_)))
                                         (declare (not safe))
                                         (_%matches?475312%_ __tmp477142))
                                       (let ()
                                         (declare (not safe))
                                         (_%rewrite475234%_ _%expr475316%_))
                                       (let ((__tmp477143
                                              (let ((__tmp477144
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%rewrite475234%_
                                                        _%expr475316%_))))
                                                (##fast-call
                                                 gxc#apply-value-check
                                                 _%check475309%_
                                                 __tmp477144))))
                                         (##fast-call
                                          gxc#xform-wrap-source
                                          __tmp477143
                                          _%expr475316%_))))))
                            (let* ((_%__match476853476854%_
                                    (lambda (_%$%e475406475431%_
                                             _%$%hd475407475434%_
                                             _%$%tl475408475436%_
                                             _%$%e475409475439%_
                                             _%$%hd475410475442%_
                                             _%$%tl475411475444%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475411475444%_))
                                          (let ((_%$%e475412475447%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475411475444%_))))
                                            (let ((_%$%tl475414475452%_
                                                   (##cdr _%$%e475412475447%_))
                                                  (_%$%hd475413475450%_
                                                   (##car _%$%e475412475447%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475414475452%_))
                                                  (_%__kont476720476721%_
                                                   _%$%hd475413475450%_
                                                   _%$%hd475410475442%_)
                                                  (_%__kont476722476723%_))))
                                          (_%__kont476722476723%_))))
                                   (_%__match476837476838%_
                                    (lambda (_%$%e475389475480%_
                                             _%$%hd475390475483%_
                                             _%$%tl475391475485%_
                                             _%$%e475392475488%_
                                             _%$%hd475393475491%_
                                             _%$%tl475394475493%_
                                             _%$%e475395475496%_
                                             _%$%hd475396475499%_
                                             _%$%tl475397475501%_
                                             _%$%e475398475504%_
                                             _%$%hd475399475507%_
                                             _%$%tl475400475509%_
                                             _%$%e475401475512%_
                                             _%$%hd475402475515%_
                                             _%$%tl475403475517%_)
                                      (let ((_%$%g475387475520%_
                                             _%$%hd475399475507%_)
                                            (_%$%g475388475521%_
                                             _%$%hd475396475499%_))
                                        (if (and (memq (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%g475388475521%_))
                                                       '(@type @return))
                                                 (let ((__tmp477145
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g475387475520%_))))
                                                   (declare (not safe))
                                                   (_%matches?475312%_
                                                    __tmp477145)))
                                            (_%__kont476718476719%_
                                             _%$%g475387475520%_
                                             _%$%g475388475521%_)
                                            (_%__kont476720476721%_
                                             _%$%hd475402475515%_
                                             _%$%hd475393475491%_)))))
                                   (_%__match476805476806%_
                                    (lambda (_%$%e475389475480%_
                                             _%$%hd475390475483%_
                                             _%$%tl475391475485%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd475390475483%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd475390475483%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl475391475485%_))
                                                  (let ((_%$%e475392475488%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl475391475485%_))))
                                                    (let ((_%$%tl475394475493%_
                                                           (##cdr _%$%e475392475488%_))
                                                          (_%$%hd475393475491%_
                                                           (##car _%$%e475392475488%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd475393475491%_))
                                                          (let ((_%$%e475395475496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd475393475491%_))))
                    (let ((_%$%tl475397475501%_ (##cdr _%$%e475395475496%_))
                          (_%$%hd475396475499%_ (##car _%$%e475395475496%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl475397475501%_))
                          (let ((_%$%e475398475504%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl475397475501%_))))
                            (let ((_%$%tl475400475509%_
                                   (##cdr _%$%e475398475504%_))
                                  (_%$%hd475399475507%_
                                   (##car _%$%e475398475504%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl475400475509%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl475394475493%_))
                                      (let ((_%$%e475401475512%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl475394475493%_))))
                                        (let ((_%$%tl475403475517%_
                                               (##cdr _%$%e475401475512%_))
                                              (_%$%hd475402475515%_
                                               (##car _%$%e475401475512%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl475403475517%_))
                                              (_%__match476837476838%_
                                               _%$%e475389475480%_
                                               _%$%hd475390475483%_
                                               _%$%tl475391475485%_
                                               _%$%e475392475488%_
                                               _%$%hd475393475491%_
                                               _%$%tl475394475493%_
                                               _%$%e475395475496%_
                                               _%$%hd475396475499%_
                                               _%$%tl475397475501%_
                                               _%$%e475398475504%_
                                               _%$%hd475399475507%_
                                               _%$%tl475400475509%_
                                               _%$%e475401475512%_
                                               _%$%hd475402475515%_
                                               _%$%tl475403475517%_)
                                              (_%__kont476722476723%_))))
                                      (_%__kont476722476723%_))
                                  (_%__match476853476854%_
                                   _%$%e475389475480%_
                                   _%$%hd475390475483%_
                                   _%$%tl475391475485%_
                                   _%$%e475392475488%_
                                   _%$%hd475393475491%_
                                   _%$%tl475394475493%_))))
                          (_%__match476853476854%_
                           _%$%e475389475480%_
                           _%$%hd475390475483%_
                           _%$%tl475391475485%_
                           _%$%e475392475488%_
                           _%$%hd475393475491%_
                           _%$%tl475394475493%_))))
                  (_%__match476853476854%_
                   _%$%e475389475480%_
                   _%$%hd475390475483%_
                   _%$%tl475391475485%_
                   _%$%e475392475488%_
                   _%$%hd475393475491%_
                   _%$%tl475394475493%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont476722476723%_))
                                              (_%__kont476722476723%_))
                                          (_%__kont476722476723%_))))
                                   (_%__match476799476800%_
                                    (lambda (_%$%e475361475544%_
                                             _%$%hd475362475547%_
                                             _%$%tl475363475549%_
                                             _%$%e475364475552%_
                                             _%$%hd475365475555%_
                                             _%$%tl475366475557%_
                                             _%__splice476716476717%_
                                             _%$%target475367475560%_
                                             _%$%tl475369475562%_)
                                      (letrec ((_%$%loop475370475565%_
                                                (lambda (_%$%hd475368475568%_
                                                         _%$%rhs475374475570%_
                                                         _%$%hd475375475571%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd475368475568%_))
                                                      (let ((_%$%e475371475573%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd475368475568%_))))
                                                        (let ((_%$%lp-tl475373475578%_
                                                               (##cdr _%$%e475371475573%_))
                                                              (_%$%lp-hd475372475576%_
                                                               (##car _%$%e475371475573%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd475372475576%_))
                      (let ((_%$%e475378475581%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd475372475576%_))))
                        (let ((_%$%tl475380475586%_
                               (##cdr _%$%e475378475581%_))
                              (_%$%hd475379475584%_
                               (##car _%$%e475378475581%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl475380475586%_))
                              (let ((_%$%e475381475589%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl475380475586%_))))
                                (let ((_%$%tl475383475594%_
                                       (##cdr _%$%e475381475589%_))
                                      (_%$%hd475382475592%_
                                       (##car _%$%e475381475589%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl475383475594%_))
                                      (let ((__tmp477147
                                             (cons _%$%hd475382475592%_
                                                   _%$%rhs475374475570%_))
                                            (__tmp477146
                                             (cons _%$%hd475379475584%_
                                                   _%$%hd475375475571%_)))
                                        (declare (not safe))
                                        (_%$%loop475370475565%_
                                         _%$%lp-tl475373475578%_
                                         __tmp477147
                                         __tmp477146))
                                      (_%__match476805476806%_
                                       _%$%e475361475544%_
                                       _%$%hd475362475547%_
                                       _%$%tl475363475549%_))))
                              (_%__match476805476806%_
                               _%$%e475361475544%_
                               _%$%hd475362475547%_
                               _%$%tl475363475549%_))))
                      (_%__match476805476806%_
                       _%$%e475361475544%_
                       _%$%hd475362475547%_
                       _%$%tl475363475549%_))))
              (let ((_%$%hd475377475598%_ (reverse _%$%hd475375475571%_))
                    (_%$%rhs475376475597%_ (reverse _%$%rhs475374475570%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl475366475557%_))
                    (let ((_%$%e475384475600%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl475366475557%_))))
                      (let ((_%$%tl475386475605%_ (##cdr _%$%e475384475600%_))
                            (_%$%hd475385475603%_ (##car _%$%e475384475600%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl475386475605%_))
                            (let ((_%$%g475357475608%_ _%$%hd475385475603%_)
                                  (_%$%g475358475609%_ _%$%rhs475376475597%_)
                                  (_%$%g475359475610%_ _%$%hd475377475598%_)
                                  (_%$%g475360475611%_ _%$%hd475362475547%_))
                              (if (memq (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g475360475611%_))
                                        '(%#let-values
                                          %#letrec-values
                                          %#letrec*-values))
                                  (_%__kont476714476715%_
                                   _%$%g475357475608%_
                                   _%$%g475358475609%_
                                   _%$%g475359475610%_
                                   _%$%g475360475611%_)
                                  (_%__match476805476806%_
                                   _%$%e475361475544%_
                                   _%$%hd475362475547%_
                                   _%$%tl475363475549%_)))
                            (_%__match476805476806%_
                             _%$%e475361475544%_
                             _%$%hd475362475547%_
                             _%$%tl475363475549%_))))
                    (_%__match476805476806%_
                     _%$%e475361475544%_
                     _%$%hd475362475547%_
                     _%$%tl475363475549%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop475370475565%_
                                           _%$%target475367475560%_
                                           '()
                                           '())))))
                                   (_%__match476791476792%_
                                    (lambda (_%$%e475361475544%_
                                             _%$%hd475362475547%_
                                             _%$%tl475363475549%_
                                             _%$%e475364475552%_
                                             _%$%hd475365475555%_
                                             _%$%tl475366475557%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair/null?
                                             _%$%hd475365475555%_))
                                          (let ((_%__splice476716476717%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-split-splice->vector
                                                    _%$%hd475365475555%_
                                                    '0))))
                                            (let ((_%$%tl475369475562%_
                                                   (##vector-ref
                                                    _%__splice476716476717%_
                                                    '1))
                                                  (_%$%target475367475560%_
                                                   (##vector-ref
                                                    _%__splice476716476717%_
                                                    '0)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475369475562%_))
                                                  (_%__match476799476800%_
                                                   _%$%e475361475544%_
                                                   _%$%hd475362475547%_
                                                   _%$%tl475363475549%_
                                                   _%$%e475364475552%_
                                                   _%$%hd475365475555%_
                                                   _%$%tl475366475557%_
                                                   _%__splice476716476717%_
                                                   _%$%target475367475560%_
                                                   _%$%tl475369475562%_)
                                                  (_%__match476805476806%_
                                                   _%$%e475361475544%_
                                                   _%$%hd475362475547%_
                                                   _%$%tl475363475549%_))))
                                          (_%__match476805476806%_
                                           _%$%e475361475544%_
                                           _%$%hd475362475547%_
                                           _%$%tl475363475549%_))))
                                   (_%__match476785476786%_
                                    (lambda (_%$%e475361475544%_
                                             _%$%hd475362475547%_
                                             _%$%tl475363475549%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475363475549%_))
                                          (let ((_%$%e475364475552%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475363475549%_))))
                                            (let ((_%$%tl475366475557%_
                                                   (##cdr _%$%e475364475552%_))
                                                  (_%$%hd475365475555%_
                                                   (##car _%$%e475364475552%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd475365475555%_))
                                                  (let ((_%__splice476716476717%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd475365475555%_
                                                            '0))))
                                                    (let ((_%$%tl475369475562%_
                                                           (##vector-ref
                                                            _%__splice476716476717%_
                                                            '1))
                                                          (_%$%target475367475560%_
                                                           (##vector-ref
                                                            _%__splice476716476717%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl475369475562%_))
                                                          (_%__match476799476800%_
                                                           _%$%e475361475544%_
                                                           _%$%hd475362475547%_
                                                           _%$%tl475363475549%_
                                                           _%$%e475364475552%_
                                                           _%$%hd475365475555%_
                                                           _%$%tl475366475557%_
                                                           _%__splice476716476717%_
                                                           _%$%target475367475560%_
                                                           _%$%tl475369475562%_)
                                                          (_%__match476805476806%_
                                                           _%$%e475361475544%_
                                                           _%$%hd475362475547%_
                                                           _%$%tl475363475549%_))))
                                                  (_%__match476805476806%_
                                                   _%$%e475361475544%_
                                                   _%$%hd475362475547%_
                                                   _%$%tl475363475549%_))))
                                          (_%__match476805476806%_
                                           _%$%e475361475544%_
                                           _%$%hd475362475547%_
                                           _%$%tl475363475549%_))))
                                   (_%__match476779476780%_
                                    (lambda (_%$%e475342475741%_
                                             _%$%hd475343475744%_
                                             _%$%tl475344475746%_
                                             _%__splice476712476713%_
                                             _%$%target475345475749%_
                                             _%$%tl475347475751%_
                                             _%$%e475354475754%_
                                             _%$%hd475355475757%_
                                             _%$%tl475356475759%_)
                                      (letrec ((_%$%loop475348475762%_
                                                (lambda (_%$%hd475346475765%_
                                                         _%$%step475352475767%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd475346475765%_))
                                                      (let ((_%$%e475349475769%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd475346475765%_))))
                                                        (let ((_%$%lp-tl475351475774%_
                                                               (##cdr _%$%e475349475769%_))
                                                              (_%$%lp-hd475350475772%_
                                                               (##car _%$%e475349475769%_)))
                                                          (let ((__tmp477148
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd475350475772%_
                               _%$%step475352475767%_)))
                    (declare (not safe))
                    (_%$%loop475348475762%_
                     _%$%lp-tl475351475774%_
                     __tmp477148))))
              (let ((_%$%step475353475777%_ (reverse _%$%step475352475767%_)))
                (_%__kont476710476711%_
                 _%$%hd475355475757%_
                 _%$%step475353475777%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop475348475762%_
                                           _%$%target475345475749%_
                                           '())))))
                                   (_%__match476761476762%_
                                    (lambda (_%$%e475342475741%_
                                             _%$%hd475343475744%_
                                             _%$%tl475344475746%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin
                                             _%$%hd475343475744%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%tl475344475746%_))
                                              (if (fx>= (let ()
                                                          (##fast-call
                                                           gx#stx-length
                                                           _%$%tl475344475746%_))
                                                        '1)
                                                  (let ((_%__splice476712476713%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl475344475746%_
                                                            '1))))
                                                    (let ((_%$%tl475347475751%_
                                                           (##vector-ref
                                                            _%__splice476712476713%_
                                                            '1))
                                                          (_%$%target475345475749%_
                                                           (##vector-ref
                                                            _%__splice476712476713%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl475347475751%_))
                                                          (let ((_%$%e475354475754%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl475347475751%_))))
                    (let ((_%$%tl475356475759%_ (##cdr _%$%e475354475754%_))
                          (_%$%hd475355475757%_ (##car _%$%e475354475754%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl475356475759%_))
                          (_%__match476779476780%_
                           _%$%e475342475741%_
                           _%$%hd475343475744%_
                           _%$%tl475344475746%_
                           _%__splice476712476713%_
                           _%$%target475345475749%_
                           _%$%tl475347475751%_
                           _%$%e475354475754%_
                           _%$%hd475355475757%_
                           _%$%tl475356475759%_)
                          (_%__match476785476786%_
                           _%$%e475342475741%_
                           _%$%hd475343475744%_
                           _%$%tl475344475746%_))))
                  (_%__match476785476786%_
                   _%$%e475342475741%_
                   _%$%hd475343475744%_
                   _%$%tl475344475746%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match476785476786%_
                                                   _%$%e475342475741%_
                                                   _%$%hd475343475744%_
                                                   _%$%tl475344475746%_))
                                              (_%__match476785476786%_
                                               _%$%e475342475741%_
                                               _%$%hd475343475744%_
                                               _%$%tl475344475746%_))
                                          (_%__match476785476786%_
                                           _%$%e475342475741%_
                                           _%$%hd475343475744%_
                                           _%$%tl475344475746%_)))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx476706476707%_))
                                  (let ((_%$%e475328475808%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx476706476707%_))))
                                    (let ((_%$%tl475330475813%_
                                           (##cdr _%$%e475328475808%_))
                                          (_%$%hd475329475811%_
                                           (##car _%$%e475328475808%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd475329475811%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd475329475811%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl475330475813%_))
                                                  (let ((_%$%e475331475816%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl475330475813%_))))
                                                    (let ((_%$%tl475333475821%_
                                                           (##cdr _%$%e475331475816%_))
                                                          (_%$%hd475332475819%_
                                                           (##car _%$%e475331475816%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl475333475821%_))
                                                          (let ((_%$%e475334475824%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl475333475821%_))))
                    (let ((_%$%tl475336475829%_ (##cdr _%$%e475334475824%_))
                          (_%$%hd475335475827%_ (##car _%$%e475334475824%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl475336475829%_))
                          (let ((_%$%e475337475832%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl475336475829%_))))
                            (let ((_%$%tl475339475837%_
                                   (##cdr _%$%e475337475832%_))
                                  (_%$%hd475338475835%_
                                   (##car _%$%e475337475832%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl475339475837%_))
                                  (_%__kont476708476709%_
                                   _%$%hd475338475835%_
                                   _%$%hd475335475827%_
                                   _%$%hd475332475819%_)
                                  (_%__match476791476792%_
                                   _%$%e475328475808%_
                                   _%$%hd475329475811%_
                                   _%$%tl475330475813%_
                                   _%$%e475331475816%_
                                   _%$%hd475332475819%_
                                   _%$%tl475333475821%_))))
                          (_%__match476791476792%_
                           _%$%e475328475808%_
                           _%$%hd475329475811%_
                           _%$%tl475330475813%_
                           _%$%e475331475816%_
                           _%$%hd475332475819%_
                           _%$%tl475333475821%_))))
                  (_%__match476791476792%_
                   _%$%e475328475808%_
                   _%$%hd475329475811%_
                   _%$%tl475330475813%_
                   _%$%e475331475816%_
                   _%$%hd475332475819%_
                   _%$%tl475333475821%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont476722476723%_))
                                              (_%__match476761476762%_
                                               _%$%e475328475808%_
                                               _%$%hd475329475811%_
                                               _%$%tl475330475813%_))
                                          (_%__match476785476786%_
                                           _%$%e475328475808%_
                                           _%$%hd475329475811%_
                                           _%$%tl475330475813%_))))
                                  (_%__kont476722476723%_))))))))))
          (let ((_%$e475237%_
                 (let ((__tmp477149
                        (##unchecked-structure-ref _%self475222%_ '1 '#f '#f)))
                   (##fast-call hash-get __tmp477149 _%stx475213%_))))
            (if _%$e475237%_
                (let* ((_%entry475240%_ _%$e475237%_)
                       (_%$%g475242475258%_
                        (lambda (_%$%g475243475255%_)
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g475243475255%_))))
                       (_%$%g475241475304%_
                        (lambda (_%$%g475243475261%_)
                          (if (let ()
                                (##fast-call gx#stx-pair? _%$%g475243475261%_))
                              (let ((_%$%e475245475263%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g475243475261%_))))
                                (let ((_%$%hd475246475266%_
                                       (##car _%$%e475245475263%_))
                                      (_%$%tl475247475268%_
                                       (##cdr _%$%e475245475263%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl475247475268%_))
                                      (let ((_%$%e475248475271%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl475247475268%_))))
                                        (let ((_%$%hd475249475274%_
                                               (##car _%$%e475248475271%_))
                                              (_%$%tl475250475276%_
                                               (##cdr _%$%e475248475271%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl475250475276%_))
                                              (let ((_%$%e475251475279%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl475250475276%_))))
                                                (let ((_%$%hd475252475282%_
                                                       (##car _%$%e475251475279%_))
                                                      (_%$%tl475253475284%_
                                                       (##cdr _%$%e475251475279%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl475253475284%_))
                                                      (let ((__tmp477151
                                                             (car _%entry475240%_))
                                                            (__tmp477150
                                                             (cdr _%entry475240%_)))
                                                        (declare (not safe))
                                                        (_%guard475235%_
                                                         __tmp477151
                                                         __tmp477150
                                                         _%$%hd475252475282%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g475242475258%_
                                                         _%$%g475243475261%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g475242475258%_
                                                 _%$%g475243475261%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g475242475258%_
                                         _%$%g475243475261%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g475242475258%_ _%$%g475243475261%_))))))
                  (declare (not safe))
                  (_%$%g475241475304%_ _%stx475213%_))
                (let ()
                  (##fast-call
                   gxc#xform-begin-annotation%
                   _%self475222%_
                   _%stx475213%_))))))))
  (define gerbil/interpreter#guard-return%
    (lambda (_%self475190%_ _%stx475191%_)
      (let ((_%self475200%_ _%self475190%_))
        (gerbil/interpreter#__guard-return% _%self475200%_ _%stx475191%_))))
  (define gerbil/interpreter#check-interpreted-source
    (lambda (_%stx474634%_)
      (letrec* ((_%sources474636%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%calls474639%_ '())
                (_%guards474640%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results474641%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%lookup-guard474642%_
                 (lambda (_%expr475075%_
                          _%id475076%_
                          _%args475077%_
                          _%sources475078%_
                          _%seen475079%_)
                   (letrec ((_%lookup475081%_
                             (lambda (_%meta475105%_
                                      _%project475106%_
                                      _%receiver475107%_)
                               (let ((__tmp477153
                                      (lambda (_%rule475109%_)
                                        (let* ((_%$%rule475110475129%_
                                                _%rule475109%_)
                                               (_%$%E475112475132%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%rule475110475129%_
                                                           '([op
                                                              _
                                                              arity
                                                              'component
                                                              _
                                                              pos
                                                              field
                                                              .
                                                              value])))
                                                  '#!void))
                                               (_%$%K475113475146%_
                                                (lambda (_%value475135%_
                                                         _%field475136%_
                                                         _%pos475137%_
                                                         _%arity475138%_
                                                         _%op475139%_)
                                                  (if (= _%pos475137%_
                                                         _%receiver475107%_)
                                                      (if (= _%arity475138%_
                                                             (length _%args475077%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#compile-free-identifier=?
                         _%id475076%_
                         _%op475139%_))
                      (let ((_%$%contract475140475142%_
                             (let ()
                               (##fast-call
                                method-ref
                                _%meta475105%_
                                ':component-contract))))
                        (if _%$%contract475140475142%_
                            (let ((_%contract475144%_
                                   _%$%contract475140475142%_))
                              (##fast-call
                               gxc#component-guard
                               _%contract475144%_
                               _%meta475105%_
                               _%receiver475107%_
                               _%field475136%_
                               _%value475135%_))
                            '#f))
                      '#f)
                  '#f)
              '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rule475110475129%_)
                                              (let ((_%$%hd475114475149%_
                                                     (##car _%$%rule475110475129%_))
                                                    (_%$%tl475115475151%_
                                                     (##cdr _%$%rule475110475129%_)))
                                                (let ((_%op475154%_
                                                       _%$%hd475114475149%_))
                                                  (if (pair? _%$%tl475115475151%_)
                                                      (let ((_%$%tl475117475156%_
                                                             (##cdr _%$%tl475115475151%_)))
                                                        (if (pair? _%$%tl475117475156%_)
                                                            (let ((_%$%hd475118475159%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl475117475156%_))
                          (_%$%tl475119475161%_ (##cdr _%$%tl475117475156%_)))
                      (let ((_%arity475164%_ _%$%hd475118475159%_))
                        (if (pair? _%$%tl475119475161%_)
                            (let ((_%$%hd475120475166%_
                                   (##car _%$%tl475119475161%_))
                                  (_%$%tl475121475168%_
                                   (##cdr _%$%tl475119475161%_)))
                              (if (##eq? _%$%hd475120475166%_ 'component)
                                  (if (pair? _%$%tl475121475168%_)
                                      (let ((_%$%tl475123475171%_
                                             (##cdr _%$%tl475121475168%_)))
                                        (if (pair? _%$%tl475123475171%_)
                                            (let ((_%$%hd475124475174%_
                                                   (##car _%$%tl475123475171%_))
                                                  (_%$%tl475125475176%_
                                                   (##cdr _%$%tl475123475171%_)))
                                              (let ((_%pos475179%_
                                                     _%$%hd475124475174%_))
                                                (if (pair? _%$%tl475125475176%_)
                                                    (let ((_%$%hd475126475181%_
                                                           (##car _%$%tl475125475176%_))
                                                          (_%$%tl475127475183%_
                                                           (##cdr _%$%tl475125475176%_)))
                                                      (let* ((_%field475186%_
                                                              _%$%hd475126475181%_)
                                                             (_%value475188%_
                                                              _%$%tl475127475183%_))
                                                        (declare (not safe))
                                                        (_%$%K475113475146%_
                                                         _%value475188%_
                                                         _%field475186%_
                                                         _%pos475179%_
                                                         _%arity475164%_
                                                         _%op475154%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E475112475132%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E475112475132%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E475112475132%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E475112475132%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%E475112475132%_)))))
                    (let () (declare (not safe)) (_%$%E475112475132%_))))
              (let () (declare (not safe)) (_%$%E475112475132%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E475112475132%_))))))
                                     (__tmp477152
                                      (_%project475106%_ _%meta475105%_)))
                                 (##fast-call
                                  ormap__0
                                  __tmp477153
                                  __tmp477152)))))
                     (let _%lp475083%_ ((_%rest475085%_ _%args475077%_)
                                        (_%i475086%_ '0))
                       (if (pair? _%rest475085%_)
                           (let ((_%$e475099%_
                                  (let ((_%$%meta475087475089%_
                                         (let ((__tmp477154
                                                (##car _%rest475085%_)))
                                           (declare (not safe))
                                           (_%query474643%_
                                            __tmp477154
                                            _%seen475079%_))))
                                    (if _%$%meta475087475089%_
                                        (let* ((_%meta475091%_
                                                _%$%meta475087475089%_)
                                               (_%$%project475092475094%_
                                                (let ()
                                                  (##fast-call
                                                   method-ref
                                                   _%meta475091%_
                                                   ':type-operation-rules))))
                                          (if _%$%project475092475094%_
                                              (let ((_%project475096%_
                                                     _%$%project475092475094%_))
                                                (declare (not safe))
                                                (_%lookup475081%_
                                                 _%meta475091%_
                                                 _%project475096%_
                                                 _%i475086%_))
                                              '#f))
                                        '#f))))
                             (if _%$e475099%_
                                 (let ((_%guard475102%_ _%$e475099%_))
                                   (let ()
                                     (##fast-call
                                      hash-put!
                                      _%guards474640%_
                                      _%expr475075%_
                                      _%guard475102%_))
                                   _%guard475102%_)
                                 (let ((__tmp477156 (##cdr _%rest475085%_))
                                       (__tmp477155 (fx+ _%i475086%_ '1)))
                                   (declare (not safe))
                                   (_%lp475083%_ __tmp477156 __tmp477155))))
                           '#f)))))
                (_%query474643%_
                 (lambda (_%expr475045%_ _%seen475046%_)
                   (let* ((_%stx475048%_ _%expr475045%_)
                          (_%sources475051%_ _%sources474636%_)
                          (_%seen475054%_ _%seen475046%_)
                          (_%lookup475057%_ _%lookup-guard474642%_)
                          (_%results475060%_ _%results474641%_)
                          (_%sources475064%_ _%sources475051%_))
                     (##fast-call
                      gxc#__query-declared-type__%
                      '#f
                      _%sources475064%_
                      _%seen475054%_
                      _%lookup475057%_
                      _%results475060%_
                      _%stx475048%_))))
                (_%result474644%_
                 (lambda (_%expr474744%_)
                   (letrec ((_%declared474746%_
                             (lambda (_%id475035%_)
                               (let ((_%$%binding475036475038%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-resolve-identifier
                                         _%id475035%_))))
                                 (if _%$%binding475036475038%_
                                     (let ((_%binding475042%_
                                            _%$%binding475036475038%_))
                                       (if (##structure-instance-of?
                                            _%binding475042%_
                                            'gx#runtime-binding::t)
                                           (##unchecked-structure-ref
                                            _%binding475042%_
                                            '5
                                            '#f
                                            '#f)
                                           '#f))
                                     '#f)))))
                     (let* ((_%__stx476938476939%_ _%expr474744%_)
                            (_%$%g474750474776%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx476938476939%_)))))
                       (let ((_%__kont476940476941%_
                              (lambda (_%$%g474752474855%_)
                                (let ((_%$e475013%_
                                       (let ((_%$%rhs474869474871%_
                                              (let ((__tmp477157
                                                     (let ()
                                                       (##fast-call
                                                        gxc#identifier-symbol
                                                        _%$%g474752474855%_))))
                                                (##fast-call
                                                 hash-get
                                                 _%sources474636%_
                                                 __tmp477157))))
                                         (if _%$%rhs474869474871%_
                                             (let* ((_%rhs474873%_
                                                     _%$%rhs474869474871%_)
                                                    (_%__stx476864476865%_
                                                     _%rhs474873%_)
                                                    (_%$%g474876474907%_
                                                     (lambda ()
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%__stx476864476865%_)))))
                                               (let ((_%__kont476866476867%_
                                                      (lambda (_%$%g474878474983%_)
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g474878474983%_))))
                                                     (_%__kont476868476869%_
                                                      (lambda () '#f)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%__stx476864476865%_))
                                                     (let ((_%$%e474879474919%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%__stx476864476865%_))))
                                                       (let ((_%$%tl474881474924%_
                                                              (##cdr _%$%e474879474919%_))
                                                             (_%$%hd474880474922%_
                                                              (##car _%$%e474879474919%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd474880474922%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#lambda
                            _%$%hd474880474922%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl474881474924%_))
                             (let ((_%$%e474882474927%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl474881474924%_))))
                               (let ((_%$%tl474884474932%_
                                      (##cdr _%$%e474882474927%_))
                                     (_%$%hd474883474930%_
                                      (##car _%$%e474882474927%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl474884474932%_))
                                     (let ((_%$%e474885474935%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl474884474932%_))))
                                       (let ((_%$%tl474887474940%_
                                              (##cdr _%$%e474885474935%_))
                                             (_%$%hd474886474938%_
                                              (##car _%$%e474885474935%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd474886474938%_))
                                             (let ((_%$%e474888474943%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd474886474938%_))))
                                               (let ((_%$%tl474890474948%_
                                                      (##cdr _%$%e474888474943%_))
                                                     (_%$%hd474889474946%_
                                                      (##car _%$%e474888474943%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd474889474946%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#begin-annotation
                                                            _%$%hd474889474946%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl474890474948%_))
                                                             (let ((_%$%e474891474951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl474890474948%_))))
                       (let ((_%$%tl474893474956%_ (##cdr _%$%e474891474951%_))
                             (_%$%hd474892474954%_
                              (##car _%$%e474891474951%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd474892474954%_))
                             (let ((_%$%e474894474959%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd474892474954%_))))
                               (let ((_%$%tl474896474964%_
                                      (##cdr _%$%e474894474959%_))
                                     (_%$%hd474895474962%_
                                      (##car _%$%e474894474959%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd474895474962%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '@return
                                            _%$%hd474895474962%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl474896474964%_))
                                             (let ((_%$%e474897474967%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl474896474964%_))))
                                               (let ((_%$%tl474899474972%_
                                                      (##cdr _%$%e474897474967%_))
                                                     (_%$%hd474898474970%_
                                                      (##car _%$%e474897474967%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl474899474972%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl474893474956%_))
                                                         (let ((_%$%e474900474975%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl474893474956%_))))
                   (let ((_%$%tl474902474980%_ (##cdr _%$%e474900474975%_))
                         (_%$%hd474901474978%_ (##car _%$%e474900474975%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl474902474980%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl474887474940%_))
                             (_%__kont476866476867%_ _%$%hd474898474970%_)
                             (_%__kont476868476869%_))
                         (_%__kont476868476869%_))))
                 (_%__kont476868476869%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont476868476869%_))))
                                             (_%__kont476868476869%_))
                                         (_%__kont476868476869%_))
                                     (_%__kont476868476869%_))))
                             (_%__kont476868476869%_))))
                     (_%__kont476868476869%_))
                 (_%__kont476868476869%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont476868476869%_))))
                                             (_%__kont476868476869%_))))
                                     (_%__kont476868476869%_))))
                             (_%__kont476868476869%_))
                         (_%__kont476868476869%_))
                     (_%__kont476868476869%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont476868476869%_))))
                                             '#f))))
                                  (if _%$e475013%_
                                      _%$e475013%_
                                      (let ((_%$%type475015475017%_
                                             (let ()
                                               (##fast-call
                                                hash-get
                                                _%results474641%_
                                                _%expr474744%_))))
                                        (if _%$%type475015475017%_
                                            (let* ((_%type475019%_
                                                    _%$%type475015475017%_)
                                                   (_%$%proc475020475022%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%declared474746%_
                                                       _%$%g474752474855%_))))
                                              (if _%$%proc475020475022%_
                                                  (let* ((_%proc475024%_
                                                          _%$%proc475020475022%_)
                                                         (_%$%returns475025475027%_
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%proc475024%_
                                                             ':declared-results))))
                                                    (if _%$%returns475025475027%_
                                                        (let ((_%returns475029%_
                                                               _%$%returns475025475027%_))
                                                          (if (memq _%type475019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (declare (not safe))
                              (_%returns475029%_ _%proc475024%_)))
                      _%type475019%_
                      '#f))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))))))
                             (_%__kont476942476943%_
                              (lambda (_%$%g474765474804%_)
                                (let ()
                                  (declare (not safe))
                                  (_%declared474746%_ _%$%g474765474804%_))))
                             (_%__kont476944476945%_ (lambda () '#f)))
                         (let ((_%__match476987476988%_
                                (lambda (_%$%e474766474788%_
                                         _%$%hd474767474791%_
                                         _%$%tl474768474793%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd474767474791%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl474768474793%_))
                                          (let ((_%$%e474769474796%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl474768474793%_))))
                                            (let ((_%$%tl474771474801%_
                                                   (##cdr _%$%e474769474796%_))
                                                  (_%$%hd474770474799%_
                                                   (##car _%$%e474769474796%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl474771474801%_))
                                                  (_%__kont476942476943%_
                                                   _%$%hd474770474799%_)
                                                  (_%__kont476944476945%_))))
                                          (_%__kont476944476945%_))
                                      (_%__kont476944476945%_)))))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx476938476939%_))
                               (let ((_%$%e474753474823%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx476938476939%_))))
                                 (let ((_%$%tl474755474828%_
                                        (##cdr _%$%e474753474823%_))
                                       (_%$%hd474754474826%_
                                        (##car _%$%e474753474823%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd474754474826%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#call
                                              _%$%hd474754474826%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl474755474828%_))
                                               (let ((_%$%e474756474831%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl474755474828%_))))
                                                 (let ((_%$%tl474758474836%_
                                                        (##cdr _%$%e474756474831%_))
                                                       (_%$%hd474757474834%_
                                                        (##car _%$%e474756474831%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd474757474834%_))
                                                       (let ((_%$%e474759474839%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd474757474834%_))))
                 (let ((_%$%tl474761474844%_ (##cdr _%$%e474759474839%_))
                       (_%$%hd474760474842%_ (##car _%$%e474759474839%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd474760474842%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#ref
                              _%$%hd474760474842%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl474761474844%_))
                               (let ((_%$%e474762474847%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl474761474844%_))))
                                 (let ((_%$%tl474764474852%_
                                        (##cdr _%$%e474762474847%_))
                                       (_%$%hd474763474850%_
                                        (##car _%$%e474762474847%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl474764474852%_))
                                       (_%__kont476940476941%_
                                        _%$%hd474763474850%_)
                                       (_%__kont476944476945%_))))
                               (_%__kont476944476945%_))
                           (_%__kont476944476945%_))
                       (_%__kont476944476945%_))))
               (_%__kont476944476945%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont476944476945%_))
                                           (_%__match476987476988%_
                                            _%$%e474753474823%_
                                            _%$%hd474754474826%_
                                            _%$%tl474755474828%_))
                                       (_%__kont476944476945%_))))
                               (_%__kont476944476945%_))))))))
                (_%visit474645%_
                 (lambda (_%hd474696%_ _%rhs474697%_)
                   (let* ((_%__stx477000477001%_ _%hd474696%_)
                          (_%$%g474700474710%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx477000477001%_)))))
                     (let ((_%__kont477002477003%_
                            (lambda (_%$%g474702474730%_)
                              (if (and (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g474702474730%_))
                                       (not (let ()
                                              (##fast-call
                                               gxc#mutable-binding?
                                               _%$%g474702474730%_))))
                                  (let ((__tmp477158
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g474702474730%_))))
                                    (##fast-call
                                     hash-put!
                                     _%sources474636%_
                                     __tmp477158
                                     _%rhs474697%_))
                                  '#!void)))
                           (_%__kont477004477005%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx477000477001%_))
                           (let ((_%$%e474703474722%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx477000477001%_))))
                             (let ((_%$%tl474705474727%_
                                    (##cdr _%$%e474703474722%_))
                                   (_%$%hd474704474725%_
                                    (##car _%$%e474703474722%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl474705474727%_))
                                   (_%__kont477002477003%_
                                    _%$%hd474704474725%_)
                                   (_%__kont477004477005%_))))
                           (_%__kont477004477005%_)))))))
        (let* ((_%stx474647%_ _%stx474634%_)
               (_%visit474650%_ _%visit474645%_)
               (_%guards474653%_ _%guards474640%_)
               (_%record474658%_
                (lambda (_%expr474656%_)
                  (set! _%calls474639%_
                        (cons _%expr474656%_ _%calls474639%_))))
               (_%visit474665%_
                (let ((_%val474662%_ _%visit474650%_)) _%val474662%_)))
          (gerbil/interpreter#__collect-interpreter-calls__%
           '#f
           _%visit474665%_
           _%record474658%_
           _%guards474653%_
           _%stx474647%_))
        (for-each
         (lambda (_%$%g474673474675%_)
           (let ()
             (declare (not safe))
             (_%query474643%_ _%$%g474673474675%_ '())))
         _%calls474639%_)
        (if (zero? (let () (##fast-call hash-length _%guards474640%_)))
            _%stx474634%_
            (let* ((_%stx474678%_ _%stx474634%_)
                   (_%guards474681%_ _%guards474640%_)
                   (_%result474684%_ _%result474644%_)
                   (_%guards474688%_ _%guards474681%_))
              (gerbil/interpreter#__guard-interpreter-calls__%
               '#f
               _%guards474688%_
               _%result474684%_
               _%stx474678%_))))))
  (define gerbil/interpreter#interpreter-compile
    (lambda (_%stx474631%_)
      (let ((__tmp477160
             (lambda ()
               (let ((__tmp477161
                      (gerbil/interpreter#check-interpreted-source
                       _%stx474631%_)))
                 (##fast-call bootstrap-compile __tmp477161))))
            (__tmp477159
             (let ((__obj477021
                    (##structure gxc#symbol-table::t '#f '#f '#f '#f)))
               (let () (##fast-call gxc#symbol-table:::init! __obj477021))
               __obj477021)))
        (##fast-call
         call-with-parameters__1
         __tmp477160
         gxc#current-compile-symbol-table
         __tmp477159)))))
