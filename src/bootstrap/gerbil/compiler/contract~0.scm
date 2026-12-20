(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::declared-value-type::t
    (let ((__tmp264196 (list gxc#::false::t))
          (__tmp264195 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::declared-value-type::t
       '::declared-value-type
       __tmp264196
       '(sources seen lookup results)
       __tmp264195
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
    (lambda (_%@@keywords263984%_
             _%$%sources263978263985%_
             _%$%seen263979263987%_
             _%$%lookup263980263989%_
             _%$%results263981263991%_)
      (let* ((_%sources263994%_
              (if (eq? _%$%sources263978263985%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources263978263985%_))
             (_%seen263996%_
              (if (eq? _%$%seen263979263987%_ absent-value)
                  '#f
                  _%$%seen263979263987%_))
             (_%lookup263998%_
              (if (eq? _%$%lookup263980263989%_ absent-value)
                  '#f
                  _%$%lookup263980263989%_))
             (_%results264000%_
              (if (eq? _%$%results263981263991%_ absent-value)
                  '#f
                  _%$%results263981263991%_))
             (_%sources264013%_ _%sources263994%_))
        (##structure
         gxc#::declared-value-type::t
         _%sources264013%_
         _%seen263996%_
         _%lookup263998%_
         _%results264000%_))))
  (define gxc#__make-::declared-value-type__@
    (letrec ((_g264201_
              (lambda (_g264202_
                       #!optional
                       (_g264204_ '#!missing-argument)
                       #!rest
                       _g264203_)
                (if (##vector? _g264202_)
                    (let _g264205_ ((_g264207_ _g264204_) (_g264208_ #f))
                      (cond ((##not (##pair? _g264207_))
                             (##apply gxc#__make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g264204_))
                            ((##keyword? (##car _g264207_))
                             (let _g264206_ ((_g264207_ _g264207_)
                                             (_g264197_ absent-value)
                                             (_g264198_ absent-value)
                                             (_g264199_ absent-value)
                                             (_g264200_ absent-value))
                               (if (##pair? _g264207_)
                                   (let ((_g264209_ (##car _g264207_))
                                         (_g264210_ (##cdr _g264207_)))
                                     (cond ((##not (##pair? _g264210_))
                                            (##apply keyword-dispatch
                                                     _g264202_
                                                     _g264201_
                                                     _g264204_))
                                           ((and (##eq? _g264209_ 'sources:)
                                                 (##eq? _g264197_
                                                        absent-value))
                                            (_g264206_
                                             (##cdr _g264210_)
                                             (##car _g264210_)
                                             _g264198_
                                             _g264199_
                                             _g264200_))
                                           ((and (##eq? _g264209_ 'seen:)
                                                 (##eq? _g264198_
                                                        absent-value))
                                            (_g264206_
                                             (##cdr _g264210_)
                                             _g264197_
                                             (##car _g264210_)
                                             _g264199_
                                             _g264200_))
                                           ((and (##eq? _g264209_ 'lookup:)
                                                 (##eq? _g264199_
                                                        absent-value))
                                            (_g264206_
                                             (##cdr _g264210_)
                                             _g264197_
                                             _g264198_
                                             (##car _g264210_)
                                             _g264200_))
                                           ((and (##eq? _g264209_ 'results:)
                                                 (##eq? _g264200_
                                                        absent-value))
                                            (_g264206_
                                             (##cdr _g264210_)
                                             _g264197_
                                             _g264198_
                                             _g264199_
                                             (##car _g264210_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264202_
                                                     _g264201_
                                                     _g264204_))))
                                   (if _g264208_
                                       (begin
                                         (##set-cdr! _g264208_ '())
                                         (##apply gxc#__make-::declared-value-type__%
                                                  #f
                                                  _g264197_
                                                  _g264198_
                                                  _g264199_
                                                  _g264200_
                                                  _g264204_))
                                       (gxc#__make-::declared-value-type__%
                                        #f
                                        _g264197_
                                        _g264198_
                                        _g264199_
                                        _g264200_)))))
                            ((or (##eq? (##car _g264207_) '#!key)
                                 (##eq? (##car _g264207_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264202_
                                      _g264201_
                                      _g264204_))
                            (else (_g264205_ (##cdr _g264207_) _g264207_))))
                    (##apply gxc#__make-::declared-value-type__%
                             _g264202_
                             (symbolic-table-ref
                              _g264202_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g264202_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g264202_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g264202_
                              'results:
                              absent-value)
                             (if (##eq? _g264204_ '#!missing-argument)
                                 _g264203_
                                 (##cons _g264204_ _g264203_)))))))
      _g264201_))
  (define gxc#__make-::declared-value-type
    (lambda _%$%args263982264035%_
      (gxc#__make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args263982264035%_)))
  (define gxc#make-::declared-value-type__%
    (lambda (_%@@keywords263920%_
             _%$%sources263914263921%_
             _%$%seen263915263923%_
             _%$%lookup263916263925%_
             _%$%results263917263927%_)
      (let* ((_%sources263930%_
              (if (eq? _%$%sources263914263921%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources263914263921%_))
             (_%seen263932%_
              (if (eq? _%$%seen263915263923%_ absent-value)
                  '#f
                  _%$%seen263915263923%_))
             (_%lookup263935%_
              (if (eq? _%$%lookup263916263925%_ absent-value)
                  '#f
                  _%$%lookup263916263925%_))
             (_%results263938%_
              (if (eq? _%$%results263917263927%_ absent-value)
                  '#f
                  _%$%results263917263927%_))
             (_%sources263952%_
              (let ((_g264184_ _%sources263930%_))
                (if (##structure-direct-instance-of? _g264184_ 'HashTable::t)
                    _g264184_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264184_))))))
        (gxc#__make-::declared-value-type__%
         '#f
         _%sources263952%_
         _%seen263932%_
         _%lookup263935%_
         _%results263938%_))))
  (define gxc#make-::declared-value-type__@
    (letrec ((_g264215_
              (lambda (_g264216_
                       #!optional
                       (_g264218_ '#!missing-argument)
                       #!rest
                       _g264217_)
                (if (##vector? _g264216_)
                    (let _g264219_ ((_g264221_ _g264218_) (_g264222_ #f))
                      (cond ((##not (##pair? _g264221_))
                             (##apply gxc#make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g264218_))
                            ((##keyword? (##car _g264221_))
                             (let _g264220_ ((_g264221_ _g264221_)
                                             (_g264211_ absent-value)
                                             (_g264212_ absent-value)
                                             (_g264213_ absent-value)
                                             (_g264214_ absent-value))
                               (if (##pair? _g264221_)
                                   (let ((_g264223_ (##car _g264221_))
                                         (_g264224_ (##cdr _g264221_)))
                                     (cond ((##not (##pair? _g264224_))
                                            (##apply keyword-dispatch
                                                     _g264216_
                                                     _g264215_
                                                     _g264218_))
                                           ((and (##eq? _g264223_ 'sources:)
                                                 (##eq? _g264211_
                                                        absent-value))
                                            (_g264220_
                                             (##cdr _g264224_)
                                             (##car _g264224_)
                                             _g264212_
                                             _g264213_
                                             _g264214_))
                                           ((and (##eq? _g264223_ 'seen:)
                                                 (##eq? _g264212_
                                                        absent-value))
                                            (_g264220_
                                             (##cdr _g264224_)
                                             _g264211_
                                             (##car _g264224_)
                                             _g264213_
                                             _g264214_))
                                           ((and (##eq? _g264223_ 'lookup:)
                                                 (##eq? _g264213_
                                                        absent-value))
                                            (_g264220_
                                             (##cdr _g264224_)
                                             _g264211_
                                             _g264212_
                                             (##car _g264224_)
                                             _g264214_))
                                           ((and (##eq? _g264223_ 'results:)
                                                 (##eq? _g264214_
                                                        absent-value))
                                            (_g264220_
                                             (##cdr _g264224_)
                                             _g264211_
                                             _g264212_
                                             _g264213_
                                             (##car _g264224_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264216_
                                                     _g264215_
                                                     _g264218_))))
                                   (if _g264222_
                                       (begin
                                         (##set-cdr! _g264222_ '())
                                         (##apply gxc#make-::declared-value-type__%
                                                  #f
                                                  _g264211_
                                                  _g264212_
                                                  _g264213_
                                                  _g264214_
                                                  _g264218_))
                                       (gxc#make-::declared-value-type__%
                                        #f
                                        _g264211_
                                        _g264212_
                                        _g264213_
                                        _g264214_)))))
                            ((or (##eq? (##car _g264221_) '#!key)
                                 (##eq? (##car _g264221_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264216_
                                      _g264215_
                                      _g264218_))
                            (else (_g264219_ (##cdr _g264221_) _g264221_))))
                    (##apply gxc#make-::declared-value-type__%
                             _g264216_
                             (symbolic-table-ref
                              _g264216_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g264216_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g264216_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g264216_
                              'results:
                              absent-value)
                             (if (##eq? _g264218_ '#!missing-argument)
                                 _g264217_
                                 (##cons _g264218_ _g264217_)))))))
      _g264215_))
  (define gxc#make-::declared-value-type
    (lambda _%$%args263918263974%_
      (gxc#make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args263918263974%_)))
  (define gxc#__::declared-value-type-sources-set!
    (lambda (_%$obj263888%_ _%sources263889%_)
      (let* ((_%$obj263898%_ _%$obj263888%_)
             (_%sources263903%_ _%sources263889%_))
        (##unchecked-structure-set!
         _%$obj263898%_
         _%sources263903%_
         '1
         '#f
         '#f))))
  (define gxc#::declared-value-type-sources-set!
    (lambda (_%$obj263858%_ _%sources263860%_)
      (let* ((_%$obj263873%_
              (let ((_%val263870%_ _%$obj263858%_))
                (if (##structure-direct-instance-of?
                     _%val263870%_
                     'gxc#::declared-value-type::t)
                    _%val263870%_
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
                         _%val263870%_))
                      '#!void))))
             (_%sources263878%_
              (let ((_g264185_ _%sources263860%_))
                (if (##structure-direct-instance-of? _g264185_ 'HashTable::t)
                    _g264185_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264185_))))))
        (gxc#__::declared-value-type-sources-set!
         _%$obj263873%_
         _%sources263878%_))))
  (define gxc#::declared-value-type-bind-methods!
    (let ((__tmp264225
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
      (##fast-call make-atomic-promise __tmp264225)))
  (define gxc#__query-declared-type__%
    (lambda (_%@@keywords263778%_
             _%$%sources263772263779%_
             _%$%seen263773263780%_
             _%$%lookup263774263781%_
             _%$%results263775263782%_
             _%stx263783%_)
      (let* ((_%sources263785%_
              (if (eq? _%$%sources263772263779%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources263772263779%_))
             (_%seen263787%_
              (if (eq? _%$%seen263773263780%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen263773263780%_))
             (_%lookup263789%_
              (if (eq? _%$%lookup263774263781%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup263774263781%_))
             (_%results263791%_
              (if (eq? _%$%results263775263782%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results263775263782%_))
             (_%sources263804%_ _%sources263785%_))
        (force gxc#::declared-value-type-bind-methods!)
        (let* ((_%self263839%_
                (let* ((_%sources263816%_ _%sources263804%_)
                       (_%seen263819%_ _%seen263787%_)
                       (_%lookup263822%_ _%lookup263789%_)
                       (_%results263825%_ _%results263791%_)
                       (_%sources263829%_ _%sources263816%_))
                  (gxc#__make-::declared-value-type__%
                   '#f
                   _%sources263829%_
                   _%seen263819%_
                   _%lookup263822%_
                   _%results263825%_)))
               (__tmp264226
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self263839%_
                     _%stx263783%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp264226
           gxc#current-compile-method
           _%self263839%_)))))
  (define gxc#__query-declared-type__@
    (letrec ((_g264231_
              (lambda (_g264232_
                       #!optional
                       (_g264234_ '#!missing-argument)
                       #!rest
                       _g264233_)
                (if (##vector? _g264232_)
                    (let _g264235_ ((_g264237_ _g264234_) (_g264238_ #f))
                      (cond ((##not (##pair? _g264237_))
                             (##apply gxc#__query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g264234_))
                            ((##keyword? (##car _g264237_))
                             (let _g264236_ ((_g264237_ _g264237_)
                                             (_g264227_ absent-value)
                                             (_g264228_ absent-value)
                                             (_g264229_ absent-value)
                                             (_g264230_ absent-value))
                               (if (##pair? _g264237_)
                                   (let ((_g264239_ (##car _g264237_))
                                         (_g264240_ (##cdr _g264237_)))
                                     (cond ((##not (##pair? _g264240_))
                                            (##apply keyword-dispatch
                                                     _g264232_
                                                     _g264231_
                                                     _g264234_))
                                           ((and (##eq? _g264239_ 'sources:)
                                                 (##eq? _g264227_
                                                        absent-value))
                                            (_g264236_
                                             (##cdr _g264240_)
                                             (##car _g264240_)
                                             _g264228_
                                             _g264229_
                                             _g264230_))
                                           ((and (##eq? _g264239_ 'seen:)
                                                 (##eq? _g264228_
                                                        absent-value))
                                            (_g264236_
                                             (##cdr _g264240_)
                                             _g264227_
                                             (##car _g264240_)
                                             _g264229_
                                             _g264230_))
                                           ((and (##eq? _g264239_ 'lookup:)
                                                 (##eq? _g264229_
                                                        absent-value))
                                            (_g264236_
                                             (##cdr _g264240_)
                                             _g264227_
                                             _g264228_
                                             (##car _g264240_)
                                             _g264230_))
                                           ((and (##eq? _g264239_ 'results:)
                                                 (##eq? _g264230_
                                                        absent-value))
                                            (_g264236_
                                             (##cdr _g264240_)
                                             _g264227_
                                             _g264228_
                                             _g264229_
                                             (##car _g264240_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264232_
                                                     _g264231_
                                                     _g264234_))))
                                   (if _g264238_
                                       (begin
                                         (##set-cdr! _g264238_ '())
                                         (##apply gxc#__query-declared-type__%
                                                  #f
                                                  _g264227_
                                                  _g264228_
                                                  _g264229_
                                                  _g264230_
                                                  _g264234_))
                                       (gxc#__query-declared-type__%
                                        #f
                                        _g264227_
                                        _g264228_
                                        _g264229_
                                        _g264230_)))))
                            ((or (##eq? (##car _g264237_) '#!key)
                                 (##eq? (##car _g264237_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264232_
                                      _g264231_
                                      _g264234_))
                            (else (_g264235_ (##cdr _g264237_) _g264237_))))
                    (##apply gxc#__query-declared-type__%
                             _g264232_
                             (symbolic-table-ref
                              _g264232_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g264232_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g264232_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g264232_
                              'results:
                              absent-value)
                             (if (##eq? _g264234_ '#!missing-argument)
                                 _g264233_
                                 (##cons _g264234_ _g264233_)))))))
      _g264231_))
  (define gxc#__query-declared-type
    (lambda _%$%args263776263854%_
      (gxc#__query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args263776263854%_)))
  (define gxc#query-declared-type__%
    (lambda (_%@@keywords263719%_
             _%$%sources263713263720%_
             _%$%seen263714263721%_
             _%$%lookup263715263722%_
             _%$%results263716263723%_
             _%stx263724%_)
      (let* ((_%sources263727%_
              (if (eq? _%$%sources263713263720%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources263713263720%_))
             (_%seen263729%_
              (if (eq? _%$%seen263714263721%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen263714263721%_))
             (_%lookup263731%_
              (if (eq? _%$%lookup263715263722%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup263715263722%_))
             (_%results263733%_
              (if (eq? _%$%results263716263723%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results263716263723%_))
             (_%sources263746%_
              (let ((_g264186_ _%sources263727%_))
                (if (##structure-direct-instance-of? _g264186_ 'HashTable::t)
                    _g264186_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264186_))))))
        (gxc#__query-declared-type__%
         '#f
         _%sources263746%_
         _%seen263729%_
         _%lookup263731%_
         _%results263733%_
         _%stx263724%_))))
  (define gxc#query-declared-type__@
    (letrec ((_g264245_
              (lambda (_g264246_
                       #!optional
                       (_g264248_ '#!missing-argument)
                       #!rest
                       _g264247_)
                (if (##vector? _g264246_)
                    (let _g264249_ ((_g264251_ _g264248_) (_g264252_ #f))
                      (cond ((##not (##pair? _g264251_))
                             (##apply gxc#query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g264248_))
                            ((##keyword? (##car _g264251_))
                             (let _g264250_ ((_g264251_ _g264251_)
                                             (_g264241_ absent-value)
                                             (_g264242_ absent-value)
                                             (_g264243_ absent-value)
                                             (_g264244_ absent-value))
                               (if (##pair? _g264251_)
                                   (let ((_g264253_ (##car _g264251_))
                                         (_g264254_ (##cdr _g264251_)))
                                     (cond ((##not (##pair? _g264254_))
                                            (##apply keyword-dispatch
                                                     _g264246_
                                                     _g264245_
                                                     _g264248_))
                                           ((and (##eq? _g264253_ 'sources:)
                                                 (##eq? _g264241_
                                                        absent-value))
                                            (_g264250_
                                             (##cdr _g264254_)
                                             (##car _g264254_)
                                             _g264242_
                                             _g264243_
                                             _g264244_))
                                           ((and (##eq? _g264253_ 'seen:)
                                                 (##eq? _g264242_
                                                        absent-value))
                                            (_g264250_
                                             (##cdr _g264254_)
                                             _g264241_
                                             (##car _g264254_)
                                             _g264243_
                                             _g264244_))
                                           ((and (##eq? _g264253_ 'lookup:)
                                                 (##eq? _g264243_
                                                        absent-value))
                                            (_g264250_
                                             (##cdr _g264254_)
                                             _g264241_
                                             _g264242_
                                             (##car _g264254_)
                                             _g264244_))
                                           ((and (##eq? _g264253_ 'results:)
                                                 (##eq? _g264244_
                                                        absent-value))
                                            (_g264250_
                                             (##cdr _g264254_)
                                             _g264241_
                                             _g264242_
                                             _g264243_
                                             (##car _g264254_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264246_
                                                     _g264245_
                                                     _g264248_))))
                                   (if _g264252_
                                       (begin
                                         (##set-cdr! _g264252_ '())
                                         (##apply gxc#query-declared-type__%
                                                  #f
                                                  _g264241_
                                                  _g264242_
                                                  _g264243_
                                                  _g264244_
                                                  _g264248_))
                                       (gxc#query-declared-type__%
                                        #f
                                        _g264241_
                                        _g264242_
                                        _g264243_
                                        _g264244_)))))
                            ((or (##eq? (##car _g264251_) '#!key)
                                 (##eq? (##car _g264251_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264246_
                                      _g264245_
                                      _g264248_))
                            (else (_g264249_ (##cdr _g264251_) _g264251_))))
                    (##apply gxc#query-declared-type__%
                             _g264246_
                             (symbolic-table-ref
                              _g264246_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g264246_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g264246_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g264246_
                              'results:
                              absent-value)
                             (if (##eq? _g264248_ '#!missing-argument)
                                 _g264247_
                                 (##cons _g264248_ _g264247_)))))))
      _g264245_))
  (define gxc#query-declared-type
    (lambda _%$%args263717263768%_
      (gxc#query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args263717263768%_)))
  (define gxc#declared-value-if%
    (lambda (_%self263612%_ _%stx263613%_)
      (let* ((_%$%g263615263635%_
              (lambda (_%$%g263616263632%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263616263632%_))))
             (_%$%g263614263709%_
              (lambda (_%$%g263616263638%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263616263638%_))
                    (let ((_%$%e263619263640%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263616263638%_))))
                      (let ((_%$%hd263620263643%_ (##car _%$%e263619263640%_))
                            (_%$%tl263621263645%_ (##cdr _%$%e263619263640%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263621263645%_))
                            (let ((_%$%e263622263648%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263621263645%_))))
                              (let ((_%$%hd263623263651%_
                                     (##car _%$%e263622263648%_))
                                    (_%$%tl263624263653%_
                                     (##cdr _%$%e263622263648%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263624263653%_))
                                    (let ((_%$%e263625263656%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263624263653%_))))
                                      (let ((_%$%hd263626263659%_
                                             (##car _%$%e263625263656%_))
                                            (_%$%tl263627263661%_
                                             (##cdr _%$%e263625263656%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl263627263661%_))
                                            (let ((_%$%e263628263664%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl263627263661%_))))
                                              (let ((_%$%hd263629263667%_
                                                     (##car _%$%e263628263664%_))
                                                    (_%$%tl263630263669%_
                                                     (##cdr _%$%e263628263664%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl263630263669%_))
                                                    (let ((_%$%left263689263691%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self263612%_
                                                              _%$%hd263626263659%_))))
                                                      (if _%$%left263689263691%_
                                                          (let* ((_%left263693%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%left263689263691%_)
                         (_%$%right263694263696%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self263612%_
                             _%$%hd263629263667%_))))
                    (if _%$%right263694263696%_
                        (let ((_%right263698%_ _%$%right263694263696%_))
                          (if (or (eq? _%left263693%_ _%right263698%_)
                                  (let ((_%$%same?263703263705%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%left263693%_
                                            ':same-type?))))
                                    (and _%$%same?263703263705%_
                                         (let ((_%same?263707%_
                                                _%$%same?263703263705%_))
                                           (declare (not safe))
                                           (_%same?263707%_
                                            _%left263693%_
                                            _%right263698%_)))))
                              _%left263693%_
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g263615263635%_
                                                       _%$%g263616263638%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263615263635%_
                                               _%$%g263616263638%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263615263635%_
                                       _%$%g263616263638%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263615263635%_ _%$%g263616263638%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263615263635%_ _%$%g263616263638%_))))))
        (declare (not safe))
        (_%$%g263614263709%_ _%stx263613%_))))
  (define gxc#__declared-value-ref%
    (lambda (_%self263456%_ _%stx263457%_)
      (let* ((_%self263466%_ _%self263456%_)
             (_%$%g263478263491%_
              (lambda (_%$%g263479263488%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263479263488%_))))
             (_%$%g263477263609%_
              (lambda (_%$%g263479263494%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263479263494%_))
                    (let ((_%$%e263481263496%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263479263494%_))))
                      (let ((_%$%hd263482263499%_ (##car _%$%e263481263496%_))
                            (_%$%tl263483263501%_ (##cdr _%$%e263481263496%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263483263501%_))
                            (let ((_%$%e263484263504%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263483263501%_))))
                              (let ((_%$%hd263485263507%_
                                     (##car _%$%e263484263504%_))
                                    (_%$%tl263486263509%_
                                     (##cdr _%$%e263484263504%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl263486263509%_))
                                    (let ((_%$%binding263523263525%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-resolve-identifier
                                              _%$%hd263485263507%_))))
                                      (if _%$%binding263523263525%_
                                          (let ((_%binding263529%_
                                                 _%$%binding263523263525%_))
                                            (if (##structure-instance-of?
                                                 _%binding263529%_
                                                 'gx#runtime-binding::t)
                                                (let ((_%$e263532%_
                                                       (##unchecked-structure-ref
                                                        _%binding263529%_
                                                        '5
                                                        '#f
                                                        '#f)))
                                                  (if _%$e263532%_
                                                      _%$e263532%_
                                                      (let ((_%$%name263534263536%_
                                                             (let ()
                                                               (##fast-call
                                                                gxc#identifier-symbol
                                                                _%$%hd263485263507%_))))
                                                        (if _%$%name263534263536%_
                                                            (let* ((_%name263538%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%name263534263536%_)
                           (_%$%rhs263539263575%_
                            (let* ((_%h263549%_
                                    (##unchecked-structure-ref
                                     _%self263466%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key263552%_ _%name263538%_)
                                   (_%key263573%_
                                    (let ((_%owner263565%_ _%h263549%_)
                                          (_%candidate263567%_ _%key263552%_))
                                      _%candidate263567%_)))
                              (##fast-call
                               __hash-get
                               _%h263549%_
                               _%key263573%_))))
                      (if _%$%rhs263539263575%_
                          (let ((_%rhs263578%_ _%$%rhs263539263575%_))
                            (if (memq _%name263538%_
                                      (##unchecked-structure-ref
                                       _%self263466%_
                                       '2
                                       '#f
                                       '#f))
                                '#f
                                (let* ((_%stx263582%_ _%rhs263578%_)
                                       (_%sources263585%_
                                        (##unchecked-structure-ref
                                         _%self263466%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%seen263588%_
                                        (cons _%name263538%_
                                              (##unchecked-structure-ref
                                               _%self263466%_
                                               '2
                                               '#f
                                               '#f)))
                                       (_%lookup263591%_
                                        (##unchecked-structure-ref
                                         _%self263466%_
                                         '3
                                         '#f
                                         '#f))
                                       (_%results263594%_
                                        (##unchecked-structure-ref
                                         _%self263466%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%sources263598%_ _%sources263585%_))
                                  (gxc#__query-declared-type__%
                                   '#f
                                   _%sources263598%_
                                   _%seen263588%_
                                   _%lookup263591%_
                                   _%results263594%_
                                   _%stx263582%_))))
                          '#f))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263478263491%_
                                       _%$%g263479263494%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263478263491%_ _%$%g263479263494%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263478263491%_ _%$%g263479263494%_))))))
        (declare (not safe))
        (_%$%g263477263609%_ _%stx263457%_))))
  (define gxc#declared-value-ref%
    (lambda (_%self263434%_ _%stx263435%_)
      (let ((_%self263444%_ _%self263434%_))
        (gxc#__declared-value-ref% _%self263444%_ _%stx263435%_))))
  (define gxc#__declared-value-call%
    (lambda (_%self263264%_ _%stx263265%_)
      (let* ((_%self263274%_ _%self263264%_)
             (_%$e263286%_
              (##unchecked-structure-ref _%self263274%_ '4 '#f '#f)))
        (if _%$e263286%_
            (let ((_%results263289%_ _%$e263286%_))
              (if (let* ((_%h263299%_ _%results263289%_)
                         (_%key263302%_ _%stx263265%_))
                    (if (##structure-instance-of?
                         _%h263299%_
                         'Table::template::t)
                        (let ((_%key263323%_
                               (let ((_%owner263315%_ _%h263299%_)
                                     (_%candidate263317%_ _%key263302%_))
                                 ((let* ((_%obj263320%_ _%owner263315%_)
                                         (__method264187
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj263320%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method264187
                                        (let ()
                                          (declare (not safe))
                                          (__method264187 _%obj263320%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj263320%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate263317%_))))
                          (##fast-call __hash-key? _%h263299%_ _%key263323%_))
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
                             _%h263299%_))
                          '#!void)))
                  (let* ((_%h263330%_ _%results263289%_)
                         (_%key263333%_ _%stx263265%_))
                    (if (##structure-instance-of?
                         _%h263330%_
                         'Table::template::t)
                        (let ((_%key263354%_
                               (let ((_%owner263346%_ _%h263330%_)
                                     (_%candidate263348%_ _%key263333%_))
                                 ((let* ((_%obj263351%_ _%owner263346%_)
                                         (__method264190
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj263351%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method264190
                                        (let ()
                                          (declare (not safe))
                                          (__method264190 _%obj263351%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj263351%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate263348%_))))
                          (##fast-call __hash-get _%h263330%_ _%key263354%_))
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
                             _%h263330%_))
                          '#!void)))
                  (let ((_%type263370%_
                         (let* ((_%self263356%_ _%self263274%_)
                                (_%stx263359%_ _%stx263265%_)
                                (_%self263363%_ _%self263356%_))
                           (gxc#__query-declared-call-result
                            _%self263363%_
                            _%stx263359%_))))
                    (let* ((_%h263378%_ _%results263289%_)
                           (_%key263381%_ _%stx263265%_)
                           (_%value263384%_ _%type263370%_))
                      (if (##structure-instance-of?
                           _%h263378%_
                           'Table::template::t)
                          (let* ((_%key263406%_
                                  (let ((_%owner263398%_ _%h263378%_)
                                        (_%candidate263400%_ _%key263381%_))
                                    ((let* ((_%obj263403%_ _%owner263398%_)
                                            (__method264188
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj263403%_
                                                '|[:0:]#Table::check-argument-0|))))
                                       (if __method264188
                                           (let ()
                                             (declare (not safe))
                                             (__method264188 _%obj263403%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj263403%_
                                                      '|[:0:]#Table::check-argument-0|))
                                             '#!void)))
                                     _%candidate263400%_)))
                                 (_%value263416%_
                                  (let ((_%owner263408%_ _%h263378%_)
                                        (_%candidate263410%_ _%value263384%_))
                                    ((let* ((_%obj263413%_ _%owner263408%_)
                                            (__method264189
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj263413%_
                                                '|[:0:]#Table::check-argument-1|))))
                                       (if __method264189
                                           (let ()
                                             (declare (not safe))
                                             (__method264189 _%obj263413%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj263413%_
                                                      '|[:0:]#Table::check-argument-1|))
                                             '#!void)))
                                     _%candidate263410%_))))
                            (##fast-call
                             __hash-put!
                             _%h263378%_
                             _%key263406%_
                             _%value263416%_))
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
                               _%h263378%_))
                            '#!void)))
                    _%type263370%_)))
            (let* ((_%self263419%_ _%self263274%_)
                   (_%stx263422%_ _%stx263265%_)
                   (_%self263426%_ _%self263419%_))
              (gxc#__query-declared-call-result
               _%self263426%_
               _%stx263422%_))))))
  (define gxc#declared-value-call%
    (lambda (_%self263242%_ _%stx263243%_)
      (let ((_%self263252%_ _%self263242%_))
        (gxc#__declared-value-call% _%self263252%_ _%stx263243%_))))
  (define gxc#__query-declared-call-result
    (lambda (_%self262991%_ _%stx262992%_)
      (let* ((_%self263001%_ _%self262991%_)
             (_%__stx264070264071%_ _%stx262992%_)
             (_%$%g263014263043%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx264070264071%_)))))
        (let ((_%__kont264072264073%_
               (lambda (_%$%g263016263109%_ _%$%g263017263110%_)
                 (if (let ()
                       (##fast-call gxc#mutable-binding? _%$%g263017263110%_))
                     '#f
                     (let ((_%$e263144%_
                            (let ((_%$%guard263131263140%_
                                   ((##unchecked-structure-ref
                                     _%self263001%_
                                     '3
                                     '#f
                                     '#f)
                                    _%stx262992%_
                                    _%$%g263017263110%_
                                    (let ((__tmp264255
                                           (lambda (_%$%g263132263135%_
                                                    _%$%g263133263137%_)
                                             (cons _%$%g263132263135%_
                                                   _%$%g263133263137%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp264255
                                       '()
                                       _%$%g263016263109%_))
                                    (##unchecked-structure-ref
                                     _%self263001%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self263001%_
                                     '2
                                     '#f
                                     '#f))))
                              (if _%$%guard263131263140%_
                                  (let ((_%guard263142%_
                                         _%$%guard263131263140%_))
                                    (if (car _%guard263142%_)
                                        '#f
                                        (cadr _%guard263142%_)))
                                  '#f))))
                       (if _%$e263144%_
                           _%$e263144%_
                           (let ((_%$%proc263146263148%_
                                  (let ((__tmp264256
                                         (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g263017263110%_
                                                     '()))))
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self263001%_
                                     __tmp264256))))
                             (if _%$%proc263146263148%_
                                 (let* ((_%proc263150%_ _%$%proc263146263148%_)
                                        (_%$%result263151263153%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%proc263150%_
                                            ':declared-call-result))))
                                   (if _%$%result263151263153%_
                                       (let ((_%result263155%_
                                              _%$%result263151263153%_))
                                         (letrec ((_%operand263158%_
                                                   (lambda (_%arg263171%_)
                                                     (let* ((_%__stx264044264045%_
                                                             _%arg263171%_)
                                                            (_%$%g263174263187%_
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%__stx264044264045%_)))))
               (let ((_%__kont264046264047%_
                      (lambda (_%$%g263176263215%_) _%$%g263176263215%_))
                     (_%__kont264048264049%_ (lambda () _%arg263171%_)))
                 (let ((_%__match264067264068%_
                        (lambda (_%$%e263177263199%_
                                 _%$%hd263178263202%_
                                 _%$%tl263179263204%_
                                 _%$%e263180263207%_
                                 _%$%hd263181263210%_
                                 _%$%tl263182263212%_)
                          (let ((_%$%g263176263215%_ _%$%hd263181263210%_))
                            (if (keyword?
                                 (let ()
                                   (##fast-call gx#stx-e _%$%g263176263215%_)))
                                (_%__kont264046264047%_ _%$%g263176263215%_)
                                (_%__kont264048264049%_))))))
                   (if (let ()
                         (##fast-call gx#stx-pair? _%__stx264044264045%_))
                       (let ((_%$%e263177263199%_
                              (let ()
                                (##fast-call gx#stx-e _%__stx264044264045%_))))
                         (let ((_%$%tl263179263204%_
                                (##cdr _%$%e263177263199%_))
                               (_%$%hd263178263202%_
                                (##car _%$%e263177263199%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd263178263202%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#quote
                                      _%$%hd263178263202%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl263179263204%_))
                                       (let ((_%$%e263180263207%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl263179263204%_))))
                                         (let ((_%$%tl263182263212%_
                                                (##cdr _%$%e263180263207%_))
                                               (_%$%hd263181263210%_
                                                (##car _%$%e263180263207%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl263182263212%_))
                                               (_%__match264067264068%_
                                                _%$%e263177263199%_
                                                _%$%hd263178263202%_
                                                _%$%tl263179263204%_
                                                _%$%e263180263207%_
                                                _%$%hd263181263210%_
                                                _%$%tl263182263212%_)
                                               (_%__kont264048264049%_))))
                                       (_%__kont264048264049%_))
                                   (_%__kont264048264049%_))
                               (_%__kont264048264049%_))))
                       (_%__kont264048264049%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ((__tmp264258
                                                  (map _%operand263158%_
                                                       (let ((__tmp264259
                                                              (lambda (_%$%g263159263162%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g263160263164%_)
                        (cons _%$%g263159263162%_ _%$%g263160263164%_))))
                 (##fast-call foldr__0 __tmp264259 '() _%$%g263016263109%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp264257
                                                  (lambda (_%$%g263166263168%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self263001%_
                                                       _%$%g263166263168%_)))))
                                             (declare (not safe))
                                             (_%result263155%_
                                              _%proc263150%_
                                              _%stx262992%_
                                              __tmp264258
                                              __tmp264257))))
                                       '#f))
                                 '#f)))))))
              (_%__kont264076264077%_ (lambda () '#f)))
          (let ((_%__match264115264116%_
                 (lambda (_%$%e263018263055%_
                          _%$%hd263019263058%_
                          _%$%tl263020263060%_
                          _%$%e263021263063%_
                          _%$%hd263022263066%_
                          _%$%tl263023263068%_
                          _%$%e263024263071%_
                          _%$%hd263025263074%_
                          _%$%tl263026263076%_
                          _%$%e263027263079%_
                          _%$%hd263028263082%_
                          _%$%tl263029263084%_
                          _%__splice264074264075%_
                          _%$%target263030263087%_
                          _%$%tl263032263089%_)
                   (letrec ((_%$%loop263033263092%_
                             (lambda (_%$%hd263031263095%_
                                      _%$%args263037263097%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd263031263095%_))
                                   (let ((_%$%e263034263099%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd263031263095%_))))
                                     (let ((_%$%lp-tl263036263104%_
                                            (##cdr _%$%e263034263099%_))
                                           (_%$%lp-hd263035263102%_
                                            (##car _%$%e263034263099%_)))
                                       (let ((__tmp264260
                                              (cons _%$%lp-hd263035263102%_
                                                    _%$%args263037263097%_)))
                                         (declare (not safe))
                                         (_%$%loop263033263092%_
                                          _%$%lp-tl263036263104%_
                                          __tmp264260))))
                                   (let ((_%$%args263038263107%_
                                          (reverse _%$%args263037263097%_)))
                                     (_%__kont264072264073%_
                                      _%$%args263038263107%_
                                      _%$%hd263028263082%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop263033263092%_
                        _%$%target263030263087%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx264070264071%_))
                (let ((_%$%e263018263055%_
                       (let () (##fast-call gx#stx-e _%__stx264070264071%_))))
                  (let ((_%$%tl263020263060%_ (##cdr _%$%e263018263055%_))
                        (_%$%hd263019263058%_ (##car _%$%e263018263055%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl263020263060%_))
                        (let ((_%$%e263021263063%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl263020263060%_))))
                          (let ((_%$%tl263023263068%_
                                 (##cdr _%$%e263021263063%_))
                                (_%$%hd263022263066%_
                                 (##car _%$%e263021263063%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd263022263066%_))
                                (let ((_%$%e263024263071%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd263022263066%_))))
                                  (let ((_%$%tl263026263076%_
                                         (##cdr _%$%e263024263071%_))
                                        (_%$%hd263025263074%_
                                         (##car _%$%e263024263071%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd263025263074%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd263025263074%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl263026263076%_))
                                                (let ((_%$%e263027263079%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl263026263076%_))))
                                                  (let ((_%$%tl263029263084%_
                                                         (##cdr _%$%e263027263079%_))
                                                        (_%$%hd263028263082%_
                                                         (##car _%$%e263027263079%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl263029263084%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair/null?
                                                               _%$%tl263023263068%_))
                                                            (let ((_%__splice264074264075%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              gx#syntax-split-splice->vector
                              _%$%tl263023263068%_
                              '0))))
                      (let ((_%$%tl263032263089%_
                             (##vector-ref _%__splice264074264075%_ '1))
                            (_%$%target263030263087%_
                             (##vector-ref _%__splice264074264075%_ '0)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl263032263089%_))
                            (_%__match264115264116%_
                             _%$%e263018263055%_
                             _%$%hd263019263058%_
                             _%$%tl263020263060%_
                             _%$%e263021263063%_
                             _%$%hd263022263066%_
                             _%$%tl263023263068%_
                             _%$%e263024263071%_
                             _%$%hd263025263074%_
                             _%$%tl263026263076%_
                             _%$%e263027263079%_
                             _%$%hd263028263082%_
                             _%$%tl263029263084%_
                             _%__splice264074264075%_
                             _%$%target263030263087%_
                             _%$%tl263032263089%_)
                            (_%__kont264076264077%_))))
                    (_%__kont264076264077%_))
                (_%__kont264076264077%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont264076264077%_))
                                            (_%__kont264076264077%_))
                                        (_%__kont264076264077%_))))
                                (_%__kont264076264077%_))))
                        (_%__kont264076264077%_))))
                (_%__kont264076264077%_)))))))
  (define gxc#query-declared-call-result
    (lambda (_%self262969%_ _%stx262970%_)
      (let ((_%self262979%_ _%self262969%_))
        (gxc#__query-declared-call-result _%self262979%_ _%stx262970%_))))
  (define gxc#declared-value-annotation%
    (lambda (_%self262820%_ _%stx262821%_)
      (let* ((_%__stx264118264119%_ _%stx262821%_)
             (_%$%g262824262857%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx264118264119%_)))))
        (let ((_%__kont264120264121%_
               (lambda (_%$%g262826262945%_ _%$%g262827262946%_)
                 (let ((_%meta262964%_
                        (let () (##fast-call gx#stx-e _%$%g262827262946%_))))
                   (if (let () (##fast-call object? _%meta262964%_))
                       (if (let ()
                             (##fast-call method-ref _%meta262964%_ ':type))
                           _%meta262964%_
                           '#f)
                       '#f))))
              (_%__kont264122264123%_
               (lambda (_%$%g262843262886%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self262820%_
                    _%$%g262843262886%_)))))
          (let ((_%__match264173264174%_
                 (lambda (_%$%e262844262862%_
                          _%$%hd262845262865%_
                          _%$%tl262846262867%_
                          _%$%e262847262870%_
                          _%$%hd262848262873%_
                          _%$%tl262849262875%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl262849262875%_))
                       (let ((_%$%e262850262878%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl262849262875%_))))
                         (let ((_%$%tl262852262883%_
                                (##cdr _%$%e262850262878%_))
                               (_%$%hd262851262881%_
                                (##car _%$%e262850262878%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl262852262883%_))
                               (_%__kont264122264123%_ _%$%hd262851262881%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g262824262857%_)))))
                       (let () (declare (not safe)) (_%$%g262824262857%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx264118264119%_))
                (let ((_%$%e262828262905%_
                       (let () (##fast-call gx#stx-e _%__stx264118264119%_))))
                  (let ((_%$%tl262830262910%_ (##cdr _%$%e262828262905%_))
                        (_%$%hd262829262908%_ (##car _%$%e262828262905%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl262830262910%_))
                        (let ((_%$%e262831262913%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl262830262910%_))))
                          (let ((_%$%tl262833262918%_
                                 (##cdr _%$%e262831262913%_))
                                (_%$%hd262832262916%_
                                 (##car _%$%e262831262913%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd262832262916%_))
                                (let ((_%$%e262834262921%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd262832262916%_))))
                                  (let ((_%$%tl262836262926%_
                                         (##cdr _%$%e262834262921%_))
                                        (_%$%hd262835262924%_
                                         (##car _%$%e262834262921%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd262835262924%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd262835262924%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl262836262926%_))
                                                (let ((_%$%e262837262929%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl262836262926%_))))
                                                  (let ((_%$%tl262839262934%_
                                                         (##cdr _%$%e262837262929%_))
                                                        (_%$%hd262838262932%_
                                                         (##car _%$%e262837262929%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl262839262934%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl262833262918%_))
                                                            (let ((_%$%e262840262937%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl262833262918%_))))
                      (let ((_%$%tl262842262942%_ (##cdr _%$%e262840262937%_))
                            (_%$%hd262841262940%_ (##car _%$%e262840262937%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl262842262942%_))
                            (_%__kont264120264121%_
                             _%$%hd262841262940%_
                             _%$%hd262838262932%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g262824262857%_)))))
                    (let () (declare (not safe)) (_%$%g262824262857%_)))
                (_%__match264173264174%_
                 _%$%e262828262905%_
                 _%$%hd262829262908%_
                 _%$%tl262830262910%_
                 _%$%e262831262913%_
                 _%$%hd262832262916%_
                 _%$%tl262833262918%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match264173264174%_
                                                 _%$%e262828262905%_
                                                 _%$%hd262829262908%_
                                                 _%$%tl262830262910%_
                                                 _%$%e262831262913%_
                                                 _%$%hd262832262916%_
                                                 _%$%tl262833262918%_))
                                            (_%__match264173264174%_
                                             _%$%e262828262905%_
                                             _%$%hd262829262908%_
                                             _%$%tl262830262910%_
                                             _%$%e262831262913%_
                                             _%$%hd262832262916%_
                                             _%$%tl262833262918%_))
                                        (_%__match264173264174%_
                                         _%$%e262828262905%_
                                         _%$%hd262829262908%_
                                         _%$%tl262830262910%_
                                         _%$%e262831262913%_
                                         _%$%hd262832262916%_
                                         _%$%tl262833262918%_))))
                                (_%__match264173264174%_
                                 _%$%e262828262905%_
                                 _%$%hd262829262908%_
                                 _%$%tl262830262910%_
                                 _%$%e262831262913%_
                                 _%$%hd262832262916%_
                                 _%$%tl262833262918%_))))
                        (let () (declare (not safe)) (_%$%g262824262857%_)))))
                (let () (declare (not safe)) (_%$%g262824262857%_))))))))
  (define gxc#component-guard
    (lambda (_%contract262809%_
             _%meta262810%_
             _%receiver262811%_
             _%field262812%_
             _%value262813%_)
      (let ((_%$%guard262814262816%_
             (_%contract262809%_ _%meta262810%_ _%field262812%_)))
        (if _%$%guard262814262816%_
            (let ((_%guard262818%_ _%$%guard262814262816%_))
              (cons (if (pair? _%value262813%_)
                        (cons (##car _%value262813%_)
                              (cons _%receiver262811%_
                                    (cons _%meta262810%_ '())))
                        '#f)
                    _%guard262818%_))
            '#f))))
  (define gxc#::component-guards::t
    (let ((__tmp264261 (list gxc#::basic-xform::t)))
      (##fast-call
       make-class-type
       'gxc#::component-guards::t
       '::component-guards
       __tmp264261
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
    (lambda (_%@@keywords262770%_ _%$%guards262767262771%_)
      (let* ((_%guards262774%_
              (if (eq? _%$%guards262767262771%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards262767262771%_))
             (_%guards262784%_ _%guards262774%_))
        (##structure gxc#::component-guards::t _%guards262784%_))))
  (define gxc#__make-::component-guards__@
    (letrec ((_g264263_
              (lambda (_g264264_
                       #!optional
                       (_g264266_ '#!missing-argument)
                       #!rest
                       _g264265_)
                (if (##vector? _g264264_)
                    (let _g264267_ ((_g264269_ _g264266_) (_g264270_ #f))
                      (cond ((##not (##pair? _g264269_))
                             (##apply gxc#__make-::component-guards__%
                                      #f
                                      absent-value
                                      _g264266_))
                            ((##keyword? (##car _g264269_))
                             (let _g264268_ ((_g264269_ _g264269_)
                                             (_g264262_ absent-value))
                               (if (##pair? _g264269_)
                                   (let ((_g264271_ (##car _g264269_))
                                         (_g264272_ (##cdr _g264269_)))
                                     (cond ((##not (##pair? _g264272_))
                                            (##apply keyword-dispatch
                                                     _g264264_
                                                     _g264263_
                                                     _g264266_))
                                           ((and (##eq? _g264271_ 'guards:)
                                                 (##eq? _g264262_
                                                        absent-value))
                                            (_g264268_
                                             (##cdr _g264272_)
                                             (##car _g264272_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264264_
                                                     _g264263_
                                                     _g264266_))))
                                   (if _g264270_
                                       (begin
                                         (##set-cdr! _g264270_ '())
                                         (##apply gxc#__make-::component-guards__%
                                                  #f
                                                  _g264262_
                                                  _g264266_))
                                       (gxc#__make-::component-guards__%
                                        #f
                                        _g264262_)))))
                            ((or (##eq? (##car _g264269_) '#!key)
                                 (##eq? (##car _g264269_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264264_
                                      _g264263_
                                      _g264266_))
                            (else (_g264267_ (##cdr _g264269_) _g264269_))))
                    (##apply gxc#__make-::component-guards__%
                             _g264264_
                             (symbolic-table-ref
                              _g264264_
                              'guards:
                              absent-value)
                             (if (##eq? _g264266_ '#!missing-argument)
                                 _g264265_
                                 (##cons _g264266_ _g264265_)))))))
      _g264263_))
  (define gxc#__make-::component-guards
    (lambda _%$%args262768262806%_
      (gxc#__make-::component-guards__@ '#(guards:) _%$%args262768262806%_)))
  (define gxc#make-::component-guards__%
    (lambda (_%@@keywords262727%_ _%$%guards262724262728%_)
      (let* ((_%guards262731%_
              (if (eq? _%$%guards262724262728%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards262724262728%_))
             (_%guards262741%_
              (let ((_g264192_ _%guards262731%_))
                (if (##structure-direct-instance-of? _g264192_ 'HashTable::t)
                    _g264192_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264192_))))))
        (gxc#__make-::component-guards__% '#f _%guards262741%_))))
  (define gxc#make-::component-guards__@
    (letrec ((_g264274_
              (lambda (_g264275_
                       #!optional
                       (_g264277_ '#!missing-argument)
                       #!rest
                       _g264276_)
                (if (##vector? _g264275_)
                    (let _g264278_ ((_g264280_ _g264277_) (_g264281_ #f))
                      (cond ((##not (##pair? _g264280_))
                             (##apply gxc#make-::component-guards__%
                                      #f
                                      absent-value
                                      _g264277_))
                            ((##keyword? (##car _g264280_))
                             (let _g264279_ ((_g264280_ _g264280_)
                                             (_g264273_ absent-value))
                               (if (##pair? _g264280_)
                                   (let ((_g264282_ (##car _g264280_))
                                         (_g264283_ (##cdr _g264280_)))
                                     (cond ((##not (##pair? _g264283_))
                                            (##apply keyword-dispatch
                                                     _g264275_
                                                     _g264274_
                                                     _g264277_))
                                           ((and (##eq? _g264282_ 'guards:)
                                                 (##eq? _g264273_
                                                        absent-value))
                                            (_g264279_
                                             (##cdr _g264283_)
                                             (##car _g264283_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264275_
                                                     _g264274_
                                                     _g264277_))))
                                   (if _g264281_
                                       (begin
                                         (##set-cdr! _g264281_ '())
                                         (##apply gxc#make-::component-guards__%
                                                  #f
                                                  _g264273_
                                                  _g264277_))
                                       (gxc#make-::component-guards__%
                                        #f
                                        _g264273_)))))
                            ((or (##eq? (##car _g264280_) '#!key)
                                 (##eq? (##car _g264280_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264275_
                                      _g264274_
                                      _g264277_))
                            (else (_g264278_ (##cdr _g264280_) _g264280_))))
                    (##apply gxc#make-::component-guards__%
                             _g264275_
                             (symbolic-table-ref
                              _g264275_
                              'guards:
                              absent-value)
                             (if (##eq? _g264277_ '#!missing-argument)
                                 _g264276_
                                 (##cons _g264277_ _g264276_)))))))
      _g264274_))
  (define gxc#make-::component-guards
    (lambda _%$%args262725262763%_
      (gxc#make-::component-guards__@ '#(guards:) _%$%args262725262763%_)))
  (define gxc#__::component-guards-guards-set!
    (lambda (_%$obj262698%_ _%guards262699%_)
      (let* ((_%$obj262708%_ _%$obj262698%_)
             (_%guards262713%_ _%guards262699%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj262708%_
         'guards
         _%guards262713%_))))
  (define gxc#::component-guards-guards-set!
    (lambda (_%$obj262668%_ _%guards262670%_)
      (let* ((_%$obj262683%_
              (let ((_%val262680%_ _%$obj262668%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::component-guards::t
                       _%val262680%_))
                    _%val262680%_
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
                         _%val262680%_))
                      '#!void))))
             (_%guards262688%_
              (let ((_g264193_ _%guards262670%_))
                (if (##structure-direct-instance-of? _g264193_ 'HashTable::t)
                    _g264193_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264193_))))))
        (gxc#__::component-guards-guards-set!
         _%$obj262683%_
         _%guards262688%_))))
  (define gxc#::component-guards-bind-methods!
    (let ((__tmp264284
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::component-guards::t
                '%#call
                gxc#guard-component-call%))
             (let () (##fast-call __seal-class! gxc#::component-guards::t)))))
      (##fast-call make-atomic-promise __tmp264284)))
  (define gxc#__apply-component-guards__%
    (lambda (_%@@keywords262612%_ _%$%guards262609262613%_ _%stx262614%_)
      (let* ((_%guards262616%_
              (if (eq? _%$%guards262609262613%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards262609262613%_))
             (_%guards262626%_ _%guards262616%_))
        (force gxc#::component-guards-bind-methods!)
        (let* ((_%self262649%_
                (let* ((_%guards262638%_ _%guards262626%_)
                       (_%guards262642%_ _%guards262638%_))
                  (gxc#__make-::component-guards__% '#f _%guards262642%_)))
               (__tmp264285
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self262649%_
                     _%stx262614%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp264285
           gxc#current-compile-method
           _%self262649%_)))))
  (define gxc#__apply-component-guards__@
    (letrec ((_g264287_
              (lambda (_g264288_
                       #!optional
                       (_g264290_ '#!missing-argument)
                       #!rest
                       _g264289_)
                (if (##vector? _g264288_)
                    (let _g264291_ ((_g264293_ _g264290_) (_g264294_ #f))
                      (cond ((##not (##pair? _g264293_))
                             (##apply gxc#__apply-component-guards__%
                                      #f
                                      absent-value
                                      _g264290_))
                            ((##keyword? (##car _g264293_))
                             (let _g264292_ ((_g264293_ _g264293_)
                                             (_g264286_ absent-value))
                               (if (##pair? _g264293_)
                                   (let ((_g264295_ (##car _g264293_))
                                         (_g264296_ (##cdr _g264293_)))
                                     (cond ((##not (##pair? _g264296_))
                                            (##apply keyword-dispatch
                                                     _g264288_
                                                     _g264287_
                                                     _g264290_))
                                           ((and (##eq? _g264295_ 'guards:)
                                                 (##eq? _g264286_
                                                        absent-value))
                                            (_g264292_
                                             (##cdr _g264296_)
                                             (##car _g264296_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264288_
                                                     _g264287_
                                                     _g264290_))))
                                   (if _g264294_
                                       (begin
                                         (##set-cdr! _g264294_ '())
                                         (##apply gxc#__apply-component-guards__%
                                                  #f
                                                  _g264286_
                                                  _g264290_))
                                       (gxc#__apply-component-guards__%
                                        #f
                                        _g264286_)))))
                            ((or (##eq? (##car _g264293_) '#!key)
                                 (##eq? (##car _g264293_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264288_
                                      _g264287_
                                      _g264290_))
                            (else (_g264291_ (##cdr _g264293_) _g264293_))))
                    (##apply gxc#__apply-component-guards__%
                             _g264288_
                             (symbolic-table-ref
                              _g264288_
                              'guards:
                              absent-value)
                             (if (##eq? _g264290_ '#!missing-argument)
                                 _g264289_
                                 (##cons _g264290_ _g264289_)))))))
      _g264287_))
  (define gxc#__apply-component-guards
    (lambda _%$%args262610262664%_
      (gxc#__apply-component-guards__@ '#(guards:) _%$%args262610262664%_)))
  (define gxc#apply-component-guards__%
    (lambda (_%@@keywords262568%_ _%$%guards262565262569%_ _%stx262570%_)
      (let* ((_%guards262573%_
              (if (eq? _%$%guards262565262569%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards262565262569%_))
             (_%guards262583%_
              (let ((_g264194_ _%guards262573%_))
                (if (##structure-direct-instance-of? _g264194_ 'HashTable::t)
                    _g264194_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g264194_))))))
        (gxc#__apply-component-guards__% '#f _%guards262583%_ _%stx262570%_))))
  (define gxc#apply-component-guards__@
    (letrec ((_g264298_
              (lambda (_g264299_
                       #!optional
                       (_g264301_ '#!missing-argument)
                       #!rest
                       _g264300_)
                (if (##vector? _g264299_)
                    (let _g264302_ ((_g264304_ _g264301_) (_g264305_ #f))
                      (cond ((##not (##pair? _g264304_))
                             (##apply gxc#apply-component-guards__%
                                      #f
                                      absent-value
                                      _g264301_))
                            ((##keyword? (##car _g264304_))
                             (let _g264303_ ((_g264304_ _g264304_)
                                             (_g264297_ absent-value))
                               (if (##pair? _g264304_)
                                   (let ((_g264306_ (##car _g264304_))
                                         (_g264307_ (##cdr _g264304_)))
                                     (cond ((##not (##pair? _g264307_))
                                            (##apply keyword-dispatch
                                                     _g264299_
                                                     _g264298_
                                                     _g264301_))
                                           ((and (##eq? _g264306_ 'guards:)
                                                 (##eq? _g264297_
                                                        absent-value))
                                            (_g264303_
                                             (##cdr _g264307_)
                                             (##car _g264307_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g264299_
                                                     _g264298_
                                                     _g264301_))))
                                   (if _g264305_
                                       (begin
                                         (##set-cdr! _g264305_ '())
                                         (##apply gxc#apply-component-guards__%
                                                  #f
                                                  _g264297_
                                                  _g264301_))
                                       (gxc#apply-component-guards__%
                                        #f
                                        _g264297_)))))
                            ((or (##eq? (##car _g264304_) '#!key)
                                 (##eq? (##car _g264304_) '#!rest))
                             (##apply keyword-dispatch
                                      _g264299_
                                      _g264298_
                                      _g264301_))
                            (else (_g264302_ (##cdr _g264304_) _g264304_))))
                    (##apply gxc#apply-component-guards__%
                             _g264299_
                             (symbolic-table-ref
                              _g264299_
                              'guards:
                              absent-value)
                             (if (##eq? _g264301_ '#!missing-argument)
                                 _g264300_
                                 (##cons _g264301_ _g264300_)))))))
      _g264298_))
  (define gxc#apply-component-guards
    (lambda _%$%args262566262605%_
      (gxc#apply-component-guards__@ '#(guards:) _%$%args262566262605%_)))
  (define gxc#apply-value-check
    (lambda (_%expand-check262483%_ _%expr262484%_)
      (let* ((_%$%g262486262506%_
              (lambda (_%$%g262487262503%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g262487262503%_))))
             (_%$%g262485262561%_
              (lambda (_%$%g262487262509%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g262487262509%_))
                    (let ((_%$%e262490262511%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g262487262509%_))))
                      (let ((_%$%hd262491262514%_ (##car _%$%e262490262511%_))
                            (_%$%tl262492262516%_ (##cdr _%$%e262490262511%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd262491262514%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd262491262514%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl262492262516%_))
                                    (let ((_%$%e262493262519%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl262492262516%_))))
                                      (let ((_%$%hd262494262522%_
                                             (##car _%$%e262493262519%_))
                                            (_%$%tl262495262524%_
                                             (##cdr _%$%e262493262519%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd262494262522%_))
                                            (let ((_%$%e262496262527%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd262494262522%_))))
                                              (let ((_%$%hd262497262530%_
                                                     (##car _%$%e262496262527%_))
                                                    (_%$%tl262498262532%_
                                                     (##cdr _%$%e262496262527%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl262498262532%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl262495262524%_))
                                                        (let ((_%$%e262499262535%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl262495262524%_))))
                  (let ((_%$%hd262500262538%_ (##car _%$%e262499262535%_))
                        (_%$%tl262501262540%_ (##cdr _%$%e262499262535%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl262501262540%_))
                        (cons '%#let-values
                              (cons (cons (cons (cons _%$%hd262497262530%_ '())
                                                (cons _%expr262484%_ '()))
                                          '())
                                    (cons _%$%hd262500262538%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g262486262506%_ _%$%g262487262509%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g262486262506%_ _%$%g262487262509%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g262486262506%_
                                                       _%$%g262487262509%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g262486262506%_
                                               _%$%g262487262509%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g262486262506%_
                                       _%$%g262487262509%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g262486262506%_ _%$%g262487262509%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g262486262506%_ _%$%g262487262509%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g262486262506%_ _%$%g262487262509%_)))))
             (__tmp264308 (_%expand-check262483%_)))
        (declare (not safe))
        (_%$%g262485262561%_ __tmp264308))))
  (define gxc#__guard-component-call%
    (lambda (_%self262215%_ _%stx262216%_)
      (let* ((_%self262225%_ _%self262215%_)
             (_%$e262269%_
              (let* ((_%h262243%_
                      (let ()
                        (##fast-call
                         unchecked-slot-ref
                         _%self262225%_
                         'guards)))
                     (_%key262246%_ _%stx262216%_)
                     (_%key262267%_
                      (let ((_%owner262259%_ _%h262243%_)
                            (_%candidate262261%_ _%key262246%_))
                        _%candidate262261%_)))
                (##fast-call __hash-get _%h262243%_ _%key262267%_))))
        (if _%$e262269%_
            (let* ((_%guard262273%_ _%$e262269%_)
                   (_%$%guard262275262284%_ _%guard262273%_)
                   (_%$%E262277262287%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%guard262275262284%_
                               '([store meta . expand-check])))
                      '#!void))
                   (_%$%K262278262463%_
                    (lambda (_%expand-check262290%_
                             _%meta262291%_
                             _%store262292%_)
                      (letrec ((_%check262294%_
                                (lambda (_%expr262461%_)
                                  (gxc#apply-value-check
                                   _%expand-check262290%_
                                   _%expr262461%_))))
                        (let* ((_%$%g262296262319%_
                                (lambda (_%$%g262297262316%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g262297262316%_))))
                               (_%$%g262295262458%_
                                (lambda (_%$%g262297262322%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%g262297262322%_))
                                      (let ((_%$%e262300262324%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%g262297262322%_))))
                                        (let ((_%$%hd262301262327%_
                                               (##car _%$%e262300262324%_))
                                              (_%$%tl262302262329%_
                                               (##cdr _%$%e262300262324%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl262302262329%_))
                                              (let ((_%$%e262303262332%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl262302262329%_))))
                                                (let ((_%$%hd262304262335%_
                                                       (##car _%$%e262303262332%_))
                                                      (_%$%tl262305262337%_
                                                       (##cdr _%$%e262303262332%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair/null?
                                                         _%$%tl262305262337%_))
                                                      (let ((_g264309_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-split-splice
                                                                _%$%tl262305262337%_
                                                                '0))))
                                                        (begin
                                                          #!void
                                                          (let ((_%$%target262306262340%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##values-ref _g264309_ 0))
                        (_%$%tl262308262342%_ (##values-ref _g264309_ 1)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl262308262342%_))
                        (letrec ((_%$%loop262309262345%_
                                  (lambda (_%$%hd262307262348%_
                                           _%$%arg262313262350%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd262307262348%_))
                                        (let ((_%$%e262310262352%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd262307262348%_))))
                                          (let ((_%$%lp-hd262311262355%_
                                                 (##car _%$%e262310262352%_))
                                                (_%$%lp-tl262312262357%_
                                                 (##cdr _%$%e262310262352%_)))
                                            (let ((__tmp264310
                                                   (cons _%$%lp-hd262311262355%_
                                                         _%$%arg262313262350%_)))
                                              (declare (not safe))
                                              (_%$%loop262309262345%_
                                               _%$%lp-tl262312262357%_
                                               __tmp264310))))
                                        (let* ((_%$%arg262314262360%_
                                                (reverse _%$%arg262313262350%_))
                                               (_%args262394%_
                                                (map (lambda (_%$%g262382262384%_)
                                                       (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%self262225%_
                                                          _%$%g262382262384%_)))
                                                     (let ((__tmp264311
                                                            (lambda (_%$%g262386262389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g262387262391%_)
                      (cons _%$%g262386262389%_ _%$%g262387262391%_))))
               (##fast-call foldr__0 __tmp264311 '() _%$%arg262314262360%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp264312
                                                (if _%store262292%_
                                                    (let* ((_%$%store262395262406%_
                                                            _%store262292%_)
                                                           (_%$%E262397262409%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (error '"No clause matching"
                               _%$%store262395262406%_
                               '([value receiver owner])))
                      '#!void))
                   (_%$%K262398262434%_
                    (lambda (_%owner262412%_
                             _%receiver262413%_
                             _%value262414%_)
                      (let* ((_%ids262418%_
                              (map (lambda (_%_262416%_)
                                     (let ()
                                       (##fast-call
                                        gxc#generate-runtime-temporary__0)))
                                   _%args262394%_))
                             (_%refs262422%_
                              (map (lambda (_%id262420%_)
                                     (cons '%#ref (cons _%id262420%_ '())))
                                   _%ids262418%_))
                             (_%indices262424%_
                              (##iota (length _%args262394%_))))
                        (cons '%#begin-annotation
                              (cons (cons '@component-write
                                          (cons _%receiver262413%_
                                                (cons _%owner262412%_ '())))
                                    (cons (cons '%#let-values
                                                (cons (map (lambda (_%id262427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg262428%_
                            _%i262429%_)
                     (cons (cons _%id262427%_ '())
                           (cons (if (= _%i262429%_ _%value262414%_)
                                     (cons '%#begin-annotation
                                           (cons (cons '@checked-cast
                                                       (cons _%meta262291%_
                                                             '()))
                                                 (cons _%arg262428%_ '())))
                                     _%arg262428%_)
                                 '())))
                   _%ids262418%_
                   _%args262394%_
                   _%indices262424%_)
              (cons (cons '%#call
                          (cons _%$%hd262304262335%_
                                (map (lambda (_%ref262431%_ _%i262432%_)
                                       (if (= _%i262432%_ _%value262414%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%check262294%_ _%ref262431%_))
                                           _%ref262431%_))
                                     _%refs262422%_
                                     _%indices262424%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))))
              (if (pair? _%$%store262395262406%_)
                  (let ((_%$%hd262399262437%_ (##car _%$%store262395262406%_))
                        (_%$%tl262400262439%_ (##cdr _%$%store262395262406%_)))
                    (let ((_%value262442%_ _%$%hd262399262437%_))
                      (if (pair? _%$%tl262400262439%_)
                          (let ((_%$%hd262401262444%_
                                 (##car _%$%tl262400262439%_))
                                (_%$%tl262402262446%_
                                 (##cdr _%$%tl262400262439%_)))
                            (let ((_%receiver262449%_ _%$%hd262401262444%_))
                              (if (pair? _%$%tl262402262446%_)
                                  (let ((_%$%hd262403262451%_
                                         (##car _%$%tl262402262446%_))
                                        (_%$%tl262404262453%_
                                         (##cdr _%$%tl262402262446%_)))
                                    (let ((_%owner262456%_
                                           _%$%hd262403262451%_))
                                      (if (null? _%$%tl262404262453%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K262398262434%_
                                             _%owner262456%_
                                             _%receiver262449%_
                                             _%value262442%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E262397262409%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E262397262409%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E262397262409%_)))))
                  (let () (declare (not safe)) (_%$%E262397262409%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons '%#begin-annotation
                                                          (cons (cons '@component-read
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%meta262291%_ '()))
                        (cons (let ((__tmp264313
                                     (cons '%#call
                                           (cons _%$%hd262304262335%_
                                                 _%args262394%_))))
                                (declare (not safe))
                                (_%check262294%_ __tmp264313))
                              '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp264312
                                           _%stx262216%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop262309262345%_
                             _%$%target262306262340%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g262296262319%_ _%$%g262297262322%_))))))
              (let ()
                (declare (not safe))
                (_%$%g262296262319%_ _%$%g262297262322%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g262296262319%_
                                                 _%$%g262297262322%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g262296262319%_
                                         _%$%g262297262322%_))))))
                          (declare (not safe))
                          (_%$%g262295262458%_ _%stx262216%_))))))
              (if (pair? _%$%guard262275262284%_)
                  (let ((_%$%hd262279262466%_ (##car _%$%guard262275262284%_))
                        (_%$%tl262280262468%_ (##cdr _%$%guard262275262284%_)))
                    (let ((_%store262471%_ _%$%hd262279262466%_))
                      (if (pair? _%$%tl262280262468%_)
                          (let ((_%$%hd262281262473%_
                                 (##car _%$%tl262280262468%_))
                                (_%$%tl262282262475%_
                                 (##cdr _%$%tl262280262468%_)))
                            (let* ((_%meta262478%_ _%$%hd262281262473%_)
                                   (_%expand-check262480%_
                                    _%$%tl262282262475%_))
                              (declare (not safe))
                              (_%$%K262278262463%_
                               _%expand-check262480%_
                               _%meta262478%_
                               _%store262471%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E262277262287%_)))))
                  (let () (declare (not safe)) (_%$%E262277262287%_))))
            (let ()
              (declare (not safe))
              (gxc#xform-call% _%self262225%_ _%stx262216%_))))))
  (define gxc#guard-component-call%
    (lambda (_%self262193%_ _%stx262194%_)
      (let ((_%self262203%_ _%self262193%_))
        (gxc#__guard-component-call% _%self262203%_ _%stx262194%_)))))
