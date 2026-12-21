(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::declared-value-type::t
    (let ((__tmp264983 (list gxc#::false::t))
          (__tmp264982 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::declared-value-type::t
       '::declared-value-type
       __tmp264983
       '(sources seen lookup results)
       __tmp264982
       '#f)))
  (define gxc#::declared-value-type?
    (let () (##fast-call __make-class-predicate gxc#::declared-value-type::t)))
  (define gxc#::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#__make-::declared-value-type__%
    (lambda (_%@@keywords264771%_
             _%$%sources264765264772%_
             _%$%seen264766264774%_
             _%$%lookup264767264776%_
             _%$%results264768264778%_)
      (let* ((_%sources264781%_
              (if (eq? _%$%sources264765264772%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources264765264772%_))
             (_%seen264783%_
              (if (eq? _%$%seen264766264774%_ absent-value)
                  '#f
                  _%$%seen264766264774%_))
             (_%lookup264785%_
              (if (eq? _%$%lookup264767264776%_ absent-value)
                  '#f
                  _%$%lookup264767264776%_))
             (_%results264787%_
              (if (eq? _%$%results264768264778%_ absent-value)
                  '#f
                  _%$%results264768264778%_))
             (_%sources264800%_ _%sources264781%_))
        (##structure
         gxc#::declared-value-type::t
         _%sources264800%_
         _%seen264783%_
         _%lookup264785%_
         _%results264787%_))))
  (define gxc#__make-::declared-value-type__@
    (letrec ((_g264988_
              (lambda (_g264989_
                       #!optional
                       (_g264991_ '#!missing-argument)
                       #!rest
                       _g264990_)
                (if (##vector? _g264989_)
                    (let _g264992_ ((_g264994_ _g264991_) (_g264995_ #f))
                      (cond ((##not (##pair? _g264994_))
                             (##apply gxc#__make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g264991_))
                            ((##keyword? (##car _g264994_))
                             (let _g264993_ ((_g264994_ _g264994_)
                                             (_g264984_ absent-value)
                                             (_g264985_ absent-value)
                                             (_g264986_ absent-value)
                                             (_g264987_ absent-value))
                               (if (##pair? _g264994_)
                                   (let ((_g264996_ (##car _g264994_))
                                         (_g264997_ (##cdr _g264994_)))
                                     (cond ((##not (##pair? _g264997_))
                                            (##apply keyword-dispatch
                                                     _g264989_
                                                     _g264988_
                                                     _g264991_))
                                           ((and (##eq? _g264996_ 'sources:)
                                                 (##eq? _g264984_
                                                        absent-value))
                                            (_g264993_
                                             (##cdr _g264997_)
                                             (##car _g264997_)
                                             _g264985_
                                             _g264986_
                                             _g264987_))
                                           ((and (##eq? _g264996_ 'seen:)
                                                 (##eq? _g264985_
                                                        absent-value))
                                            (_g264993_
                                             (##cdr _g264997_)
                                             _g264984_
                                             (##car _g264997_)
                                             _g264986_
                                             _g264987_))
                                           ((and (##eq? _g264996_ 'lookup:)
                                                 (##eq? _g264986_
                                                        absent-value))
                                            (_g264993_
                                             (##cdr _g264997_)
                                             _g264984_
                                             _g264985_
                                             (##car _g264997_)
                                             _g264987_))
                                           ((and (##eq? _g264996_ 'results:)
                                                 (##eq? _g264987_
                                                        absent-value))
                                            (_g264993_
                                             (##cdr _g264997_)
                                             _g264984_
                                             _g264985_
                                             _g264986_
                                             (##car _g264997_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264989_
                                                     _g264988_
                                                     _g264991_))))
                                   (if _g264995_
                                       (begin
                                         (##set-cdr! _g264995_ '())
                                         (##apply gxc#__make-::declared-value-type__%
                                                  #f
                                                  _g264984_
                                                  _g264985_
                                                  _g264986_
                                                  _g264987_
                                                  _g264991_))
                                       (gxc#__make-::declared-value-type__%
                                        #f
                                        _g264984_
                                        _g264985_
                                        _g264986_
                                        _g264987_)))))
                            ((or (##eq? (##car _g264994_) '#!key)
                                 (##eq? (##car _g264994_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264989_
                                      _g264988_
                                      _g264991_))
                            (else (_g264992_ (##cdr _g264994_) _g264994_))))
                    (##apply gxc#__make-::declared-value-type__%
                             _g264989_
                             (symbolic-table-ref
                              _g264989_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g264989_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g264989_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g264989_
                              'results:
                              absent-value)
                             (if (##eq? _g264991_ '#!missing-argument)
                                 _g264990_
                                 (##cons _g264991_ _g264990_)))))))
      _g264988_))
  (define gxc#__make-::declared-value-type
    (lambda _%$%args264769264822%_
      (gxc#__make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args264769264822%_)))
  (define gxc#make-::declared-value-type__%
    (lambda (_%@@keywords264707%_
             _%$%sources264701264708%_
             _%$%seen264702264710%_
             _%$%lookup264703264712%_
             _%$%results264704264714%_)
      (let* ((_%sources264717%_
              (if (eq? _%$%sources264701264708%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources264701264708%_))
             (_%seen264719%_
              (if (eq? _%$%seen264702264710%_ absent-value)
                  '#f
                  _%$%seen264702264710%_))
             (_%lookup264722%_
              (if (eq? _%$%lookup264703264712%_ absent-value)
                  '#f
                  _%$%lookup264703264712%_))
             (_%results264725%_
              (if (eq? _%$%results264704264714%_ absent-value)
                  '#f
                  _%$%results264704264714%_))
             (_%sources264739%_
              (let ((_g264971_ _%sources264717%_))
                (if (##structure-direct-instance-of? _g264971_ 'HashTable::t)
                    _g264971_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264971_))))))
        (gxc#__make-::declared-value-type__%
         '#f
         _%sources264739%_
         _%seen264719%_
         _%lookup264722%_
         _%results264725%_))))
  (define gxc#make-::declared-value-type__@
    (letrec ((_g265002_
              (lambda (_g265003_
                       #!optional
                       (_g265005_ '#!missing-argument)
                       #!rest
                       _g265004_)
                (if (##vector? _g265003_)
                    (let _g265006_ ((_g265008_ _g265005_) (_g265009_ #f))
                      (cond ((##not (##pair? _g265008_))
                             (##apply gxc#make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g265005_))
                            ((##keyword? (##car _g265008_))
                             (let _g265007_ ((_g265008_ _g265008_)
                                             (_g264998_ absent-value)
                                             (_g264999_ absent-value)
                                             (_g265000_ absent-value)
                                             (_g265001_ absent-value))
                               (if (##pair? _g265008_)
                                   (let ((_g265010_ (##car _g265008_))
                                         (_g265011_ (##cdr _g265008_)))
                                     (cond ((##not (##pair? _g265011_))
                                            (##apply keyword-dispatch
                                                     _g265003_
                                                     _g265002_
                                                     _g265005_))
                                           ((and (##eq? _g265010_ 'sources:)
                                                 (##eq? _g264998_
                                                        absent-value))
                                            (_g265007_
                                             (##cdr _g265011_)
                                             (##car _g265011_)
                                             _g264999_
                                             _g265000_
                                             _g265001_))
                                           ((and (##eq? _g265010_ 'seen:)
                                                 (##eq? _g264999_
                                                        absent-value))
                                            (_g265007_
                                             (##cdr _g265011_)
                                             _g264998_
                                             (##car _g265011_)
                                             _g265000_
                                             _g265001_))
                                           ((and (##eq? _g265010_ 'lookup:)
                                                 (##eq? _g265000_
                                                        absent-value))
                                            (_g265007_
                                             (##cdr _g265011_)
                                             _g264998_
                                             _g264999_
                                             (##car _g265011_)
                                             _g265001_))
                                           ((and (##eq? _g265010_ 'results:)
                                                 (##eq? _g265001_
                                                        absent-value))
                                            (_g265007_
                                             (##cdr _g265011_)
                                             _g264998_
                                             _g264999_
                                             _g265000_
                                             (##car _g265011_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265003_
                                                     _g265002_
                                                     _g265005_))))
                                   (if _g265009_
                                       (begin
                                         (##set-cdr! _g265009_ '())
                                         (##apply gxc#make-::declared-value-type__%
                                                  #f
                                                  _g264998_
                                                  _g264999_
                                                  _g265000_
                                                  _g265001_
                                                  _g265005_))
                                       (gxc#make-::declared-value-type__%
                                        #f
                                        _g264998_
                                        _g264999_
                                        _g265000_
                                        _g265001_)))))
                            ((or (##eq? (##car _g265008_) '#!key)
                                 (##eq? (##car _g265008_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265003_
                                      _g265002_
                                      _g265005_))
                            (else (_g265006_ (##cdr _g265008_) _g265008_))))
                    (##apply gxc#make-::declared-value-type__%
                             _g265003_
                             (symbolic-table-ref
                              _g265003_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g265003_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g265003_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g265003_
                              'results:
                              absent-value)
                             (if (##eq? _g265005_ '#!missing-argument)
                                 _g265004_
                                 (##cons _g265005_ _g265004_)))))))
      _g265002_))
  (define gxc#make-::declared-value-type
    (lambda _%$%args264705264761%_
      (gxc#make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args264705264761%_)))
  (define gxc#__::declared-value-type-sources-set!
    (lambda (_%$obj264675%_ _%sources264676%_)
      (let* ((_%$obj264685%_ _%$obj264675%_)
             (_%sources264690%_ _%sources264676%_))
        (##unchecked-structure-set!
         _%$obj264685%_
         _%sources264690%_
         '1
         '#f
         '#f))))
  (define gxc#::declared-value-type-sources-set!
    (lambda (_%$obj264645%_ _%sources264647%_)
      (let* ((_%$obj264660%_
              (let ((_%val264657%_ _%$obj264645%_))
                (if (##structure-direct-instance-of?
                     _%val264657%_
                     'gxc#::declared-value-type::t)
                    _%val264657%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/contract
                         'contract:
                         '(::declared-value-type? val)
                         'value:
                         _%val264657%_))
                      '#!void))))
             (_%sources264665%_
              (let ((_g264972_ _%sources264647%_))
                (if (##structure-direct-instance-of? _g264972_ 'HashTable::t)
                    _g264972_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264972_))))))
        (gxc#__::declared-value-type-sources-set!
         _%$obj264660%_
         _%sources264665%_))))
  (define gxc#::declared-value-type-bind-methods!
    (let ((__tmp265012
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#ref
                gxc#declared-value-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#call
                gxc#declared-value-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin-annotation
                gxc#declared-value-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#if
                gxc#declared-value-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::declared-value-type::t)))))
      (##fast-call make-atomic-promise __tmp265012)))
  (define gxc#__query-declared-type__%
    (lambda (_%@@keywords264565%_
             _%$%sources264559264566%_
             _%$%seen264560264567%_
             _%$%lookup264561264568%_
             _%$%results264562264569%_
             _%stx264570%_)
      (let* ((_%sources264572%_
              (if (eq? _%$%sources264559264566%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources264559264566%_))
             (_%seen264574%_
              (if (eq? _%$%seen264560264567%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen264560264567%_))
             (_%lookup264576%_
              (if (eq? _%$%lookup264561264568%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup264561264568%_))
             (_%results264578%_
              (if (eq? _%$%results264562264569%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results264562264569%_))
             (_%sources264591%_ _%sources264572%_))
        (force gxc#::declared-value-type-bind-methods!)
        (let* ((_%self264626%_
                (let* ((_%sources264603%_ _%sources264591%_)
                       (_%seen264606%_ _%seen264574%_)
                       (_%lookup264609%_ _%lookup264576%_)
                       (_%results264612%_ _%results264578%_)
                       (_%sources264616%_ _%sources264603%_))
                  (gxc#__make-::declared-value-type__%
                   '#f
                   _%sources264616%_
                   _%seen264606%_
                   _%lookup264609%_
                   _%results264612%_)))
               (__tmp265013
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self264626%_
                     _%stx264570%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp265013
           gxc#current-compile-method
           _%self264626%_)))))
  (define gxc#__query-declared-type__@
    (letrec ((_g265018_
              (lambda (_g265019_
                       #!optional
                       (_g265021_ '#!missing-argument)
                       #!rest
                       _g265020_)
                (if (##vector? _g265019_)
                    (let _g265022_ ((_g265024_ _g265021_) (_g265025_ #f))
                      (cond ((##not (##pair? _g265024_))
                             (##apply gxc#__query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g265021_))
                            ((##keyword? (##car _g265024_))
                             (let _g265023_ ((_g265024_ _g265024_)
                                             (_g265014_ absent-value)
                                             (_g265015_ absent-value)
                                             (_g265016_ absent-value)
                                             (_g265017_ absent-value))
                               (if (##pair? _g265024_)
                                   (let ((_g265026_ (##car _g265024_))
                                         (_g265027_ (##cdr _g265024_)))
                                     (cond ((##not (##pair? _g265027_))
                                            (##apply keyword-dispatch
                                                     _g265019_
                                                     _g265018_
                                                     _g265021_))
                                           ((and (##eq? _g265026_ 'sources:)
                                                 (##eq? _g265014_
                                                        absent-value))
                                            (_g265023_
                                             (##cdr _g265027_)
                                             (##car _g265027_)
                                             _g265015_
                                             _g265016_
                                             _g265017_))
                                           ((and (##eq? _g265026_ 'seen:)
                                                 (##eq? _g265015_
                                                        absent-value))
                                            (_g265023_
                                             (##cdr _g265027_)
                                             _g265014_
                                             (##car _g265027_)
                                             _g265016_
                                             _g265017_))
                                           ((and (##eq? _g265026_ 'lookup:)
                                                 (##eq? _g265016_
                                                        absent-value))
                                            (_g265023_
                                             (##cdr _g265027_)
                                             _g265014_
                                             _g265015_
                                             (##car _g265027_)
                                             _g265017_))
                                           ((and (##eq? _g265026_ 'results:)
                                                 (##eq? _g265017_
                                                        absent-value))
                                            (_g265023_
                                             (##cdr _g265027_)
                                             _g265014_
                                             _g265015_
                                             _g265016_
                                             (##car _g265027_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265019_
                                                     _g265018_
                                                     _g265021_))))
                                   (if _g265025_
                                       (begin
                                         (##set-cdr! _g265025_ '())
                                         (##apply gxc#__query-declared-type__%
                                                  #f
                                                  _g265014_
                                                  _g265015_
                                                  _g265016_
                                                  _g265017_
                                                  _g265021_))
                                       (gxc#__query-declared-type__%
                                        #f
                                        _g265014_
                                        _g265015_
                                        _g265016_
                                        _g265017_)))))
                            ((or (##eq? (##car _g265024_) '#!key)
                                 (##eq? (##car _g265024_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265019_
                                      _g265018_
                                      _g265021_))
                            (else (_g265022_ (##cdr _g265024_) _g265024_))))
                    (##apply gxc#__query-declared-type__%
                             _g265019_
                             (symbolic-table-ref
                              _g265019_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g265019_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g265019_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g265019_
                              'results:
                              absent-value)
                             (if (##eq? _g265021_ '#!missing-argument)
                                 _g265020_
                                 (##cons _g265021_ _g265020_)))))))
      _g265018_))
  (define gxc#__query-declared-type
    (lambda _%$%args264563264641%_
      (gxc#__query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args264563264641%_)))
  (define gxc#query-declared-type__%
    (lambda (_%@@keywords264506%_
             _%$%sources264500264507%_
             _%$%seen264501264508%_
             _%$%lookup264502264509%_
             _%$%results264503264510%_
             _%stx264511%_)
      (let* ((_%sources264514%_
              (if (eq? _%$%sources264500264507%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources264500264507%_))
             (_%seen264516%_
              (if (eq? _%$%seen264501264508%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen264501264508%_))
             (_%lookup264518%_
              (if (eq? _%$%lookup264502264509%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup264502264509%_))
             (_%results264520%_
              (if (eq? _%$%results264503264510%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results264503264510%_))
             (_%sources264533%_
              (let ((_g264973_ _%sources264514%_))
                (if (##structure-direct-instance-of? _g264973_ 'HashTable::t)
                    _g264973_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264973_))))))
        (gxc#__query-declared-type__%
         '#f
         _%sources264533%_
         _%seen264516%_
         _%lookup264518%_
         _%results264520%_
         _%stx264511%_))))
  (define gxc#query-declared-type__@
    (letrec ((_g265032_
              (lambda (_g265033_
                       #!optional
                       (_g265035_ '#!missing-argument)
                       #!rest
                       _g265034_)
                (if (##vector? _g265033_)
                    (let _g265036_ ((_g265038_ _g265035_) (_g265039_ #f))
                      (cond ((##not (##pair? _g265038_))
                             (##apply gxc#query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g265035_))
                            ((##keyword? (##car _g265038_))
                             (let _g265037_ ((_g265038_ _g265038_)
                                             (_g265028_ absent-value)
                                             (_g265029_ absent-value)
                                             (_g265030_ absent-value)
                                             (_g265031_ absent-value))
                               (if (##pair? _g265038_)
                                   (let ((_g265040_ (##car _g265038_))
                                         (_g265041_ (##cdr _g265038_)))
                                     (cond ((##not (##pair? _g265041_))
                                            (##apply keyword-dispatch
                                                     _g265033_
                                                     _g265032_
                                                     _g265035_))
                                           ((and (##eq? _g265040_ 'sources:)
                                                 (##eq? _g265028_
                                                        absent-value))
                                            (_g265037_
                                             (##cdr _g265041_)
                                             (##car _g265041_)
                                             _g265029_
                                             _g265030_
                                             _g265031_))
                                           ((and (##eq? _g265040_ 'seen:)
                                                 (##eq? _g265029_
                                                        absent-value))
                                            (_g265037_
                                             (##cdr _g265041_)
                                             _g265028_
                                             (##car _g265041_)
                                             _g265030_
                                             _g265031_))
                                           ((and (##eq? _g265040_ 'lookup:)
                                                 (##eq? _g265030_
                                                        absent-value))
                                            (_g265037_
                                             (##cdr _g265041_)
                                             _g265028_
                                             _g265029_
                                             (##car _g265041_)
                                             _g265031_))
                                           ((and (##eq? _g265040_ 'results:)
                                                 (##eq? _g265031_
                                                        absent-value))
                                            (_g265037_
                                             (##cdr _g265041_)
                                             _g265028_
                                             _g265029_
                                             _g265030_
                                             (##car _g265041_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265033_
                                                     _g265032_
                                                     _g265035_))))
                                   (if _g265039_
                                       (begin
                                         (##set-cdr! _g265039_ '())
                                         (##apply gxc#query-declared-type__%
                                                  #f
                                                  _g265028_
                                                  _g265029_
                                                  _g265030_
                                                  _g265031_
                                                  _g265035_))
                                       (gxc#query-declared-type__%
                                        #f
                                        _g265028_
                                        _g265029_
                                        _g265030_
                                        _g265031_)))))
                            ((or (##eq? (##car _g265038_) '#!key)
                                 (##eq? (##car _g265038_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265033_
                                      _g265032_
                                      _g265035_))
                            (else (_g265036_ (##cdr _g265038_) _g265038_))))
                    (##apply gxc#query-declared-type__%
                             _g265033_
                             (symbolic-table-ref
                              _g265033_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g265033_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g265033_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g265033_
                              'results:
                              absent-value)
                             (if (##eq? _g265035_ '#!missing-argument)
                                 _g265034_
                                 (##cons _g265035_ _g265034_)))))))
      _g265032_))
  (define gxc#query-declared-type
    (lambda _%$%args264504264555%_
      (gxc#query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args264504264555%_)))
  (define gxc#declared-value-if%
    (lambda (_%self264399%_ _%stx264400%_)
      (let* ((_%$%g264402264422%_
              (lambda (_%$%g264403264419%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264403264419%_))))
             (_%$%g264401264496%_
              (lambda (_%$%g264403264425%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264403264425%_))
                    (let ((_%$%e264406264427%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264403264425%_))))
                      (let ((_%$%hd264407264430%_ (##car _%$%e264406264427%_))
                            (_%$%tl264408264432%_ (##cdr _%$%e264406264427%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264408264432%_))
                            (let ((_%$%e264409264435%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264408264432%_))))
                              (let ((_%$%hd264410264438%_
                                     (##car _%$%e264409264435%_))
                                    (_%$%tl264411264440%_
                                     (##cdr _%$%e264409264435%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264411264440%_))
                                    (let ((_%$%e264412264443%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264411264440%_))))
                                      (let ((_%$%hd264413264446%_
                                             (##car _%$%e264412264443%_))
                                            (_%$%tl264414264448%_
                                             (##cdr _%$%e264412264443%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl264414264448%_))
                                            (let ((_%$%e264415264451%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl264414264448%_))))
                                              (let ((_%$%hd264416264454%_
                                                     (##car _%$%e264415264451%_))
                                                    (_%$%tl264417264456%_
                                                     (##cdr _%$%e264415264451%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl264417264456%_))
                                                    (let ((_%$%left264476264478%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self264399%_
                                                              _%$%hd264413264446%_))))
                                                      (if _%$%left264476264478%_
                                                          (let* ((_%left264480%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%left264476264478%_)
                         (_%$%right264481264483%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self264399%_
                             _%$%hd264416264454%_))))
                    (if _%$%right264481264483%_
                        (let ((_%right264485%_ _%$%right264481264483%_))
                          (if (or (eq? _%left264480%_ _%right264485%_)
                                  (let ((_%$%same?264490264492%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%left264480%_
                                            ':same-type?))))
                                    (and _%$%same?264490264492%_
                                         (let ((_%same?264494%_
                                                _%$%same?264490264492%_))
                                           (declare (not safe))
                                           (_%same?264494%_
                                            _%left264480%_
                                            _%right264485%_)))))
                              _%left264480%_
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g264402264422%_
                                                       _%$%g264403264425%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264402264422%_
                                               _%$%g264403264425%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264402264422%_
                                       _%$%g264403264425%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264402264422%_ _%$%g264403264425%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264402264422%_ _%$%g264403264425%_))))))
        (declare (not safe))
        (_%$%g264401264496%_ _%stx264400%_))))
  (define gxc#__declared-value-ref%
    (lambda (_%self264243%_ _%stx264244%_)
      (let* ((_%self264253%_ _%self264243%_)
             (_%$%g264265264278%_
              (lambda (_%$%g264266264275%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264266264275%_))))
             (_%$%g264264264396%_
              (lambda (_%$%g264266264281%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264266264281%_))
                    (let ((_%$%e264268264283%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264266264281%_))))
                      (let ((_%$%hd264269264286%_ (##car _%$%e264268264283%_))
                            (_%$%tl264270264288%_ (##cdr _%$%e264268264283%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264270264288%_))
                            (let ((_%$%e264271264291%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264270264288%_))))
                              (let ((_%$%hd264272264294%_
                                     (##car _%$%e264271264291%_))
                                    (_%$%tl264273264296%_
                                     (##cdr _%$%e264271264291%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl264273264296%_))
                                    (let ((_%$%binding264310264312%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-resolve-identifier
                                              _%$%hd264272264294%_))))
                                      (if _%$%binding264310264312%_
                                          (let ((_%binding264316%_
                                                 _%$%binding264310264312%_))
                                            (if (##structure-instance-of?
                                                 _%binding264316%_
                                                 'gx#runtime-binding::t)
                                                (let ((_%$e264319%_
                                                       (##unchecked-structure-ref
                                                        _%binding264316%_
                                                        '5
                                                        '#f
                                                        '#f)))
                                                  (if _%$e264319%_
                                                      _%$e264319%_
                                                      (let ((_%$%name264321264323%_
                                                             (let ()
                                                               (##fast-call
                                                                gxc#identifier-symbol
                                                                _%$%hd264272264294%_))))
                                                        (if _%$%name264321264323%_
                                                            (let* ((_%name264325%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%name264321264323%_)
                           (_%$%rhs264326264362%_
                            (let* ((_%h264336%_
                                    (##unchecked-structure-ref
                                     _%self264253%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key264339%_ _%name264325%_)
                                   (_%key264360%_
                                    (let ((_%owner264352%_ _%h264336%_)
                                          (_%candidate264354%_ _%key264339%_))
                                      _%candidate264354%_)))
                              (##fast-call
                               __hash-get
                               _%h264336%_
                               _%key264360%_))))
                      (if _%$%rhs264326264362%_
                          (let ((_%rhs264365%_ _%$%rhs264326264362%_))
                            (if (memq _%name264325%_
                                      (##unchecked-structure-ref
                                       _%self264253%_
                                       '2
                                       '#f
                                       '#f))
                                '#f
                                (let* ((_%stx264369%_ _%rhs264365%_)
                                       (_%sources264372%_
                                        (##unchecked-structure-ref
                                         _%self264253%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%seen264375%_
                                        (cons _%name264325%_
                                              (##unchecked-structure-ref
                                               _%self264253%_
                                               '2
                                               '#f
                                               '#f)))
                                       (_%lookup264378%_
                                        (##unchecked-structure-ref
                                         _%self264253%_
                                         '3
                                         '#f
                                         '#f))
                                       (_%results264381%_
                                        (##unchecked-structure-ref
                                         _%self264253%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%sources264385%_ _%sources264372%_))
                                  (gxc#__query-declared-type__%
                                   '#f
                                   _%sources264385%_
                                   _%seen264375%_
                                   _%lookup264378%_
                                   _%results264381%_
                                   _%stx264369%_))))
                          '#f))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264265264278%_
                                       _%$%g264266264281%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264265264278%_ _%$%g264266264281%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264265264278%_ _%$%g264266264281%_))))))
        (declare (not safe))
        (_%$%g264264264396%_ _%stx264244%_))))
  (define gxc#declared-value-ref%
    (lambda (_%self264221%_ _%stx264222%_)
      (let ((_%self264231%_ _%self264221%_))
        (gxc#__declared-value-ref% _%self264231%_ _%stx264222%_))))
  (define gxc#__declared-value-call%
    (lambda (_%self264051%_ _%stx264052%_)
      (let* ((_%self264061%_ _%self264051%_)
             (_%$e264073%_
              (##unchecked-structure-ref _%self264061%_ '4 '#f '#f)))
        (if _%$e264073%_
            (let ((_%results264076%_ _%$e264073%_))
              (if (let* ((_%h264086%_ _%results264076%_)
                         (_%key264089%_ _%stx264052%_))
                    (if (##structure-instance-of?
                         _%h264086%_
                         'Table::template::t)
                        (let ((_%key264110%_
                               (let ((_%owner264102%_ _%h264086%_)
                                     (_%candidate264104%_ _%key264089%_))
                                 ((let* ((_%obj264107%_ _%owner264102%_)
                                         (__method264974
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj264107%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method264974
                                        (let ()
                                          (declare (not safe))
                                          (__method264974 _%obj264107%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj264107%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate264104%_))))
                          (##fast-call __hash-key? _%h264086%_ _%key264110%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/contract
                             'contract:
                             '(Table::template? h)
                             'value:
                             _%h264086%_))
                          '#!void)))
                  (let* ((_%h264117%_ _%results264076%_)
                         (_%key264120%_ _%stx264052%_))
                    (if (##structure-instance-of?
                         _%h264117%_
                         'Table::template::t)
                        (let ((_%key264141%_
                               (let ((_%owner264133%_ _%h264117%_)
                                     (_%candidate264135%_ _%key264120%_))
                                 ((let* ((_%obj264138%_ _%owner264133%_)
                                         (__method264977
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj264138%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method264977
                                        (let ()
                                          (declare (not safe))
                                          (__method264977 _%obj264138%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj264138%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate264135%_))))
                          (##fast-call __hash-get _%h264117%_ _%key264141%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/contract
                             'contract:
                             '(Table::template? h)
                             'value:
                             _%h264117%_))
                          '#!void)))
                  (let ((_%type264157%_
                         (let* ((_%self264143%_ _%self264061%_)
                                (_%stx264146%_ _%stx264052%_)
                                (_%self264150%_ _%self264143%_))
                           (gxc#__query-declared-call-result
                            _%self264150%_
                            _%stx264146%_))))
                    (let* ((_%h264165%_ _%results264076%_)
                           (_%key264168%_ _%stx264052%_)
                           (_%value264171%_ _%type264157%_))
                      (if (##structure-instance-of?
                           _%h264165%_
                           'Table::template::t)
                          (let* ((_%key264193%_
                                  (let ((_%owner264185%_ _%h264165%_)
                                        (_%candidate264187%_ _%key264168%_))
                                    ((let* ((_%obj264190%_ _%owner264185%_)
                                            (__method264975
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj264190%_
                                                '|[:0:]#Table::check-argument-0|))))
                                       (if __method264975
                                           (let ()
                                             (declare (not safe))
                                             (__method264975 _%obj264190%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj264190%_
                                                      '|[:0:]#Table::check-argument-0|))
                                             '#!void)))
                                     _%candidate264187%_)))
                                 (_%value264203%_
                                  (let ((_%owner264195%_ _%h264165%_)
                                        (_%candidate264197%_ _%value264171%_))
                                    ((let* ((_%obj264200%_ _%owner264195%_)
                                            (__method264976
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj264200%_
                                                '|[:0:]#Table::check-argument-1|))))
                                       (if __method264976
                                           (let ()
                                             (declare (not safe))
                                             (__method264976 _%obj264200%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj264200%_
                                                      '|[:0:]#Table::check-argument-1|))
                                             '#!void)))
                                     _%candidate264197%_))))
                            (##fast-call
                             __hash-put!
                             _%h264165%_
                             _%key264193%_
                             _%value264203%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/compiler/contract
                               'contract:
                               '(Table::template? h)
                               'value:
                               _%h264165%_))
                            '#!void)))
                    _%type264157%_)))
            (let* ((_%self264206%_ _%self264061%_)
                   (_%stx264209%_ _%stx264052%_)
                   (_%self264213%_ _%self264206%_))
              (gxc#__query-declared-call-result
               _%self264213%_
               _%stx264209%_))))))
  (define gxc#declared-value-call%
    (lambda (_%self264029%_ _%stx264030%_)
      (let ((_%self264039%_ _%self264029%_))
        (gxc#__declared-value-call% _%self264039%_ _%stx264030%_))))
  (define gxc#__query-declared-call-result
    (lambda (_%self263778%_ _%stx263779%_)
      (let* ((_%self263788%_ _%self263778%_)
             (_%__stx264857264858%_ _%stx263779%_)
             (_%$%g263801263830%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx264857264858%_)))))
        (let ((_%__kont264859264860%_
               (lambda (_%$%g263803263896%_ _%$%g263804263897%_)
                 (if (let ()
                       (##fast-call gxc#mutable-binding? _%$%g263804263897%_))
                     '#f
                     (let ((_%$e263931%_
                            (let ((_%$%guard263918263927%_
                                   ((##unchecked-structure-ref
                                     _%self263788%_
                                     '3
                                     '#f
                                     '#f)
                                    _%stx263779%_
                                    _%$%g263804263897%_
                                    (let ((__tmp265042
                                           (lambda (_%$%g263919263922%_
                                                    _%$%g263920263924%_)
                                             (cons _%$%g263919263922%_
                                                   _%$%g263920263924%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp265042
                                       '()
                                       _%$%g263803263896%_))
                                    (##unchecked-structure-ref
                                     _%self263788%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self263788%_
                                     '2
                                     '#f
                                     '#f))))
                              (if _%$%guard263918263927%_
                                  (let ((_%guard263929%_
                                         _%$%guard263918263927%_))
                                    (if (car _%guard263929%_)
                                        '#f
                                        (cadr _%guard263929%_)))
                                  '#f))))
                       (if _%$e263931%_
                           _%$e263931%_
                           (let ((_%$%proc263933263935%_
                                  (let ((__tmp265043
                                         (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g263804263897%_
                                                     '()))))
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self263788%_
                                     __tmp265043))))
                             (if _%$%proc263933263935%_
                                 (let* ((_%proc263937%_ _%$%proc263933263935%_)
                                        (_%$%result263938263940%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%proc263937%_
                                            ':declared-call-result))))
                                   (if _%$%result263938263940%_
                                       (let ((_%result263942%_
                                              _%$%result263938263940%_))
                                         (letrec ((_%operand263945%_
                                                   (lambda (_%arg263958%_)
                                                     (let* ((_%__stx264831264832%_
                                                             _%arg263958%_)
                                                            (_%$%g263961263974%_
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%__stx264831264832%_)))))
               (let ((_%__kont264833264834%_
                      (lambda (_%$%g263963264002%_) _%$%g263963264002%_))
                     (_%__kont264835264836%_ (lambda () _%arg263958%_)))
                 (let ((_%__match264854264855%_
                        (lambda (_%$%e263964263986%_
                                 _%$%hd263965263989%_
                                 _%$%tl263966263991%_
                                 _%$%e263967263994%_
                                 _%$%hd263968263997%_
                                 _%$%tl263969263999%_)
                          (let ((_%$%g263963264002%_ _%$%hd263968263997%_))
                            (if (keyword?
                                 (let ()
                                   (##fast-call gx#stx-e _%$%g263963264002%_)))
                                (_%__kont264833264834%_ _%$%g263963264002%_)
                                (_%__kont264835264836%_))))))
                   (if (let ()
                         (##fast-call gx#stx-pair? _%__stx264831264832%_))
                       (let ((_%$%e263964263986%_
                              (let ()
                                (##fast-call gx#stx-e _%__stx264831264832%_))))
                         (let ((_%$%tl263966263991%_
                                (##cdr _%$%e263964263986%_))
                               (_%$%hd263965263989%_
                                (##car _%$%e263964263986%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd263965263989%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#quote
                                      _%$%hd263965263989%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl263966263991%_))
                                       (let ((_%$%e263967263994%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl263966263991%_))))
                                         (let ((_%$%tl263969263999%_
                                                (##cdr _%$%e263967263994%_))
                                               (_%$%hd263968263997%_
                                                (##car _%$%e263967263994%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl263969263999%_))
                                               (_%__match264854264855%_
                                                _%$%e263964263986%_
                                                _%$%hd263965263989%_
                                                _%$%tl263966263991%_
                                                _%$%e263967263994%_
                                                _%$%hd263968263997%_
                                                _%$%tl263969263999%_)
                                               (_%__kont264835264836%_))))
                                       (_%__kont264835264836%_))
                                   (_%__kont264835264836%_))
                               (_%__kont264835264836%_))))
                       (_%__kont264835264836%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ((__tmp265045
                                                  (map _%operand263945%_
                                                       (let ((__tmp265046
                                                              (lambda (_%$%g263946263949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g263947263951%_)
                        (cons _%$%g263946263949%_ _%$%g263947263951%_))))
                 (##fast-call foldr__0 __tmp265046 '() _%$%g263803263896%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp265044
                                                  (lambda (_%$%g263953263955%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self263788%_
                                                       _%$%g263953263955%_)))))
                                             (declare (not safe))
                                             (_%result263942%_
                                              _%proc263937%_
                                              _%stx263779%_
                                              __tmp265045
                                              __tmp265044))))
                                       '#f))
                                 '#f)))))))
              (_%__kont264863264864%_ (lambda () '#f)))
          (let ((_%__match264902264903%_
                 (lambda (_%$%e263805263842%_
                          _%$%hd263806263845%_
                          _%$%tl263807263847%_
                          _%$%e263808263850%_
                          _%$%hd263809263853%_
                          _%$%tl263810263855%_
                          _%$%e263811263858%_
                          _%$%hd263812263861%_
                          _%$%tl263813263863%_
                          _%$%e263814263866%_
                          _%$%hd263815263869%_
                          _%$%tl263816263871%_
                          _%__splice264861264862%_
                          _%$%target263817263874%_
                          _%$%tl263819263876%_)
                   (letrec ((_%$%loop263820263879%_
                             (lambda (_%$%hd263818263882%_
                                      _%$%args263824263884%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd263818263882%_))
                                   (let ((_%$%e263821263886%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd263818263882%_))))
                                     (let ((_%$%lp-tl263823263891%_
                                            (##cdr _%$%e263821263886%_))
                                           (_%$%lp-hd263822263889%_
                                            (##car _%$%e263821263886%_)))
                                       (let ((__tmp265047
                                              (cons _%$%lp-hd263822263889%_
                                                    _%$%args263824263884%_)))
                                         (declare (not safe))
                                         (_%$%loop263820263879%_
                                          _%$%lp-tl263823263891%_
                                          __tmp265047))))
                                   (let ((_%$%args263825263894%_
                                          (reverse _%$%args263824263884%_)))
                                     (_%__kont264859264860%_
                                      _%$%args263825263894%_
                                      _%$%hd263815263869%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop263820263879%_
                        _%$%target263817263874%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx264857264858%_))
                (let ((_%$%e263805263842%_
                       (let () (##fast-call gx#stx-e _%__stx264857264858%_))))
                  (let ((_%$%tl263807263847%_ (##cdr _%$%e263805263842%_))
                        (_%$%hd263806263845%_ (##car _%$%e263805263842%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl263807263847%_))
                        (let ((_%$%e263808263850%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl263807263847%_))))
                          (let ((_%$%tl263810263855%_
                                 (##cdr _%$%e263808263850%_))
                                (_%$%hd263809263853%_
                                 (##car _%$%e263808263850%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd263809263853%_))
                                (let ((_%$%e263811263858%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd263809263853%_))))
                                  (let ((_%$%tl263813263863%_
                                         (##cdr _%$%e263811263858%_))
                                        (_%$%hd263812263861%_
                                         (##car _%$%e263811263858%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd263812263861%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd263812263861%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl263813263863%_))
                                                (let ((_%$%e263814263866%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl263813263863%_))))
                                                  (let ((_%$%tl263816263871%_
                                                         (##cdr _%$%e263814263866%_))
                                                        (_%$%hd263815263869%_
                                                         (##car _%$%e263814263866%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl263816263871%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair/null?
                                                               _%$%tl263810263855%_))
                                                            (let ((_%__splice264861264862%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              gx#syntax-split-splice->vector
                              _%$%tl263810263855%_
                              '0))))
                      (let ((_%$%tl263819263876%_
                             (##vector-ref _%__splice264861264862%_ '1))
                            (_%$%target263817263874%_
                             (##vector-ref _%__splice264861264862%_ '0)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl263819263876%_))
                            (_%__match264902264903%_
                             _%$%e263805263842%_
                             _%$%hd263806263845%_
                             _%$%tl263807263847%_
                             _%$%e263808263850%_
                             _%$%hd263809263853%_
                             _%$%tl263810263855%_
                             _%$%e263811263858%_
                             _%$%hd263812263861%_
                             _%$%tl263813263863%_
                             _%$%e263814263866%_
                             _%$%hd263815263869%_
                             _%$%tl263816263871%_
                             _%__splice264861264862%_
                             _%$%target263817263874%_
                             _%$%tl263819263876%_)
                            (_%__kont264863264864%_))))
                    (_%__kont264863264864%_))
                (_%__kont264863264864%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont264863264864%_))
                                            (_%__kont264863264864%_))
                                        (_%__kont264863264864%_))))
                                (_%__kont264863264864%_))))
                        (_%__kont264863264864%_))))
                (_%__kont264863264864%_)))))))
  (define gxc#query-declared-call-result
    (lambda (_%self263756%_ _%stx263757%_)
      (let ((_%self263766%_ _%self263756%_))
        (gxc#__query-declared-call-result _%self263766%_ _%stx263757%_))))
  (define gxc#declared-value-annotation%
    (lambda (_%self263607%_ _%stx263608%_)
      (let* ((_%__stx264905264906%_ _%stx263608%_)
             (_%$%g263611263644%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx264905264906%_)))))
        (let ((_%__kont264907264908%_
               (lambda (_%$%g263613263732%_ _%$%g263614263733%_)
                 (let ((_%meta263751%_
                        (let () (##fast-call gx#stx-e _%$%g263614263733%_))))
                   (if (let () (##fast-call object? _%meta263751%_))
                       (if (let ()
                             (##fast-call method-ref _%meta263751%_ ':type))
                           _%meta263751%_
                           '#f)
                       '#f))))
              (_%__kont264909264910%_
               (lambda (_%$%g263630263673%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self263607%_
                    _%$%g263630263673%_)))))
          (let ((_%__match264960264961%_
                 (lambda (_%$%e263631263649%_
                          _%$%hd263632263652%_
                          _%$%tl263633263654%_
                          _%$%e263634263657%_
                          _%$%hd263635263660%_
                          _%$%tl263636263662%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl263636263662%_))
                       (let ((_%$%e263637263665%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl263636263662%_))))
                         (let ((_%$%tl263639263670%_
                                (##cdr _%$%e263637263665%_))
                               (_%$%hd263638263668%_
                                (##car _%$%e263637263665%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl263639263670%_))
                               (_%__kont264909264910%_ _%$%hd263638263668%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g263611263644%_)))))
                       (let () (declare (not safe)) (_%$%g263611263644%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx264905264906%_))
                (let ((_%$%e263615263692%_
                       (let () (##fast-call gx#stx-e _%__stx264905264906%_))))
                  (let ((_%$%tl263617263697%_ (##cdr _%$%e263615263692%_))
                        (_%$%hd263616263695%_ (##car _%$%e263615263692%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl263617263697%_))
                        (let ((_%$%e263618263700%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl263617263697%_))))
                          (let ((_%$%tl263620263705%_
                                 (##cdr _%$%e263618263700%_))
                                (_%$%hd263619263703%_
                                 (##car _%$%e263618263700%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd263619263703%_))
                                (let ((_%$%e263621263708%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd263619263703%_))))
                                  (let ((_%$%tl263623263713%_
                                         (##cdr _%$%e263621263708%_))
                                        (_%$%hd263622263711%_
                                         (##car _%$%e263621263708%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd263622263711%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd263622263711%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl263623263713%_))
                                                (let ((_%$%e263624263716%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl263623263713%_))))
                                                  (let ((_%$%tl263626263721%_
                                                         (##cdr _%$%e263624263716%_))
                                                        (_%$%hd263625263719%_
                                                         (##car _%$%e263624263716%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl263626263721%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl263620263705%_))
                                                            (let ((_%$%e263627263724%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl263620263705%_))))
                      (let ((_%$%tl263629263729%_ (##cdr _%$%e263627263724%_))
                            (_%$%hd263628263727%_ (##car _%$%e263627263724%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl263629263729%_))
                            (_%__kont264907264908%_
                             _%$%hd263628263727%_
                             _%$%hd263625263719%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g263611263644%_)))))
                    (let () (declare (not safe)) (_%$%g263611263644%_)))
                (_%__match264960264961%_
                 _%$%e263615263692%_
                 _%$%hd263616263695%_
                 _%$%tl263617263697%_
                 _%$%e263618263700%_
                 _%$%hd263619263703%_
                 _%$%tl263620263705%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match264960264961%_
                                                 _%$%e263615263692%_
                                                 _%$%hd263616263695%_
                                                 _%$%tl263617263697%_
                                                 _%$%e263618263700%_
                                                 _%$%hd263619263703%_
                                                 _%$%tl263620263705%_))
                                            (_%__match264960264961%_
                                             _%$%e263615263692%_
                                             _%$%hd263616263695%_
                                             _%$%tl263617263697%_
                                             _%$%e263618263700%_
                                             _%$%hd263619263703%_
                                             _%$%tl263620263705%_))
                                        (_%__match264960264961%_
                                         _%$%e263615263692%_
                                         _%$%hd263616263695%_
                                         _%$%tl263617263697%_
                                         _%$%e263618263700%_
                                         _%$%hd263619263703%_
                                         _%$%tl263620263705%_))))
                                (_%__match264960264961%_
                                 _%$%e263615263692%_
                                 _%$%hd263616263695%_
                                 _%$%tl263617263697%_
                                 _%$%e263618263700%_
                                 _%$%hd263619263703%_
                                 _%$%tl263620263705%_))))
                        (let () (declare (not safe)) (_%$%g263611263644%_)))))
                (let () (declare (not safe)) (_%$%g263611263644%_))))))))
  (define gxc#component-guard
    (lambda (_%contract263596%_
             _%meta263597%_
             _%receiver263598%_
             _%field263599%_
             _%value263600%_)
      (let ((_%$%guard263601263603%_
             (_%contract263596%_ _%meta263597%_ _%field263599%_)))
        (if _%$%guard263601263603%_
            (let ((_%guard263605%_ _%$%guard263601263603%_))
              (cons (if (pair? _%value263600%_)
                        (cons (##car _%value263600%_)
                              (cons _%receiver263598%_
                                    (cons _%meta263597%_ '())))
                        '#f)
                    _%guard263605%_))
            '#f))))
  (define gxc#::component-guards::t
    (let ((__tmp265048 (list gxc#::basic-xform::t)))
      (##fast-call
       make-class-type
       'gxc#::component-guards::t
       '::component-guards
       __tmp265048
       '(guards)
       '()
       '#f)))
  (define gxc#::component-guards?
    (let () (##fast-call __make-class-predicate gxc#::component-guards::t)))
  (define gxc#::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#__make-::component-guards__%
    (lambda (_%@@keywords263557%_ _%$%guards263554263558%_)
      (let* ((_%guards263561%_
              (if (eq? _%$%guards263554263558%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards263554263558%_))
             (_%guards263571%_ _%guards263561%_))
        (##structure gxc#::component-guards::t _%guards263571%_))))
  (define gxc#__make-::component-guards__@
    (letrec ((_g265050_
              (lambda (_g265051_
                       #!optional
                       (_g265053_ '#!missing-argument)
                       #!rest
                       _g265052_)
                (if (##vector? _g265051_)
                    (let _g265054_ ((_g265056_ _g265053_) (_g265057_ #f))
                      (cond ((##not (##pair? _g265056_))
                             (##apply gxc#__make-::component-guards__%
                                      #f
                                      absent-value
                                      _g265053_))
                            ((##keyword? (##car _g265056_))
                             (let _g265055_ ((_g265056_ _g265056_)
                                             (_g265049_ absent-value))
                               (if (##pair? _g265056_)
                                   (let ((_g265058_ (##car _g265056_))
                                         (_g265059_ (##cdr _g265056_)))
                                     (cond ((##not (##pair? _g265059_))
                                            (##apply keyword-dispatch
                                                     _g265051_
                                                     _g265050_
                                                     _g265053_))
                                           ((and (##eq? _g265058_ 'guards:)
                                                 (##eq? _g265049_
                                                        absent-value))
                                            (_g265055_
                                             (##cdr _g265059_)
                                             (##car _g265059_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265051_
                                                     _g265050_
                                                     _g265053_))))
                                   (if _g265057_
                                       (begin
                                         (##set-cdr! _g265057_ '())
                                         (##apply gxc#__make-::component-guards__%
                                                  #f
                                                  _g265049_
                                                  _g265053_))
                                       (gxc#__make-::component-guards__%
                                        #f
                                        _g265049_)))))
                            ((or (##eq? (##car _g265056_) '#!key)
                                 (##eq? (##car _g265056_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265051_
                                      _g265050_
                                      _g265053_))
                            (else (_g265054_ (##cdr _g265056_) _g265056_))))
                    (##apply gxc#__make-::component-guards__%
                             _g265051_
                             (symbolic-table-ref
                              _g265051_
                              'guards:
                              absent-value)
                             (if (##eq? _g265053_ '#!missing-argument)
                                 _g265052_
                                 (##cons _g265053_ _g265052_)))))))
      _g265050_))
  (define gxc#__make-::component-guards
    (lambda _%$%args263555263593%_
      (gxc#__make-::component-guards__@ '#(guards:) _%$%args263555263593%_)))
  (define gxc#make-::component-guards__%
    (lambda (_%@@keywords263514%_ _%$%guards263511263515%_)
      (let* ((_%guards263518%_
              (if (eq? _%$%guards263511263515%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards263511263515%_))
             (_%guards263528%_
              (let ((_g264979_ _%guards263518%_))
                (if (##structure-direct-instance-of? _g264979_ 'HashTable::t)
                    _g264979_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264979_))))))
        (gxc#__make-::component-guards__% '#f _%guards263528%_))))
  (define gxc#make-::component-guards__@
    (letrec ((_g265061_
              (lambda (_g265062_
                       #!optional
                       (_g265064_ '#!missing-argument)
                       #!rest
                       _g265063_)
                (if (##vector? _g265062_)
                    (let _g265065_ ((_g265067_ _g265064_) (_g265068_ #f))
                      (cond ((##not (##pair? _g265067_))
                             (##apply gxc#make-::component-guards__%
                                      #f
                                      absent-value
                                      _g265064_))
                            ((##keyword? (##car _g265067_))
                             (let _g265066_ ((_g265067_ _g265067_)
                                             (_g265060_ absent-value))
                               (if (##pair? _g265067_)
                                   (let ((_g265069_ (##car _g265067_))
                                         (_g265070_ (##cdr _g265067_)))
                                     (cond ((##not (##pair? _g265070_))
                                            (##apply keyword-dispatch
                                                     _g265062_
                                                     _g265061_
                                                     _g265064_))
                                           ((and (##eq? _g265069_ 'guards:)
                                                 (##eq? _g265060_
                                                        absent-value))
                                            (_g265066_
                                             (##cdr _g265070_)
                                             (##car _g265070_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265062_
                                                     _g265061_
                                                     _g265064_))))
                                   (if _g265068_
                                       (begin
                                         (##set-cdr! _g265068_ '())
                                         (##apply gxc#make-::component-guards__%
                                                  #f
                                                  _g265060_
                                                  _g265064_))
                                       (gxc#make-::component-guards__%
                                        #f
                                        _g265060_)))))
                            ((or (##eq? (##car _g265067_) '#!key)
                                 (##eq? (##car _g265067_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265062_
                                      _g265061_
                                      _g265064_))
                            (else (_g265065_ (##cdr _g265067_) _g265067_))))
                    (##apply gxc#make-::component-guards__%
                             _g265062_
                             (symbolic-table-ref
                              _g265062_
                              'guards:
                              absent-value)
                             (if (##eq? _g265064_ '#!missing-argument)
                                 _g265063_
                                 (##cons _g265064_ _g265063_)))))))
      _g265061_))
  (define gxc#make-::component-guards
    (lambda _%$%args263512263550%_
      (gxc#make-::component-guards__@ '#(guards:) _%$%args263512263550%_)))
  (define gxc#__::component-guards-guards-set!
    (lambda (_%$obj263485%_ _%guards263486%_)
      (let* ((_%$obj263495%_ _%$obj263485%_)
             (_%guards263500%_ _%guards263486%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj263495%_
         'guards
         _%guards263500%_))))
  (define gxc#::component-guards-guards-set!
    (lambda (_%$obj263455%_ _%guards263457%_)
      (let* ((_%$obj263470%_
              (let ((_%val263467%_ _%$obj263455%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::component-guards::t
                       _%val263467%_))
                    _%val263467%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/contract
                         'contract:
                         '(::component-guards? val)
                         'value:
                         _%val263467%_))
                      '#!void))))
             (_%guards263475%_
              (let ((_g264980_ _%guards263457%_))
                (if (##structure-direct-instance-of? _g264980_ 'HashTable::t)
                    _g264980_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264980_))))))
        (gxc#__::component-guards-guards-set!
         _%$obj263470%_
         _%guards263475%_))))
  (define gxc#::component-guards-bind-methods!
    (let ((__tmp265071
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::component-guards::t
                '%#call
                gxc#guard-component-call%))
             (let () (##fast-call __seal-class! gxc#::component-guards::t)))))
      (##fast-call make-atomic-promise __tmp265071)))
  (define gxc#__apply-component-guards__%
    (lambda (_%@@keywords263399%_ _%$%guards263396263400%_ _%stx263401%_)
      (let* ((_%guards263403%_
              (if (eq? _%$%guards263396263400%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards263396263400%_))
             (_%guards263413%_ _%guards263403%_))
        (force gxc#::component-guards-bind-methods!)
        (let* ((_%self263436%_
                (let* ((_%guards263425%_ _%guards263413%_)
                       (_%guards263429%_ _%guards263425%_))
                  (gxc#__make-::component-guards__% '#f _%guards263429%_)))
               (__tmp265072
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self263436%_
                     _%stx263401%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp265072
           gxc#current-compile-method
           _%self263436%_)))))
  (define gxc#__apply-component-guards__@
    (letrec ((_g265074_
              (lambda (_g265075_
                       #!optional
                       (_g265077_ '#!missing-argument)
                       #!rest
                       _g265076_)
                (if (##vector? _g265075_)
                    (let _g265078_ ((_g265080_ _g265077_) (_g265081_ #f))
                      (cond ((##not (##pair? _g265080_))
                             (##apply gxc#__apply-component-guards__%
                                      #f
                                      absent-value
                                      _g265077_))
                            ((##keyword? (##car _g265080_))
                             (let _g265079_ ((_g265080_ _g265080_)
                                             (_g265073_ absent-value))
                               (if (##pair? _g265080_)
                                   (let ((_g265082_ (##car _g265080_))
                                         (_g265083_ (##cdr _g265080_)))
                                     (cond ((##not (##pair? _g265083_))
                                            (##apply keyword-dispatch
                                                     _g265075_
                                                     _g265074_
                                                     _g265077_))
                                           ((and (##eq? _g265082_ 'guards:)
                                                 (##eq? _g265073_
                                                        absent-value))
                                            (_g265079_
                                             (##cdr _g265083_)
                                             (##car _g265083_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265075_
                                                     _g265074_
                                                     _g265077_))))
                                   (if _g265081_
                                       (begin
                                         (##set-cdr! _g265081_ '())
                                         (##apply gxc#__apply-component-guards__%
                                                  #f
                                                  _g265073_
                                                  _g265077_))
                                       (gxc#__apply-component-guards__%
                                        #f
                                        _g265073_)))))
                            ((or (##eq? (##car _g265080_) '#!key)
                                 (##eq? (##car _g265080_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265075_
                                      _g265074_
                                      _g265077_))
                            (else (_g265078_ (##cdr _g265080_) _g265080_))))
                    (##apply gxc#__apply-component-guards__%
                             _g265075_
                             (symbolic-table-ref
                              _g265075_
                              'guards:
                              absent-value)
                             (if (##eq? _g265077_ '#!missing-argument)
                                 _g265076_
                                 (##cons _g265077_ _g265076_)))))))
      _g265074_))
  (define gxc#__apply-component-guards
    (lambda _%$%args263397263451%_
      (gxc#__apply-component-guards__@ '#(guards:) _%$%args263397263451%_)))
  (define gxc#apply-component-guards__%
    (lambda (_%@@keywords263355%_ _%$%guards263352263356%_ _%stx263357%_)
      (let* ((_%guards263360%_
              (if (eq? _%$%guards263352263356%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards263352263356%_))
             (_%guards263370%_
              (let ((_g264981_ _%guards263360%_))
                (if (##structure-direct-instance-of? _g264981_ 'HashTable::t)
                    _g264981_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264981_))))))
        (gxc#__apply-component-guards__% '#f _%guards263370%_ _%stx263357%_))))
  (define gxc#apply-component-guards__@
    (letrec ((_g265085_
              (lambda (_g265086_
                       #!optional
                       (_g265088_ '#!missing-argument)
                       #!rest
                       _g265087_)
                (if (##vector? _g265086_)
                    (let _g265089_ ((_g265091_ _g265088_) (_g265092_ #f))
                      (cond ((##not (##pair? _g265091_))
                             (##apply gxc#apply-component-guards__%
                                      #f
                                      absent-value
                                      _g265088_))
                            ((##keyword? (##car _g265091_))
                             (let _g265090_ ((_g265091_ _g265091_)
                                             (_g265084_ absent-value))
                               (if (##pair? _g265091_)
                                   (let ((_g265093_ (##car _g265091_))
                                         (_g265094_ (##cdr _g265091_)))
                                     (cond ((##not (##pair? _g265094_))
                                            (##apply keyword-dispatch
                                                     _g265086_
                                                     _g265085_
                                                     _g265088_))
                                           ((and (##eq? _g265093_ 'guards:)
                                                 (##eq? _g265084_
                                                        absent-value))
                                            (_g265090_
                                             (##cdr _g265094_)
                                             (##car _g265094_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g265086_
                                                     _g265085_
                                                     _g265088_))))
                                   (if _g265092_
                                       (begin
                                         (##set-cdr! _g265092_ '())
                                         (##apply gxc#apply-component-guards__%
                                                  #f
                                                  _g265084_
                                                  _g265088_))
                                       (gxc#apply-component-guards__%
                                        #f
                                        _g265084_)))))
                            ((or (##eq? (##car _g265091_) '#!key)
                                 (##eq? (##car _g265091_) '#!rest))
                             (##apply keyword-dispatch
                                      _g265086_
                                      _g265085_
                                      _g265088_))
                            (else (_g265089_ (##cdr _g265091_) _g265091_))))
                    (##apply gxc#apply-component-guards__%
                             _g265086_
                             (symbolic-table-ref
                              _g265086_
                              'guards:
                              absent-value)
                             (if (##eq? _g265088_ '#!missing-argument)
                                 _g265087_
                                 (##cons _g265088_ _g265087_)))))))
      _g265085_))
  (define gxc#apply-component-guards
    (lambda _%$%args263353263392%_
      (gxc#apply-component-guards__@ '#(guards:) _%$%args263353263392%_)))
  (define gxc#apply-value-check
    (lambda (_%expand-check263270%_ _%expr263271%_)
      (let* ((_%$%g263273263293%_
              (lambda (_%$%g263274263290%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263274263290%_))))
             (_%$%g263272263348%_
              (lambda (_%$%g263274263296%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263274263296%_))
                    (let ((_%$%e263277263298%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263274263296%_))))
                      (let ((_%$%hd263278263301%_ (##car _%$%e263277263298%_))
                            (_%$%tl263279263303%_ (##cdr _%$%e263277263298%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd263278263301%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd263278263301%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263279263303%_))
                                    (let ((_%$%e263280263306%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263279263303%_))))
                                      (let ((_%$%hd263281263309%_
                                             (##car _%$%e263280263306%_))
                                            (_%$%tl263282263311%_
                                             (##cdr _%$%e263280263306%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd263281263309%_))
                                            (let ((_%$%e263283263314%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd263281263309%_))))
                                              (let ((_%$%hd263284263317%_
                                                     (##car _%$%e263283263314%_))
                                                    (_%$%tl263285263319%_
                                                     (##cdr _%$%e263283263314%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl263285263319%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl263282263311%_))
                                                        (let ((_%$%e263286263322%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl263282263311%_))))
                  (let ((_%$%hd263287263325%_ (##car _%$%e263286263322%_))
                        (_%$%tl263288263327%_ (##cdr _%$%e263286263322%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl263288263327%_))
                        (cons '%#let-values
                              (cons (cons (cons (cons _%$%hd263284263317%_ '())
                                                (cons _%expr263271%_ '()))
                                          '())
                                    (cons _%$%hd263287263325%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g263273263293%_ _%$%g263274263296%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g263273263293%_ _%$%g263274263296%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g263273263293%_
                                                       _%$%g263274263296%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263273263293%_
                                               _%$%g263274263296%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263273263293%_
                                       _%$%g263274263296%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g263273263293%_ _%$%g263274263296%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g263273263293%_ _%$%g263274263296%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263273263293%_ _%$%g263274263296%_)))))
             (__tmp265095 (_%expand-check263270%_)))
        (declare (not safe))
        (_%$%g263272263348%_ __tmp265095))))
  (define gxc#__guard-component-call%
    (lambda (_%self263002%_ _%stx263003%_)
      (let* ((_%self263012%_ _%self263002%_)
             (_%$e263056%_
              (let* ((_%h263030%_
                      (let ()
                        (##fast-call
                         unchecked-slot-ref
                         _%self263012%_
                         'guards)))
                     (_%key263033%_ _%stx263003%_)
                     (_%key263054%_
                      (let ((_%owner263046%_ _%h263030%_)
                            (_%candidate263048%_ _%key263033%_))
                        _%candidate263048%_)))
                (##fast-call __hash-get _%h263030%_ _%key263054%_))))
        (if _%$e263056%_
            (let* ((_%guard263060%_ _%$e263056%_)
                   (_%$%guard263062263071%_ _%guard263060%_)
                   (_%$%E263064263074%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%guard263062263071%_
                               '([store meta . expand-check])))
                      '#!void))
                   (_%$%K263065263250%_
                    (lambda (_%expand-check263077%_
                             _%meta263078%_
                             _%store263079%_)
                      (letrec ((_%check263081%_
                                (lambda (_%expr263248%_)
                                  (gxc#apply-value-check
                                   _%expand-check263077%_
                                   _%expr263248%_))))
                        (let* ((_%$%g263083263106%_
                                (lambda (_%$%g263084263103%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g263084263103%_))))
                               (_%$%g263082263245%_
                                (lambda (_%$%g263084263109%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%g263084263109%_))
                                      (let ((_%$%e263087263111%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%g263084263109%_))))
                                        (let ((_%$%hd263088263114%_
                                               (##car _%$%e263087263111%_))
                                              (_%$%tl263089263116%_
                                               (##cdr _%$%e263087263111%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl263089263116%_))
                                              (let ((_%$%e263090263119%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl263089263116%_))))
                                                (let ((_%$%hd263091263122%_
                                                       (##car _%$%e263090263119%_))
                                                      (_%$%tl263092263124%_
                                                       (##cdr _%$%e263090263119%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair/null?
                                                         _%$%tl263092263124%_))
                                                      (let ((_g265096_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-split-splice
                                                                _%$%tl263092263124%_
                                                                '0))))
                                                        (begin
                                                          #!void
                                                          (let ((_%$%target263093263127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##values-ref _g265096_ 0))
                        (_%$%tl263095263129%_ (##values-ref _g265096_ 1)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl263095263129%_))
                        (letrec ((_%$%loop263096263132%_
                                  (lambda (_%$%hd263094263135%_
                                           _%$%arg263100263137%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd263094263135%_))
                                        (let ((_%$%e263097263139%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd263094263135%_))))
                                          (let ((_%$%lp-hd263098263142%_
                                                 (##car _%$%e263097263139%_))
                                                (_%$%lp-tl263099263144%_
                                                 (##cdr _%$%e263097263139%_)))
                                            (let ((__tmp265097
                                                   (cons _%$%lp-hd263098263142%_
                                                         _%$%arg263100263137%_)))
                                              (declare (not safe))
                                              (_%$%loop263096263132%_
                                               _%$%lp-tl263099263144%_
                                               __tmp265097))))
                                        (let* ((_%$%arg263101263147%_
                                                (reverse _%$%arg263100263137%_))
                                               (_%args263181%_
                                                (map (lambda (_%$%g263169263171%_)
                                                       (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%self263012%_
                                                          _%$%g263169263171%_)))
                                                     (let ((__tmp265098
                                                            (lambda (_%$%g263173263176%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g263174263178%_)
                      (cons _%$%g263173263176%_ _%$%g263174263178%_))))
               (##fast-call foldr__0 __tmp265098 '() _%$%arg263101263147%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp265099
                                                (if _%store263079%_
                                                    (let* ((_%$%store263182263193%_
                                                            _%store263079%_)
                                                           (_%$%E263184263196%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (error '"No clause matching"
                               _%$%store263182263193%_
                               '([value receiver owner])))
                      '#!void))
                   (_%$%K263185263221%_
                    (lambda (_%owner263199%_
                             _%receiver263200%_
                             _%value263201%_)
                      (let* ((_%ids263205%_
                              (map (lambda (_%_263203%_)
                                     (let ()
                                       (##fast-call
                                        gxc#generate-runtime-temporary__0)))
                                   _%args263181%_))
                             (_%refs263209%_
                              (map (lambda (_%id263207%_)
                                     (cons '%#ref (cons _%id263207%_ '())))
                                   _%ids263205%_))
                             (_%indices263211%_
                              (##iota (length _%args263181%_))))
                        (cons '%#begin-annotation
                              (cons (cons '@component-write
                                          (cons _%receiver263200%_
                                                (cons _%owner263199%_ '())))
                                    (cons (cons '%#let-values
                                                (cons (map (lambda (_%id263214%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg263215%_
                            _%i263216%_)
                     (cons (cons _%id263214%_ '())
                           (cons (if (= _%i263216%_ _%value263201%_)
                                     (cons '%#begin-annotation
                                           (cons (cons '@checked-cast
                                                       (cons _%meta263078%_
                                                             '()))
                                                 (cons _%arg263215%_ '())))
                                     _%arg263215%_)
                                 '())))
                   _%ids263205%_
                   _%args263181%_
                   _%indices263211%_)
              (cons (cons '%#call
                          (cons _%$%hd263091263122%_
                                (map (lambda (_%ref263218%_ _%i263219%_)
                                       (if (= _%i263219%_ _%value263201%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%check263081%_ _%ref263218%_))
                                           _%ref263218%_))
                                     _%refs263209%_
                                     _%indices263211%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))))
              (if (pair? _%$%store263182263193%_)
                  (let ((_%$%hd263186263224%_ (##car _%$%store263182263193%_))
                        (_%$%tl263187263226%_ (##cdr _%$%store263182263193%_)))
                    (let ((_%value263229%_ _%$%hd263186263224%_))
                      (if (pair? _%$%tl263187263226%_)
                          (let ((_%$%hd263188263231%_
                                 (##car _%$%tl263187263226%_))
                                (_%$%tl263189263233%_
                                 (##cdr _%$%tl263187263226%_)))
                            (let ((_%receiver263236%_ _%$%hd263188263231%_))
                              (if (pair? _%$%tl263189263233%_)
                                  (let ((_%$%hd263190263238%_
                                         (##car _%$%tl263189263233%_))
                                        (_%$%tl263191263240%_
                                         (##cdr _%$%tl263189263233%_)))
                                    (let ((_%owner263243%_
                                           _%$%hd263190263238%_))
                                      (if (null? _%$%tl263191263240%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K263185263221%_
                                             _%owner263243%_
                                             _%receiver263236%_
                                             _%value263229%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E263184263196%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E263184263196%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E263184263196%_)))))
                  (let () (declare (not safe)) (_%$%E263184263196%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons '%#begin-annotation
                                                          (cons (cons '@component-read
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%meta263078%_ '()))
                        (cons (let ((__tmp265100
                                     (cons '%#call
                                           (cons _%$%hd263091263122%_
                                                 _%args263181%_))))
                                (declare (not safe))
                                (_%check263081%_ __tmp265100))
                              '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp265099
                                           _%stx263003%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop263096263132%_
                             _%$%target263093263127%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g263083263106%_ _%$%g263084263109%_))))))
              (let ()
                (declare (not safe))
                (_%$%g263083263106%_ _%$%g263084263109%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263083263106%_
                                                 _%$%g263084263109%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263083263106%_
                                         _%$%g263084263109%_))))))
                          (declare (not safe))
                          (_%$%g263082263245%_ _%stx263003%_))))))
              (if (pair? _%$%guard263062263071%_)
                  (let ((_%$%hd263066263253%_ (##car _%$%guard263062263071%_))
                        (_%$%tl263067263255%_ (##cdr _%$%guard263062263071%_)))
                    (let ((_%store263258%_ _%$%hd263066263253%_))
                      (if (pair? _%$%tl263067263255%_)
                          (let ((_%$%hd263068263260%_
                                 (##car _%$%tl263067263255%_))
                                (_%$%tl263069263262%_
                                 (##cdr _%$%tl263067263255%_)))
                            (let* ((_%meta263265%_ _%$%hd263068263260%_)
                                   (_%expand-check263267%_
                                    _%$%tl263069263262%_))
                              (declare (not safe))
                              (_%$%K263065263250%_
                               _%expand-check263267%_
                               _%meta263265%_
                               _%store263258%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E263064263074%_)))))
                  (let () (declare (not safe)) (_%$%E263064263074%_))))
            (let ()
              (declare (not safe))
              (gxc#xform-call% _%self263012%_ _%stx263003%_))))))
  (define gxc#guard-component-call%
    (lambda (_%self262980%_ _%stx262981%_)
      (let ((_%self262990%_ _%self262980%_))
        (gxc#__guard-component-call% _%self262990%_ _%stx262981%_)))))
