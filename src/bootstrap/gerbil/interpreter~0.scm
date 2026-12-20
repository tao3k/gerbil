(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/interpreter#::interpreter-calls::t
    (let ((__tmp477367 (list gxc#::collect-proof-bindings::t))
          (__tmp477366 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-calls::t
       '::interpreter-calls
       __tmp477367
       '(record guards)
       __tmp477366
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
    (lambda (_%@@keywords476953%_
             _%$%visit476948476954%_
             _%$%record476949476956%_
             _%$%guards476950476958%_)
      (let* ((_%visit476961%_
              (if (eq? _%$%visit476948476954%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476948476954%_))
             (_%record476963%_
              (if (eq? _%$%record476949476956%_ absent-value)
                  '#f
                  _%$%record476949476956%_))
             (_%guards476965%_
              (if (eq? _%$%guards476950476958%_ absent-value)
                  '#f
                  _%$%guards476950476958%_))
             (_%visit476977%_ _%visit476961%_))
        (##structure
         gerbil/interpreter#::interpreter-calls::t
         _%visit476977%_
         _%record476963%_
         _%guards476965%_))))
  (define gerbil/interpreter#__make-::interpreter-calls__@
    (letrec ((_g477371_
              (lambda (_g477372_
                       #!optional
                       (_g477374_ '#!missing-argument)
                       #!rest
                       _g477373_)
                (if (##vector? _g477372_)
                    (let _g477375_ ((_g477377_ _g477374_) (_g477378_ #f))
                      (cond ((##not (##pair? _g477377_))
                             (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477374_))
                            ((##keyword? (##car _g477377_))
                             (let _g477376_ ((_g477377_ _g477377_)
                                             (_g477368_ absent-value)
                                             (_g477369_ absent-value)
                                             (_g477370_ absent-value))
                               (if (##pair? _g477377_)
                                   (let ((_g477379_ (##car _g477377_))
                                         (_g477380_ (##cdr _g477377_)))
                                     (cond ((##not (##pair? _g477380_))
                                            (##apply keyword-dispatch
                                                     _g477372_
                                                     _g477371_
                                                     _g477374_))
                                           ((and (##eq? _g477379_ 'visit:)
                                                 (##eq? _g477368_
                                                        absent-value))
                                            (_g477376_
                                             (##cdr _g477380_)
                                             (##car _g477380_)
                                             _g477369_
                                             _g477370_))
                                           ((and (##eq? _g477379_ 'record:)
                                                 (##eq? _g477369_
                                                        absent-value))
                                            (_g477376_
                                             (##cdr _g477380_)
                                             _g477368_
                                             (##car _g477380_)
                                             _g477370_))
                                           ((and (##eq? _g477379_ 'guards:)
                                                 (##eq? _g477370_
                                                        absent-value))
                                            (_g477376_
                                             (##cdr _g477380_)
                                             _g477368_
                                             _g477369_
                                             (##car _g477380_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477372_
                                                     _g477371_
                                                     _g477374_))))
                                   (if _g477378_
                                       (begin
                                         (##set-cdr! _g477378_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                                  #f
                                                  _g477368_
                                                  _g477369_
                                                  _g477370_
                                                  _g477374_))
                                       (gerbil/interpreter#__make-::interpreter-calls__%
                                        #f
                                        _g477368_
                                        _g477369_
                                        _g477370_)))))
                            ((or (##eq? (##car _g477377_) '#!key)
                                 (##eq? (##car _g477377_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477372_
                                      _g477371_
                                      _g477374_))
                            (else (_g477375_ (##cdr _g477377_) _g477377_))))
                    (##apply gerbil/interpreter#__make-::interpreter-calls__%
                             _g477372_
                             (symbolic-table-ref
                              _g477372_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477372_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477372_
                              'guards:
                              absent-value)
                             (if (##eq? _g477374_ '#!missing-argument)
                                 _g477373_
                                 (##cons _g477374_ _g477373_)))))))
      _g477371_))
  (define gerbil/interpreter#__make-::interpreter-calls
    (lambda _%$%args476951476999%_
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
       _%$%args476951476999%_)))
  (define gerbil/interpreter#make-::interpreter-calls__%
    (lambda (_%@@keywords476893%_
             _%$%visit476888476894%_
             _%$%record476889476896%_
             _%$%guards476890476898%_)
      (let* ((_%visit476901%_
              (if (eq? _%$%visit476888476894%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476888476894%_))
             (_%record476903%_
              (if (eq? _%$%record476889476896%_ absent-value)
                  '#f
                  _%$%record476889476896%_))
             (_%guards476906%_
              (if (eq? _%$%guards476890476898%_ absent-value)
                  '#f
                  _%$%guards476890476898%_))
             (_%visit476922%_
              (let ((_%val476919%_ _%visit476901%_))
                (if (procedure? _%val476919%_)
                    _%val476919%_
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
                         _%val476919%_))
                      '#!void)))))
        (gerbil/interpreter#__make-::interpreter-calls__%
         '#f
         _%visit476922%_
         _%record476903%_
         _%guards476906%_))))
  (define gerbil/interpreter#make-::interpreter-calls__@
    (letrec ((_g477384_
              (lambda (_g477385_
                       #!optional
                       (_g477387_ '#!missing-argument)
                       #!rest
                       _g477386_)
                (if (##vector? _g477385_)
                    (let _g477388_ ((_g477390_ _g477387_) (_g477391_ #f))
                      (cond ((##not (##pair? _g477390_))
                             (##apply gerbil/interpreter#make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477387_))
                            ((##keyword? (##car _g477390_))
                             (let _g477389_ ((_g477390_ _g477390_)
                                             (_g477381_ absent-value)
                                             (_g477382_ absent-value)
                                             (_g477383_ absent-value))
                               (if (##pair? _g477390_)
                                   (let ((_g477392_ (##car _g477390_))
                                         (_g477393_ (##cdr _g477390_)))
                                     (cond ((##not (##pair? _g477393_))
                                            (##apply keyword-dispatch
                                                     _g477385_
                                                     _g477384_
                                                     _g477387_))
                                           ((and (##eq? _g477392_ 'visit:)
                                                 (##eq? _g477381_
                                                        absent-value))
                                            (_g477389_
                                             (##cdr _g477393_)
                                             (##car _g477393_)
                                             _g477382_
                                             _g477383_))
                                           ((and (##eq? _g477392_ 'record:)
                                                 (##eq? _g477382_
                                                        absent-value))
                                            (_g477389_
                                             (##cdr _g477393_)
                                             _g477381_
                                             (##car _g477393_)
                                             _g477383_))
                                           ((and (##eq? _g477392_ 'guards:)
                                                 (##eq? _g477383_
                                                        absent-value))
                                            (_g477389_
                                             (##cdr _g477393_)
                                             _g477381_
                                             _g477382_
                                             (##car _g477393_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477385_
                                                     _g477384_
                                                     _g477387_))))
                                   (if _g477391_
                                       (begin
                                         (##set-cdr! _g477391_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-calls__%
                                                  #f
                                                  _g477381_
                                                  _g477382_
                                                  _g477383_
                                                  _g477387_))
                                       (gerbil/interpreter#make-::interpreter-calls__%
                                        #f
                                        _g477381_
                                        _g477382_
                                        _g477383_)))))
                            ((or (##eq? (##car _g477390_) '#!key)
                                 (##eq? (##car _g477390_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477385_
                                      _g477384_
                                      _g477387_))
                            (else (_g477388_ (##cdr _g477390_) _g477390_))))
                    (##apply gerbil/interpreter#make-::interpreter-calls__%
                             _g477385_
                             (symbolic-table-ref
                              _g477385_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477385_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477385_
                              'guards:
                              absent-value)
                             (if (##eq? _g477387_ '#!missing-argument)
                                 _g477386_
                                 (##cons _g477387_ _g477386_)))))))
      _g477384_))
  (define gerbil/interpreter#make-::interpreter-calls
    (lambda _%$%args476891476944%_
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
       _%$%args476891476944%_)))
  (define gerbil/interpreter#__::interpreter-calls-visit-set!
    (lambda (_%$obj476862%_ _%visit476863%_)
      (let* ((_%$obj476872%_ _%$obj476862%_) (_%visit476877%_ _%visit476863%_))
        (##unchecked-structure-set!
         _%$obj476872%_
         _%visit476877%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-calls-visit-set!
    (lambda (_%$obj476829%_ _%visit476831%_)
      (let* ((_%$obj476844%_
              (let ((_%val476841%_ _%$obj476829%_))
                (if (##structure-direct-instance-of?
                     _%val476841%_
                     'gerbil/interpreter#::interpreter-calls::t)
                    _%val476841%_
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
                         _%val476841%_))
                      '#!void))))
             (_%visit476852%_
              (let ((_%val476849%_ _%visit476831%_))
                (if (procedure? _%val476849%_)
                    _%val476849%_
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
                         _%val476849%_))
                      '#!void)))))
        (gerbil/interpreter#__::interpreter-calls-visit-set!
         _%$obj476844%_
         _%visit476852%_))))
  (define gerbil/interpreter#::interpreter-calls-bind-methods!
    (let ((__tmp477394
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
      (##fast-call make-atomic-promise __tmp477394)))
  (define gerbil/interpreter#__collect-interpreter-calls__%
    (lambda (_%@@keywords476754%_
             _%$%visit476749476755%_
             _%$%record476750476756%_
             _%$%guards476751476757%_
             _%stx476758%_)
      (let* ((_%visit476760%_
              (if (eq? _%$%visit476749476755%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476749476755%_))
             (_%record476762%_
              (if (eq? _%$%record476750476756%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record476750476756%_))
             (_%guards476764%_
              (if (eq? _%$%guards476751476757%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476751476757%_))
             (_%visit476776%_ _%visit476760%_))
        (force gerbil/interpreter#::interpreter-calls-bind-methods!)
        (let* ((_%self476810%_
                (let* ((_%visit476788%_ _%visit476776%_)
                       (_%record476791%_ _%record476762%_)
                       (_%guards476794%_ _%guards476764%_)
                       (_%visit476801%_
                        (let ((_%val476798%_ _%visit476788%_)) _%val476798%_)))
                  (gerbil/interpreter#__make-::interpreter-calls__%
                   '#f
                   _%visit476801%_
                   _%record476791%_
                   _%guards476794%_)))
               (__tmp477395
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self476810%_
                     _%stx476758%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp477395
           gxc#current-compile-method
           _%self476810%_)))))
  (define gerbil/interpreter#__collect-interpreter-calls__@
    (letrec ((_g477399_
              (lambda (_g477400_
                       #!optional
                       (_g477402_ '#!missing-argument)
                       #!rest
                       _g477401_)
                (if (##vector? _g477400_)
                    (let _g477403_ ((_g477405_ _g477402_) (_g477406_ #f))
                      (cond ((##not (##pair? _g477405_))
                             (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477402_))
                            ((##keyword? (##car _g477405_))
                             (let _g477404_ ((_g477405_ _g477405_)
                                             (_g477396_ absent-value)
                                             (_g477397_ absent-value)
                                             (_g477398_ absent-value))
                               (if (##pair? _g477405_)
                                   (let ((_g477407_ (##car _g477405_))
                                         (_g477408_ (##cdr _g477405_)))
                                     (cond ((##not (##pair? _g477408_))
                                            (##apply keyword-dispatch
                                                     _g477400_
                                                     _g477399_
                                                     _g477402_))
                                           ((and (##eq? _g477407_ 'visit:)
                                                 (##eq? _g477396_
                                                        absent-value))
                                            (_g477404_
                                             (##cdr _g477408_)
                                             (##car _g477408_)
                                             _g477397_
                                             _g477398_))
                                           ((and (##eq? _g477407_ 'record:)
                                                 (##eq? _g477397_
                                                        absent-value))
                                            (_g477404_
                                             (##cdr _g477408_)
                                             _g477396_
                                             (##car _g477408_)
                                             _g477398_))
                                           ((and (##eq? _g477407_ 'guards:)
                                                 (##eq? _g477398_
                                                        absent-value))
                                            (_g477404_
                                             (##cdr _g477408_)
                                             _g477396_
                                             _g477397_
                                             (##car _g477408_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477400_
                                                     _g477399_
                                                     _g477402_))))
                                   (if _g477406_
                                       (begin
                                         (##set-cdr! _g477406_ '())
                                         (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                                  #f
                                                  _g477396_
                                                  _g477397_
                                                  _g477398_
                                                  _g477402_))
                                       (gerbil/interpreter#__collect-interpreter-calls__%
                                        #f
                                        _g477396_
                                        _g477397_
                                        _g477398_)))))
                            ((or (##eq? (##car _g477405_) '#!key)
                                 (##eq? (##car _g477405_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477400_
                                      _g477399_
                                      _g477402_))
                            (else (_g477403_ (##cdr _g477405_) _g477405_))))
                    (##apply gerbil/interpreter#__collect-interpreter-calls__%
                             _g477400_
                             (symbolic-table-ref
                              _g477400_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477400_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477400_
                              'guards:
                              absent-value)
                             (if (##eq? _g477402_ '#!missing-argument)
                                 _g477401_
                                 (##cons _g477402_ _g477401_)))))))
      _g477399_))
  (define gerbil/interpreter#__collect-interpreter-calls
    (lambda _%$%args476752476825%_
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
       _%$%args476752476825%_)))
  (define gerbil/interpreter#collect-interpreter-calls__%
    (lambda (_%@@keywords476697%_
             _%$%visit476692476698%_
             _%$%record476693476699%_
             _%$%guards476694476700%_
             _%stx476701%_)
      (let* ((_%visit476704%_
              (if (eq? _%$%visit476692476698%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit476692476698%_))
             (_%record476706%_
              (if (eq? _%$%record476693476699%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record476693476699%_))
             (_%guards476708%_
              (if (eq? _%$%guards476694476700%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476694476700%_))
             (_%visit476723%_
              (let ((_%val476720%_ _%visit476704%_))
                (if (procedure? _%val476720%_)
                    _%val476720%_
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
                         _%val476720%_))
                      '#!void)))))
        (gerbil/interpreter#__collect-interpreter-calls__%
         '#f
         _%visit476723%_
         _%record476706%_
         _%guards476708%_
         _%stx476701%_))))
  (define gerbil/interpreter#collect-interpreter-calls__@
    (letrec ((_g477412_
              (lambda (_g477413_
                       #!optional
                       (_g477415_ '#!missing-argument)
                       #!rest
                       _g477414_)
                (if (##vector? _g477413_)
                    (let _g477416_ ((_g477418_ _g477415_) (_g477419_ #f))
                      (cond ((##not (##pair? _g477418_))
                             (##apply gerbil/interpreter#collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g477415_))
                            ((##keyword? (##car _g477418_))
                             (let _g477417_ ((_g477418_ _g477418_)
                                             (_g477409_ absent-value)
                                             (_g477410_ absent-value)
                                             (_g477411_ absent-value))
                               (if (##pair? _g477418_)
                                   (let ((_g477420_ (##car _g477418_))
                                         (_g477421_ (##cdr _g477418_)))
                                     (cond ((##not (##pair? _g477421_))
                                            (##apply keyword-dispatch
                                                     _g477413_
                                                     _g477412_
                                                     _g477415_))
                                           ((and (##eq? _g477420_ 'visit:)
                                                 (##eq? _g477409_
                                                        absent-value))
                                            (_g477417_
                                             (##cdr _g477421_)
                                             (##car _g477421_)
                                             _g477410_
                                             _g477411_))
                                           ((and (##eq? _g477420_ 'record:)
                                                 (##eq? _g477410_
                                                        absent-value))
                                            (_g477417_
                                             (##cdr _g477421_)
                                             _g477409_
                                             (##car _g477421_)
                                             _g477411_))
                                           ((and (##eq? _g477420_ 'guards:)
                                                 (##eq? _g477411_
                                                        absent-value))
                                            (_g477417_
                                             (##cdr _g477421_)
                                             _g477409_
                                             _g477410_
                                             (##car _g477421_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477413_
                                                     _g477412_
                                                     _g477415_))))
                                   (if _g477419_
                                       (begin
                                         (##set-cdr! _g477419_ '())
                                         (##apply gerbil/interpreter#collect-interpreter-calls__%
                                                  #f
                                                  _g477409_
                                                  _g477410_
                                                  _g477411_
                                                  _g477415_))
                                       (gerbil/interpreter#collect-interpreter-calls__%
                                        #f
                                        _g477409_
                                        _g477410_
                                        _g477411_)))))
                            ((or (##eq? (##car _g477418_) '#!key)
                                 (##eq? (##car _g477418_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477413_
                                      _g477412_
                                      _g477415_))
                            (else (_g477416_ (##cdr _g477418_) _g477418_))))
                    (##apply gerbil/interpreter#collect-interpreter-calls__%
                             _g477413_
                             (symbolic-table-ref
                              _g477413_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g477413_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g477413_
                              'guards:
                              absent-value)
                             (if (##eq? _g477415_ '#!missing-argument)
                                 _g477414_
                                 (##cons _g477415_ _g477414_)))))))
      _g477412_))
  (define gerbil/interpreter#collect-interpreter-calls
    (lambda _%$%args476695476745%_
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
       _%$%args476695476745%_)))
  (define gerbil/interpreter#__record-call%
    (lambda (_%self476669%_ _%stx476670%_)
      (let ((_%self476679%_ _%self476669%_))
        ((##unchecked-structure-ref _%self476679%_ '2 '#f '#f) _%stx476670%_)
        (let ()
          (##fast-call gxc#apply-operands _%self476679%_ _%stx476670%_)))))
  (define gerbil/interpreter#record-call%
    (lambda (_%self476647%_ _%stx476648%_)
      (let ((_%self476657%_ _%self476647%_))
        (gerbil/interpreter#__record-call% _%self476657%_ _%stx476648%_))))
  (define gerbil/interpreter#__record-return%
    (lambda (_%self476507%_ _%stx476508%_)
      (let ((_%self476517%_ _%self476507%_))
        (let* ((_%__stx477004477005%_ _%stx476508%_)
               (_%$%g476530476552%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx477004477005%_)))))
          (let ((_%__kont477006477007%_
                 (lambda (_%$%g476532476604%_)
                   (let ((_%$%meta476622476624%_
                          (let () (##fast-call gx#stx-e _%$%g476532476604%_))))
                     (if _%$%meta476622476624%_
                         (let* ((_%meta476626%_ _%$%meta476622476624%_)
                                (_%$%_476627476629%_
                                 (let ()
                                   (##fast-call object? _%meta476626%_))))
                           (if _%$%_476627476629%_
                               (let* ((_%_476631%_ _%$%_476627476629%_)
                                      (_%$%contract476632476634%_
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%meta476626%_
                                          ':return-contract))))
                                 (if _%$%contract476632476634%_
                                     (let* ((_%contract476636%_
                                             _%$%contract476632476634%_)
                                            (_%$%check476637476639%_
                                             (let ()
                                               (declare (not safe))
                                               (_%contract476636%_
                                                _%meta476626%_))))
                                       (if _%$%check476637476639%_
                                           (let ((_%check476641%_
                                                  _%$%check476637476639%_))
                                             (let ((__tmp477423
                                                    (##unchecked-structure-ref
                                                     _%self476517%_
                                                     '3
                                                     '#f
                                                     '#f))
                                                   (__tmp477422
                                                    (cons _%meta476626%_
                                                          _%check476641%_)))
                                               (##fast-call
                                                hash-put!
                                                __tmp477423
                                                _%stx476508%_
                                                __tmp477422)))
                                           '#f))
                                     '#f))
                               '#f))
                         '#f))))
                (_%__kont477008477009%_ (lambda () '#!void)))
            (if (let () (##fast-call gx#stx-pair? _%__stx477004477005%_))
                (let ((_%$%e476533476564%_
                       (let () (##fast-call gx#stx-e _%__stx477004477005%_))))
                  (let ((_%$%tl476535476569%_ (##cdr _%$%e476533476564%_))
                        (_%$%hd476534476567%_ (##car _%$%e476533476564%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl476535476569%_))
                        (let ((_%$%e476536476572%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl476535476569%_))))
                          (let ((_%$%tl476538476577%_
                                 (##cdr _%$%e476536476572%_))
                                (_%$%hd476537476575%_
                                 (##car _%$%e476536476572%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd476537476575%_))
                                (let ((_%$%e476539476580%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd476537476575%_))))
                                  (let ((_%$%tl476541476585%_
                                         (##cdr _%$%e476539476580%_))
                                        (_%$%hd476540476583%_
                                         (##car _%$%e476539476580%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd476540476583%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@return
                                               _%$%hd476540476583%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl476541476585%_))
                                                (let ((_%$%e476542476588%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl476541476585%_))))
                                                  (let ((_%$%tl476544476593%_
                                                         (##cdr _%$%e476542476588%_))
                                                        (_%$%hd476543476591%_
                                                         (##car _%$%e476542476588%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl476544476593%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl476538476577%_))
                                                            (let ((_%$%e476545476596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl476538476577%_))))
                      (let ((_%$%tl476547476601%_ (##cdr _%$%e476545476596%_))
                            (_%$%hd476546476599%_ (##car _%$%e476545476596%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl476547476601%_))
                            (_%__kont477006477007%_ _%$%hd476543476591%_)
                            (_%__kont477008477009%_))))
                    (_%__kont477008477009%_))
                (_%__kont477008477009%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont477008477009%_))
                                            (_%__kont477008477009%_))
                                        (_%__kont477008477009%_))))
                                (_%__kont477008477009%_))))
                        (_%__kont477008477009%_))))
                (_%__kont477008477009%_))))
        (let ()
          (##fast-call
           gxc#apply-begin-annotation%
           _%self476517%_
           _%stx476508%_)))))
  (define gerbil/interpreter#record-return%
    (lambda (_%self476485%_ _%stx476486%_)
      (let ((_%self476495%_ _%self476485%_))
        (gerbil/interpreter#__record-return% _%self476495%_ _%stx476486%_))))
  (define gerbil/interpreter#::interpreter-guards::t
    (let ((__tmp477425 (list gxc#::component-guards::t))
          (__tmp477424 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-guards::t
       '::interpreter-guards
       __tmp477425
       '(result)
       __tmp477424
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
    (lambda (_%@@keywords476441%_
             _%$%guards476437476442%_
             _%$%result476438476444%_)
      (let* ((_%guards476447%_
              (if (eq? _%$%guards476437476442%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476437476442%_))
             (_%result476449%_
              (if (eq? _%$%result476438476444%_ absent-value)
                  '#f
                  _%$%result476438476444%_))
             (_%guards476460%_ _%guards476447%_))
        (##structure
         gerbil/interpreter#::interpreter-guards::t
         _%guards476460%_
         _%result476449%_))))
  (define gerbil/interpreter#__make-::interpreter-guards__@
    (letrec ((_g477428_
              (lambda (_g477429_
                       #!optional
                       (_g477431_ '#!missing-argument)
                       #!rest
                       _g477430_)
                (if (##vector? _g477429_)
                    (let _g477432_ ((_g477434_ _g477431_) (_g477435_ #f))
                      (cond ((##not (##pair? _g477434_))
                             (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477431_))
                            ((##keyword? (##car _g477434_))
                             (let _g477433_ ((_g477434_ _g477434_)
                                             (_g477426_ absent-value)
                                             (_g477427_ absent-value))
                               (if (##pair? _g477434_)
                                   (let ((_g477436_ (##car _g477434_))
                                         (_g477437_ (##cdr _g477434_)))
                                     (cond ((##not (##pair? _g477437_))
                                            (##apply keyword-dispatch
                                                     _g477429_
                                                     _g477428_
                                                     _g477431_))
                                           ((and (##eq? _g477436_ 'guards:)
                                                 (##eq? _g477426_
                                                        absent-value))
                                            (_g477433_
                                             (##cdr _g477437_)
                                             (##car _g477437_)
                                             _g477427_))
                                           ((and (##eq? _g477436_ 'result:)
                                                 (##eq? _g477427_
                                                        absent-value))
                                            (_g477433_
                                             (##cdr _g477437_)
                                             _g477426_
                                             (##car _g477437_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477429_
                                                     _g477428_
                                                     _g477431_))))
                                   (if _g477435_
                                       (begin
                                         (##set-cdr! _g477435_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                                  #f
                                                  _g477426_
                                                  _g477427_
                                                  _g477431_))
                                       (gerbil/interpreter#__make-::interpreter-guards__%
                                        #f
                                        _g477426_
                                        _g477427_)))))
                            ((or (##eq? (##car _g477434_) '#!key)
                                 (##eq? (##car _g477434_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477429_
                                      _g477428_
                                      _g477431_))
                            (else (_g477432_ (##cdr _g477434_) _g477434_))))
                    (##apply gerbil/interpreter#__make-::interpreter-guards__%
                             _g477429_
                             (symbolic-table-ref
                              _g477429_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477429_
                              'result:
                              absent-value)
                             (if (##eq? _g477431_ '#!missing-argument)
                                 _g477430_
                                 (##cons _g477431_ _g477430_)))))))
      _g477428_))
  (define gerbil/interpreter#__make-::interpreter-guards
    (lambda _%$%args476439476482%_
      (gerbil/interpreter#__make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args476439476482%_)))
  (define gerbil/interpreter#make-::interpreter-guards__%
    (lambda (_%@@keywords476391%_
             _%$%guards476387476392%_
             _%$%result476388476394%_)
      (let* ((_%guards476397%_
              (if (eq? _%$%guards476387476392%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476387476392%_))
             (_%result476399%_
              (if (eq? _%$%result476388476394%_ absent-value)
                  '#f
                  _%$%result476388476394%_))
             (_%guards476411%_
              (let ((_g477361_ _%guards476397%_))
                (if (##structure-direct-instance-of? _g477361_ 'HashTable::t)
                    _g477361_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477361_))))))
        (gerbil/interpreter#__make-::interpreter-guards__%
         '#f
         _%guards476411%_
         _%result476399%_))))
  (define gerbil/interpreter#make-::interpreter-guards__@
    (letrec ((_g477440_
              (lambda (_g477441_
                       #!optional
                       (_g477443_ '#!missing-argument)
                       #!rest
                       _g477442_)
                (if (##vector? _g477441_)
                    (let _g477444_ ((_g477446_ _g477443_) (_g477447_ #f))
                      (cond ((##not (##pair? _g477446_))
                             (##apply gerbil/interpreter#make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477443_))
                            ((##keyword? (##car _g477446_))
                             (let _g477445_ ((_g477446_ _g477446_)
                                             (_g477438_ absent-value)
                                             (_g477439_ absent-value))
                               (if (##pair? _g477446_)
                                   (let ((_g477448_ (##car _g477446_))
                                         (_g477449_ (##cdr _g477446_)))
                                     (cond ((##not (##pair? _g477449_))
                                            (##apply keyword-dispatch
                                                     _g477441_
                                                     _g477440_
                                                     _g477443_))
                                           ((and (##eq? _g477448_ 'guards:)
                                                 (##eq? _g477438_
                                                        absent-value))
                                            (_g477445_
                                             (##cdr _g477449_)
                                             (##car _g477449_)
                                             _g477439_))
                                           ((and (##eq? _g477448_ 'result:)
                                                 (##eq? _g477439_
                                                        absent-value))
                                            (_g477445_
                                             (##cdr _g477449_)
                                             _g477438_
                                             (##car _g477449_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477441_
                                                     _g477440_
                                                     _g477443_))))
                                   (if _g477447_
                                       (begin
                                         (##set-cdr! _g477447_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-guards__%
                                                  #f
                                                  _g477438_
                                                  _g477439_
                                                  _g477443_))
                                       (gerbil/interpreter#make-::interpreter-guards__%
                                        #f
                                        _g477438_
                                        _g477439_)))))
                            ((or (##eq? (##car _g477446_) '#!key)
                                 (##eq? (##car _g477446_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477441_
                                      _g477440_
                                      _g477443_))
                            (else (_g477444_ (##cdr _g477446_) _g477446_))))
                    (##apply gerbil/interpreter#make-::interpreter-guards__%
                             _g477441_
                             (symbolic-table-ref
                              _g477441_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477441_
                              'result:
                              absent-value)
                             (if (##eq? _g477443_ '#!missing-argument)
                                 _g477442_
                                 (##cons _g477443_ _g477442_)))))))
      _g477440_))
  (define gerbil/interpreter#make-::interpreter-guards
    (lambda _%$%args476389476433%_
      (gerbil/interpreter#make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args476389476433%_)))
  (define gerbil/interpreter#__::interpreter-guards-guards-set!
    (lambda (_%$obj476361%_ _%guards476362%_)
      (let* ((_%$obj476371%_ _%$obj476361%_)
             (_%guards476376%_ _%guards476362%_))
        (##unchecked-structure-set!
         _%$obj476371%_
         _%guards476376%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-guards-guards-set!
    (lambda (_%$obj476331%_ _%guards476333%_)
      (let* ((_%$obj476346%_
              (let ((_%val476343%_ _%$obj476331%_))
                (if (##structure-direct-instance-of?
                     _%val476343%_
                     'gerbil/interpreter#::interpreter-guards::t)
                    _%val476343%_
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
                         _%val476343%_))
                      '#!void))))
             (_%guards476351%_
              (let ((_g477362_ _%guards476333%_))
                (if (##structure-direct-instance-of? _g477362_ 'HashTable::t)
                    _g477362_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477362_))))))
        (gerbil/interpreter#__::interpreter-guards-guards-set!
         _%$obj476346%_
         _%guards476351%_))))
  (define gerbil/interpreter#::interpreter-guards-bind-methods!
    (let ((__tmp477450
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
      (##fast-call make-atomic-promise __tmp477450)))
  (define gerbil/interpreter#__guard-interpreter-calls__%
    (lambda (_%@@keywords476267%_
             _%$%guards476263476268%_
             _%$%result476264476269%_
             _%stx476270%_)
      (let* ((_%guards476272%_
              (if (eq? _%$%guards476263476268%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476263476268%_))
             (_%result476274%_
              (if (eq? _%$%result476264476269%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result476264476269%_))
             (_%guards476285%_ _%guards476272%_))
        (force gerbil/interpreter#::interpreter-guards-bind-methods!)
        (let* ((_%self476312%_
                (let* ((_%guards476297%_ _%guards476285%_)
                       (_%result476300%_ _%result476274%_)
                       (_%guards476304%_ _%guards476297%_))
                  (gerbil/interpreter#__make-::interpreter-guards__%
                   '#f
                   _%guards476304%_
                   _%result476300%_)))
               (__tmp477451
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self476312%_
                     _%stx476270%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp477451
           gxc#current-compile-method
           _%self476312%_)))))
  (define gerbil/interpreter#__guard-interpreter-calls__@
    (letrec ((_g477454_
              (lambda (_g477455_
                       #!optional
                       (_g477457_ '#!missing-argument)
                       #!rest
                       _g477456_)
                (if (##vector? _g477455_)
                    (let _g477458_ ((_g477460_ _g477457_) (_g477461_ #f))
                      (cond ((##not (##pair? _g477460_))
                             (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477457_))
                            ((##keyword? (##car _g477460_))
                             (let _g477459_ ((_g477460_ _g477460_)
                                             (_g477452_ absent-value)
                                             (_g477453_ absent-value))
                               (if (##pair? _g477460_)
                                   (let ((_g477462_ (##car _g477460_))
                                         (_g477463_ (##cdr _g477460_)))
                                     (cond ((##not (##pair? _g477463_))
                                            (##apply keyword-dispatch
                                                     _g477455_
                                                     _g477454_
                                                     _g477457_))
                                           ((and (##eq? _g477462_ 'guards:)
                                                 (##eq? _g477452_
                                                        absent-value))
                                            (_g477459_
                                             (##cdr _g477463_)
                                             (##car _g477463_)
                                             _g477453_))
                                           ((and (##eq? _g477462_ 'result:)
                                                 (##eq? _g477453_
                                                        absent-value))
                                            (_g477459_
                                             (##cdr _g477463_)
                                             _g477452_
                                             (##car _g477463_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477455_
                                                     _g477454_
                                                     _g477457_))))
                                   (if _g477461_
                                       (begin
                                         (##set-cdr! _g477461_ '())
                                         (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                                  #f
                                                  _g477452_
                                                  _g477453_
                                                  _g477457_))
                                       (gerbil/interpreter#__guard-interpreter-calls__%
                                        #f
                                        _g477452_
                                        _g477453_)))))
                            ((or (##eq? (##car _g477460_) '#!key)
                                 (##eq? (##car _g477460_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477455_
                                      _g477454_
                                      _g477457_))
                            (else (_g477458_ (##cdr _g477460_) _g477460_))))
                    (##apply gerbil/interpreter#__guard-interpreter-calls__%
                             _g477455_
                             (symbolic-table-ref
                              _g477455_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477455_
                              'result:
                              absent-value)
                             (if (##eq? _g477457_ '#!missing-argument)
                                 _g477456_
                                 (##cons _g477457_ _g477456_)))))))
      _g477454_))
  (define gerbil/interpreter#__guard-interpreter-calls
    (lambda _%$%args476265476327%_
      (gerbil/interpreter#__guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args476265476327%_)))
  (define gerbil/interpreter#guard-interpreter-calls__%
    (lambda (_%@@keywords476218%_
             _%$%guards476214476219%_
             _%$%result476215476220%_
             _%stx476221%_)
      (let* ((_%guards476224%_
              (if (eq? _%$%guards476214476219%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards476214476219%_))
             (_%result476226%_
              (if (eq? _%$%result476215476220%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result476215476220%_))
             (_%guards476237%_
              (let ((_g477363_ _%guards476224%_))
                (if (##structure-direct-instance-of? _g477363_ 'HashTable::t)
                    _g477363_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g477363_))))))
        (gerbil/interpreter#__guard-interpreter-calls__%
         '#f
         _%guards476237%_
         _%result476226%_
         _%stx476221%_))))
  (define gerbil/interpreter#guard-interpreter-calls__@
    (letrec ((_g477466_
              (lambda (_g477467_
                       #!optional
                       (_g477469_ '#!missing-argument)
                       #!rest
                       _g477468_)
                (if (##vector? _g477467_)
                    (let _g477470_ ((_g477472_ _g477469_) (_g477473_ #f))
                      (cond ((##not (##pair? _g477472_))
                             (##apply gerbil/interpreter#guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g477469_))
                            ((##keyword? (##car _g477472_))
                             (let _g477471_ ((_g477472_ _g477472_)
                                             (_g477464_ absent-value)
                                             (_g477465_ absent-value))
                               (if (##pair? _g477472_)
                                   (let ((_g477474_ (##car _g477472_))
                                         (_g477475_ (##cdr _g477472_)))
                                     (cond ((##not (##pair? _g477475_))
                                            (##apply keyword-dispatch
                                                     _g477467_
                                                     _g477466_
                                                     _g477469_))
                                           ((and (##eq? _g477474_ 'guards:)
                                                 (##eq? _g477464_
                                                        absent-value))
                                            (_g477471_
                                             (##cdr _g477475_)
                                             (##car _g477475_)
                                             _g477465_))
                                           ((and (##eq? _g477474_ 'result:)
                                                 (##eq? _g477465_
                                                        absent-value))
                                            (_g477471_
                                             (##cdr _g477475_)
                                             _g477464_
                                             (##car _g477475_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g477467_
                                                     _g477466_
                                                     _g477469_))))
                                   (if _g477473_
                                       (begin
                                         (##set-cdr! _g477473_ '())
                                         (##apply gerbil/interpreter#guard-interpreter-calls__%
                                                  #f
                                                  _g477464_
                                                  _g477465_
                                                  _g477469_))
                                       (gerbil/interpreter#guard-interpreter-calls__%
                                        #f
                                        _g477464_
                                        _g477465_)))))
                            ((or (##eq? (##car _g477472_) '#!key)
                                 (##eq? (##car _g477472_) '#!rest))
                             (##apply keyword-dispatch
                                      _g477467_
                                      _g477466_
                                      _g477469_))
                            (else (_g477470_ (##cdr _g477472_) _g477472_))))
                    (##apply gerbil/interpreter#guard-interpreter-calls__%
                             _g477467_
                             (symbolic-table-ref
                              _g477467_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g477467_
                              'result:
                              absent-value)
                             (if (##eq? _g477469_ '#!missing-argument)
                                 _g477468_
                                 (##cons _g477469_ _g477468_)))))))
      _g477466_))
  (define gerbil/interpreter#guard-interpreter-calls
    (lambda _%$%args476216476259%_
      (gerbil/interpreter#guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args476216476259%_)))
  (define gerbil/interpreter#__guard-return%
    (lambda (_%self475556%_ _%stx475557%_)
      (let ((_%self475566%_ _%self475556%_))
        (letrec ((_%rewrite475578%_
                  (lambda (_%expr476211%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self475566%_
                       _%expr476211%_))))
                 (_%guard475579%_
                  (lambda (_%meta475652%_ _%check475653%_ _%body475654%_)
                    (letrec ((_%matches?475656%_
                              (lambda (_%other476206%_)
                                (if _%other476206%_
                                    (let ((_%$e476208%_
                                           (eq? _%meta475652%_
                                                _%other476206%_)))
                                      (if _%$e476208%_
                                          _%$e476208%_
                                          (let ((__method477364
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%meta475652%_
                                                    ':same-type?))))
                                            (if __method477364
                                                (let ()
                                                  (declare (not safe))
                                                  (__method477364
                                                   _%meta475652%_
                                                   _%other476206%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%meta475652%_
                                                           ':same-type?))
                                                  '#!void)))))
                                    '#f))))
                      (let _%tail475658%_ ((_%expr475660%_ _%body475654%_))
                        (let* ((_%__stx477050477051%_ _%expr475660%_)
                               (_%$%g475667475763%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx477050477051%_)))))
                          (let ((_%__kont477052477053%_
                                 (lambda (_%$%g475669476184%_
                                          _%$%g475670476185%_
                                          _%$%g475671476186%_)
                                   (let ((__tmp477476
                                          (cons '%#if
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (_%rewrite475578%_
                                                         _%$%g475671476186%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail475658%_
                                                               _%$%g475670476185%_))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (_%tail475658%_ _%$%g475669476184%_))
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477476
                                      _%expr475660%_))))
                                (_%__kont477054477055%_
                                 (lambda (_%$%g475684476123%_
                                          _%$%g475685476124%_)
                                   (let ((__tmp477477
                                          (cons '%#begin
                                                (append (map _%rewrite475578%_
                                                             (let ((__tmp477478
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g476139476142%_ _%$%g476140476144%_)
                              (cons _%$%g476139476142%_ _%$%g476140476144%_))))
                       (##fast-call
                        foldr__0
                        __tmp477478
                        '()
                        _%$%g475685476124%_)))
                (cons (let ()
                        (declare (not safe))
                        (_%tail475658%_ _%$%g475684476123%_))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477477
                                      _%expr475660%_))))
                                (_%__kont477058477059%_
                                 (lambda (_%$%g475701475952%_
                                          _%$%g475702475953%_
                                          _%$%g475703475954%_
                                          _%$%g475704475955%_)
                                   (let* ((_%$%g475975475998%_
                                           (lambda (_%$%g475976475995%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g475976475995%_))))
                                          (_%$%g475974476070%_
                                           (lambda (_%$%g475976476001%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g475976476001%_))
                                                 (let ((_%$%e475979476003%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%g475976476001%_))))
                                                   (let ((_%$%hd475980476006%_
                                                          (##car _%$%e475979476003%_))
                                                         (_%$%tl475981476008%_
                                                          (##cdr _%$%e475979476003%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd475980476006%_))
                                                         (let ((_g477479_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd475980476006%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target475982476011%_
                            (##values-ref _g477479_ 0))
                           (_%$%tl475984476013%_ (##values-ref _g477479_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl475984476013%_))
                           (letrec ((_%$%loop475985476016%_
                                     (lambda (_%$%hd475983476019%_
                                              _%$%rhs475989476021%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd475983476019%_))
                                           (let ((_%$%e475986476023%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%hd475983476019%_))))
                                             (let ((_%$%lp-hd475987476026%_
                                                    (##car _%$%e475986476023%_))
                                                   (_%$%lp-tl475988476028%_
                                                    (##cdr _%$%e475986476023%_)))
                                               (let ((__tmp477480
                                                      (cons _%$%lp-hd475987476026%_
                                                            _%$%rhs475989476021%_)))
                                                 (declare (not safe))
                                                 (_%$%loop475985476016%_
                                                  _%$%lp-tl475988476028%_
                                                  __tmp477480))))
                                           (let ((_%$%rhs475990476031%_
                                                  (reverse _%$%rhs475989476021%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl475981476008%_))
                                                 (let ((_%$%e475991476033%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%tl475981476008%_))))
                                                   (let ((_%$%hd475992476036%_
                                                          (##car _%$%e475991476033%_))
                                                         (_%$%tl475993476038%_
                                                          (##cdr _%$%e475991476033%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl475993476038%_))
                                                         (let ((__tmp477481
                                                                (cons _%$%g475704475955%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%rhs475990476031%_
                                         _%$%g475703475954%_))
                                      (let ((__tmp477482
                                             (lambda (_%$%g476059476063%_
                                                      _%$%g476060476065%_
                                                      _%$%g476061476067%_)
                                               (cons (cons _%$%g476060476065%_
                                                           (cons _%$%g476059476063%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g476061476067%_))))
                                        (##fast-call
                                         foldr__1
                                         __tmp477482
                                         '()
                                         _%$%rhs475990476031%_
                                         _%$%g475703475954%_)))
                                    (cons _%$%hd475992476036%_ '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp477481
                    _%expr475660%_))
                 (let ()
                   (declare (not safe))
                   (_%$%g475975475998%_ _%$%g475976476001%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g475975475998%_
                                                    _%$%g475976476001%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop475985476016%_
                                _%$%target475982476011%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g475975475998%_ _%$%g475976476001%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g475975475998%_ _%$%g475976476001%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g475975475998%_
                                                    _%$%g475976476001%_)))))
                                          (__tmp477483
                                           (list (map _%rewrite475578%_
                                                      (let ((__tmp477484
                                                             (lambda (_%$%g476072476075%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g476073476077%_)
                       (cons _%$%g476072476075%_ _%$%g476073476077%_))))
                (##fast-call foldr__0 __tmp477484 '() _%$%g475702475953%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tail475658%_
                                                    _%$%g475701475952%_)))))
                                     (declare (not safe))
                                     (_%$%g475974476070%_ __tmp477483))))
                                (_%__kont477062477063%_
                                 (lambda (_%$%g475731475864%_
                                          _%$%g475732475865%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%rewrite475578%_ _%expr475660%_))))
                                (_%__kont477064477065%_
                                 (lambda (_%$%g475748475799%_
                                          _%$%g475749475800%_)
                                   (let ((__tmp477485
                                          (cons '%#begin-annotation
                                                (cons _%$%g475749475800%_
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail475658%_
                                                               _%$%g475748475799%_))
                                                            '())))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp477485
                                      _%expr475660%_))))
                                (_%__kont477066477067%_
                                 (lambda ()
                                   (if (let ((__tmp477486
                                              ((##unchecked-structure-ref
                                                _%self475566%_
                                                '2
                                                '#f
                                                '#f)
                                               _%expr475660%_)))
                                         (declare (not safe))
                                         (_%matches?475656%_ __tmp477486))
                                       (let ()
                                         (declare (not safe))
                                         (_%rewrite475578%_ _%expr475660%_))
                                       (let ((__tmp477487
                                              (let ((__tmp477488
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%rewrite475578%_
                                                        _%expr475660%_))))
                                                (##fast-call
                                                 gxc#apply-value-check
                                                 _%check475653%_
                                                 __tmp477488))))
                                         (##fast-call
                                          gxc#xform-wrap-source
                                          __tmp477487
                                          _%expr475660%_))))))
                            (let* ((_%__match477197477198%_
                                    (lambda (_%$%e475750475775%_
                                             _%$%hd475751475778%_
                                             _%$%tl475752475780%_
                                             _%$%e475753475783%_
                                             _%$%hd475754475786%_
                                             _%$%tl475755475788%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475755475788%_))
                                          (let ((_%$%e475756475791%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475755475788%_))))
                                            (let ((_%$%tl475758475796%_
                                                   (##cdr _%$%e475756475791%_))
                                                  (_%$%hd475757475794%_
                                                   (##car _%$%e475756475791%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475758475796%_))
                                                  (_%__kont477064477065%_
                                                   _%$%hd475757475794%_
                                                   _%$%hd475754475786%_)
                                                  (_%__kont477066477067%_))))
                                          (_%__kont477066477067%_))))
                                   (_%__match477181477182%_
                                    (lambda (_%$%e475733475824%_
                                             _%$%hd475734475827%_
                                             _%$%tl475735475829%_
                                             _%$%e475736475832%_
                                             _%$%hd475737475835%_
                                             _%$%tl475738475837%_
                                             _%$%e475739475840%_
                                             _%$%hd475740475843%_
                                             _%$%tl475741475845%_
                                             _%$%e475742475848%_
                                             _%$%hd475743475851%_
                                             _%$%tl475744475853%_
                                             _%$%e475745475856%_
                                             _%$%hd475746475859%_
                                             _%$%tl475747475861%_)
                                      (let ((_%$%g475731475864%_
                                             _%$%hd475743475851%_)
                                            (_%$%g475732475865%_
                                             _%$%hd475740475843%_))
                                        (if (and (memq (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%g475732475865%_))
                                                       '(@type @return))
                                                 (let ((__tmp477489
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g475731475864%_))))
                                                   (declare (not safe))
                                                   (_%matches?475656%_
                                                    __tmp477489)))
                                            (_%__kont477062477063%_
                                             _%$%g475731475864%_
                                             _%$%g475732475865%_)
                                            (_%__kont477064477065%_
                                             _%$%hd475746475859%_
                                             _%$%hd475737475835%_)))))
                                   (_%__match477149477150%_
                                    (lambda (_%$%e475733475824%_
                                             _%$%hd475734475827%_
                                             _%$%tl475735475829%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd475734475827%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd475734475827%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl475735475829%_))
                                                  (let ((_%$%e475736475832%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl475735475829%_))))
                                                    (let ((_%$%tl475738475837%_
                                                           (##cdr _%$%e475736475832%_))
                                                          (_%$%hd475737475835%_
                                                           (##car _%$%e475736475832%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd475737475835%_))
                                                          (let ((_%$%e475739475840%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd475737475835%_))))
                    (let ((_%$%tl475741475845%_ (##cdr _%$%e475739475840%_))
                          (_%$%hd475740475843%_ (##car _%$%e475739475840%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl475741475845%_))
                          (let ((_%$%e475742475848%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl475741475845%_))))
                            (let ((_%$%tl475744475853%_
                                   (##cdr _%$%e475742475848%_))
                                  (_%$%hd475743475851%_
                                   (##car _%$%e475742475848%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl475744475853%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl475738475837%_))
                                      (let ((_%$%e475745475856%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl475738475837%_))))
                                        (let ((_%$%tl475747475861%_
                                               (##cdr _%$%e475745475856%_))
                                              (_%$%hd475746475859%_
                                               (##car _%$%e475745475856%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl475747475861%_))
                                              (_%__match477181477182%_
                                               _%$%e475733475824%_
                                               _%$%hd475734475827%_
                                               _%$%tl475735475829%_
                                               _%$%e475736475832%_
                                               _%$%hd475737475835%_
                                               _%$%tl475738475837%_
                                               _%$%e475739475840%_
                                               _%$%hd475740475843%_
                                               _%$%tl475741475845%_
                                               _%$%e475742475848%_
                                               _%$%hd475743475851%_
                                               _%$%tl475744475853%_
                                               _%$%e475745475856%_
                                               _%$%hd475746475859%_
                                               _%$%tl475747475861%_)
                                              (_%__kont477066477067%_))))
                                      (_%__kont477066477067%_))
                                  (_%__match477197477198%_
                                   _%$%e475733475824%_
                                   _%$%hd475734475827%_
                                   _%$%tl475735475829%_
                                   _%$%e475736475832%_
                                   _%$%hd475737475835%_
                                   _%$%tl475738475837%_))))
                          (_%__match477197477198%_
                           _%$%e475733475824%_
                           _%$%hd475734475827%_
                           _%$%tl475735475829%_
                           _%$%e475736475832%_
                           _%$%hd475737475835%_
                           _%$%tl475738475837%_))))
                  (_%__match477197477198%_
                   _%$%e475733475824%_
                   _%$%hd475734475827%_
                   _%$%tl475735475829%_
                   _%$%e475736475832%_
                   _%$%hd475737475835%_
                   _%$%tl475738475837%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont477066477067%_))
                                              (_%__kont477066477067%_))
                                          (_%__kont477066477067%_))))
                                   (_%__match477143477144%_
                                    (lambda (_%$%e475705475888%_
                                             _%$%hd475706475891%_
                                             _%$%tl475707475893%_
                                             _%$%e475708475896%_
                                             _%$%hd475709475899%_
                                             _%$%tl475710475901%_
                                             _%__splice477060477061%_
                                             _%$%target475711475904%_
                                             _%$%tl475713475906%_)
                                      (letrec ((_%$%loop475714475909%_
                                                (lambda (_%$%hd475712475912%_
                                                         _%$%rhs475718475914%_
                                                         _%$%hd475719475915%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd475712475912%_))
                                                      (let ((_%$%e475715475917%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd475712475912%_))))
                                                        (let ((_%$%lp-tl475717475922%_
                                                               (##cdr _%$%e475715475917%_))
                                                              (_%$%lp-hd475716475920%_
                                                               (##car _%$%e475715475917%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd475716475920%_))
                      (let ((_%$%e475722475925%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd475716475920%_))))
                        (let ((_%$%tl475724475930%_
                               (##cdr _%$%e475722475925%_))
                              (_%$%hd475723475928%_
                               (##car _%$%e475722475925%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl475724475930%_))
                              (let ((_%$%e475725475933%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl475724475930%_))))
                                (let ((_%$%tl475727475938%_
                                       (##cdr _%$%e475725475933%_))
                                      (_%$%hd475726475936%_
                                       (##car _%$%e475725475933%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl475727475938%_))
                                      (let ((__tmp477491
                                             (cons _%$%hd475726475936%_
                                                   _%$%rhs475718475914%_))
                                            (__tmp477490
                                             (cons _%$%hd475723475928%_
                                                   _%$%hd475719475915%_)))
                                        (declare (not safe))
                                        (_%$%loop475714475909%_
                                         _%$%lp-tl475717475922%_
                                         __tmp477491
                                         __tmp477490))
                                      (_%__match477149477150%_
                                       _%$%e475705475888%_
                                       _%$%hd475706475891%_
                                       _%$%tl475707475893%_))))
                              (_%__match477149477150%_
                               _%$%e475705475888%_
                               _%$%hd475706475891%_
                               _%$%tl475707475893%_))))
                      (_%__match477149477150%_
                       _%$%e475705475888%_
                       _%$%hd475706475891%_
                       _%$%tl475707475893%_))))
              (let ((_%$%hd475721475942%_ (reverse _%$%hd475719475915%_))
                    (_%$%rhs475720475941%_ (reverse _%$%rhs475718475914%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl475710475901%_))
                    (let ((_%$%e475728475944%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl475710475901%_))))
                      (let ((_%$%tl475730475949%_ (##cdr _%$%e475728475944%_))
                            (_%$%hd475729475947%_ (##car _%$%e475728475944%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl475730475949%_))
                            (let ((_%$%g475701475952%_ _%$%hd475729475947%_)
                                  (_%$%g475702475953%_ _%$%rhs475720475941%_)
                                  (_%$%g475703475954%_ _%$%hd475721475942%_)
                                  (_%$%g475704475955%_ _%$%hd475706475891%_))
                              (if (memq (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g475704475955%_))
                                        '(%#let-values
                                          %#letrec-values
                                          %#letrec*-values))
                                  (_%__kont477058477059%_
                                   _%$%g475701475952%_
                                   _%$%g475702475953%_
                                   _%$%g475703475954%_
                                   _%$%g475704475955%_)
                                  (_%__match477149477150%_
                                   _%$%e475705475888%_
                                   _%$%hd475706475891%_
                                   _%$%tl475707475893%_)))
                            (_%__match477149477150%_
                             _%$%e475705475888%_
                             _%$%hd475706475891%_
                             _%$%tl475707475893%_))))
                    (_%__match477149477150%_
                     _%$%e475705475888%_
                     _%$%hd475706475891%_
                     _%$%tl475707475893%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop475714475909%_
                                           _%$%target475711475904%_
                                           '()
                                           '())))))
                                   (_%__match477135477136%_
                                    (lambda (_%$%e475705475888%_
                                             _%$%hd475706475891%_
                                             _%$%tl475707475893%_
                                             _%$%e475708475896%_
                                             _%$%hd475709475899%_
                                             _%$%tl475710475901%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair/null?
                                             _%$%hd475709475899%_))
                                          (let ((_%__splice477060477061%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-split-splice->vector
                                                    _%$%hd475709475899%_
                                                    '0))))
                                            (let ((_%$%tl475713475906%_
                                                   (##vector-ref
                                                    _%__splice477060477061%_
                                                    '1))
                                                  (_%$%target475711475904%_
                                                   (##vector-ref
                                                    _%__splice477060477061%_
                                                    '0)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475713475906%_))
                                                  (_%__match477143477144%_
                                                   _%$%e475705475888%_
                                                   _%$%hd475706475891%_
                                                   _%$%tl475707475893%_
                                                   _%$%e475708475896%_
                                                   _%$%hd475709475899%_
                                                   _%$%tl475710475901%_
                                                   _%__splice477060477061%_
                                                   _%$%target475711475904%_
                                                   _%$%tl475713475906%_)
                                                  (_%__match477149477150%_
                                                   _%$%e475705475888%_
                                                   _%$%hd475706475891%_
                                                   _%$%tl475707475893%_))))
                                          (_%__match477149477150%_
                                           _%$%e475705475888%_
                                           _%$%hd475706475891%_
                                           _%$%tl475707475893%_))))
                                   (_%__match477129477130%_
                                    (lambda (_%$%e475705475888%_
                                             _%$%hd475706475891%_
                                             _%$%tl475707475893%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475707475893%_))
                                          (let ((_%$%e475708475896%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475707475893%_))))
                                            (let ((_%$%tl475710475901%_
                                                   (##cdr _%$%e475708475896%_))
                                                  (_%$%hd475709475899%_
                                                   (##car _%$%e475708475896%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd475709475899%_))
                                                  (let ((_%__splice477060477061%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd475709475899%_
                                                            '0))))
                                                    (let ((_%$%tl475713475906%_
                                                           (##vector-ref
                                                            _%__splice477060477061%_
                                                            '1))
                                                          (_%$%target475711475904%_
                                                           (##vector-ref
                                                            _%__splice477060477061%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl475713475906%_))
                                                          (_%__match477143477144%_
                                                           _%$%e475705475888%_
                                                           _%$%hd475706475891%_
                                                           _%$%tl475707475893%_
                                                           _%$%e475708475896%_
                                                           _%$%hd475709475899%_
                                                           _%$%tl475710475901%_
                                                           _%__splice477060477061%_
                                                           _%$%target475711475904%_
                                                           _%$%tl475713475906%_)
                                                          (_%__match477149477150%_
                                                           _%$%e475705475888%_
                                                           _%$%hd475706475891%_
                                                           _%$%tl475707475893%_))))
                                                  (_%__match477149477150%_
                                                   _%$%e475705475888%_
                                                   _%$%hd475706475891%_
                                                   _%$%tl475707475893%_))))
                                          (_%__match477149477150%_
                                           _%$%e475705475888%_
                                           _%$%hd475706475891%_
                                           _%$%tl475707475893%_))))
                                   (_%__match477123477124%_
                                    (lambda (_%$%e475686476085%_
                                             _%$%hd475687476088%_
                                             _%$%tl475688476090%_
                                             _%__splice477056477057%_
                                             _%$%target475689476093%_
                                             _%$%tl475691476095%_
                                             _%$%e475698476098%_
                                             _%$%hd475699476101%_
                                             _%$%tl475700476103%_)
                                      (letrec ((_%$%loop475692476106%_
                                                (lambda (_%$%hd475690476109%_
                                                         _%$%step475696476111%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd475690476109%_))
                                                      (let ((_%$%e475693476113%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd475690476109%_))))
                                                        (let ((_%$%lp-tl475695476118%_
                                                               (##cdr _%$%e475693476113%_))
                                                              (_%$%lp-hd475694476116%_
                                                               (##car _%$%e475693476113%_)))
                                                          (let ((__tmp477492
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd475694476116%_
                               _%$%step475696476111%_)))
                    (declare (not safe))
                    (_%$%loop475692476106%_
                     _%$%lp-tl475695476118%_
                     __tmp477492))))
              (let ((_%$%step475697476121%_ (reverse _%$%step475696476111%_)))
                (_%__kont477054477055%_
                 _%$%hd475699476101%_
                 _%$%step475697476121%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop475692476106%_
                                           _%$%target475689476093%_
                                           '())))))
                                   (_%__match477105477106%_
                                    (lambda (_%$%e475686476085%_
                                             _%$%hd475687476088%_
                                             _%$%tl475688476090%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin
                                             _%$%hd475687476088%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%tl475688476090%_))
                                              (if (fx>= (let ()
                                                          (##fast-call
                                                           gx#stx-length
                                                           _%$%tl475688476090%_))
                                                        '1)
                                                  (let ((_%__splice477056477057%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl475688476090%_
                                                            '1))))
                                                    (let ((_%$%tl475691476095%_
                                                           (##vector-ref
                                                            _%__splice477056477057%_
                                                            '1))
                                                          (_%$%target475689476093%_
                                                           (##vector-ref
                                                            _%__splice477056477057%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl475691476095%_))
                                                          (let ((_%$%e475698476098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl475691476095%_))))
                    (let ((_%$%tl475700476103%_ (##cdr _%$%e475698476098%_))
                          (_%$%hd475699476101%_ (##car _%$%e475698476098%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl475700476103%_))
                          (_%__match477123477124%_
                           _%$%e475686476085%_
                           _%$%hd475687476088%_
                           _%$%tl475688476090%_
                           _%__splice477056477057%_
                           _%$%target475689476093%_
                           _%$%tl475691476095%_
                           _%$%e475698476098%_
                           _%$%hd475699476101%_
                           _%$%tl475700476103%_)
                          (_%__match477129477130%_
                           _%$%e475686476085%_
                           _%$%hd475687476088%_
                           _%$%tl475688476090%_))))
                  (_%__match477129477130%_
                   _%$%e475686476085%_
                   _%$%hd475687476088%_
                   _%$%tl475688476090%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match477129477130%_
                                                   _%$%e475686476085%_
                                                   _%$%hd475687476088%_
                                                   _%$%tl475688476090%_))
                                              (_%__match477129477130%_
                                               _%$%e475686476085%_
                                               _%$%hd475687476088%_
                                               _%$%tl475688476090%_))
                                          (_%__match477129477130%_
                                           _%$%e475686476085%_
                                           _%$%hd475687476088%_
                                           _%$%tl475688476090%_)))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx477050477051%_))
                                  (let ((_%$%e475672476152%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx477050477051%_))))
                                    (let ((_%$%tl475674476157%_
                                           (##cdr _%$%e475672476152%_))
                                          (_%$%hd475673476155%_
                                           (##car _%$%e475672476152%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd475673476155%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd475673476155%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl475674476157%_))
                                                  (let ((_%$%e475675476160%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl475674476157%_))))
                                                    (let ((_%$%tl475677476165%_
                                                           (##cdr _%$%e475675476160%_))
                                                          (_%$%hd475676476163%_
                                                           (##car _%$%e475675476160%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl475677476165%_))
                                                          (let ((_%$%e475678476168%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl475677476165%_))))
                    (let ((_%$%tl475680476173%_ (##cdr _%$%e475678476168%_))
                          (_%$%hd475679476171%_ (##car _%$%e475678476168%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl475680476173%_))
                          (let ((_%$%e475681476176%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl475680476173%_))))
                            (let ((_%$%tl475683476181%_
                                   (##cdr _%$%e475681476176%_))
                                  (_%$%hd475682476179%_
                                   (##car _%$%e475681476176%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl475683476181%_))
                                  (_%__kont477052477053%_
                                   _%$%hd475682476179%_
                                   _%$%hd475679476171%_
                                   _%$%hd475676476163%_)
                                  (_%__match477135477136%_
                                   _%$%e475672476152%_
                                   _%$%hd475673476155%_
                                   _%$%tl475674476157%_
                                   _%$%e475675476160%_
                                   _%$%hd475676476163%_
                                   _%$%tl475677476165%_))))
                          (_%__match477135477136%_
                           _%$%e475672476152%_
                           _%$%hd475673476155%_
                           _%$%tl475674476157%_
                           _%$%e475675476160%_
                           _%$%hd475676476163%_
                           _%$%tl475677476165%_))))
                  (_%__match477135477136%_
                   _%$%e475672476152%_
                   _%$%hd475673476155%_
                   _%$%tl475674476157%_
                   _%$%e475675476160%_
                   _%$%hd475676476163%_
                   _%$%tl475677476165%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont477066477067%_))
                                              (_%__match477105477106%_
                                               _%$%e475672476152%_
                                               _%$%hd475673476155%_
                                               _%$%tl475674476157%_))
                                          (_%__match477129477130%_
                                           _%$%e475672476152%_
                                           _%$%hd475673476155%_
                                           _%$%tl475674476157%_))))
                                  (_%__kont477066477067%_))))))))))
          (let ((_%$e475581%_
                 (let ((__tmp477493
                        (##unchecked-structure-ref _%self475566%_ '1 '#f '#f)))
                   (##fast-call hash-get __tmp477493 _%stx475557%_))))
            (if _%$e475581%_
                (let* ((_%entry475584%_ _%$e475581%_)
                       (_%$%g475586475602%_
                        (lambda (_%$%g475587475599%_)
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g475587475599%_))))
                       (_%$%g475585475648%_
                        (lambda (_%$%g475587475605%_)
                          (if (let ()
                                (##fast-call gx#stx-pair? _%$%g475587475605%_))
                              (let ((_%$%e475589475607%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g475587475605%_))))
                                (let ((_%$%hd475590475610%_
                                       (##car _%$%e475589475607%_))
                                      (_%$%tl475591475612%_
                                       (##cdr _%$%e475589475607%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl475591475612%_))
                                      (let ((_%$%e475592475615%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl475591475612%_))))
                                        (let ((_%$%hd475593475618%_
                                               (##car _%$%e475592475615%_))
                                              (_%$%tl475594475620%_
                                               (##cdr _%$%e475592475615%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl475594475620%_))
                                              (let ((_%$%e475595475623%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl475594475620%_))))
                                                (let ((_%$%hd475596475626%_
                                                       (##car _%$%e475595475623%_))
                                                      (_%$%tl475597475628%_
                                                       (##cdr _%$%e475595475623%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl475597475628%_))
                                                      (let ((__tmp477495
                                                             (car _%entry475584%_))
                                                            (__tmp477494
                                                             (cdr _%entry475584%_)))
                                                        (declare (not safe))
                                                        (_%guard475579%_
                                                         __tmp477495
                                                         __tmp477494
                                                         _%$%hd475596475626%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g475586475602%_
                                                         _%$%g475587475605%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g475586475602%_
                                                 _%$%g475587475605%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g475586475602%_
                                         _%$%g475587475605%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g475586475602%_ _%$%g475587475605%_))))))
                  (declare (not safe))
                  (_%$%g475585475648%_ _%stx475557%_))
                (let ()
                  (##fast-call
                   gxc#xform-begin-annotation%
                   _%self475566%_
                   _%stx475557%_))))))))
  (define gerbil/interpreter#guard-return%
    (lambda (_%self475534%_ _%stx475535%_)
      (let ((_%self475544%_ _%self475534%_))
        (gerbil/interpreter#__guard-return% _%self475544%_ _%stx475535%_))))
  (define gerbil/interpreter#check-interpreted-source
    (lambda (_%stx474978%_)
      (letrec* ((_%sources474980%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%calls474983%_ '())
                (_%guards474984%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results474985%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%lookup-guard474986%_
                 (lambda (_%expr475419%_
                          _%id475420%_
                          _%args475421%_
                          _%sources475422%_
                          _%seen475423%_)
                   (letrec ((_%lookup475425%_
                             (lambda (_%meta475449%_
                                      _%project475450%_
                                      _%receiver475451%_)
                               (let ((__tmp477497
                                      (lambda (_%rule475453%_)
                                        (let* ((_%$%rule475454475473%_
                                                _%rule475453%_)
                                               (_%$%E475456475476%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%rule475454475473%_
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
                                               (_%$%K475457475490%_
                                                (lambda (_%value475479%_
                                                         _%field475480%_
                                                         _%pos475481%_
                                                         _%arity475482%_
                                                         _%op475483%_)
                                                  (if (= _%pos475481%_
                                                         _%receiver475451%_)
                                                      (if (= _%arity475482%_
                                                             (length _%args475421%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#compile-free-identifier=?
                         _%id475420%_
                         _%op475483%_))
                      (let ((_%$%contract475484475486%_
                             (let ()
                               (##fast-call
                                method-ref
                                _%meta475449%_
                                ':component-contract))))
                        (if _%$%contract475484475486%_
                            (let ((_%contract475488%_
                                   _%$%contract475484475486%_))
                              (##fast-call
                               gxc#component-guard
                               _%contract475488%_
                               _%meta475449%_
                               _%receiver475451%_
                               _%field475480%_
                               _%value475479%_))
                            '#f))
                      '#f)
                  '#f)
              '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rule475454475473%_)
                                              (let ((_%$%hd475458475493%_
                                                     (##car _%$%rule475454475473%_))
                                                    (_%$%tl475459475495%_
                                                     (##cdr _%$%rule475454475473%_)))
                                                (let ((_%op475498%_
                                                       _%$%hd475458475493%_))
                                                  (if (pair? _%$%tl475459475495%_)
                                                      (let ((_%$%tl475461475500%_
                                                             (##cdr _%$%tl475459475495%_)))
                                                        (if (pair? _%$%tl475461475500%_)
                                                            (let ((_%$%hd475462475503%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl475461475500%_))
                          (_%$%tl475463475505%_ (##cdr _%$%tl475461475500%_)))
                      (let ((_%arity475508%_ _%$%hd475462475503%_))
                        (if (pair? _%$%tl475463475505%_)
                            (let ((_%$%hd475464475510%_
                                   (##car _%$%tl475463475505%_))
                                  (_%$%tl475465475512%_
                                   (##cdr _%$%tl475463475505%_)))
                              (if (##eq? _%$%hd475464475510%_ 'component)
                                  (if (pair? _%$%tl475465475512%_)
                                      (let ((_%$%tl475467475515%_
                                             (##cdr _%$%tl475465475512%_)))
                                        (if (pair? _%$%tl475467475515%_)
                                            (let ((_%$%hd475468475518%_
                                                   (##car _%$%tl475467475515%_))
                                                  (_%$%tl475469475520%_
                                                   (##cdr _%$%tl475467475515%_)))
                                              (let ((_%pos475523%_
                                                     _%$%hd475468475518%_))
                                                (if (pair? _%$%tl475469475520%_)
                                                    (let ((_%$%hd475470475525%_
                                                           (##car _%$%tl475469475520%_))
                                                          (_%$%tl475471475527%_
                                                           (##cdr _%$%tl475469475520%_)))
                                                      (let* ((_%field475530%_
                                                              _%$%hd475470475525%_)
                                                             (_%value475532%_
                                                              _%$%tl475471475527%_))
                                                        (declare (not safe))
                                                        (_%$%K475457475490%_
                                                         _%value475532%_
                                                         _%field475530%_
                                                         _%pos475523%_
                                                         _%arity475508%_
                                                         _%op475498%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E475456475476%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E475456475476%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E475456475476%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E475456475476%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%E475456475476%_)))))
                    (let () (declare (not safe)) (_%$%E475456475476%_))))
              (let () (declare (not safe)) (_%$%E475456475476%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E475456475476%_))))))
                                     (__tmp477496
                                      (_%project475450%_ _%meta475449%_)))
                                 (##fast-call
                                  ormap__0
                                  __tmp477497
                                  __tmp477496)))))
                     (let _%lp475427%_ ((_%rest475429%_ _%args475421%_)
                                        (_%i475430%_ '0))
                       (if (pair? _%rest475429%_)
                           (let ((_%$e475443%_
                                  (let ((_%$%meta475431475433%_
                                         (let ((__tmp477498
                                                (##car _%rest475429%_)))
                                           (declare (not safe))
                                           (_%query474987%_
                                            __tmp477498
                                            _%seen475423%_))))
                                    (if _%$%meta475431475433%_
                                        (let* ((_%meta475435%_
                                                _%$%meta475431475433%_)
                                               (_%$%project475436475438%_
                                                (let ()
                                                  (##fast-call
                                                   method-ref
                                                   _%meta475435%_
                                                   ':type-operation-rules))))
                                          (if _%$%project475436475438%_
                                              (let ((_%project475440%_
                                                     _%$%project475436475438%_))
                                                (declare (not safe))
                                                (_%lookup475425%_
                                                 _%meta475435%_
                                                 _%project475440%_
                                                 _%i475430%_))
                                              '#f))
                                        '#f))))
                             (if _%$e475443%_
                                 (let ((_%guard475446%_ _%$e475443%_))
                                   (let ()
                                     (##fast-call
                                      hash-put!
                                      _%guards474984%_
                                      _%expr475419%_
                                      _%guard475446%_))
                                   _%guard475446%_)
                                 (let ((__tmp477500 (##cdr _%rest475429%_))
                                       (__tmp477499 (fx+ _%i475430%_ '1)))
                                   (declare (not safe))
                                   (_%lp475427%_ __tmp477500 __tmp477499))))
                           '#f)))))
                (_%query474987%_
                 (lambda (_%expr475389%_ _%seen475390%_)
                   (let* ((_%stx475392%_ _%expr475389%_)
                          (_%sources475395%_ _%sources474980%_)
                          (_%seen475398%_ _%seen475390%_)
                          (_%lookup475401%_ _%lookup-guard474986%_)
                          (_%results475404%_ _%results474985%_)
                          (_%sources475408%_ _%sources475395%_))
                     (##fast-call
                      gxc#__query-declared-type__%
                      '#f
                      _%sources475408%_
                      _%seen475398%_
                      _%lookup475401%_
                      _%results475404%_
                      _%stx475392%_))))
                (_%result474988%_
                 (lambda (_%expr475088%_)
                   (letrec ((_%declared475090%_
                             (lambda (_%id475379%_)
                               (let ((_%$%binding475380475382%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-resolve-identifier
                                         _%id475379%_))))
                                 (if _%$%binding475380475382%_
                                     (let ((_%binding475386%_
                                            _%$%binding475380475382%_))
                                       (if (##structure-instance-of?
                                            _%binding475386%_
                                            'gx#runtime-binding::t)
                                           (##unchecked-structure-ref
                                            _%binding475386%_
                                            '5
                                            '#f
                                            '#f)
                                           '#f))
                                     '#f)))))
                     (let* ((_%__stx477282477283%_ _%expr475088%_)
                            (_%$%g475094475120%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx477282477283%_)))))
                       (let ((_%__kont477284477285%_
                              (lambda (_%$%g475096475199%_)
                                (let ((_%$e475357%_
                                       (let ((_%$%rhs475213475215%_
                                              (let ((__tmp477501
                                                     (let ()
                                                       (##fast-call
                                                        gxc#identifier-symbol
                                                        _%$%g475096475199%_))))
                                                (##fast-call
                                                 hash-get
                                                 _%sources474980%_
                                                 __tmp477501))))
                                         (if _%$%rhs475213475215%_
                                             (let* ((_%rhs475217%_
                                                     _%$%rhs475213475215%_)
                                                    (_%__stx477208477209%_
                                                     _%rhs475217%_)
                                                    (_%$%g475220475251%_
                                                     (lambda ()
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%__stx477208477209%_)))))
                                               (let ((_%__kont477210477211%_
                                                      (lambda (_%$%g475222475327%_)
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g475222475327%_))))
                                                     (_%__kont477212477213%_
                                                      (lambda () '#f)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%__stx477208477209%_))
                                                     (let ((_%$%e475223475263%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%__stx477208477209%_))))
                                                       (let ((_%$%tl475225475268%_
                                                              (##cdr _%$%e475223475263%_))
                                                             (_%$%hd475224475266%_
                                                              (##car _%$%e475223475263%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd475224475266%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#lambda
                            _%$%hd475224475266%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl475225475268%_))
                             (let ((_%$%e475226475271%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl475225475268%_))))
                               (let ((_%$%tl475228475276%_
                                      (##cdr _%$%e475226475271%_))
                                     (_%$%hd475227475274%_
                                      (##car _%$%e475226475271%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl475228475276%_))
                                     (let ((_%$%e475229475279%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl475228475276%_))))
                                       (let ((_%$%tl475231475284%_
                                              (##cdr _%$%e475229475279%_))
                                             (_%$%hd475230475282%_
                                              (##car _%$%e475229475279%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd475230475282%_))
                                             (let ((_%$%e475232475287%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd475230475282%_))))
                                               (let ((_%$%tl475234475292%_
                                                      (##cdr _%$%e475232475287%_))
                                                     (_%$%hd475233475290%_
                                                      (##car _%$%e475232475287%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd475233475290%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#begin-annotation
                                                            _%$%hd475233475290%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl475234475292%_))
                                                             (let ((_%$%e475235475295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl475234475292%_))))
                       (let ((_%$%tl475237475300%_ (##cdr _%$%e475235475295%_))
                             (_%$%hd475236475298%_
                              (##car _%$%e475235475295%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd475236475298%_))
                             (let ((_%$%e475238475303%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd475236475298%_))))
                               (let ((_%$%tl475240475308%_
                                      (##cdr _%$%e475238475303%_))
                                     (_%$%hd475239475306%_
                                      (##car _%$%e475238475303%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd475239475306%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '@return
                                            _%$%hd475239475306%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl475240475308%_))
                                             (let ((_%$%e475241475311%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl475240475308%_))))
                                               (let ((_%$%tl475243475316%_
                                                      (##cdr _%$%e475241475311%_))
                                                     (_%$%hd475242475314%_
                                                      (##car _%$%e475241475311%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl475243475316%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl475237475300%_))
                                                         (let ((_%$%e475244475319%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl475237475300%_))))
                   (let ((_%$%tl475246475324%_ (##cdr _%$%e475244475319%_))
                         (_%$%hd475245475322%_ (##car _%$%e475244475319%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl475246475324%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl475231475284%_))
                             (_%__kont477210477211%_ _%$%hd475242475314%_)
                             (_%__kont477212477213%_))
                         (_%__kont477212477213%_))))
                 (_%__kont477212477213%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont477212477213%_))))
                                             (_%__kont477212477213%_))
                                         (_%__kont477212477213%_))
                                     (_%__kont477212477213%_))))
                             (_%__kont477212477213%_))))
                     (_%__kont477212477213%_))
                 (_%__kont477212477213%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont477212477213%_))))
                                             (_%__kont477212477213%_))))
                                     (_%__kont477212477213%_))))
                             (_%__kont477212477213%_))
                         (_%__kont477212477213%_))
                     (_%__kont477212477213%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont477212477213%_))))
                                             '#f))))
                                  (if _%$e475357%_
                                      _%$e475357%_
                                      (let ((_%$%type475359475361%_
                                             (let ()
                                               (##fast-call
                                                hash-get
                                                _%results474985%_
                                                _%expr475088%_))))
                                        (if _%$%type475359475361%_
                                            (let* ((_%type475363%_
                                                    _%$%type475359475361%_)
                                                   (_%$%proc475364475366%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%declared475090%_
                                                       _%$%g475096475199%_))))
                                              (if _%$%proc475364475366%_
                                                  (let* ((_%proc475368%_
                                                          _%$%proc475364475366%_)
                                                         (_%$%returns475369475371%_
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%proc475368%_
                                                             ':declared-results))))
                                                    (if _%$%returns475369475371%_
                                                        (let ((_%returns475373%_
                                                               _%$%returns475369475371%_))
                                                          (if (memq _%type475363%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (declare (not safe))
                              (_%returns475373%_ _%proc475368%_)))
                      _%type475363%_
                      '#f))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))))))
                             (_%__kont477286477287%_
                              (lambda (_%$%g475109475148%_)
                                (let ()
                                  (declare (not safe))
                                  (_%declared475090%_ _%$%g475109475148%_))))
                             (_%__kont477288477289%_ (lambda () '#f)))
                         (let ((_%__match477331477332%_
                                (lambda (_%$%e475110475132%_
                                         _%$%hd475111475135%_
                                         _%$%tl475112475137%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd475111475135%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475112475137%_))
                                          (let ((_%$%e475113475140%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475112475137%_))))
                                            (let ((_%$%tl475115475145%_
                                                   (##cdr _%$%e475113475140%_))
                                                  (_%$%hd475114475143%_
                                                   (##car _%$%e475113475140%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475115475145%_))
                                                  (_%__kont477286477287%_
                                                   _%$%hd475114475143%_)
                                                  (_%__kont477288477289%_))))
                                          (_%__kont477288477289%_))
                                      (_%__kont477288477289%_)))))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx477282477283%_))
                               (let ((_%$%e475097475167%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx477282477283%_))))
                                 (let ((_%$%tl475099475172%_
                                        (##cdr _%$%e475097475167%_))
                                       (_%$%hd475098475170%_
                                        (##car _%$%e475097475167%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd475098475170%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#call
                                              _%$%hd475098475170%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl475099475172%_))
                                               (let ((_%$%e475100475175%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl475099475172%_))))
                                                 (let ((_%$%tl475102475180%_
                                                        (##cdr _%$%e475100475175%_))
                                                       (_%$%hd475101475178%_
                                                        (##car _%$%e475100475175%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd475101475178%_))
                                                       (let ((_%$%e475103475183%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd475101475178%_))))
                 (let ((_%$%tl475105475188%_ (##cdr _%$%e475103475183%_))
                       (_%$%hd475104475186%_ (##car _%$%e475103475183%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd475104475186%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#ref
                              _%$%hd475104475186%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl475105475188%_))
                               (let ((_%$%e475106475191%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl475105475188%_))))
                                 (let ((_%$%tl475108475196%_
                                        (##cdr _%$%e475106475191%_))
                                       (_%$%hd475107475194%_
                                        (##car _%$%e475106475191%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl475108475196%_))
                                       (_%__kont477284477285%_
                                        _%$%hd475107475194%_)
                                       (_%__kont477288477289%_))))
                               (_%__kont477288477289%_))
                           (_%__kont477288477289%_))
                       (_%__kont477288477289%_))))
               (_%__kont477288477289%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont477288477289%_))
                                           (_%__match477331477332%_
                                            _%$%e475097475167%_
                                            _%$%hd475098475170%_
                                            _%$%tl475099475172%_))
                                       (_%__kont477288477289%_))))
                               (_%__kont477288477289%_))))))))
                (_%visit474989%_
                 (lambda (_%hd475040%_ _%rhs475041%_)
                   (let* ((_%__stx477344477345%_ _%hd475040%_)
                          (_%$%g475044475054%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx477344477345%_)))))
                     (let ((_%__kont477346477347%_
                            (lambda (_%$%g475046475074%_)
                              (if (and (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g475046475074%_))
                                       (not (let ()
                                              (##fast-call
                                               gxc#mutable-binding?
                                               _%$%g475046475074%_))))
                                  (let ((__tmp477502
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g475046475074%_))))
                                    (##fast-call
                                     hash-put!
                                     _%sources474980%_
                                     __tmp477502
                                     _%rhs475041%_))
                                  '#!void)))
                           (_%__kont477348477349%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx477344477345%_))
                           (let ((_%$%e475047475066%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx477344477345%_))))
                             (let ((_%$%tl475049475071%_
                                    (##cdr _%$%e475047475066%_))
                                   (_%$%hd475048475069%_
                                    (##car _%$%e475047475066%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl475049475071%_))
                                   (_%__kont477346477347%_
                                    _%$%hd475048475069%_)
                                   (_%__kont477348477349%_))))
                           (_%__kont477348477349%_)))))))
        (let* ((_%stx474991%_ _%stx474978%_)
               (_%visit474994%_ _%visit474989%_)
               (_%guards474997%_ _%guards474984%_)
               (_%record475002%_
                (lambda (_%expr475000%_)
                  (set! _%calls474983%_
                        (cons _%expr475000%_ _%calls474983%_))))
               (_%visit475009%_
                (let ((_%val475006%_ _%visit474994%_)) _%val475006%_)))
          (gerbil/interpreter#__collect-interpreter-calls__%
           '#f
           _%visit475009%_
           _%record475002%_
           _%guards474997%_
           _%stx474991%_))
        (for-each
         (lambda (_%$%g475017475019%_)
           (let ()
             (declare (not safe))
             (_%query474987%_ _%$%g475017475019%_ '())))
         _%calls474983%_)
        (if (zero? (let () (##fast-call hash-length _%guards474984%_)))
            _%stx474978%_
            (let* ((_%stx475022%_ _%stx474978%_)
                   (_%guards475025%_ _%guards474984%_)
                   (_%result475028%_ _%result474988%_)
                   (_%guards475032%_ _%guards475025%_))
              (gerbil/interpreter#__guard-interpreter-calls__%
               '#f
               _%guards475032%_
               _%result475028%_
               _%stx475022%_))))))
  (define gerbil/interpreter#interpreter-compile
    (lambda (_%stx474975%_)
      (let ((__tmp477504
             (lambda ()
               (let ((__tmp477505
                      (gerbil/interpreter#check-interpreted-source
                       _%stx474975%_)))
                 (##fast-call bootstrap-compile __tmp477505))))
            (__tmp477503
             (let ((__obj477365
                    (##structure gxc#symbol-table::t '#f '#f '#f '#f)))
               (let () (##fast-call gxc#symbol-table:::init! __obj477365))
               __obj477365)))
        (##fast-call
         call-with-parameters__1
         __tmp477504
         gxc#current-compile-symbol-table
         __tmp477503)))))
