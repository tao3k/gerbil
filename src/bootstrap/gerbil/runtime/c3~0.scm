(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define c4-linearize__%
    (lambda (_%@@keywords188107%_
             _%$%get-precedence-list188101188108%_
             _%$%struct?188102188109%_
             _%$%eq188103188110%_
             _%$%get-name188104188111%_
             _%rhead188112%_
             _%supers188113%_)
      (let* ((_%get-precedence-list188115%_
              (if (eq? _%$%get-precedence-list188101188108%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list188101188108%_))
             (_%struct?188119%_
              (if (eq? _%$%struct?188102188109%_ absent-value)
                  (lambda (_%_188117%_) '#f)
                  _%$%struct?188102188109%_))
             (_%eq188121%_
              (if (eq? _%$%eq188103188110%_ absent-value)
                  eq?
                  _%$%eq188103188110%_))
             (_%get-name188123%_
              (if (eq? _%$%get-name188104188111%_ absent-value)
                  identity
                  _%$%get-name188104188111%_)))
        (c4-linearize*__%
         '#f
         _%get-precedence-list188115%_
         _%struct?188119%_
         absent-value
         _%eq188121%_
         _%get-name188123%_
         (reverse _%rhead188112%_)
         (list _%supers188113%_)))))
  (define c4-linearize__@
    (letrec ((_g188242_
              (lambda (_g188243_
                       #!optional
                       (_g188245_ '#!missing-argument)
                       #!rest
                       _g188244_)
                (if (##vector? _g188243_)
                    (let _g188246_ ((_g188248_ _g188245_) (_g188249_ #f))
                      (cond ((##not (##pair? _g188248_))
                             (##apply c4-linearize__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g188245_))
                            ((##keyword? (##car _g188248_))
                             (let _g188247_ ((_g188248_ _g188248_)
                                             (_g188238_ absent-value)
                                             (_g188239_ absent-value)
                                             (_g188240_ absent-value)
                                             (_g188241_ absent-value))
                               (if (##pair? _g188248_)
                                   (let ((_g188250_ (##car _g188248_))
                                         (_g188251_ (##cdr _g188248_)))
                                     (cond ((##not (##pair? _g188251_))
                                            (##apply keyword-dispatch
                                                     _g188243_
                                                     _g188242_
                                                     _g188245_))
                                           ((and (##eq? _g188250_
                                                        'get-precedence-list:)
                                                 (##eq? _g188238_
                                                        absent-value))
                                            (_g188247_
                                             (##cdr _g188251_)
                                             (##car _g188251_)
                                             _g188239_
                                             _g188240_
                                             _g188241_))
                                           ((and (##eq? _g188250_ 'struct:)
                                                 (##eq? _g188239_
                                                        absent-value))
                                            (_g188247_
                                             (##cdr _g188251_)
                                             _g188238_
                                             (##car _g188251_)
                                             _g188240_
                                             _g188241_))
                                           ((and (##eq? _g188250_ 'eq:)
                                                 (##eq? _g188240_
                                                        absent-value))
                                            (_g188247_
                                             (##cdr _g188251_)
                                             _g188238_
                                             _g188239_
                                             (##car _g188251_)
                                             _g188241_))
                                           ((and (##eq? _g188250_ 'get-name:)
                                                 (##eq? _g188241_
                                                        absent-value))
                                            (_g188247_
                                             (##cdr _g188251_)
                                             _g188238_
                                             _g188239_
                                             _g188240_
                                             (##car _g188251_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g188243_
                                                     _g188242_
                                                     _g188245_))))
                                   (if _g188249_
                                       (begin
                                         (##set-cdr! _g188249_ '())
                                         (##apply c4-linearize__%
                                                  #f
                                                  _g188238_
                                                  _g188239_
                                                  _g188240_
                                                  _g188241_
                                                  _g188245_))
                                       (c4-linearize__%
                                        #f
                                        _g188238_
                                        _g188239_
                                        _g188240_
                                        _g188241_)))))
                            ((or (##eq? (##car _g188248_) '#!key)
                                 (##eq? (##car _g188248_) '#!rest))
                             (##apply keyword-dispatch
                                      _g188243_
                                      _g188242_
                                      _g188245_))
                            (else (_g188246_ (##cdr _g188248_) _g188248_))))
                    (##apply c4-linearize__%
                             _g188243_
                             (symbolic-table-ref
                              _g188243_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g188243_
                              'struct:
                              absent-value)
                             (symbolic-table-ref _g188243_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g188243_
                              'get-name:
                              absent-value)
                             (if (##eq? _g188245_ '#!missing-argument)
                                 _g188244_
                                 (##cons _g188245_ _g188244_)))))))
      _g188242_))
  (define c4-linearize
    (lambda _%$%args188105188136%_
      (c4-linearize__@
       '#(#f get-name: struct: get-precedence-list: #f eq:)
       _%$%args188105188136%_)))
  (define c4-linearize*__%
    (lambda (_%@@keywords187326%_
             _%$%get-precedence-list187319187327%_
             _%$%suffix?187320187328%_
             _%$%super-suffix187321187329%_
             _%$%eq187322187330%_
             _%$%get-name187323187331%_
             _%head187332%_
             _%parents187333%_)
      (let* ((_%get-precedence-list187335%_
              (if (eq? _%$%get-precedence-list187319187327%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list187319187327%_))
             (_%suffix?187337%_
              (if (eq? _%$%suffix?187320187328%_ absent-value)
                  (error '"Missing required keyword argument" 'suffix:)
                  _%$%suffix?187320187328%_))
             (_%super-suffix187357%_
              (if (eq? _%$%super-suffix187321187329%_ absent-value)
                  (lambda (_%x187339%_)
                    (let* ((_%pred187348%_ _%suffix?187337%_)
                           (_%lst187351%_
                            (cdr (_%get-precedence-list187335%_ _%x187339%_))))
                      (if (procedure? _%pred187348%_)
                          (let ()
                            (##fast-call __find _%pred187348%_ _%lst187351%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/c3
                               'contract:
                               'procedure?
                               'value:
                               _%pred187348%_))
                            '#!void))))
                  _%$%super-suffix187321187329%_))
             (_%eq187359%_
              (if (eq? _%$%eq187322187330%_ absent-value)
                  eq?
                  _%$%eq187322187330%_))
             (_%get-name187361%_
              (if (eq? _%$%get-name187323187331%_ absent-value)
                  identity
                  _%$%get-name187323187331%_)))
        (set! _%parents187333%_
              (let () (##fast-call remove-nulls! _%parents187333%_)))
        (if (null? _%parents187333%_)
            (values _%head187332%_ '#f)
            (if (and (null? (cdr _%parents187333%_))
                     (null? (cdar _%parents187333%_)))
                (let* ((_%parent187366%_ (caar _%parents187333%_))
                       (_%pl187368%_
                        (_%get-precedence-list187335%_ _%parent187366%_)))
                  (values (append _%head187332%_ _%pl187368%_)
                          (if (_%suffix?187337%_ _%parent187366%_)
                              _%parent187366%_
                              (_%super-suffix187357%_ _%parent187366%_))))
                (let ((_%rcandidates187372%_ '())
                      (_%suffix187373%_ '#f)
                      (_%suffix-tail187380%_ '()))
                  (letrec* ((_g188252_
                             (let ((_g188253_
                                    (if (eq? _%eq187359%_ eq?)
                                        (values (lambda ()
                                                  (make-table 'test: eq?))
                                                table-ref
                                                table-set!
                                                table-set!
                                                table->list)
                                        (if (eq? _%eq187359%_ eqv?)
                                            (values (lambda ()
                                                      (make-table 'test: eqv?))
                                                    table-ref
                                                    table-set!
                                                    table-set!
                                                    table->list)
                                            (if (eq? _%eq187359%_ equal?)
                                                (values (lambda ()
                                                          (make-table
                                                           'test:
                                                           equal?))
                                                        table-ref
                                                        table-set!
                                                        table-set!
                                                        table->list)
                                                (values (lambda ()
                                                          (letrec* ((_%this188016%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '#f '())))
                    (##set-car! _%this188016%_ _%this188016%_)
                    _%this188016%_))
                (lambda (_%tab188021%_ _%key188022%_ _%default188023%_)
                  (let ((_%$e188025%_
                         (assoc _%key188022%_
                                (cdr _%tab188021%_)
                                _%eq187359%_)))
                    (if _%$e188025%_ (##cdr _%$e188025%_) _%default188023%_)))
                (lambda (_%tab188029%_ _%key188030%_ _%value188031%_)
                  (let ((_%$e188033%_
                         (assoc _%key188030%_
                                (cdr _%tab188029%_)
                                _%eq187359%_)))
                    (if _%$e188033%_
                        (let ((_%entry188036%_ _%$e188033%_))
                          (##set-cdr! _%entry188036%_ _%value188031%_))
                        (let ((_%tail188039%_
                               (cons (cons _%key188030%_ _%value188031%_)
                                     '())))
                          (set-cdr! (car _%tab188029%_) _%tail188039%_)
                          (set-car! _%tab188029%_ _%tail188039%_)))))
                (lambda (_%tab188041%_ _%key188042%_)
                  (let _%lp188044%_ ((_%prev188046%_ _%tab188041%_)
                                     (_%rest188047%_ (cdr _%tab188041%_)))
                    (let* ((_%$%rest188048188057%_ _%rest188047%_)
                           (_%$%E188051188061%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%rest188048188057%_
                                     '([])
                                     '([entry . tail]))
                              '#!void)))
                      (let ((_%$%K188055188084%_ (lambda () '#!void))
                            (_%$%K188052188068%_
                             (lambda (_%tail188065%_ _%entry188066%_)
                               (if (_%eq187359%_
                                    _%key188042%_
                                    (car _%entry188066%_))
                                   (begin
                                     (set-cdr! _%prev188046%_ _%tail188065%_)
                                     (if (null? _%tail188065%_)
                                         (set-car!
                                          _%tab188041%_
                                          _%prev188046%_)
                                         '#!void))
                                   (let ()
                                     (declare (not safe))
                                     (_%lp188044%_
                                      _%rest188047%_
                                      _%tail188065%_))))))
                        (let ((_%$%try-match188050188080%_
                               (lambda ()
                                 (if (pair? _%$%rest188048188057%_)
                                     (let ((_%$%tl188054188073%_
                                            (##cdr _%$%rest188048188057%_))
                                           (_%$%hd188053188071%_
                                            (##car _%$%rest188048188057%_)))
                                       (let ((_%entry188076%_
                                              _%$%hd188053188071%_)
                                             (_%tail188078%_
                                              _%$%tl188054188073%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K188052188068%_
                                            _%tail188078%_
                                            _%entry188076%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E188051188061%_))))))
                          (if (null? _%$%rest188048188057%_)
                              '#!void
                              (let ()
                                (declare (not safe))
                                (_%$%try-match188050188080%_))))))))
                cdr))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               #!void
                               _g188253_))
                            (_%make-tab187382%_ (##values-ref _g188252_ 0))
                            (_%tab-ref187383%_ (##values-ref _g188252_ 1))
                            (_%tab-set!187384%_ (##values-ref _g188252_ 2))
                            (_%tab-remove!187385%_ (##values-ref _g188252_ 3))
                            (_%tab->list187386%_ (##values-ref _g188252_ 4))
                            (_%get-names187387%_
                             (lambda (_%lst188006%_)
                               (map _%get-name187361%_ _%lst188006%_)))
                            (_%err187388%_
                             (lambda _%a187978%_
                               (apply error
                                      '"Inconsistent precedence graph"
                                      'head:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names187387%_ _%head187332%_))
                                      'parents:
                                      (map _%get-names187387%_
                                           _%parents187333%_)
                                      'precedence-lists:
                                      (map _%get-names187387%_
                                           (map _%get-precedence-list187335%_
                                                (let* ((_%f187994%_ append)
                                                       (_%iv187997%_ '())
                                                       (_%lst188000%_
                                                        _%parents187333%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f187994%_
                                                   _%iv187997%_
                                                   _%lst188000%_))))
                                      'common-suffix-tail:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names187387%_
                                         _%suffix-tail187380%_))
                                      'rcandidates:
                                      (map _%get-names187387%_
                                           _%rcandidates187372%_)
                                      _%a187978%_)))
                            (_%super-suffix?187390%_
                             (lambda (_%s1187965%_ _%s2187966%_)
                               (let ((_%$e187968%_ (not _%s2187966%_)))
                                 (if _%$e187968%_
                                     _%$e187968%_
                                     (let _%loop187971%_ ((_%s187973%_
                                                           _%s1187965%_))
                                       (if _%s187973%_
                                           (let ((_%$e187975%_
                                                  (_%eq187359%_
                                                   _%s187973%_
                                                   _%s2187966%_)))
                                             (if _%$e187975%_
                                                 _%$e187975%_
                                                 (let ((__tmp188254
                                                        (_%super-suffix187357%_
                                                         _%s187973%_)))
                                                   (declare (not safe))
                                                   (_%loop187971%_
                                                    __tmp188254))))
                                           '#f))))))
                            (_%merge-suffix187391%_
                             (lambda (_%s1187949%_ _%s2187950%_)
                               (if _%s2187950%_
                                   (if _%s1187949%_
                                       (let _%loop187955%_ ((_%t1187957%_
                                                             _%s1187949%_)
                                                            (_%t2187958%_
                                                             _%s2187950%_))
                                         (if _%t1187957%_
                                             (if _%t2187958%_
                                                 (if (_%eq187359%_
                                                      _%t1187957%_
                                                      _%s2187950%_)
                                                     _%s1187949%_
                                                     (if (_%eq187359%_
                                                          _%t2187958%_
                                                          _%s1187949%_)
                                                         _%s2187950%_
                                                         (let ((__tmp188256
                                                                (_%super-suffix187357%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%t1187957%_))
                       (__tmp188255 (_%super-suffix187357%_ _%t2187958%_)))
                   (declare (not safe))
                   (_%loop187955%_ __tmp188256 __tmp188255))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (_%super-suffix?187390%_
                                                        _%t1187957%_
                                                        _%s2187950%_))
                                                     _%s1187949%_
                                                     (let ((__tmp188257
                                                            (cons (_%get-name187361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%s1187949%_)
                          (cons (_%get-name187361%_ _%s2187950%_) '()))))
               (declare (not safe))
               (_%err187388%_ 'suffix-incompatibility: __tmp188257))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (if (let ()
                                                   (declare (not safe))
                                                   (_%super-suffix?187390%_
                                                    _%t2187958%_
                                                    _%s1187949%_))
                                                 _%s2187950%_
                                                 (let ((__tmp188258
                                                        (cons (_%get-name187361%_
                                                               _%s1187949%_)
                                                              (cons (_%get-name187361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%s2187950%_)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%err187388%_
                                                    'suffix-incompatibility:
                                                    __tmp188258)))))
                                       _%s2187950%_)
                                   _%s1187949%_)))
                            (_%ancestor-counts187392%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab187382%_)))
                            (_%get-ancestor-count187393%_
                             (lambda (_%c187947%_)
                               (let ()
                                 (declare (not safe))
                                 (_%tab-ref187383%_
                                  _%ancestor-counts187392%_
                                  _%c187947%_
                                  '0))))
                            (_%increment-ancestor-count187394%_
                             (lambda (_%c187931%_)
                               (let ((__tmp188259
                                      (let* ((_%x187933%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count187393%_
                                                 _%c187931%_)))
                                             (_%x187940%_
                                              (let ((_%val187937%_
                                                     _%x187933%_))
                                                (if (number? _%val187937%_)
                                                    _%val187937%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/runtime/c3
                                                         'contract:
                                                         '(number? val)
                                                         'value:
                                                         _%val187937%_))
                                                      '#!void)))))
                                        (##fast-call __1+ _%x187940%_))))
                                 (declare (not safe))
                                 (_%tab-set!187384%_
                                  _%ancestor-counts187392%_
                                  _%c187931%_
                                  __tmp188259))))
                            (_%decrement-ancestor-count187395%_
                             (lambda (_%c187912%_)
                               (let ((_%count187928%_
                                      (let* ((_%x187914%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count187393%_
                                                 _%c187912%_)))
                                             (_%x187921%_
                                              (let ((_%val187918%_
                                                     _%x187914%_))
                                                (if (number? _%val187918%_)
                                                    _%val187918%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/runtime/c3
                                                         'contract:
                                                         '(number? val)
                                                         'value:
                                                         _%val187918%_))
                                                      '#!void)))))
                                        (##fast-call __1- _%x187921%_))))
                                 (if (= '0 _%count187928%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-remove!187385%_
                                        _%ancestor-counts187392%_
                                        _%c187912%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-set!187384%_
                                        _%ancestor-counts187392%_
                                        _%c187912%_
                                        _%count187928%_))))))
                            (_g188260_
                             (let ((_g188261_
                                    (for-each
                                     (lambda (_%parent-list187397%_)
                                       (for-each
                                        (lambda (_%parent187399%_)
                                          (if (zero? (let ()
                                                       (declare (not safe))
                                                       (_%get-ancestor-count187393%_
                                                        _%parent187399%_)))
                                              (let _%loop187401%_ ((_%al187403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (_%get-precedence-list187335%_ _%parent187399%_))
                           (_%r187404%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (letrec ((_%done187406%_
                                                          (lambda ()
                                                            (if (null? _%r187404%_)
                                                                '#!void
                                                                (set! _%rcandidates187372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%r187404%_ _%rcandidates187372%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%al187407187416%_
                                                          _%al187403%_)
                                                         (_%$%E187410187420%_
                                                          (lambda ()
                                                            (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%al187407187416%_
                           '([])
                           '([a . ar]))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%K187414187487%_
                                                           (lambda ()
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%done187406%_))))
                  (_%$%K187411187471%_
                   (lambda (_%ar187424%_ _%a187425%_)
                     (if (_%suffix?187337%_ _%a187425%_)
                         (let ((_%ms187427%_
                                (let ()
                                  (declare (not safe))
                                  (_%merge-suffix187391%_
                                   _%a187425%_
                                   _%suffix187373%_))))
                           (if (and _%suffix187373%_
                                    (_%eq187359%_
                                     _%ms187427%_
                                     _%suffix187373%_))
                               '#!void
                               (begin
                                 (let _%loop2187429%_ ((_%tl187431%_
                                                        _%al187403%_))
                                   (let* ((_%$%tl187432187441%_ _%tl187431%_)
                                          (_%$%E187435187445%_
                                           (lambda ()
                                             (error '"No clause matching"
                                                    _%$%tl187432187441%_
                                                    '([])
                                                    '([t . tr]))
                                             '#!void)))
                                     (let ((_%$%K187439187468%_
                                            (lambda () '#!void))
                                           (_%$%K187436187452%_
                                            (lambda (_%tr187449%_ _%t187450%_)
                                              (if (and _%suffix187373%_
                                                       (_%eq187359%_
                                                        _%t187450%_
                                                        _%suffix187373%_))
                                                  '#!void
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%increment-ancestor-count187394%_
                                                       _%t187450%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%loop2187429%_
                                                       _%tr187449%_)))))))
                                       (let ((_%$%try-match187434187464%_
                                              (lambda ()
                                                (if (pair? _%$%tl187432187441%_)
                                                    (let ((_%$%tl187438187457%_
                                                           (##cdr _%$%tl187432187441%_))
                                                          (_%$%hd187437187455%_
                                                           (##car _%$%tl187432187441%_)))
                                                      (let ((_%t187460%_
                                                             _%$%hd187437187455%_)
                                                            (_%tr187462%_
                                                             _%$%tl187438187457%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K187436187452%_
                                                           _%tr187462%_
                                                           _%t187460%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E187435187445%_))))))
                                         (if (null? _%$%tl187432187441%_)
                                             '#!void
                                             (let ()
                                               (declare (not safe))
                                               (_%$%try-match187434187464%_)))))))
                                 (set! _%suffix187373%_ _%a187425%_)
                                 (set! _%suffix-tail187380%_ _%al187403%_)))
                           (let () (declare (not safe)) (_%done187406%_)))
                         (begin
                           (let ()
                             (declare (not safe))
                             (_%increment-ancestor-count187394%_ _%a187425%_))
                           (let ((__tmp188263 (cons _%a187425%_ _%r187404%_)))
                             (declare (not safe))
                             (_%loop187401%_ _%ar187424%_ __tmp188263)))))))
              (let ((_%$%try-match187409187483%_
                     (lambda ()
                       (if (pair? _%$%al187407187416%_)
                           (let ((_%$%tl187413187476%_
                                  (##cdr _%$%al187407187416%_))
                                 (_%$%hd187412187474%_
                                  (##car _%$%al187407187416%_)))
                             (let ((_%a187479%_ _%$%hd187412187474%_)
                                   (_%ar187481%_ _%$%tl187413187476%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K187411187471%_
                                  _%ar187481%_
                                  _%a187479%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E187410187420%_))))))
                (if (null? _%$%al187407187416%_)
                    (let () (declare (not safe)) (_%done187406%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match187409187483%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '#!void))
                                        _%parent-list187397%_))
                                     _%parents187333%_)))
                               #!void
                               _g188261_))
                            (_%suffix-tail-index187490%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab187382%_)))
                            (_g188264_
                             (let ((_g188265_
                                    (let _%loop187492%_ ((_%i187494%_
                                                          (length _%suffix-tail187380%_))
                                                         (_%t187495%_
                                                          _%suffix-tail187380%_))
                                      (let* ((_%$%t187496187505%_ _%t187495%_)
                                             (_%$%E187499187509%_
                                              (lambda ()
                                                (error '"No clause matching"
                                                       _%$%t187496187505%_
                                                       '([])
                                                       '([a . r]))
                                                '#!void)))
                                        (let ((_%$%K187503187551%_
                                               (lambda () '#!void))
                                              (_%$%K187500187535%_
                                               (lambda (_%r187513%_
                                                        _%a187514%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tab-set!187384%_
                                                    _%suffix-tail-index187490%_
                                                    _%a187514%_
                                                    _%i187494%_))
                                                 (let ((__tmp188267
                                                        (let* ((_%x187516%_
                                                                _%i187494%_)
                                                               (_%x187523%_
                                                                (let ((_%val187520%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%x187516%_))
                          (if (number? _%val187520%_)
                              _%val187520%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/c3
                                   'contract:
                                   '(number? val)
                                   'value:
                                   _%val187520%_))
                                '#!void)))))
                  (##fast-call __1- _%x187523%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%loop187492%_
                                                    __tmp188267
                                                    _%r187513%_)))))
                                          (let ((_%$%try-match187498187547%_
                                                 (lambda ()
                                                   (if (pair? _%$%t187496187505%_)
                                                       (let ((_%$%tl187502187540%_
                                                              (##cdr _%$%t187496187505%_))
                                                             (_%$%hd187501187538%_
                                                              (##car _%$%t187496187505%_)))
                                                         (let ((_%a187543%_
                                                                _%$%hd187501187538%_)
                                                               (_%r187545%_
                                                                _%$%tl187502187540%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K187500187535%_
                                                              _%r187545%_
                                                              _%a187543%_))))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%E187499187509%_))))))
                                            (if (null? _%$%t187496187505%_)
                                                '#!void
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match187498187547%_)))))))))
                               #!void
                               _g188265_))
                            (_%r-local-order187553%_
                             (let* ((_%f187903%_
                                     (lambda (_%parent-list187901%_)
                                       (if (null? (cdr _%parent-list187901%_))
                                           '#f
                                           (reverse _%parent-list187901%_))))
                                    (_%lst187906%_ _%parents187333%_))
                               (##fast-call
                                __filter-map__case0
                                _%f187903%_
                                _%lst187906%_)))
                            (_g188268_
                             (let ((_g188269_
                                    (for-each
                                     (lambda (_%cl187555%_)
                                       (for-each
                                        _%increment-ancestor-count187394%_
                                        _%cl187555%_))
                                     _%r-local-order187553%_)))
                               #!void
                               _g188269_))
                            (_g188271_
                             (let ((_g188272_
                                    (set! _%rcandidates187372%_
                                          (append _%r-local-order187553%_
                                                  _%rcandidates187372%_))))
                               #!void
                               _g188272_))
                            (_%remove-suffix-tail-and-reverse187556%_
                             (lambda (_%rcl187766%_)
                               (let _%u187768%_ ((_%cl-rhead187770%_
                                                  _%rcl187766%_)
                                                 (_%suffix-pos187771%_ '-1))
                                 (let* ((_%$%cl-rhead187772187781%_
                                         _%cl-rhead187770%_)
                                        (_%$%E187775187785%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%cl-rhead187772187781%_
                                                  '([])
                                                  '([c . clrh]))
                                           '#!void)))
                                   (let ((_%$%K187779187887%_ (lambda () '()))
                                         (_%$%K187776187871%_
                                          (lambda (_%clrh187789%_ _%c187790%_)
                                            (let ((_%p187792%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%tab-ref187383%_
                                                      _%suffix-tail-index187490%_
                                                      _%c187790%_
                                                      '#f))))
                                              (letrec ((_%err2187794%_
                                                        (lambda _%a187837%_
                                                          (##apply _%err187388%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'reverse-candidate-list:
                           (let ()
                             (declare (not safe))
                             (_%get-names187387%_ _%rcl187766%_))
                           'suffix-tail-index:
                           (map (lambda (_%$%e187838187840%_)
                                  (let* ((_%$%$%e187838187842187849%_
                                          _%$%e187838187840%_)
                                         (_%$%E187844187853%_
                                          (lambda ()
                                            (error '"No clause matching"
                                                   _%$%$%e187838187842187849%_
                                                   '([a . i]))
                                            '#!void))
                                         (_%$%K187845187859%_
                                          (lambda (_%i187856%_ _%a187857%_)
                                            (cons (_%get-name187361%_
                                                   _%a187857%_)
                                                  _%i187856%_))))
                                    (if (pair? _%$%$%e187838187842187849%_)
                                        (let ((_%$%hd187846187862%_
                                               (##car _%$%$%e187838187842187849%_))
                                              (_%$%tl187847187864%_
                                               (##cdr _%$%$%e187838187842187849%_)))
                                          (let* ((_%a187867%_
                                                  _%$%hd187846187862%_)
                                                 (_%i187869%_
                                                  _%$%tl187847187864%_))
                                            (declare (not safe))
                                            (_%$%K187845187859%_
                                             _%i187869%_
                                             _%a187867%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E187844187853%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%tab->list187386%_
                                   _%suffix-tail-index187490%_)))
                           'c:
                           (_%get-name187361%_ _%c187790%_)
                           'p:
                           _%p187792%_
                           'suffix-pos:
                           _%suffix-pos187771%_
                           _%a187837%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%p187792%_
                                                    (if (> _%p187792%_
                                                           _%suffix-pos187771%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%u187768%_
                                                           _%clrh187789%_
                                                           _%p187792%_))
                                                        (let ((__tmp188274
                                                               (_%get-name187361%_
                                                                _%c187790%_)))
                                                          (declare (not safe))
                                                          (_%err2187794%_
                                                           'ancestor-out-of-order-vs-suffix-tail:
                                                           __tmp188274)))
                                                    (let ((_g188275_
                                                           (let* ((_%pred187810%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g187805187807%_)
                             (let ()
                               (declare (not safe))
                               (_%tab-ref187383%_
                                _%suffix-tail-index187490%_
                                _%$%g187805187807%_
                                '#f))))
                          (_%rhead187813%_ _%clrh187789%_)
                          (_%tail187816%_ (cons _%c187790%_ '()))
                          (_%pred187823%_
                           (let ((_%val187820%_ _%pred187810%_))
                             _%val187820%_)))
                     (##fast-call
                      __append-reverse-until
                      _%pred187823%_
                      _%rhead187813%_
                      _%tail187816%_))))
              (begin
                #!void
                (let ((_%clrh2187832%_ (##values-ref _g188275_ 0))
                      (_%h187833%_ (##values-ref _g188275_ 1)))
                  (if (null? _%clrh2187832%_)
                      _%h187833%_
                      (let ((__tmp188279
                             (let ()
                               (declare (not safe))
                               (_%get-names187387%_ _%h187833%_)))
                            (__tmp188278
                             (_%get-name187361%_ (car _%clrh2187832%_)))
                            (__tmp188276
                             (let ((__tmp188277 (reverse _%clrh2187832%_)))
                               (declare (not safe))
                               (_%get-names187387%_ __tmp188277))))
                        (declare (not safe))
                        (_%err2187794%_
                         'precedence-list-tail:
                         __tmp188279
                         'ancestor-out-of-order-vs-suffix-tail:
                         __tmp188278
                         'precedence-list-head:
                         __tmp188276))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ((_%$%try-match187774187883%_
                                            (lambda ()
                                              (if (pair? _%$%cl-rhead187772187781%_)
                                                  (let ((_%$%tl187778187876%_
                                                         (##cdr _%$%cl-rhead187772187781%_))
                                                        (_%$%hd187777187874%_
                                                         (##car _%$%cl-rhead187772187781%_)))
                                                    (let ((_%c187879%_
                                                           _%$%hd187777187874%_)
                                                          (_%clrh187881%_
                                                           _%$%tl187778187876%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K187776187871%_
                                                         _%clrh187881%_
                                                         _%c187879%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E187775187785%_))))))
                                       (if (null? _%$%cl-rhead187772187781%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K187779187887%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%try-match187774187883%_)))))))))
                            (_%candidates187557%_
                             (reverse (let ((__tmp188280
                                             (map _%remove-suffix-tail-and-reverse187556%_
                                                  _%rcandidates187372%_)))
                                        (##fast-call
                                         remove-nulls!
                                         __tmp188280))))
                            (_g188281_
                             (let ((_g188282_
                                    (for-each
                                     (lambda (_%cl187559%_)
                                       (let ((__tmp188284 (car _%cl187559%_)))
                                         (declare (not safe))
                                         (_%decrement-ancestor-count187395%_
                                          __tmp188284)))
                                     _%candidates187557%_)))
                               #!void
                               _g188282_))
                            (_%c3-select-next187560%_
                             (lambda (_%tails187722%_)
                               (let _%loop187724%_ ((_%ts187726%_
                                                     _%tails187722%_))
                                 (let* ((_%$%ts187727187737%_ _%ts187726%_)
                                        (_%$%else187729187745%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%err187388%_
                                              'c3-select-next:
                                              'fail))))
                                        (_%$%K187731187751%_
                                         (lambda (_%rts187748%_ _%c187749%_)
                                           (if (zero? (let ()
                                                        (declare (not safe))
                                                        (_%get-ancestor-count187393%_
                                                         _%c187749%_)))
                                               _%c187749%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%loop187724%_
                                                  _%rts187748%_))))))
                                   (if (pair? _%$%ts187727187737%_)
                                       (let ((_%$%hd187732187754%_
                                              (##car _%$%ts187727187737%_))
                                             (_%$%tl187733187756%_
                                              (##cdr _%$%ts187727187737%_)))
                                         (if (pair? _%$%hd187732187754%_)
                                             (let* ((_%$%hd187734187759%_
                                                     (##car _%$%hd187732187754%_))
                                                    (_%c187762%_
                                                     _%$%hd187734187759%_)
                                                    (_%rts187764%_
                                                     _%$%tl187733187756%_))
                                               (declare (not safe))
                                               (_%$%K187731187751%_
                                                _%rts187764%_
                                                _%c187762%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else187729187745%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else187729187745%_)))))))
                            (_%remove-next!187561%_
                             (lambda (_%next187612%_ _%tails187613%_)
                               (let _%loop187615%_ ((_%t187617%_
                                                     _%tails187613%_))
                                 (let* ((_%$%t187618187633%_ _%t187617%_)
                                        (_%$%E187622187637%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%t187618187633%_
                                                  '([(and hd
                                                          [(? (cut eq next <>))
                                                           .
                                                           tl])
                                                     .
                                                     rr])
                                                  '([_ . rr])
                                                  '(_))
                                           '#!void)))
                                   (let ((_%$%K187627187699%_
                                          (lambda (_%rr187662%_
                                                   _%tl187663%_
                                                   _%hd187664%_)
                                            (let* ((_%$%tl187665187674%_
                                                    _%tl187663%_)
                                                   (_%$%E187668187678%_
                                                    (lambda ()
                                                      (error '"No clause matching"
                                                             _%$%tl187665187674%_
                                                             '([c . _])
                                                             '(_))
                                                      '#!void)))
                                              (let ((_%$%K187670187691%_
                                                     (lambda (_%c187689%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%decrement-ancestor-count187395%_
                                                          _%c187689%_))))
                                                    (_%$%K187669187683%_
                                                     (lambda () '#!void)))
                                                (if (pair? _%$%tl187665187674%_)
                                                    (let* ((_%$%hd187671187694%_
                                                            (##car _%$%tl187665187674%_))
                                                           (_%c187697%_
                                                            _%$%hd187671187694%_))
                                                      (declare (not safe))
                                                      (_%decrement-ancestor-count187395%_
                                                       _%c187697%_))
                                                    '#!void)))
                                            (set-car! _%t187617%_ _%tl187663%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop187615%_ _%rr187662%_))))
                                         (_%$%K187624187651%_
                                          (lambda (_%rr187649%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop187615%_ _%rr187649%_))))
                                         (_%$%K187623187642%_
                                          (lambda () _%tails187613%_)))
                                     (if (pair? _%$%t187618187633%_)
                                         (let ((_%$%tl187629187704%_
                                                (##cdr _%$%t187618187633%_))
                                               (_%$%hd187628187702%_
                                                (##car _%$%t187618187633%_)))
                                           (if (pair? _%$%hd187628187702%_)
                                               (let ((_%$%tl187631187711%_
                                                      (##cdr _%$%hd187628187702%_))
                                                     (_%$%hd187630187709%_
                                                      (##car _%$%hd187628187702%_)))
                                                 (if (_%eq187359%_
                                                      _%next187612%_
                                                      _%$%hd187630187709%_)
                                                     (let ((_%hd187707%_
                                                            _%$%hd187628187702%_)
                                                           (_%tl187718%_
                                                            _%$%tl187631187711%_)
                                                           (_%rr187720%_
                                                            _%$%tl187629187704%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%K187627187699%_
                                                          _%rr187720%_
                                                          _%tl187718%_
                                                          _%hd187707%_)))
                                                     (let ((_%rr187657%_
                                                            _%$%tl187629187704%_))
                                                       (declare (not safe))
                                                       (_%loop187615%_
                                                        _%rr187657%_))))
                                               (let ((_%rr187657%_
                                                      _%$%tl187629187704%_))
                                                 (declare (not safe))
                                                 (_%loop187615%_
                                                  _%rr187657%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K187623187642%_))))))))
                            (_%precedence-list187562%_
                             (let _%c3loop187564%_ ((_%rhead187566%_
                                                     (reverse _%head187332%_))
                                                    (_%tails187567%_
                                                     _%candidates187557%_))
                               (let* ((_%$%tails187568187578%_ _%tails187567%_)
                                      (_%$%else187571187589%_
                                       (lambda ()
                                         (let ((_%next187586%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%c3-select-next187560%_
                                                   _%tails187567%_))))
                                           (let ((__tmp188287
                                                  (cons _%next187586%_
                                                        _%rhead187566%_))
                                                 (__tmp188285
                                                  (let ((__tmp188286
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%remove-next!187561%_
                                                            _%next187586%_
                                                            _%tails187567%_))))
                                                    (##fast-call
                                                     remove-nulls!
                                                     __tmp188286))))
                                             (declare (not safe))
                                             (_%c3loop187564%_
                                              __tmp188287
                                              __tmp188285))))))
                                 (let ((_%$%K187576187609%_
                                        (lambda ()
                                          (append-reverse
                                           _%rhead187566%_
                                           _%suffix-tail187380%_)))
                                       (_%$%K187573187595%_
                                        (lambda (_%tail187593%_)
                                          (append-reverse
                                           _%rhead187566%_
                                           (append _%tail187593%_
                                                   _%suffix-tail187380%_)))))
                                   (let ((_%$%try-match187570187605%_
                                          (lambda ()
                                            (if (pair? _%$%tails187568187578%_)
                                                (let ((_%$%tl187575187600%_
                                                       (##cdr _%$%tails187568187578%_))
                                                      (_%$%hd187574187598%_
                                                       (##car _%$%tails187568187578%_)))
                                                  (if (null? _%$%tl187575187600%_)
                                                      (let ((_%tail187603%_
                                                             _%$%hd187574187598%_))
                                                        (declare (not safe))
                                                        (_%$%K187573187595%_
                                                         _%tail187603%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%else187571187589%_))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else187571187589%_))))))
                                     (if (null? _%$%tails187568187578%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K187576187609%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%try-match187570187605%_)))))))))
                    (values _%precedence-list187562%_ _%suffix187373%_))))))))
  (define c4-linearize*__@
    (letrec ((_g188293_
              (lambda (_g188294_
                       #!optional
                       (_g188296_ '#!missing-argument)
                       #!rest
                       _g188295_)
                (if (##vector? _g188294_)
                    (let _g188297_ ((_g188299_ _g188296_) (_g188300_ #f))
                      (cond ((##not (##pair? _g188299_))
                             (##apply c4-linearize*__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g188296_))
                            ((##keyword? (##car _g188299_))
                             (let _g188298_ ((_g188299_ _g188299_)
                                             (_g188288_ absent-value)
                                             (_g188289_ absent-value)
                                             (_g188290_ absent-value)
                                             (_g188291_ absent-value)
                                             (_g188292_ absent-value))
                               (if (##pair? _g188299_)
                                   (let ((_g188301_ (##car _g188299_))
                                         (_g188302_ (##cdr _g188299_)))
                                     (cond ((##not (##pair? _g188302_))
                                            (##apply keyword-dispatch
                                                     _g188294_
                                                     _g188293_
                                                     _g188296_))
                                           ((and (##eq? _g188301_
                                                        'get-precedence-list:)
                                                 (##eq? _g188288_
                                                        absent-value))
                                            (_g188298_
                                             (##cdr _g188302_)
                                             (##car _g188302_)
                                             _g188289_
                                             _g188290_
                                             _g188291_
                                             _g188292_))
                                           ((and (##eq? _g188301_ 'suffix:)
                                                 (##eq? _g188289_
                                                        absent-value))
                                            (_g188298_
                                             (##cdr _g188302_)
                                             _g188288_
                                             (##car _g188302_)
                                             _g188290_
                                             _g188291_
                                             _g188292_))
                                           ((and (##eq? _g188301_
                                                        'super-suffix:)
                                                 (##eq? _g188290_
                                                        absent-value))
                                            (_g188298_
                                             (##cdr _g188302_)
                                             _g188288_
                                             _g188289_
                                             (##car _g188302_)
                                             _g188291_
                                             _g188292_))
                                           ((and (##eq? _g188301_ 'eq:)
                                                 (##eq? _g188291_
                                                        absent-value))
                                            (_g188298_
                                             (##cdr _g188302_)
                                             _g188288_
                                             _g188289_
                                             _g188290_
                                             (##car _g188302_)
                                             _g188292_))
                                           ((and (##eq? _g188301_ 'get-name:)
                                                 (##eq? _g188292_
                                                        absent-value))
                                            (_g188298_
                                             (##cdr _g188302_)
                                             _g188288_
                                             _g188289_
                                             _g188290_
                                             _g188291_
                                             (##car _g188302_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g188294_
                                                     _g188293_
                                                     _g188296_))))
                                   (if _g188300_
                                       (begin
                                         (##set-cdr! _g188300_ '())
                                         (##apply c4-linearize*__%
                                                  #f
                                                  _g188288_
                                                  _g188289_
                                                  _g188290_
                                                  _g188291_
                                                  _g188292_
                                                  _g188296_))
                                       (c4-linearize*__%
                                        #f
                                        _g188288_
                                        _g188289_
                                        _g188290_
                                        _g188291_
                                        _g188292_)))))
                            ((or (##eq? (##car _g188299_) '#!key)
                                 (##eq? (##car _g188299_) '#!rest))
                             (##apply keyword-dispatch
                                      _g188294_
                                      _g188293_
                                      _g188296_))
                            (else (_g188297_ (##cdr _g188299_) _g188299_))))
                    (##apply c4-linearize*__%
                             _g188294_
                             (symbolic-table-ref
                              _g188294_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g188294_
                              'suffix:
                              absent-value)
                             (symbolic-table-ref
                              _g188294_
                              'super-suffix:
                              absent-value)
                             (symbolic-table-ref _g188294_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g188294_
                              'get-name:
                              absent-value)
                             (if (##eq? _g188296_ '#!missing-argument)
                                 _g188295_
                                 (##cons _g188296_ _g188295_)))))))
      _g188293_))
  (define c4-linearize*
    (lambda _%$%args187324188097%_
      (c4-linearize*__@
       '#(#f
          #f
          super-suffix:
          eq:
          suffix:
          #f
          #f
          get-precedence-list:
          #f
          get-name:)
       _%$%args187324188097%_)))
  (define c4-compute-class-slots
    (lambda (_%precedence-list187276%_
             _%direct-slot-list187277%_
             _%mixin-slot-names187278%_
             _%result187279%_)
      (let* ((_%next-slot187281%_ '1)
             (_%slot-table187283%_
              (let () (##fast-call make-symbolic-table__% '#f '0)))
             (_%r-slots187285%_ (cons 'class '()))
             (_%process-slot187307%_
              (lambda (_%slot187287%_)
                (if (symbol? _%slot187287%_)
                    '#!void
                    (error '"invalid slot name" _%slot187287%_))
                (if (eq? (let ()
                           (##fast-call
                            symbolic-table-ref
                            _%slot-table187283%_
                            _%slot187287%_
                            absent-value))
                         absent-value)
                    (begin
                      (let ()
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table187283%_
                         _%slot187287%_
                         _%next-slot187281%_))
                      (let ((__tmp188303
                             (let* ((_%sym187289%_ _%slot187287%_)
                                    (_%sym187296%_
                                     (let ((_%val187293%_ _%sym187289%_))
                                       (if (symbol? _%val187293%_)
                                           _%val187293%_
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (raise-contract-violation-error
                                                '"contract violation"
                                                'context:
                                                'gerbil/runtime/c3
                                                'contract:
                                                '(symbol? val)
                                                'value:
                                                _%val187293%_))
                                             '#!void)))))
                               (##fast-call __symbol->keyword _%sym187296%_))))
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table187283%_
                         __tmp188303
                         _%next-slot187281%_))
                      (set! _%r-slots187285%_
                            (cons _%slot187287%_ _%r-slots187285%_))
                      (set! _%next-slot187281%_
                            (##fx+ _%next-slot187281%_ '1)))
                    '#!void)))
             (_%process-slots187313%_
              (lambda (_%$%g187308187310%_)
                (for-each _%process-slot187307%_ _%$%g187308187310%_))))
        (for-each
         (lambda (_%mixin187316%_)
           (let ((__tmp188304 (_%mixin-slot-names187278%_ _%mixin187316%_)))
             (declare (not safe))
             (_%process-slots187313%_ __tmp188304)))
         (reverse _%precedence-list187276%_))
        (let ()
          (declare (not safe))
          (_%process-slots187313%_ _%direct-slot-list187277%_))
        (_%result187279%_
         (reverse! _%r-slots187285%_)
         _%slot-table187283%_)))))
