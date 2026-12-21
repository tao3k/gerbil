(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/interpreter#::interpreter-calls::t
    (let ((__tmp478177 (list gxc#::collect-proof-bindings::t))
          (__tmp478176 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-calls::t
       '::interpreter-calls
       __tmp478177
       '(record guards)
       __tmp478176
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
    (lambda (_%@@keywords477763%_
             _%$%visit477758477764%_
             _%$%record477759477766%_
             _%$%guards477760477768%_)
      (let* ((_%visit477771%_
              (if (eq? _%$%visit477758477764%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit477758477764%_))
             (_%record477773%_
              (if (eq? _%$%record477759477766%_ absent-value)
                  '#f
                  _%$%record477759477766%_))
             (_%guards477775%_
              (if (eq? _%$%guards477760477768%_ absent-value)
                  '#f
                  _%$%guards477760477768%_))
             (_%visit477787%_ _%visit477771%_))
        (##structure
         gerbil/interpreter#::interpreter-calls::t
         _%visit477787%_
         _%record477773%_
         _%guards477775%_))))
  (define gerbil/interpreter#__make-::interpreter-calls__@
    (letrec ((_g478181_
              (lambda (_g478182_
                       #!optional
                       (_g478184_ '#!missing-argument)
                       #!rest
                       _g478183_)
                (if (##vector? _g478182_)
                    (let _g478185_ ((_g478187_ _g478184_) (_g478188_ #f))
                      (cond ((##not (##pair? _g478187_))
                             (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g478184_))
                            ((##keyword? (##car _g478187_))
                             (let _g478186_ ((_g478187_ _g478187_)
                                             (_g478178_ absent-value)
                                             (_g478179_ absent-value)
                                             (_g478180_ absent-value))
                               (if (##pair? _g478187_)
                                   (let ((_g478189_ (##car _g478187_))
                                         (_g478190_ (##cdr _g478187_)))
                                     (cond ((##not (##pair? _g478190_))
                                            (##apply keyword-dispatch
                                                     _g478182_
                                                     _g478181_
                                                     _g478184_))
                                           ((and (##eq? _g478189_ 'visit:)
                                                 (##eq? _g478178_
                                                        absent-value))
                                            (_g478186_
                                             (##cdr _g478190_)
                                             (##car _g478190_)
                                             _g478179_
                                             _g478180_))
                                           ((and (##eq? _g478189_ 'record:)
                                                 (##eq? _g478179_
                                                        absent-value))
                                            (_g478186_
                                             (##cdr _g478190_)
                                             _g478178_
                                             (##car _g478190_)
                                             _g478180_))
                                           ((and (##eq? _g478189_ 'guards:)
                                                 (##eq? _g478180_
                                                        absent-value))
                                            (_g478186_
                                             (##cdr _g478190_)
                                             _g478178_
                                             _g478179_
                                             (##car _g478190_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478182_
                                                     _g478181_
                                                     _g478184_))))
                                   (if _g478188_
                                       (begin
                                         (##set-cdr! _g478188_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                                  #f
                                                  _g478178_
                                                  _g478179_
                                                  _g478180_
                                                  _g478184_))
                                       (gerbil/interpreter#__make-::interpreter-calls__%
                                        #f
                                        _g478178_
                                        _g478179_
                                        _g478180_)))))
                            ((or (##eq? (##car _g478187_) '#!key)
                                 (##eq? (##car _g478187_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478182_
                                      _g478181_
                                      _g478184_))
                            (else (_g478185_ (##cdr _g478187_) _g478187_))))
                    (##apply gerbil/interpreter#__make-::interpreter-calls__%
                             _g478182_
                             (symbolic-table-ref
                              _g478182_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g478182_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g478182_
                              'guards:
                              absent-value)
                             (if (##eq? _g478184_ '#!missing-argument)
                                 _g478183_
                                 (##cons _g478184_ _g478183_)))))))
      _g478181_))
  (define gerbil/interpreter#__make-::interpreter-calls
    (lambda _%$%args477761477809%_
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
       _%$%args477761477809%_)))
  (define gerbil/interpreter#make-::interpreter-calls__%
    (lambda (_%@@keywords477703%_
             _%$%visit477698477704%_
             _%$%record477699477706%_
             _%$%guards477700477708%_)
      (let* ((_%visit477711%_
              (if (eq? _%$%visit477698477704%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit477698477704%_))
             (_%record477713%_
              (if (eq? _%$%record477699477706%_ absent-value)
                  '#f
                  _%$%record477699477706%_))
             (_%guards477716%_
              (if (eq? _%$%guards477700477708%_ absent-value)
                  '#f
                  _%$%guards477700477708%_))
             (_%visit477732%_
              (let ((_%val477729%_ _%visit477711%_))
                (if (procedure? _%val477729%_)
                    _%val477729%_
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
                         _%val477729%_))
                      '#!void)))))
        (gerbil/interpreter#__make-::interpreter-calls__%
         '#f
         _%visit477732%_
         _%record477713%_
         _%guards477716%_))))
  (define gerbil/interpreter#make-::interpreter-calls__@
    (letrec ((_g478194_
              (lambda (_g478195_
                       #!optional
                       (_g478197_ '#!missing-argument)
                       #!rest
                       _g478196_)
                (if (##vector? _g478195_)
                    (let _g478198_ ((_g478200_ _g478197_) (_g478201_ #f))
                      (cond ((##not (##pair? _g478200_))
                             (##apply gerbil/interpreter#make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g478197_))
                            ((##keyword? (##car _g478200_))
                             (let _g478199_ ((_g478200_ _g478200_)
                                             (_g478191_ absent-value)
                                             (_g478192_ absent-value)
                                             (_g478193_ absent-value))
                               (if (##pair? _g478200_)
                                   (let ((_g478202_ (##car _g478200_))
                                         (_g478203_ (##cdr _g478200_)))
                                     (cond ((##not (##pair? _g478203_))
                                            (##apply keyword-dispatch
                                                     _g478195_
                                                     _g478194_
                                                     _g478197_))
                                           ((and (##eq? _g478202_ 'visit:)
                                                 (##eq? _g478191_
                                                        absent-value))
                                            (_g478199_
                                             (##cdr _g478203_)
                                             (##car _g478203_)
                                             _g478192_
                                             _g478193_))
                                           ((and (##eq? _g478202_ 'record:)
                                                 (##eq? _g478192_
                                                        absent-value))
                                            (_g478199_
                                             (##cdr _g478203_)
                                             _g478191_
                                             (##car _g478203_)
                                             _g478193_))
                                           ((and (##eq? _g478202_ 'guards:)
                                                 (##eq? _g478193_
                                                        absent-value))
                                            (_g478199_
                                             (##cdr _g478203_)
                                             _g478191_
                                             _g478192_
                                             (##car _g478203_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478195_
                                                     _g478194_
                                                     _g478197_))))
                                   (if _g478201_
                                       (begin
                                         (##set-cdr! _g478201_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-calls__%
                                                  #f
                                                  _g478191_
                                                  _g478192_
                                                  _g478193_
                                                  _g478197_))
                                       (gerbil/interpreter#make-::interpreter-calls__%
                                        #f
                                        _g478191_
                                        _g478192_
                                        _g478193_)))))
                            ((or (##eq? (##car _g478200_) '#!key)
                                 (##eq? (##car _g478200_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478195_
                                      _g478194_
                                      _g478197_))
                            (else (_g478198_ (##cdr _g478200_) _g478200_))))
                    (##apply gerbil/interpreter#make-::interpreter-calls__%
                             _g478195_
                             (symbolic-table-ref
                              _g478195_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g478195_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g478195_
                              'guards:
                              absent-value)
                             (if (##eq? _g478197_ '#!missing-argument)
                                 _g478196_
                                 (##cons _g478197_ _g478196_)))))))
      _g478194_))
  (define gerbil/interpreter#make-::interpreter-calls
    (lambda _%$%args477701477754%_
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
       _%$%args477701477754%_)))
  (define gerbil/interpreter#__::interpreter-calls-visit-set!
    (lambda (_%$obj477672%_ _%visit477673%_)
      (let* ((_%$obj477682%_ _%$obj477672%_) (_%visit477687%_ _%visit477673%_))
        (##unchecked-structure-set!
         _%$obj477682%_
         _%visit477687%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-calls-visit-set!
    (lambda (_%$obj477639%_ _%visit477641%_)
      (let* ((_%$obj477654%_
              (let ((_%val477651%_ _%$obj477639%_))
                (if (##structure-direct-instance-of?
                     _%val477651%_
                     'gerbil/interpreter#::interpreter-calls::t)
                    _%val477651%_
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
                         _%val477651%_))
                      '#!void))))
             (_%visit477662%_
              (let ((_%val477659%_ _%visit477641%_))
                (if (procedure? _%val477659%_)
                    _%val477659%_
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
                         _%val477659%_))
                      '#!void)))))
        (gerbil/interpreter#__::interpreter-calls-visit-set!
         _%$obj477654%_
         _%visit477662%_))))
  (define gerbil/interpreter#::interpreter-calls-bind-methods!
    (let ((__tmp478204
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
      (##fast-call make-atomic-promise __tmp478204)))
  (define gerbil/interpreter#__collect-interpreter-calls__%
    (lambda (_%@@keywords477564%_
             _%$%visit477559477565%_
             _%$%record477560477566%_
             _%$%guards477561477567%_
             _%stx477568%_)
      (let* ((_%visit477570%_
              (if (eq? _%$%visit477559477565%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit477559477565%_))
             (_%record477572%_
              (if (eq? _%$%record477560477566%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record477560477566%_))
             (_%guards477574%_
              (if (eq? _%$%guards477561477567%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477561477567%_))
             (_%visit477586%_ _%visit477570%_))
        (force gerbil/interpreter#::interpreter-calls-bind-methods!)
        (let* ((_%self477620%_
                (let* ((_%visit477598%_ _%visit477586%_)
                       (_%record477601%_ _%record477572%_)
                       (_%guards477604%_ _%guards477574%_)
                       (_%visit477611%_
                        (let ((_%val477608%_ _%visit477598%_)) _%val477608%_)))
                  (gerbil/interpreter#__make-::interpreter-calls__%
                   '#f
                   _%visit477611%_
                   _%record477601%_
                   _%guards477604%_)))
               (__tmp478205
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self477620%_
                     _%stx477568%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp478205
           gxc#current-compile-method
           _%self477620%_)))))
  (define gerbil/interpreter#__collect-interpreter-calls__@
    (letrec ((_g478209_
              (lambda (_g478210_
                       #!optional
                       (_g478212_ '#!missing-argument)
                       #!rest
                       _g478211_)
                (if (##vector? _g478210_)
                    (let _g478213_ ((_g478215_ _g478212_) (_g478216_ #f))
                      (cond ((##not (##pair? _g478215_))
                             (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g478212_))
                            ((##keyword? (##car _g478215_))
                             (let _g478214_ ((_g478215_ _g478215_)
                                             (_g478206_ absent-value)
                                             (_g478207_ absent-value)
                                             (_g478208_ absent-value))
                               (if (##pair? _g478215_)
                                   (let ((_g478217_ (##car _g478215_))
                                         (_g478218_ (##cdr _g478215_)))
                                     (cond ((##not (##pair? _g478218_))
                                            (##apply keyword-dispatch
                                                     _g478210_
                                                     _g478209_
                                                     _g478212_))
                                           ((and (##eq? _g478217_ 'visit:)
                                                 (##eq? _g478206_
                                                        absent-value))
                                            (_g478214_
                                             (##cdr _g478218_)
                                             (##car _g478218_)
                                             _g478207_
                                             _g478208_))
                                           ((and (##eq? _g478217_ 'record:)
                                                 (##eq? _g478207_
                                                        absent-value))
                                            (_g478214_
                                             (##cdr _g478218_)
                                             _g478206_
                                             (##car _g478218_)
                                             _g478208_))
                                           ((and (##eq? _g478217_ 'guards:)
                                                 (##eq? _g478208_
                                                        absent-value))
                                            (_g478214_
                                             (##cdr _g478218_)
                                             _g478206_
                                             _g478207_
                                             (##car _g478218_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478210_
                                                     _g478209_
                                                     _g478212_))))
                                   (if _g478216_
                                       (begin
                                         (##set-cdr! _g478216_ '())
                                         (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                                  #f
                                                  _g478206_
                                                  _g478207_
                                                  _g478208_
                                                  _g478212_))
                                       (gerbil/interpreter#__collect-interpreter-calls__%
                                        #f
                                        _g478206_
                                        _g478207_
                                        _g478208_)))))
                            ((or (##eq? (##car _g478215_) '#!key)
                                 (##eq? (##car _g478215_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478210_
                                      _g478209_
                                      _g478212_))
                            (else (_g478213_ (##cdr _g478215_) _g478215_))))
                    (##apply gerbil/interpreter#__collect-interpreter-calls__%
                             _g478210_
                             (symbolic-table-ref
                              _g478210_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g478210_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g478210_
                              'guards:
                              absent-value)
                             (if (##eq? _g478212_ '#!missing-argument)
                                 _g478211_
                                 (##cons _g478212_ _g478211_)))))))
      _g478209_))
  (define gerbil/interpreter#__collect-interpreter-calls
    (lambda _%$%args477562477635%_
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
       _%$%args477562477635%_)))
  (define gerbil/interpreter#collect-interpreter-calls__%
    (lambda (_%@@keywords477507%_
             _%$%visit477502477508%_
             _%$%record477503477509%_
             _%$%guards477504477510%_
             _%stx477511%_)
      (let* ((_%visit477514%_
              (if (eq? _%$%visit477502477508%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit477502477508%_))
             (_%record477516%_
              (if (eq? _%$%record477503477509%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record477503477509%_))
             (_%guards477518%_
              (if (eq? _%$%guards477504477510%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477504477510%_))
             (_%visit477533%_
              (let ((_%val477530%_ _%visit477514%_))
                (if (procedure? _%val477530%_)
                    _%val477530%_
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
                         _%val477530%_))
                      '#!void)))))
        (gerbil/interpreter#__collect-interpreter-calls__%
         '#f
         _%visit477533%_
         _%record477516%_
         _%guards477518%_
         _%stx477511%_))))
  (define gerbil/interpreter#collect-interpreter-calls__@
    (letrec ((_g478222_
              (lambda (_g478223_
                       #!optional
                       (_g478225_ '#!missing-argument)
                       #!rest
                       _g478224_)
                (if (##vector? _g478223_)
                    (let _g478226_ ((_g478228_ _g478225_) (_g478229_ #f))
                      (cond ((##not (##pair? _g478228_))
                             (##apply gerbil/interpreter#collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g478225_))
                            ((##keyword? (##car _g478228_))
                             (let _g478227_ ((_g478228_ _g478228_)
                                             (_g478219_ absent-value)
                                             (_g478220_ absent-value)
                                             (_g478221_ absent-value))
                               (if (##pair? _g478228_)
                                   (let ((_g478230_ (##car _g478228_))
                                         (_g478231_ (##cdr _g478228_)))
                                     (cond ((##not (##pair? _g478231_))
                                            (##apply keyword-dispatch
                                                     _g478223_
                                                     _g478222_
                                                     _g478225_))
                                           ((and (##eq? _g478230_ 'visit:)
                                                 (##eq? _g478219_
                                                        absent-value))
                                            (_g478227_
                                             (##cdr _g478231_)
                                             (##car _g478231_)
                                             _g478220_
                                             _g478221_))
                                           ((and (##eq? _g478230_ 'record:)
                                                 (##eq? _g478220_
                                                        absent-value))
                                            (_g478227_
                                             (##cdr _g478231_)
                                             _g478219_
                                             (##car _g478231_)
                                             _g478221_))
                                           ((and (##eq? _g478230_ 'guards:)
                                                 (##eq? _g478221_
                                                        absent-value))
                                            (_g478227_
                                             (##cdr _g478231_)
                                             _g478219_
                                             _g478220_
                                             (##car _g478231_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478223_
                                                     _g478222_
                                                     _g478225_))))
                                   (if _g478229_
                                       (begin
                                         (##set-cdr! _g478229_ '())
                                         (##apply gerbil/interpreter#collect-interpreter-calls__%
                                                  #f
                                                  _g478219_
                                                  _g478220_
                                                  _g478221_
                                                  _g478225_))
                                       (gerbil/interpreter#collect-interpreter-calls__%
                                        #f
                                        _g478219_
                                        _g478220_
                                        _g478221_)))))
                            ((or (##eq? (##car _g478228_) '#!key)
                                 (##eq? (##car _g478228_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478223_
                                      _g478222_
                                      _g478225_))
                            (else (_g478226_ (##cdr _g478228_) _g478228_))))
                    (##apply gerbil/interpreter#collect-interpreter-calls__%
                             _g478223_
                             (symbolic-table-ref
                              _g478223_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g478223_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g478223_
                              'guards:
                              absent-value)
                             (if (##eq? _g478225_ '#!missing-argument)
                                 _g478224_
                                 (##cons _g478225_ _g478224_)))))))
      _g478222_))
  (define gerbil/interpreter#collect-interpreter-calls
    (lambda _%$%args477505477555%_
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
       _%$%args477505477555%_)))
  (define gerbil/interpreter#__record-call%
    (lambda (_%self477479%_ _%stx477480%_)
      (let ((_%self477489%_ _%self477479%_))
        ((##unchecked-structure-ref _%self477489%_ '2 '#f '#f) _%stx477480%_)
        (let ()
          (##fast-call gxc#apply-operands _%self477489%_ _%stx477480%_)))))
  (define gerbil/interpreter#record-call%
    (lambda (_%self477457%_ _%stx477458%_)
      (let ((_%self477467%_ _%self477457%_))
        (gerbil/interpreter#__record-call% _%self477467%_ _%stx477458%_))))
  (define gerbil/interpreter#__record-return%
    (lambda (_%self477317%_ _%stx477318%_)
      (let ((_%self477327%_ _%self477317%_))
        (let* ((_%__stx477814477815%_ _%stx477318%_)
               (_%$%g477340477362%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx477814477815%_)))))
          (let ((_%__kont477816477817%_
                 (lambda (_%$%g477342477414%_)
                   (let ((_%$%meta477432477434%_
                          (let () (##fast-call gx#stx-e _%$%g477342477414%_))))
                     (if _%$%meta477432477434%_
                         (let* ((_%meta477436%_ _%$%meta477432477434%_)
                                (_%$%_477437477439%_
                                 (let ()
                                   (##fast-call object? _%meta477436%_))))
                           (if _%$%_477437477439%_
                               (let* ((_%_477441%_ _%$%_477437477439%_)
                                      (_%$%contract477442477444%_
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%meta477436%_
                                          ':return-contract))))
                                 (if _%$%contract477442477444%_
                                     (let* ((_%contract477446%_
                                             _%$%contract477442477444%_)
                                            (_%$%check477447477449%_
                                             (let ()
                                               (declare (not safe))
                                               (_%contract477446%_
                                                _%meta477436%_))))
                                       (if _%$%check477447477449%_
                                           (let ((_%check477451%_
                                                  _%$%check477447477449%_))
                                             (let ((__tmp478233
                                                    (##unchecked-structure-ref
                                                     _%self477327%_
                                                     '3
                                                     '#f
                                                     '#f))
                                                   (__tmp478232
                                                    (cons _%meta477436%_
                                                          _%check477451%_)))
                                               (##fast-call
                                                hash-put!
                                                __tmp478233
                                                _%stx477318%_
                                                __tmp478232)))
                                           '#f))
                                     '#f))
                               '#f))
                         '#f))))
                (_%__kont477818477819%_ (lambda () '#!void)))
            (if (let () (##fast-call gx#stx-pair? _%__stx477814477815%_))
                (let ((_%$%e477343477374%_
                       (let () (##fast-call gx#stx-e _%__stx477814477815%_))))
                  (let ((_%$%tl477345477379%_ (##cdr _%$%e477343477374%_))
                        (_%$%hd477344477377%_ (##car _%$%e477343477374%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl477345477379%_))
                        (let ((_%$%e477346477382%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl477345477379%_))))
                          (let ((_%$%tl477348477387%_
                                 (##cdr _%$%e477346477382%_))
                                (_%$%hd477347477385%_
                                 (##car _%$%e477346477382%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd477347477385%_))
                                (let ((_%$%e477349477390%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd477347477385%_))))
                                  (let ((_%$%tl477351477395%_
                                         (##cdr _%$%e477349477390%_))
                                        (_%$%hd477350477393%_
                                         (##car _%$%e477349477390%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd477350477393%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@return
                                               _%$%hd477350477393%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl477351477395%_))
                                                (let ((_%$%e477352477398%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl477351477395%_))))
                                                  (let ((_%$%tl477354477403%_
                                                         (##cdr _%$%e477352477398%_))
                                                        (_%$%hd477353477401%_
                                                         (##car _%$%e477352477398%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl477354477403%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl477348477387%_))
                                                            (let ((_%$%e477355477406%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl477348477387%_))))
                      (let ((_%$%tl477357477411%_ (##cdr _%$%e477355477406%_))
                            (_%$%hd477356477409%_ (##car _%$%e477355477406%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl477357477411%_))
                            (_%__kont477816477817%_ _%$%hd477353477401%_)
                            (_%__kont477818477819%_))))
                    (_%__kont477818477819%_))
                (_%__kont477818477819%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont477818477819%_))
                                            (_%__kont477818477819%_))
                                        (_%__kont477818477819%_))))
                                (_%__kont477818477819%_))))
                        (_%__kont477818477819%_))))
                (_%__kont477818477819%_))))
        (let ()
          (##fast-call
           gxc#apply-begin-annotation%
           _%self477327%_
           _%stx477318%_)))))
  (define gerbil/interpreter#record-return%
    (lambda (_%self477295%_ _%stx477296%_)
      (let ((_%self477305%_ _%self477295%_))
        (gerbil/interpreter#__record-return% _%self477305%_ _%stx477296%_))))
  (define gerbil/interpreter#::interpreter-guards::t
    (let ((__tmp478235 (list gxc#::component-guards::t))
          (__tmp478234 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-guards::t
       '::interpreter-guards
       __tmp478235
       '(result)
       __tmp478234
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
    (lambda (_%@@keywords477251%_
             _%$%guards477247477252%_
             _%$%result477248477254%_)
      (let* ((_%guards477257%_
              (if (eq? _%$%guards477247477252%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477247477252%_))
             (_%result477259%_
              (if (eq? _%$%result477248477254%_ absent-value)
                  '#f
                  _%$%result477248477254%_))
             (_%guards477270%_ _%guards477257%_))
        (##structure
         gerbil/interpreter#::interpreter-guards::t
         _%guards477270%_
         _%result477259%_))))
  (define gerbil/interpreter#__make-::interpreter-guards__@
    (letrec ((_g478238_
              (lambda (_g478239_
                       #!optional
                       (_g478241_ '#!missing-argument)
                       #!rest
                       _g478240_)
                (if (##vector? _g478239_)
                    (let _g478242_ ((_g478244_ _g478241_) (_g478245_ #f))
                      (cond ((##not (##pair? _g478244_))
                             (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g478241_))
                            ((##keyword? (##car _g478244_))
                             (let _g478243_ ((_g478244_ _g478244_)
                                             (_g478236_ absent-value)
                                             (_g478237_ absent-value))
                               (if (##pair? _g478244_)
                                   (let ((_g478246_ (##car _g478244_))
                                         (_g478247_ (##cdr _g478244_)))
                                     (cond ((##not (##pair? _g478247_))
                                            (##apply keyword-dispatch
                                                     _g478239_
                                                     _g478238_
                                                     _g478241_))
                                           ((and (##eq? _g478246_ 'guards:)
                                                 (##eq? _g478236_
                                                        absent-value))
                                            (_g478243_
                                             (##cdr _g478247_)
                                             (##car _g478247_)
                                             _g478237_))
                                           ((and (##eq? _g478246_ 'result:)
                                                 (##eq? _g478237_
                                                        absent-value))
                                            (_g478243_
                                             (##cdr _g478247_)
                                             _g478236_
                                             (##car _g478247_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478239_
                                                     _g478238_
                                                     _g478241_))))
                                   (if _g478245_
                                       (begin
                                         (##set-cdr! _g478245_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                                  #f
                                                  _g478236_
                                                  _g478237_
                                                  _g478241_))
                                       (gerbil/interpreter#__make-::interpreter-guards__%
                                        #f
                                        _g478236_
                                        _g478237_)))))
                            ((or (##eq? (##car _g478244_) '#!key)
                                 (##eq? (##car _g478244_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478239_
                                      _g478238_
                                      _g478241_))
                            (else (_g478242_ (##cdr _g478244_) _g478244_))))
                    (##apply gerbil/interpreter#__make-::interpreter-guards__%
                             _g478239_
                             (symbolic-table-ref
                              _g478239_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g478239_
                              'result:
                              absent-value)
                             (if (##eq? _g478241_ '#!missing-argument)
                                 _g478240_
                                 (##cons _g478241_ _g478240_)))))))
      _g478238_))
  (define gerbil/interpreter#__make-::interpreter-guards
    (lambda _%$%args477249477292%_
      (gerbil/interpreter#__make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args477249477292%_)))
  (define gerbil/interpreter#make-::interpreter-guards__%
    (lambda (_%@@keywords477201%_
             _%$%guards477197477202%_
             _%$%result477198477204%_)
      (let* ((_%guards477207%_
              (if (eq? _%$%guards477197477202%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477197477202%_))
             (_%result477209%_
              (if (eq? _%$%result477198477204%_ absent-value)
                  '#f
                  _%$%result477198477204%_))
             (_%guards477221%_
              (let ((_g478171_ _%guards477207%_))
                (if (##structure-direct-instance-of? _g478171_ 'HashTable::t)
                    _g478171_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g478171_))))))
        (gerbil/interpreter#__make-::interpreter-guards__%
         '#f
         _%guards477221%_
         _%result477209%_))))
  (define gerbil/interpreter#make-::interpreter-guards__@
    (letrec ((_g478250_
              (lambda (_g478251_
                       #!optional
                       (_g478253_ '#!missing-argument)
                       #!rest
                       _g478252_)
                (if (##vector? _g478251_)
                    (let _g478254_ ((_g478256_ _g478253_) (_g478257_ #f))
                      (cond ((##not (##pair? _g478256_))
                             (##apply gerbil/interpreter#make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g478253_))
                            ((##keyword? (##car _g478256_))
                             (let _g478255_ ((_g478256_ _g478256_)
                                             (_g478248_ absent-value)
                                             (_g478249_ absent-value))
                               (if (##pair? _g478256_)
                                   (let ((_g478258_ (##car _g478256_))
                                         (_g478259_ (##cdr _g478256_)))
                                     (cond ((##not (##pair? _g478259_))
                                            (##apply keyword-dispatch
                                                     _g478251_
                                                     _g478250_
                                                     _g478253_))
                                           ((and (##eq? _g478258_ 'guards:)
                                                 (##eq? _g478248_
                                                        absent-value))
                                            (_g478255_
                                             (##cdr _g478259_)
                                             (##car _g478259_)
                                             _g478249_))
                                           ((and (##eq? _g478258_ 'result:)
                                                 (##eq? _g478249_
                                                        absent-value))
                                            (_g478255_
                                             (##cdr _g478259_)
                                             _g478248_
                                             (##car _g478259_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478251_
                                                     _g478250_
                                                     _g478253_))))
                                   (if _g478257_
                                       (begin
                                         (##set-cdr! _g478257_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-guards__%
                                                  #f
                                                  _g478248_
                                                  _g478249_
                                                  _g478253_))
                                       (gerbil/interpreter#make-::interpreter-guards__%
                                        #f
                                        _g478248_
                                        _g478249_)))))
                            ((or (##eq? (##car _g478256_) '#!key)
                                 (##eq? (##car _g478256_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478251_
                                      _g478250_
                                      _g478253_))
                            (else (_g478254_ (##cdr _g478256_) _g478256_))))
                    (##apply gerbil/interpreter#make-::interpreter-guards__%
                             _g478251_
                             (symbolic-table-ref
                              _g478251_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g478251_
                              'result:
                              absent-value)
                             (if (##eq? _g478253_ '#!missing-argument)
                                 _g478252_
                                 (##cons _g478253_ _g478252_)))))))
      _g478250_))
  (define gerbil/interpreter#make-::interpreter-guards
    (lambda _%$%args477199477243%_
      (gerbil/interpreter#make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args477199477243%_)))
  (define gerbil/interpreter#__::interpreter-guards-guards-set!
    (lambda (_%$obj477171%_ _%guards477172%_)
      (let* ((_%$obj477181%_ _%$obj477171%_)
             (_%guards477186%_ _%guards477172%_))
        (##unchecked-structure-set!
         _%$obj477181%_
         _%guards477186%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-guards-guards-set!
    (lambda (_%$obj477141%_ _%guards477143%_)
      (let* ((_%$obj477156%_
              (let ((_%val477153%_ _%$obj477141%_))
                (if (##structure-direct-instance-of?
                     _%val477153%_
                     'gerbil/interpreter#::interpreter-guards::t)
                    _%val477153%_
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
                         _%val477153%_))
                      '#!void))))
             (_%guards477161%_
              (let ((_g478172_ _%guards477143%_))
                (if (##structure-direct-instance-of? _g478172_ 'HashTable::t)
                    _g478172_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g478172_))))))
        (gerbil/interpreter#__::interpreter-guards-guards-set!
         _%$obj477156%_
         _%guards477161%_))))
  (define gerbil/interpreter#::interpreter-guards-bind-methods!
    (let ((__tmp478260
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
      (##fast-call make-atomic-promise __tmp478260)))
  (define gerbil/interpreter#__guard-interpreter-calls__%
    (lambda (_%@@keywords477077%_
             _%$%guards477073477078%_
             _%$%result477074477079%_
             _%stx477080%_)
      (let* ((_%guards477082%_
              (if (eq? _%$%guards477073477078%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477073477078%_))
             (_%result477084%_
              (if (eq? _%$%result477074477079%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result477074477079%_))
             (_%guards477095%_ _%guards477082%_))
        (force gerbil/interpreter#::interpreter-guards-bind-methods!)
        (let* ((_%self477122%_
                (let* ((_%guards477107%_ _%guards477095%_)
                       (_%result477110%_ _%result477084%_)
                       (_%guards477114%_ _%guards477107%_))
                  (gerbil/interpreter#__make-::interpreter-guards__%
                   '#f
                   _%guards477114%_
                   _%result477110%_)))
               (__tmp478261
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self477122%_
                     _%stx477080%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp478261
           gxc#current-compile-method
           _%self477122%_)))))
  (define gerbil/interpreter#__guard-interpreter-calls__@
    (letrec ((_g478264_
              (lambda (_g478265_
                       #!optional
                       (_g478267_ '#!missing-argument)
                       #!rest
                       _g478266_)
                (if (##vector? _g478265_)
                    (let _g478268_ ((_g478270_ _g478267_) (_g478271_ #f))
                      (cond ((##not (##pair? _g478270_))
                             (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g478267_))
                            ((##keyword? (##car _g478270_))
                             (let _g478269_ ((_g478270_ _g478270_)
                                             (_g478262_ absent-value)
                                             (_g478263_ absent-value))
                               (if (##pair? _g478270_)
                                   (let ((_g478272_ (##car _g478270_))
                                         (_g478273_ (##cdr _g478270_)))
                                     (cond ((##not (##pair? _g478273_))
                                            (##apply keyword-dispatch
                                                     _g478265_
                                                     _g478264_
                                                     _g478267_))
                                           ((and (##eq? _g478272_ 'guards:)
                                                 (##eq? _g478262_
                                                        absent-value))
                                            (_g478269_
                                             (##cdr _g478273_)
                                             (##car _g478273_)
                                             _g478263_))
                                           ((and (##eq? _g478272_ 'result:)
                                                 (##eq? _g478263_
                                                        absent-value))
                                            (_g478269_
                                             (##cdr _g478273_)
                                             _g478262_
                                             (##car _g478273_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478265_
                                                     _g478264_
                                                     _g478267_))))
                                   (if _g478271_
                                       (begin
                                         (##set-cdr! _g478271_ '())
                                         (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                                  #f
                                                  _g478262_
                                                  _g478263_
                                                  _g478267_))
                                       (gerbil/interpreter#__guard-interpreter-calls__%
                                        #f
                                        _g478262_
                                        _g478263_)))))
                            ((or (##eq? (##car _g478270_) '#!key)
                                 (##eq? (##car _g478270_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478265_
                                      _g478264_
                                      _g478267_))
                            (else (_g478268_ (##cdr _g478270_) _g478270_))))
                    (##apply gerbil/interpreter#__guard-interpreter-calls__%
                             _g478265_
                             (symbolic-table-ref
                              _g478265_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g478265_
                              'result:
                              absent-value)
                             (if (##eq? _g478267_ '#!missing-argument)
                                 _g478266_
                                 (##cons _g478267_ _g478266_)))))))
      _g478264_))
  (define gerbil/interpreter#__guard-interpreter-calls
    (lambda _%$%args477075477137%_
      (gerbil/interpreter#__guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args477075477137%_)))
  (define gerbil/interpreter#guard-interpreter-calls__%
    (lambda (_%@@keywords477028%_
             _%$%guards477024477029%_
             _%$%result477025477030%_
             _%stx477031%_)
      (let* ((_%guards477034%_
              (if (eq? _%$%guards477024477029%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards477024477029%_))
             (_%result477036%_
              (if (eq? _%$%result477025477030%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result477025477030%_))
             (_%guards477047%_
              (let ((_g478173_ _%guards477034%_))
                (if (##structure-direct-instance-of? _g478173_ 'HashTable::t)
                    _g478173_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g478173_))))))
        (gerbil/interpreter#__guard-interpreter-calls__%
         '#f
         _%guards477047%_
         _%result477036%_
         _%stx477031%_))))
  (define gerbil/interpreter#guard-interpreter-calls__@
    (letrec ((_g478276_
              (lambda (_g478277_
                       #!optional
                       (_g478279_ '#!missing-argument)
                       #!rest
                       _g478278_)
                (if (##vector? _g478277_)
                    (let _g478280_ ((_g478282_ _g478279_) (_g478283_ #f))
                      (cond ((##not (##pair? _g478282_))
                             (##apply gerbil/interpreter#guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g478279_))
                            ((##keyword? (##car _g478282_))
                             (let _g478281_ ((_g478282_ _g478282_)
                                             (_g478274_ absent-value)
                                             (_g478275_ absent-value))
                               (if (##pair? _g478282_)
                                   (let ((_g478284_ (##car _g478282_))
                                         (_g478285_ (##cdr _g478282_)))
                                     (cond ((##not (##pair? _g478285_))
                                            (##apply keyword-dispatch
                                                     _g478277_
                                                     _g478276_
                                                     _g478279_))
                                           ((and (##eq? _g478284_ 'guards:)
                                                 (##eq? _g478274_
                                                        absent-value))
                                            (_g478281_
                                             (##cdr _g478285_)
                                             (##car _g478285_)
                                             _g478275_))
                                           ((and (##eq? _g478284_ 'result:)
                                                 (##eq? _g478275_
                                                        absent-value))
                                            (_g478281_
                                             (##cdr _g478285_)
                                             _g478274_
                                             (##car _g478285_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g478277_
                                                     _g478276_
                                                     _g478279_))))
                                   (if _g478283_
                                       (begin
                                         (##set-cdr! _g478283_ '())
                                         (##apply gerbil/interpreter#guard-interpreter-calls__%
                                                  #f
                                                  _g478274_
                                                  _g478275_
                                                  _g478279_))
                                       (gerbil/interpreter#guard-interpreter-calls__%
                                        #f
                                        _g478274_
                                        _g478275_)))))
                            ((or (##eq? (##car _g478282_) '#!key)
                                 (##eq? (##car _g478282_) '#!rest))
                             (##apply keyword-dispatch
                                      _g478277_
                                      _g478276_
                                      _g478279_))
                            (else (_g478280_ (##cdr _g478282_) _g478282_))))
                    (##apply gerbil/interpreter#guard-interpreter-calls__%
                             _g478277_
                             (symbolic-table-ref
                              _g478277_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g478277_
                              'result:
                              absent-value)
                             (if (##eq? _g478279_ '#!missing-argument)
                                 _g478278_
                                 (##cons _g478279_ _g478278_)))))))
      _g478276_))
  (define gerbil/interpreter#guard-interpreter-calls
    (lambda _%$%args477026477069%_
      (gerbil/interpreter#guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args477026477069%_)))
  (define gerbil/interpreter#__guard-return%
    (lambda (_%self476366%_ _%stx476367%_)
      (let ((_%self476376%_ _%self476366%_))
        (letrec ((_%rewrite476388%_
                  (lambda (_%expr477021%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self476376%_
                       _%expr477021%_))))
                 (_%guard476389%_
                  (lambda (_%meta476462%_ _%check476463%_ _%body476464%_)
                    (letrec ((_%matches?476466%_
                              (lambda (_%other477016%_)
                                (if _%other477016%_
                                    (let ((_%$e477018%_
                                           (eq? _%meta476462%_
                                                _%other477016%_)))
                                      (if _%$e477018%_
                                          _%$e477018%_
                                          (let ((__method478174
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%meta476462%_
                                                    ':same-type?))))
                                            (if __method478174
                                                (let ()
                                                  (declare (not safe))
                                                  (__method478174
                                                   _%meta476462%_
                                                   _%other477016%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%meta476462%_
                                                           ':same-type?))
                                                  '#!void)))))
                                    '#f))))
                      (let _%tail476468%_ ((_%expr476470%_ _%body476464%_))
                        (let* ((_%__stx477860477861%_ _%expr476470%_)
                               (_%$%g476477476573%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx477860477861%_)))))
                          (let ((_%__kont477862477863%_
                                 (lambda (_%$%g476479476994%_
                                          _%$%g476480476995%_
                                          _%$%g476481476996%_)
                                   (let ((__tmp478286
                                          (cons '%#if
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (_%rewrite476388%_
                                                         _%$%g476481476996%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail476468%_
                                                               _%$%g476480476995%_))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (_%tail476468%_ _%$%g476479476994%_))
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp478286
                                      _%expr476470%_))))
                                (_%__kont477864477865%_
                                 (lambda (_%$%g476494476933%_
                                          _%$%g476495476934%_)
                                   (let ((__tmp478287
                                          (cons '%#begin
                                                (append (map _%rewrite476388%_
                                                             (let ((__tmp478288
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g476949476952%_ _%$%g476950476954%_)
                              (cons _%$%g476949476952%_ _%$%g476950476954%_))))
                       (##fast-call
                        foldr__0
                        __tmp478288
                        '()
                        _%$%g476495476934%_)))
                (cons (let ()
                        (declare (not safe))
                        (_%tail476468%_ _%$%g476494476933%_))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp478287
                                      _%expr476470%_))))
                                (_%__kont477868477869%_
                                 (lambda (_%$%g476511476762%_
                                          _%$%g476512476763%_
                                          _%$%g476513476764%_
                                          _%$%g476514476765%_)
                                   (let* ((_%$%g476785476808%_
                                           (lambda (_%$%g476786476805%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g476786476805%_))))
                                          (_%$%g476784476880%_
                                           (lambda (_%$%g476786476811%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g476786476811%_))
                                                 (let ((_%$%e476789476813%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%g476786476811%_))))
                                                   (let ((_%$%hd476790476816%_
                                                          (##car _%$%e476789476813%_))
                                                         (_%$%tl476791476818%_
                                                          (##cdr _%$%e476789476813%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd476790476816%_))
                                                         (let ((_g478289_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd476790476816%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target476792476821%_
                            (##values-ref _g478289_ 0))
                           (_%$%tl476794476823%_ (##values-ref _g478289_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl476794476823%_))
                           (letrec ((_%$%loop476795476826%_
                                     (lambda (_%$%hd476793476829%_
                                              _%$%rhs476799476831%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd476793476829%_))
                                           (let ((_%$%e476796476833%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%hd476793476829%_))))
                                             (let ((_%$%lp-hd476797476836%_
                                                    (##car _%$%e476796476833%_))
                                                   (_%$%lp-tl476798476838%_
                                                    (##cdr _%$%e476796476833%_)))
                                               (let ((__tmp478290
                                                      (cons _%$%lp-hd476797476836%_
                                                            _%$%rhs476799476831%_)))
                                                 (declare (not safe))
                                                 (_%$%loop476795476826%_
                                                  _%$%lp-tl476798476838%_
                                                  __tmp478290))))
                                           (let ((_%$%rhs476800476841%_
                                                  (reverse _%$%rhs476799476831%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl476791476818%_))
                                                 (let ((_%$%e476801476843%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%tl476791476818%_))))
                                                   (let ((_%$%hd476802476846%_
                                                          (##car _%$%e476801476843%_))
                                                         (_%$%tl476803476848%_
                                                          (##cdr _%$%e476801476843%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl476803476848%_))
                                                         (let ((__tmp478291
                                                                (cons _%$%g476514476765%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%rhs476800476841%_
                                         _%$%g476513476764%_))
                                      (let ((__tmp478292
                                             (lambda (_%$%g476869476873%_
                                                      _%$%g476870476875%_
                                                      _%$%g476871476877%_)
                                               (cons (cons _%$%g476870476875%_
                                                           (cons _%$%g476869476873%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g476871476877%_))))
                                        (##fast-call
                                         foldr__1
                                         __tmp478292
                                         '()
                                         _%$%rhs476800476841%_
                                         _%$%g476513476764%_)))
                                    (cons _%$%hd476802476846%_ '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp478291
                    _%expr476470%_))
                 (let ()
                   (declare (not safe))
                   (_%$%g476785476808%_ _%$%g476786476811%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g476785476808%_
                                                    _%$%g476786476811%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop476795476826%_
                                _%$%target476792476821%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g476785476808%_ _%$%g476786476811%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g476785476808%_ _%$%g476786476811%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g476785476808%_
                                                    _%$%g476786476811%_)))))
                                          (__tmp478293
                                           (list (map _%rewrite476388%_
                                                      (let ((__tmp478294
                                                             (lambda (_%$%g476882476885%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g476883476887%_)
                       (cons _%$%g476882476885%_ _%$%g476883476887%_))))
                (##fast-call foldr__0 __tmp478294 '() _%$%g476512476763%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tail476468%_
                                                    _%$%g476511476762%_)))))
                                     (declare (not safe))
                                     (_%$%g476784476880%_ __tmp478293))))
                                (_%__kont477872477873%_
                                 (lambda (_%$%g476541476674%_
                                          _%$%g476542476675%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%rewrite476388%_ _%expr476470%_))))
                                (_%__kont477874477875%_
                                 (lambda (_%$%g476558476609%_
                                          _%$%g476559476610%_)
                                   (let ((__tmp478295
                                          (cons '%#begin-annotation
                                                (cons _%$%g476559476610%_
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail476468%_
                                                               _%$%g476558476609%_))
                                                            '())))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp478295
                                      _%expr476470%_))))
                                (_%__kont477876477877%_
                                 (lambda ()
                                   (if (let ((__tmp478296
                                              ((##unchecked-structure-ref
                                                _%self476376%_
                                                '2
                                                '#f
                                                '#f)
                                               _%expr476470%_)))
                                         (declare (not safe))
                                         (_%matches?476466%_ __tmp478296))
                                       (let ()
                                         (declare (not safe))
                                         (_%rewrite476388%_ _%expr476470%_))
                                       (let ((__tmp478297
                                              (let ((__tmp478298
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%rewrite476388%_
                                                        _%expr476470%_))))
                                                (##fast-call
                                                 gxc#apply-value-check
                                                 _%check476463%_
                                                 __tmp478298))))
                                         (##fast-call
                                          gxc#xform-wrap-source
                                          __tmp478297
                                          _%expr476470%_))))))
                            (let* ((_%__match478007478008%_
                                    (lambda (_%$%e476560476585%_
                                             _%$%hd476561476588%_
                                             _%$%tl476562476590%_
                                             _%$%e476563476593%_
                                             _%$%hd476564476596%_
                                             _%$%tl476565476598%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl476565476598%_))
                                          (let ((_%$%e476566476601%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl476565476598%_))))
                                            (let ((_%$%tl476568476606%_
                                                   (##cdr _%$%e476566476601%_))
                                                  (_%$%hd476567476604%_
                                                   (##car _%$%e476566476601%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl476568476606%_))
                                                  (_%__kont477874477875%_
                                                   _%$%hd476567476604%_
                                                   _%$%hd476564476596%_)
                                                  (_%__kont477876477877%_))))
                                          (_%__kont477876477877%_))))
                                   (_%__match477991477992%_
                                    (lambda (_%$%e476543476634%_
                                             _%$%hd476544476637%_
                                             _%$%tl476545476639%_
                                             _%$%e476546476642%_
                                             _%$%hd476547476645%_
                                             _%$%tl476548476647%_
                                             _%$%e476549476650%_
                                             _%$%hd476550476653%_
                                             _%$%tl476551476655%_
                                             _%$%e476552476658%_
                                             _%$%hd476553476661%_
                                             _%$%tl476554476663%_
                                             _%$%e476555476666%_
                                             _%$%hd476556476669%_
                                             _%$%tl476557476671%_)
                                      (let ((_%$%g476541476674%_
                                             _%$%hd476553476661%_)
                                            (_%$%g476542476675%_
                                             _%$%hd476550476653%_))
                                        (if (and (memq (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%g476542476675%_))
                                                       '(@type @return))
                                                 (let ((__tmp478299
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g476541476674%_))))
                                                   (declare (not safe))
                                                   (_%matches?476466%_
                                                    __tmp478299)))
                                            (_%__kont477872477873%_
                                             _%$%g476541476674%_
                                             _%$%g476542476675%_)
                                            (_%__kont477874477875%_
                                             _%$%hd476556476669%_
                                             _%$%hd476547476645%_)))))
                                   (_%__match477959477960%_
                                    (lambda (_%$%e476543476634%_
                                             _%$%hd476544476637%_
                                             _%$%tl476545476639%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd476544476637%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd476544476637%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl476545476639%_))
                                                  (let ((_%$%e476546476642%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl476545476639%_))))
                                                    (let ((_%$%tl476548476647%_
                                                           (##cdr _%$%e476546476642%_))
                                                          (_%$%hd476547476645%_
                                                           (##car _%$%e476546476642%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd476547476645%_))
                                                          (let ((_%$%e476549476650%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd476547476645%_))))
                    (let ((_%$%tl476551476655%_ (##cdr _%$%e476549476650%_))
                          (_%$%hd476550476653%_ (##car _%$%e476549476650%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl476551476655%_))
                          (let ((_%$%e476552476658%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl476551476655%_))))
                            (let ((_%$%tl476554476663%_
                                   (##cdr _%$%e476552476658%_))
                                  (_%$%hd476553476661%_
                                   (##car _%$%e476552476658%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl476554476663%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl476548476647%_))
                                      (let ((_%$%e476555476666%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl476548476647%_))))
                                        (let ((_%$%tl476557476671%_
                                               (##cdr _%$%e476555476666%_))
                                              (_%$%hd476556476669%_
                                               (##car _%$%e476555476666%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl476557476671%_))
                                              (_%__match477991477992%_
                                               _%$%e476543476634%_
                                               _%$%hd476544476637%_
                                               _%$%tl476545476639%_
                                               _%$%e476546476642%_
                                               _%$%hd476547476645%_
                                               _%$%tl476548476647%_
                                               _%$%e476549476650%_
                                               _%$%hd476550476653%_
                                               _%$%tl476551476655%_
                                               _%$%e476552476658%_
                                               _%$%hd476553476661%_
                                               _%$%tl476554476663%_
                                               _%$%e476555476666%_
                                               _%$%hd476556476669%_
                                               _%$%tl476557476671%_)
                                              (_%__kont477876477877%_))))
                                      (_%__kont477876477877%_))
                                  (_%__match478007478008%_
                                   _%$%e476543476634%_
                                   _%$%hd476544476637%_
                                   _%$%tl476545476639%_
                                   _%$%e476546476642%_
                                   _%$%hd476547476645%_
                                   _%$%tl476548476647%_))))
                          (_%__match478007478008%_
                           _%$%e476543476634%_
                           _%$%hd476544476637%_
                           _%$%tl476545476639%_
                           _%$%e476546476642%_
                           _%$%hd476547476645%_
                           _%$%tl476548476647%_))))
                  (_%__match478007478008%_
                   _%$%e476543476634%_
                   _%$%hd476544476637%_
                   _%$%tl476545476639%_
                   _%$%e476546476642%_
                   _%$%hd476547476645%_
                   _%$%tl476548476647%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont477876477877%_))
                                              (_%__kont477876477877%_))
                                          (_%__kont477876477877%_))))
                                   (_%__match477953477954%_
                                    (lambda (_%$%e476515476698%_
                                             _%$%hd476516476701%_
                                             _%$%tl476517476703%_
                                             _%$%e476518476706%_
                                             _%$%hd476519476709%_
                                             _%$%tl476520476711%_
                                             _%__splice477870477871%_
                                             _%$%target476521476714%_
                                             _%$%tl476523476716%_)
                                      (letrec ((_%$%loop476524476719%_
                                                (lambda (_%$%hd476522476722%_
                                                         _%$%rhs476528476724%_
                                                         _%$%hd476529476725%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd476522476722%_))
                                                      (let ((_%$%e476525476727%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd476522476722%_))))
                                                        (let ((_%$%lp-tl476527476732%_
                                                               (##cdr _%$%e476525476727%_))
                                                              (_%$%lp-hd476526476730%_
                                                               (##car _%$%e476525476727%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd476526476730%_))
                      (let ((_%$%e476532476735%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd476526476730%_))))
                        (let ((_%$%tl476534476740%_
                               (##cdr _%$%e476532476735%_))
                              (_%$%hd476533476738%_
                               (##car _%$%e476532476735%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl476534476740%_))
                              (let ((_%$%e476535476743%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl476534476740%_))))
                                (let ((_%$%tl476537476748%_
                                       (##cdr _%$%e476535476743%_))
                                      (_%$%hd476536476746%_
                                       (##car _%$%e476535476743%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl476537476748%_))
                                      (let ((__tmp478301
                                             (cons _%$%hd476536476746%_
                                                   _%$%rhs476528476724%_))
                                            (__tmp478300
                                             (cons _%$%hd476533476738%_
                                                   _%$%hd476529476725%_)))
                                        (declare (not safe))
                                        (_%$%loop476524476719%_
                                         _%$%lp-tl476527476732%_
                                         __tmp478301
                                         __tmp478300))
                                      (_%__match477959477960%_
                                       _%$%e476515476698%_
                                       _%$%hd476516476701%_
                                       _%$%tl476517476703%_))))
                              (_%__match477959477960%_
                               _%$%e476515476698%_
                               _%$%hd476516476701%_
                               _%$%tl476517476703%_))))
                      (_%__match477959477960%_
                       _%$%e476515476698%_
                       _%$%hd476516476701%_
                       _%$%tl476517476703%_))))
              (let ((_%$%hd476531476752%_ (reverse _%$%hd476529476725%_))
                    (_%$%rhs476530476751%_ (reverse _%$%rhs476528476724%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl476520476711%_))
                    (let ((_%$%e476538476754%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl476520476711%_))))
                      (let ((_%$%tl476540476759%_ (##cdr _%$%e476538476754%_))
                            (_%$%hd476539476757%_ (##car _%$%e476538476754%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl476540476759%_))
                            (let ((_%$%g476511476762%_ _%$%hd476539476757%_)
                                  (_%$%g476512476763%_ _%$%rhs476530476751%_)
                                  (_%$%g476513476764%_ _%$%hd476531476752%_)
                                  (_%$%g476514476765%_ _%$%hd476516476701%_))
                              (if (memq (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g476514476765%_))
                                        '(%#let-values
                                          %#letrec-values
                                          %#letrec*-values))
                                  (_%__kont477868477869%_
                                   _%$%g476511476762%_
                                   _%$%g476512476763%_
                                   _%$%g476513476764%_
                                   _%$%g476514476765%_)
                                  (_%__match477959477960%_
                                   _%$%e476515476698%_
                                   _%$%hd476516476701%_
                                   _%$%tl476517476703%_)))
                            (_%__match477959477960%_
                             _%$%e476515476698%_
                             _%$%hd476516476701%_
                             _%$%tl476517476703%_))))
                    (_%__match477959477960%_
                     _%$%e476515476698%_
                     _%$%hd476516476701%_
                     _%$%tl476517476703%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop476524476719%_
                                           _%$%target476521476714%_
                                           '()
                                           '())))))
                                   (_%__match477945477946%_
                                    (lambda (_%$%e476515476698%_
                                             _%$%hd476516476701%_
                                             _%$%tl476517476703%_
                                             _%$%e476518476706%_
                                             _%$%hd476519476709%_
                                             _%$%tl476520476711%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair/null?
                                             _%$%hd476519476709%_))
                                          (let ((_%__splice477870477871%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-split-splice->vector
                                                    _%$%hd476519476709%_
                                                    '0))))
                                            (let ((_%$%tl476523476716%_
                                                   (##vector-ref
                                                    _%__splice477870477871%_
                                                    '1))
                                                  (_%$%target476521476714%_
                                                   (##vector-ref
                                                    _%__splice477870477871%_
                                                    '0)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl476523476716%_))
                                                  (_%__match477953477954%_
                                                   _%$%e476515476698%_
                                                   _%$%hd476516476701%_
                                                   _%$%tl476517476703%_
                                                   _%$%e476518476706%_
                                                   _%$%hd476519476709%_
                                                   _%$%tl476520476711%_
                                                   _%__splice477870477871%_
                                                   _%$%target476521476714%_
                                                   _%$%tl476523476716%_)
                                                  (_%__match477959477960%_
                                                   _%$%e476515476698%_
                                                   _%$%hd476516476701%_
                                                   _%$%tl476517476703%_))))
                                          (_%__match477959477960%_
                                           _%$%e476515476698%_
                                           _%$%hd476516476701%_
                                           _%$%tl476517476703%_))))
                                   (_%__match477939477940%_
                                    (lambda (_%$%e476515476698%_
                                             _%$%hd476516476701%_
                                             _%$%tl476517476703%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl476517476703%_))
                                          (let ((_%$%e476518476706%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl476517476703%_))))
                                            (let ((_%$%tl476520476711%_
                                                   (##cdr _%$%e476518476706%_))
                                                  (_%$%hd476519476709%_
                                                   (##car _%$%e476518476706%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd476519476709%_))
                                                  (let ((_%__splice477870477871%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd476519476709%_
                                                            '0))))
                                                    (let ((_%$%tl476523476716%_
                                                           (##vector-ref
                                                            _%__splice477870477871%_
                                                            '1))
                                                          (_%$%target476521476714%_
                                                           (##vector-ref
                                                            _%__splice477870477871%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl476523476716%_))
                                                          (_%__match477953477954%_
                                                           _%$%e476515476698%_
                                                           _%$%hd476516476701%_
                                                           _%$%tl476517476703%_
                                                           _%$%e476518476706%_
                                                           _%$%hd476519476709%_
                                                           _%$%tl476520476711%_
                                                           _%__splice477870477871%_
                                                           _%$%target476521476714%_
                                                           _%$%tl476523476716%_)
                                                          (_%__match477959477960%_
                                                           _%$%e476515476698%_
                                                           _%$%hd476516476701%_
                                                           _%$%tl476517476703%_))))
                                                  (_%__match477959477960%_
                                                   _%$%e476515476698%_
                                                   _%$%hd476516476701%_
                                                   _%$%tl476517476703%_))))
                                          (_%__match477959477960%_
                                           _%$%e476515476698%_
                                           _%$%hd476516476701%_
                                           _%$%tl476517476703%_))))
                                   (_%__match477933477934%_
                                    (lambda (_%$%e476496476895%_
                                             _%$%hd476497476898%_
                                             _%$%tl476498476900%_
                                             _%__splice477866477867%_
                                             _%$%target476499476903%_
                                             _%$%tl476501476905%_
                                             _%$%e476508476908%_
                                             _%$%hd476509476911%_
                                             _%$%tl476510476913%_)
                                      (letrec ((_%$%loop476502476916%_
                                                (lambda (_%$%hd476500476919%_
                                                         _%$%step476506476921%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd476500476919%_))
                                                      (let ((_%$%e476503476923%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd476500476919%_))))
                                                        (let ((_%$%lp-tl476505476928%_
                                                               (##cdr _%$%e476503476923%_))
                                                              (_%$%lp-hd476504476926%_
                                                               (##car _%$%e476503476923%_)))
                                                          (let ((__tmp478302
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd476504476926%_
                               _%$%step476506476921%_)))
                    (declare (not safe))
                    (_%$%loop476502476916%_
                     _%$%lp-tl476505476928%_
                     __tmp478302))))
              (let ((_%$%step476507476931%_ (reverse _%$%step476506476921%_)))
                (_%__kont477864477865%_
                 _%$%hd476509476911%_
                 _%$%step476507476931%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop476502476916%_
                                           _%$%target476499476903%_
                                           '())))))
                                   (_%__match477915477916%_
                                    (lambda (_%$%e476496476895%_
                                             _%$%hd476497476898%_
                                             _%$%tl476498476900%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin
                                             _%$%hd476497476898%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%tl476498476900%_))
                                              (if (fx>= (let ()
                                                          (##fast-call
                                                           gx#stx-length
                                                           _%$%tl476498476900%_))
                                                        '1)
                                                  (let ((_%__splice477866477867%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl476498476900%_
                                                            '1))))
                                                    (let ((_%$%tl476501476905%_
                                                           (##vector-ref
                                                            _%__splice477866477867%_
                                                            '1))
                                                          (_%$%target476499476903%_
                                                           (##vector-ref
                                                            _%__splice477866477867%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl476501476905%_))
                                                          (let ((_%$%e476508476908%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl476501476905%_))))
                    (let ((_%$%tl476510476913%_ (##cdr _%$%e476508476908%_))
                          (_%$%hd476509476911%_ (##car _%$%e476508476908%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl476510476913%_))
                          (_%__match477933477934%_
                           _%$%e476496476895%_
                           _%$%hd476497476898%_
                           _%$%tl476498476900%_
                           _%__splice477866477867%_
                           _%$%target476499476903%_
                           _%$%tl476501476905%_
                           _%$%e476508476908%_
                           _%$%hd476509476911%_
                           _%$%tl476510476913%_)
                          (_%__match477939477940%_
                           _%$%e476496476895%_
                           _%$%hd476497476898%_
                           _%$%tl476498476900%_))))
                  (_%__match477939477940%_
                   _%$%e476496476895%_
                   _%$%hd476497476898%_
                   _%$%tl476498476900%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match477939477940%_
                                                   _%$%e476496476895%_
                                                   _%$%hd476497476898%_
                                                   _%$%tl476498476900%_))
                                              (_%__match477939477940%_
                                               _%$%e476496476895%_
                                               _%$%hd476497476898%_
                                               _%$%tl476498476900%_))
                                          (_%__match477939477940%_
                                           _%$%e476496476895%_
                                           _%$%hd476497476898%_
                                           _%$%tl476498476900%_)))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx477860477861%_))
                                  (let ((_%$%e476482476962%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx477860477861%_))))
                                    (let ((_%$%tl476484476967%_
                                           (##cdr _%$%e476482476962%_))
                                          (_%$%hd476483476965%_
                                           (##car _%$%e476482476962%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd476483476965%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd476483476965%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl476484476967%_))
                                                  (let ((_%$%e476485476970%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl476484476967%_))))
                                                    (let ((_%$%tl476487476975%_
                                                           (##cdr _%$%e476485476970%_))
                                                          (_%$%hd476486476973%_
                                                           (##car _%$%e476485476970%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl476487476975%_))
                                                          (let ((_%$%e476488476978%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl476487476975%_))))
                    (let ((_%$%tl476490476983%_ (##cdr _%$%e476488476978%_))
                          (_%$%hd476489476981%_ (##car _%$%e476488476978%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl476490476983%_))
                          (let ((_%$%e476491476986%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl476490476983%_))))
                            (let ((_%$%tl476493476991%_
                                   (##cdr _%$%e476491476986%_))
                                  (_%$%hd476492476989%_
                                   (##car _%$%e476491476986%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl476493476991%_))
                                  (_%__kont477862477863%_
                                   _%$%hd476492476989%_
                                   _%$%hd476489476981%_
                                   _%$%hd476486476973%_)
                                  (_%__match477945477946%_
                                   _%$%e476482476962%_
                                   _%$%hd476483476965%_
                                   _%$%tl476484476967%_
                                   _%$%e476485476970%_
                                   _%$%hd476486476973%_
                                   _%$%tl476487476975%_))))
                          (_%__match477945477946%_
                           _%$%e476482476962%_
                           _%$%hd476483476965%_
                           _%$%tl476484476967%_
                           _%$%e476485476970%_
                           _%$%hd476486476973%_
                           _%$%tl476487476975%_))))
                  (_%__match477945477946%_
                   _%$%e476482476962%_
                   _%$%hd476483476965%_
                   _%$%tl476484476967%_
                   _%$%e476485476970%_
                   _%$%hd476486476973%_
                   _%$%tl476487476975%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont477876477877%_))
                                              (_%__match477915477916%_
                                               _%$%e476482476962%_
                                               _%$%hd476483476965%_
                                               _%$%tl476484476967%_))
                                          (_%__match477939477940%_
                                           _%$%e476482476962%_
                                           _%$%hd476483476965%_
                                           _%$%tl476484476967%_))))
                                  (_%__kont477876477877%_))))))))))
          (let ((_%$e476391%_
                 (let ((__tmp478303
                        (##unchecked-structure-ref _%self476376%_ '1 '#f '#f)))
                   (##fast-call hash-get __tmp478303 _%stx476367%_))))
            (if _%$e476391%_
                (let* ((_%entry476394%_ _%$e476391%_)
                       (_%$%g476396476412%_
                        (lambda (_%$%g476397476409%_)
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g476397476409%_))))
                       (_%$%g476395476458%_
                        (lambda (_%$%g476397476415%_)
                          (if (let ()
                                (##fast-call gx#stx-pair? _%$%g476397476415%_))
                              (let ((_%$%e476399476417%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g476397476415%_))))
                                (let ((_%$%hd476400476420%_
                                       (##car _%$%e476399476417%_))
                                      (_%$%tl476401476422%_
                                       (##cdr _%$%e476399476417%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl476401476422%_))
                                      (let ((_%$%e476402476425%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl476401476422%_))))
                                        (let ((_%$%hd476403476428%_
                                               (##car _%$%e476402476425%_))
                                              (_%$%tl476404476430%_
                                               (##cdr _%$%e476402476425%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl476404476430%_))
                                              (let ((_%$%e476405476433%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl476404476430%_))))
                                                (let ((_%$%hd476406476436%_
                                                       (##car _%$%e476405476433%_))
                                                      (_%$%tl476407476438%_
                                                       (##cdr _%$%e476405476433%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl476407476438%_))
                                                      (let ((__tmp478305
                                                             (car _%entry476394%_))
                                                            (__tmp478304
                                                             (cdr _%entry476394%_)))
                                                        (declare (not safe))
                                                        (_%guard476389%_
                                                         __tmp478305
                                                         __tmp478304
                                                         _%$%hd476406476436%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g476396476412%_
                                                         _%$%g476397476415%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g476396476412%_
                                                 _%$%g476397476415%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g476396476412%_
                                         _%$%g476397476415%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g476396476412%_ _%$%g476397476415%_))))))
                  (declare (not safe))
                  (_%$%g476395476458%_ _%stx476367%_))
                (let ()
                  (##fast-call
                   gxc#xform-begin-annotation%
                   _%self476376%_
                   _%stx476367%_))))))))
  (define gerbil/interpreter#guard-return%
    (lambda (_%self476344%_ _%stx476345%_)
      (let ((_%self476354%_ _%self476344%_))
        (gerbil/interpreter#__guard-return% _%self476354%_ _%stx476345%_))))
  (define gerbil/interpreter#check-interpreted-source
    (lambda (_%stx475788%_)
      (letrec* ((_%sources475790%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%calls475793%_ '())
                (_%guards475794%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results475795%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%lookup-guard475796%_
                 (lambda (_%expr476229%_
                          _%id476230%_
                          _%args476231%_
                          _%sources476232%_
                          _%seen476233%_)
                   (letrec ((_%lookup476235%_
                             (lambda (_%meta476259%_
                                      _%project476260%_
                                      _%receiver476261%_)
                               (let ((__tmp478307
                                      (lambda (_%rule476263%_)
                                        (let* ((_%$%rule476264476283%_
                                                _%rule476263%_)
                                               (_%$%E476266476286%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%rule476264476283%_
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
                                               (_%$%K476267476300%_
                                                (lambda (_%value476289%_
                                                         _%field476290%_
                                                         _%pos476291%_
                                                         _%arity476292%_
                                                         _%op476293%_)
                                                  (if (= _%pos476291%_
                                                         _%receiver476261%_)
                                                      (if (= _%arity476292%_
                                                             (length _%args476231%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#compile-free-identifier=?
                         _%id476230%_
                         _%op476293%_))
                      (let ((_%$%contract476294476296%_
                             (let ()
                               (##fast-call
                                method-ref
                                _%meta476259%_
                                ':component-contract))))
                        (if _%$%contract476294476296%_
                            (let ((_%contract476298%_
                                   _%$%contract476294476296%_))
                              (##fast-call
                               gxc#component-guard
                               _%contract476298%_
                               _%meta476259%_
                               _%receiver476261%_
                               _%field476290%_
                               _%value476289%_))
                            '#f))
                      '#f)
                  '#f)
              '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rule476264476283%_)
                                              (let ((_%$%hd476268476303%_
                                                     (##car _%$%rule476264476283%_))
                                                    (_%$%tl476269476305%_
                                                     (##cdr _%$%rule476264476283%_)))
                                                (let ((_%op476308%_
                                                       _%$%hd476268476303%_))
                                                  (if (pair? _%$%tl476269476305%_)
                                                      (let ((_%$%tl476271476310%_
                                                             (##cdr _%$%tl476269476305%_)))
                                                        (if (pair? _%$%tl476271476310%_)
                                                            (let ((_%$%hd476272476313%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl476271476310%_))
                          (_%$%tl476273476315%_ (##cdr _%$%tl476271476310%_)))
                      (let ((_%arity476318%_ _%$%hd476272476313%_))
                        (if (pair? _%$%tl476273476315%_)
                            (let ((_%$%hd476274476320%_
                                   (##car _%$%tl476273476315%_))
                                  (_%$%tl476275476322%_
                                   (##cdr _%$%tl476273476315%_)))
                              (if (##eq? _%$%hd476274476320%_ 'component)
                                  (if (pair? _%$%tl476275476322%_)
                                      (let ((_%$%tl476277476325%_
                                             (##cdr _%$%tl476275476322%_)))
                                        (if (pair? _%$%tl476277476325%_)
                                            (let ((_%$%hd476278476328%_
                                                   (##car _%$%tl476277476325%_))
                                                  (_%$%tl476279476330%_
                                                   (##cdr _%$%tl476277476325%_)))
                                              (let ((_%pos476333%_
                                                     _%$%hd476278476328%_))
                                                (if (pair? _%$%tl476279476330%_)
                                                    (let ((_%$%hd476280476335%_
                                                           (##car _%$%tl476279476330%_))
                                                          (_%$%tl476281476337%_
                                                           (##cdr _%$%tl476279476330%_)))
                                                      (let* ((_%field476340%_
                                                              _%$%hd476280476335%_)
                                                             (_%value476342%_
                                                              _%$%tl476281476337%_))
                                                        (declare (not safe))
                                                        (_%$%K476267476300%_
                                                         _%value476342%_
                                                         _%field476340%_
                                                         _%pos476333%_
                                                         _%arity476318%_
                                                         _%op476308%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E476266476286%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E476266476286%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E476266476286%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E476266476286%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%E476266476286%_)))))
                    (let () (declare (not safe)) (_%$%E476266476286%_))))
              (let () (declare (not safe)) (_%$%E476266476286%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E476266476286%_))))))
                                     (__tmp478306
                                      (_%project476260%_ _%meta476259%_)))
                                 (##fast-call
                                  ormap__0
                                  __tmp478307
                                  __tmp478306)))))
                     (let _%lp476237%_ ((_%rest476239%_ _%args476231%_)
                                        (_%i476240%_ '0))
                       (if (pair? _%rest476239%_)
                           (let ((_%$e476253%_
                                  (let ((_%$%meta476241476243%_
                                         (let ((__tmp478308
                                                (##car _%rest476239%_)))
                                           (declare (not safe))
                                           (_%query475797%_
                                            __tmp478308
                                            _%seen476233%_))))
                                    (if _%$%meta476241476243%_
                                        (let* ((_%meta476245%_
                                                _%$%meta476241476243%_)
                                               (_%$%project476246476248%_
                                                (let ()
                                                  (##fast-call
                                                   method-ref
                                                   _%meta476245%_
                                                   ':type-operation-rules))))
                                          (if _%$%project476246476248%_
                                              (let ((_%project476250%_
                                                     _%$%project476246476248%_))
                                                (declare (not safe))
                                                (_%lookup476235%_
                                                 _%meta476245%_
                                                 _%project476250%_
                                                 _%i476240%_))
                                              '#f))
                                        '#f))))
                             (if _%$e476253%_
                                 (let ((_%guard476256%_ _%$e476253%_))
                                   (let ()
                                     (##fast-call
                                      hash-put!
                                      _%guards475794%_
                                      _%expr476229%_
                                      _%guard476256%_))
                                   _%guard476256%_)
                                 (let ((__tmp478310 (##cdr _%rest476239%_))
                                       (__tmp478309 (fx+ _%i476240%_ '1)))
                                   (declare (not safe))
                                   (_%lp476237%_ __tmp478310 __tmp478309))))
                           '#f)))))
                (_%query475797%_
                 (lambda (_%expr476199%_ _%seen476200%_)
                   (let* ((_%stx476202%_ _%expr476199%_)
                          (_%sources476205%_ _%sources475790%_)
                          (_%seen476208%_ _%seen476200%_)
                          (_%lookup476211%_ _%lookup-guard475796%_)
                          (_%results476214%_ _%results475795%_)
                          (_%sources476218%_ _%sources476205%_))
                     (##fast-call
                      gxc#__query-declared-type__%
                      '#f
                      _%sources476218%_
                      _%seen476208%_
                      _%lookup476211%_
                      _%results476214%_
                      _%stx476202%_))))
                (_%result475798%_
                 (lambda (_%expr475898%_)
                   (letrec ((_%declared475900%_
                             (lambda (_%id476189%_)
                               (let ((_%$%binding476190476192%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-resolve-identifier
                                         _%id476189%_))))
                                 (if _%$%binding476190476192%_
                                     (let ((_%binding476196%_
                                            _%$%binding476190476192%_))
                                       (if (##structure-instance-of?
                                            _%binding476196%_
                                            'gx#runtime-binding::t)
                                           (##unchecked-structure-ref
                                            _%binding476196%_
                                            '5
                                            '#f
                                            '#f)
                                           '#f))
                                     '#f)))))
                     (let* ((_%__stx478092478093%_ _%expr475898%_)
                            (_%$%g475904475930%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx478092478093%_)))))
                       (let ((_%__kont478094478095%_
                              (lambda (_%$%g475906476009%_)
                                (let ((_%$e476167%_
                                       (let ((_%$%rhs476023476025%_
                                              (let ((__tmp478311
                                                     (let ()
                                                       (##fast-call
                                                        gxc#identifier-symbol
                                                        _%$%g475906476009%_))))
                                                (##fast-call
                                                 hash-get
                                                 _%sources475790%_
                                                 __tmp478311))))
                                         (if _%$%rhs476023476025%_
                                             (let* ((_%rhs476027%_
                                                     _%$%rhs476023476025%_)
                                                    (_%__stx478018478019%_
                                                     _%rhs476027%_)
                                                    (_%$%g476030476061%_
                                                     (lambda ()
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%__stx478018478019%_)))))
                                               (let ((_%__kont478020478021%_
                                                      (lambda (_%$%g476032476137%_)
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g476032476137%_))))
                                                     (_%__kont478022478023%_
                                                      (lambda () '#f)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%__stx478018478019%_))
                                                     (let ((_%$%e476033476073%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%__stx478018478019%_))))
                                                       (let ((_%$%tl476035476078%_
                                                              (##cdr _%$%e476033476073%_))
                                                             (_%$%hd476034476076%_
                                                              (##car _%$%e476033476073%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd476034476076%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#lambda
                            _%$%hd476034476076%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl476035476078%_))
                             (let ((_%$%e476036476081%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl476035476078%_))))
                               (let ((_%$%tl476038476086%_
                                      (##cdr _%$%e476036476081%_))
                                     (_%$%hd476037476084%_
                                      (##car _%$%e476036476081%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl476038476086%_))
                                     (let ((_%$%e476039476089%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl476038476086%_))))
                                       (let ((_%$%tl476041476094%_
                                              (##cdr _%$%e476039476089%_))
                                             (_%$%hd476040476092%_
                                              (##car _%$%e476039476089%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd476040476092%_))
                                             (let ((_%$%e476042476097%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd476040476092%_))))
                                               (let ((_%$%tl476044476102%_
                                                      (##cdr _%$%e476042476097%_))
                                                     (_%$%hd476043476100%_
                                                      (##car _%$%e476042476097%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd476043476100%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#begin-annotation
                                                            _%$%hd476043476100%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl476044476102%_))
                                                             (let ((_%$%e476045476105%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl476044476102%_))))
                       (let ((_%$%tl476047476110%_ (##cdr _%$%e476045476105%_))
                             (_%$%hd476046476108%_
                              (##car _%$%e476045476105%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd476046476108%_))
                             (let ((_%$%e476048476113%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd476046476108%_))))
                               (let ((_%$%tl476050476118%_
                                      (##cdr _%$%e476048476113%_))
                                     (_%$%hd476049476116%_
                                      (##car _%$%e476048476113%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd476049476116%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '@return
                                            _%$%hd476049476116%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl476050476118%_))
                                             (let ((_%$%e476051476121%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl476050476118%_))))
                                               (let ((_%$%tl476053476126%_
                                                      (##cdr _%$%e476051476121%_))
                                                     (_%$%hd476052476124%_
                                                      (##car _%$%e476051476121%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl476053476126%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl476047476110%_))
                                                         (let ((_%$%e476054476129%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl476047476110%_))))
                   (let ((_%$%tl476056476134%_ (##cdr _%$%e476054476129%_))
                         (_%$%hd476055476132%_ (##car _%$%e476054476129%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl476056476134%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl476041476094%_))
                             (_%__kont478020478021%_ _%$%hd476052476124%_)
                             (_%__kont478022478023%_))
                         (_%__kont478022478023%_))))
                 (_%__kont478022478023%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont478022478023%_))))
                                             (_%__kont478022478023%_))
                                         (_%__kont478022478023%_))
                                     (_%__kont478022478023%_))))
                             (_%__kont478022478023%_))))
                     (_%__kont478022478023%_))
                 (_%__kont478022478023%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont478022478023%_))))
                                             (_%__kont478022478023%_))))
                                     (_%__kont478022478023%_))))
                             (_%__kont478022478023%_))
                         (_%__kont478022478023%_))
                     (_%__kont478022478023%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont478022478023%_))))
                                             '#f))))
                                  (if _%$e476167%_
                                      _%$e476167%_
                                      (let ((_%$%type476169476171%_
                                             (let ()
                                               (##fast-call
                                                hash-get
                                                _%results475795%_
                                                _%expr475898%_))))
                                        (if _%$%type476169476171%_
                                            (let* ((_%type476173%_
                                                    _%$%type476169476171%_)
                                                   (_%$%proc476174476176%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%declared475900%_
                                                       _%$%g475906476009%_))))
                                              (if _%$%proc476174476176%_
                                                  (let* ((_%proc476178%_
                                                          _%$%proc476174476176%_)
                                                         (_%$%returns476179476181%_
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%proc476178%_
                                                             ':declared-results))))
                                                    (if _%$%returns476179476181%_
                                                        (let ((_%returns476183%_
                                                               _%$%returns476179476181%_))
                                                          (if (memq _%type476173%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (declare (not safe))
                              (_%returns476183%_ _%proc476178%_)))
                      _%type476173%_
                      '#f))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))))))
                             (_%__kont478096478097%_
                              (lambda (_%$%g475919475958%_)
                                (let ()
                                  (declare (not safe))
                                  (_%declared475900%_ _%$%g475919475958%_))))
                             (_%__kont478098478099%_ (lambda () '#f)))
                         (let ((_%__match478141478142%_
                                (lambda (_%$%e475920475942%_
                                         _%$%hd475921475945%_
                                         _%$%tl475922475947%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd475921475945%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl475922475947%_))
                                          (let ((_%$%e475923475950%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl475922475947%_))))
                                            (let ((_%$%tl475925475955%_
                                                   (##cdr _%$%e475923475950%_))
                                                  (_%$%hd475924475953%_
                                                   (##car _%$%e475923475950%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl475925475955%_))
                                                  (_%__kont478096478097%_
                                                   _%$%hd475924475953%_)
                                                  (_%__kont478098478099%_))))
                                          (_%__kont478098478099%_))
                                      (_%__kont478098478099%_)))))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx478092478093%_))
                               (let ((_%$%e475907475977%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx478092478093%_))))
                                 (let ((_%$%tl475909475982%_
                                        (##cdr _%$%e475907475977%_))
                                       (_%$%hd475908475980%_
                                        (##car _%$%e475907475977%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd475908475980%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#call
                                              _%$%hd475908475980%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl475909475982%_))
                                               (let ((_%$%e475910475985%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl475909475982%_))))
                                                 (let ((_%$%tl475912475990%_
                                                        (##cdr _%$%e475910475985%_))
                                                       (_%$%hd475911475988%_
                                                        (##car _%$%e475910475985%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd475911475988%_))
                                                       (let ((_%$%e475913475993%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd475911475988%_))))
                 (let ((_%$%tl475915475998%_ (##cdr _%$%e475913475993%_))
                       (_%$%hd475914475996%_ (##car _%$%e475913475993%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd475914475996%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#ref
                              _%$%hd475914475996%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl475915475998%_))
                               (let ((_%$%e475916476001%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl475915475998%_))))
                                 (let ((_%$%tl475918476006%_
                                        (##cdr _%$%e475916476001%_))
                                       (_%$%hd475917476004%_
                                        (##car _%$%e475916476001%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl475918476006%_))
                                       (_%__kont478094478095%_
                                        _%$%hd475917476004%_)
                                       (_%__kont478098478099%_))))
                               (_%__kont478098478099%_))
                           (_%__kont478098478099%_))
                       (_%__kont478098478099%_))))
               (_%__kont478098478099%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont478098478099%_))
                                           (_%__match478141478142%_
                                            _%$%e475907475977%_
                                            _%$%hd475908475980%_
                                            _%$%tl475909475982%_))
                                       (_%__kont478098478099%_))))
                               (_%__kont478098478099%_))))))))
                (_%visit475799%_
                 (lambda (_%hd475850%_ _%rhs475851%_)
                   (let* ((_%__stx478154478155%_ _%hd475850%_)
                          (_%$%g475854475864%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx478154478155%_)))))
                     (let ((_%__kont478156478157%_
                            (lambda (_%$%g475856475884%_)
                              (if (and (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g475856475884%_))
                                       (not (let ()
                                              (##fast-call
                                               gxc#mutable-binding?
                                               _%$%g475856475884%_))))
                                  (let ((__tmp478312
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g475856475884%_))))
                                    (##fast-call
                                     hash-put!
                                     _%sources475790%_
                                     __tmp478312
                                     _%rhs475851%_))
                                  '#!void)))
                           (_%__kont478158478159%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx478154478155%_))
                           (let ((_%$%e475857475876%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx478154478155%_))))
                             (let ((_%$%tl475859475881%_
                                    (##cdr _%$%e475857475876%_))
                                   (_%$%hd475858475879%_
                                    (##car _%$%e475857475876%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl475859475881%_))
                                   (_%__kont478156478157%_
                                    _%$%hd475858475879%_)
                                   (_%__kont478158478159%_))))
                           (_%__kont478158478159%_)))))))
        (let* ((_%stx475801%_ _%stx475788%_)
               (_%visit475804%_ _%visit475799%_)
               (_%guards475807%_ _%guards475794%_)
               (_%record475812%_
                (lambda (_%expr475810%_)
                  (set! _%calls475793%_
                        (cons _%expr475810%_ _%calls475793%_))))
               (_%visit475819%_
                (let ((_%val475816%_ _%visit475804%_)) _%val475816%_)))
          (gerbil/interpreter#__collect-interpreter-calls__%
           '#f
           _%visit475819%_
           _%record475812%_
           _%guards475807%_
           _%stx475801%_))
        (for-each
         (lambda (_%$%g475827475829%_)
           (let ()
             (declare (not safe))
             (_%query475797%_ _%$%g475827475829%_ '())))
         _%calls475793%_)
        (if (zero? (let () (##fast-call hash-length _%guards475794%_)))
            _%stx475788%_
            (let* ((_%stx475832%_ _%stx475788%_)
                   (_%guards475835%_ _%guards475794%_)
                   (_%result475838%_ _%result475798%_)
                   (_%guards475842%_ _%guards475835%_))
              (gerbil/interpreter#__guard-interpreter-calls__%
               '#f
               _%guards475842%_
               _%result475838%_
               _%stx475832%_))))))
  (define gerbil/interpreter#interpreter-compile
    (lambda (_%stx475785%_)
      (let ((__tmp478314
             (lambda ()
               (let ((__tmp478315
                      (gerbil/interpreter#check-interpreted-source
                       _%stx475785%_)))
                 (##fast-call bootstrap-compile __tmp478315))))
            (__tmp478313
             (let ((__obj478175
                    (##structure gxc#symbol-table::t '#f '#f '#f '#f)))
               (let () (##fast-call gxc#symbol-table:::init! __obj478175))
               __obj478175)))
        (##fast-call
         call-with-parameters__1
         __tmp478314
         gxc#current-compile-symbol-table
         __tmp478313)))))
