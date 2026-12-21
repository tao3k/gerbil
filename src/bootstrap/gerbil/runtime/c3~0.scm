(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define c4-linearize__%
    (lambda (_%@@keywords188350%_
             _%$%get-precedence-list188344188351%_
             _%$%struct?188345188352%_
             _%$%eq188346188353%_
             _%$%get-name188347188354%_
             _%rhead188355%_
             _%supers188356%_)
      (let* ((_%get-precedence-list188358%_
              (if (eq? _%$%get-precedence-list188344188351%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list188344188351%_))
             (_%struct?188362%_
              (if (eq? _%$%struct?188345188352%_ absent-value)
                  (lambda (_%_188360%_) '#f)
                  _%$%struct?188345188352%_))
             (_%eq188364%_
              (if (eq? _%$%eq188346188353%_ absent-value)
                  eq?
                  _%$%eq188346188353%_))
             (_%get-name188366%_
              (if (eq? _%$%get-name188347188354%_ absent-value)
                  identity
                  _%$%get-name188347188354%_)))
        (c4-linearize*__%
         '#f
         _%get-precedence-list188358%_
         _%struct?188362%_
         absent-value
         _%eq188364%_
         _%get-name188366%_
         (reverse _%rhead188355%_)
         (list _%supers188356%_)))))
  (define c4-linearize__@
    (letrec ((_g188485_
              (lambda (_g188486_
                       #!optional
                       (_g188488_ '#!missing-argument)
                       #!rest
                       _g188487_)
                (if (##vector? _g188486_)
                    (let _g188489_ ((_g188491_ _g188488_) (_g188492_ #f))
                      (cond ((##not (##pair? _g188491_))
                             (##apply c4-linearize__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g188488_))
                            ((##keyword? (##car _g188491_))
                             (let _g188490_ ((_g188491_ _g188491_)
                                             (_g188481_ absent-value)
                                             (_g188482_ absent-value)
                                             (_g188483_ absent-value)
                                             (_g188484_ absent-value))
                               (if (##pair? _g188491_)
                                   (let ((_g188493_ (##car _g188491_))
                                         (_g188494_ (##cdr _g188491_)))
                                     (cond ((##not (##pair? _g188494_))
                                            (##apply keyword-dispatch
                                                     _g188486_
                                                     _g188485_
                                                     _g188488_))
                                           ((and (##eq? _g188493_
                                                        'get-precedence-list:)
                                                 (##eq? _g188481_
                                                        absent-value))
                                            (_g188490_
                                             (##cdr _g188494_)
                                             (##car _g188494_)
                                             _g188482_
                                             _g188483_
                                             _g188484_))
                                           ((and (##eq? _g188493_ 'struct:)
                                                 (##eq? _g188482_
                                                        absent-value))
                                            (_g188490_
                                             (##cdr _g188494_)
                                             _g188481_
                                             (##car _g188494_)
                                             _g188483_
                                             _g188484_))
                                           ((and (##eq? _g188493_ 'eq:)
                                                 (##eq? _g188483_
                                                        absent-value))
                                            (_g188490_
                                             (##cdr _g188494_)
                                             _g188481_
                                             _g188482_
                                             (##car _g188494_)
                                             _g188484_))
                                           ((and (##eq? _g188493_ 'get-name:)
                                                 (##eq? _g188484_
                                                        absent-value))
                                            (_g188490_
                                             (##cdr _g188494_)
                                             _g188481_
                                             _g188482_
                                             _g188483_
                                             (##car _g188494_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g188486_
                                                     _g188485_
                                                     _g188488_))))
                                   (if _g188492_
                                       (begin
                                         (##set-cdr! _g188492_ '())
                                         (##apply c4-linearize__%
                                                  #f
                                                  _g188481_
                                                  _g188482_
                                                  _g188483_
                                                  _g188484_
                                                  _g188488_))
                                       (c4-linearize__%
                                        #f
                                        _g188481_
                                        _g188482_
                                        _g188483_
                                        _g188484_)))))
                            ((or (##eq? (##car _g188491_) '#!key)
                                 (##eq? (##car _g188491_) '#!rest))
                             (##apply keyword-dispatch
                                      _g188486_
                                      _g188485_
                                      _g188488_))
                            (else (_g188489_ (##cdr _g188491_) _g188491_))))
                    (##apply c4-linearize__%
                             _g188486_
                             (symbolic-table-ref
                              _g188486_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g188486_
                              'struct:
                              absent-value)
                             (symbolic-table-ref _g188486_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g188486_
                              'get-name:
                              absent-value)
                             (if (##eq? _g188488_ '#!missing-argument)
                                 _g188487_
                                 (##cons _g188488_ _g188487_)))))))
      _g188485_))
  (define c4-linearize
    (lambda _%$%args188348188379%_
      (c4-linearize__@
       '#(#f get-name: struct: get-precedence-list: #f eq:)
       _%$%args188348188379%_)))
  (define c4-linearize*__%
    (lambda (_%@@keywords187569%_
             _%$%get-precedence-list187562187570%_
             _%$%suffix?187563187571%_
             _%$%super-suffix187564187572%_
             _%$%eq187565187573%_
             _%$%get-name187566187574%_
             _%head187575%_
             _%parents187576%_)
      (let* ((_%get-precedence-list187578%_
              (if (eq? _%$%get-precedence-list187562187570%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list187562187570%_))
             (_%suffix?187580%_
              (if (eq? _%$%suffix?187563187571%_ absent-value)
                  (error '"Missing required keyword argument" 'suffix:)
                  _%$%suffix?187563187571%_))
             (_%super-suffix187600%_
              (if (eq? _%$%super-suffix187564187572%_ absent-value)
                  (lambda (_%x187582%_)
                    (let* ((_%pred187591%_ _%suffix?187580%_)
                           (_%lst187594%_
                            (cdr (_%get-precedence-list187578%_ _%x187582%_))))
                      (if (procedure? _%pred187591%_)
                          (let ()
                            (##fast-call __find _%pred187591%_ _%lst187594%_))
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
                               _%pred187591%_))
                            '#!void))))
                  _%$%super-suffix187564187572%_))
             (_%eq187602%_
              (if (eq? _%$%eq187565187573%_ absent-value)
                  eq?
                  _%$%eq187565187573%_))
             (_%get-name187604%_
              (if (eq? _%$%get-name187566187574%_ absent-value)
                  identity
                  _%$%get-name187566187574%_)))
        (set! _%parents187576%_
              (let () (##fast-call remove-nulls! _%parents187576%_)))
        (if (null? _%parents187576%_)
            (values _%head187575%_ '#f)
            (if (and (null? (cdr _%parents187576%_))
                     (null? (cdar _%parents187576%_)))
                (let* ((_%parent187609%_ (caar _%parents187576%_))
                       (_%pl187611%_
                        (_%get-precedence-list187578%_ _%parent187609%_)))
                  (values (append _%head187575%_ _%pl187611%_)
                          (if (_%suffix?187580%_ _%parent187609%_)
                              _%parent187609%_
                              (_%super-suffix187600%_ _%parent187609%_))))
                (let ((_%rcandidates187615%_ '())
                      (_%suffix187616%_ '#f)
                      (_%suffix-tail187623%_ '()))
                  (letrec* ((_g188495_
                             (let ((_g188496_
                                    (if (eq? _%eq187602%_ eq?)
                                        (values (lambda ()
                                                  (make-table 'test: eq?))
                                                table-ref
                                                table-set!
                                                table-set!
                                                table->list)
                                        (if (eq? _%eq187602%_ eqv?)
                                            (values (lambda ()
                                                      (make-table 'test: eqv?))
                                                    table-ref
                                                    table-set!
                                                    table-set!
                                                    table->list)
                                            (if (eq? _%eq187602%_ equal?)
                                                (values (lambda ()
                                                          (make-table
                                                           'test:
                                                           equal?))
                                                        table-ref
                                                        table-set!
                                                        table-set!
                                                        table->list)
                                                (values (lambda ()
                                                          (letrec* ((_%this188259%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '#f '())))
                    (##set-car! _%this188259%_ _%this188259%_)
                    _%this188259%_))
                (lambda (_%tab188264%_ _%key188265%_ _%default188266%_)
                  (let ((_%$e188268%_
                         (assoc _%key188265%_
                                (cdr _%tab188264%_)
                                _%eq187602%_)))
                    (if _%$e188268%_ (##cdr _%$e188268%_) _%default188266%_)))
                (lambda (_%tab188272%_ _%key188273%_ _%value188274%_)
                  (let ((_%$e188276%_
                         (assoc _%key188273%_
                                (cdr _%tab188272%_)
                                _%eq187602%_)))
                    (if _%$e188276%_
                        (let ((_%entry188279%_ _%$e188276%_))
                          (##set-cdr! _%entry188279%_ _%value188274%_))
                        (let ((_%tail188282%_
                               (cons (cons _%key188273%_ _%value188274%_)
                                     '())))
                          (set-cdr! (car _%tab188272%_) _%tail188282%_)
                          (set-car! _%tab188272%_ _%tail188282%_)))))
                (lambda (_%tab188284%_ _%key188285%_)
                  (let _%lp188287%_ ((_%prev188289%_ _%tab188284%_)
                                     (_%rest188290%_ (cdr _%tab188284%_)))
                    (let* ((_%$%rest188291188300%_ _%rest188290%_)
                           (_%$%E188294188304%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%rest188291188300%_
                                     '([])
                                     '([entry . tail]))
                              '#!void)))
                      (let ((_%$%K188298188327%_ (lambda () '#!void))
                            (_%$%K188295188311%_
                             (lambda (_%tail188308%_ _%entry188309%_)
                               (if (_%eq187602%_
                                    _%key188285%_
                                    (car _%entry188309%_))
                                   (begin
                                     (set-cdr! _%prev188289%_ _%tail188308%_)
                                     (if (null? _%tail188308%_)
                                         (set-car!
                                          _%tab188284%_
                                          _%prev188289%_)
                                         '#!void))
                                   (let ()
                                     (declare (not safe))
                                     (_%lp188287%_
                                      _%rest188290%_
                                      _%tail188308%_))))))
                        (let ((_%$%try-match188293188323%_
                               (lambda ()
                                 (if (pair? _%$%rest188291188300%_)
                                     (let ((_%$%tl188297188316%_
                                            (##cdr _%$%rest188291188300%_))
                                           (_%$%hd188296188314%_
                                            (##car _%$%rest188291188300%_)))
                                       (let ((_%entry188319%_
                                              _%$%hd188296188314%_)
                                             (_%tail188321%_
                                              _%$%tl188297188316%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K188295188311%_
                                            _%tail188321%_
                                            _%entry188319%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E188294188304%_))))))
                          (if (null? _%$%rest188291188300%_)
                              '#!void
                              (let ()
                                (declare (not safe))
                                (_%$%try-match188293188323%_))))))))
                cdr))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               #!void
                               _g188496_))
                            (_%make-tab187625%_ (##values-ref _g188495_ 0))
                            (_%tab-ref187626%_ (##values-ref _g188495_ 1))
                            (_%tab-set!187627%_ (##values-ref _g188495_ 2))
                            (_%tab-remove!187628%_ (##values-ref _g188495_ 3))
                            (_%tab->list187629%_ (##values-ref _g188495_ 4))
                            (_%get-names187630%_
                             (lambda (_%lst188249%_)
                               (map _%get-name187604%_ _%lst188249%_)))
                            (_%err187631%_
                             (lambda _%a188221%_
                               (apply error
                                      '"Inconsistent precedence graph"
                                      'head:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names187630%_ _%head187575%_))
                                      'parents:
                                      (map _%get-names187630%_
                                           _%parents187576%_)
                                      'precedence-lists:
                                      (map _%get-names187630%_
                                           (map _%get-precedence-list187578%_
                                                (let* ((_%f188237%_ append)
                                                       (_%iv188240%_ '())
                                                       (_%lst188243%_
                                                        _%parents187576%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f188237%_
                                                   _%iv188240%_
                                                   _%lst188243%_))))
                                      'common-suffix-tail:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names187630%_
                                         _%suffix-tail187623%_))
                                      'rcandidates:
                                      (map _%get-names187630%_
                                           _%rcandidates187615%_)
                                      _%a188221%_)))
                            (_%super-suffix?187633%_
                             (lambda (_%s1188208%_ _%s2188209%_)
                               (let ((_%$e188211%_ (not _%s2188209%_)))
                                 (if _%$e188211%_
                                     _%$e188211%_
                                     (let _%loop188214%_ ((_%s188216%_
                                                           _%s1188208%_))
                                       (if _%s188216%_
                                           (let ((_%$e188218%_
                                                  (_%eq187602%_
                                                   _%s188216%_
                                                   _%s2188209%_)))
                                             (if _%$e188218%_
                                                 _%$e188218%_
                                                 (let ((__tmp188497
                                                        (_%super-suffix187600%_
                                                         _%s188216%_)))
                                                   (declare (not safe))
                                                   (_%loop188214%_
                                                    __tmp188497))))
                                           '#f))))))
                            (_%merge-suffix187634%_
                             (lambda (_%s1188192%_ _%s2188193%_)
                               (if _%s2188193%_
                                   (if _%s1188192%_
                                       (let _%loop188198%_ ((_%t1188200%_
                                                             _%s1188192%_)
                                                            (_%t2188201%_
                                                             _%s2188193%_))
                                         (if _%t1188200%_
                                             (if _%t2188201%_
                                                 (if (_%eq187602%_
                                                      _%t1188200%_
                                                      _%s2188193%_)
                                                     _%s1188192%_
                                                     (if (_%eq187602%_
                                                          _%t2188201%_
                                                          _%s1188192%_)
                                                         _%s2188193%_
                                                         (let ((__tmp188499
                                                                (_%super-suffix187600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%t1188200%_))
                       (__tmp188498 (_%super-suffix187600%_ _%t2188201%_)))
                   (declare (not safe))
                   (_%loop188198%_ __tmp188499 __tmp188498))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (_%super-suffix?187633%_
                                                        _%t1188200%_
                                                        _%s2188193%_))
                                                     _%s1188192%_
                                                     (let ((__tmp188500
                                                            (cons (_%get-name187604%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%s1188192%_)
                          (cons (_%get-name187604%_ _%s2188193%_) '()))))
               (declare (not safe))
               (_%err187631%_ 'suffix-incompatibility: __tmp188500))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (if (let ()
                                                   (declare (not safe))
                                                   (_%super-suffix?187633%_
                                                    _%t2188201%_
                                                    _%s1188192%_))
                                                 _%s2188193%_
                                                 (let ((__tmp188501
                                                        (cons (_%get-name187604%_
                                                               _%s1188192%_)
                                                              (cons (_%get-name187604%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%s2188193%_)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%err187631%_
                                                    'suffix-incompatibility:
                                                    __tmp188501)))))
                                       _%s2188193%_)
                                   _%s1188192%_)))
                            (_%ancestor-counts187635%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab187625%_)))
                            (_%get-ancestor-count187636%_
                             (lambda (_%c188190%_)
                               (let ()
                                 (declare (not safe))
                                 (_%tab-ref187626%_
                                  _%ancestor-counts187635%_
                                  _%c188190%_
                                  '0))))
                            (_%increment-ancestor-count187637%_
                             (lambda (_%c188174%_)
                               (let ((__tmp188502
                                      (let* ((_%x188176%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count187636%_
                                                 _%c188174%_)))
                                             (_%x188183%_
                                              (let ((_%val188180%_
                                                     _%x188176%_))
                                                (if (number? _%val188180%_)
                                                    _%val188180%_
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
                                                         _%val188180%_))
                                                      '#!void)))))
                                        (##fast-call __1+ _%x188183%_))))
                                 (declare (not safe))
                                 (_%tab-set!187627%_
                                  _%ancestor-counts187635%_
                                  _%c188174%_
                                  __tmp188502))))
                            (_%decrement-ancestor-count187638%_
                             (lambda (_%c188155%_)
                               (let ((_%count188171%_
                                      (let* ((_%x188157%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count187636%_
                                                 _%c188155%_)))
                                             (_%x188164%_
                                              (let ((_%val188161%_
                                                     _%x188157%_))
                                                (if (number? _%val188161%_)
                                                    _%val188161%_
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
                                                         _%val188161%_))
                                                      '#!void)))))
                                        (##fast-call __1- _%x188164%_))))
                                 (if (= '0 _%count188171%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-remove!187628%_
                                        _%ancestor-counts187635%_
                                        _%c188155%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-set!187627%_
                                        _%ancestor-counts187635%_
                                        _%c188155%_
                                        _%count188171%_))))))
                            (_g188503_
                             (let ((_g188504_
                                    (for-each
                                     (lambda (_%parent-list187640%_)
                                       (for-each
                                        (lambda (_%parent187642%_)
                                          (if (zero? (let ()
                                                       (declare (not safe))
                                                       (_%get-ancestor-count187636%_
                                                        _%parent187642%_)))
                                              (let _%loop187644%_ ((_%al187646%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (_%get-precedence-list187578%_ _%parent187642%_))
                           (_%r187647%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (letrec ((_%done187649%_
                                                          (lambda ()
                                                            (if (null? _%r187647%_)
                                                                '#!void
                                                                (set! _%rcandidates187615%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%r187647%_ _%rcandidates187615%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%al187650187659%_
                                                          _%al187646%_)
                                                         (_%$%E187653187663%_
                                                          (lambda ()
                                                            (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%al187650187659%_
                           '([])
                           '([a . ar]))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%K187657187730%_
                                                           (lambda ()
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%done187649%_))))
                  (_%$%K187654187714%_
                   (lambda (_%ar187667%_ _%a187668%_)
                     (if (_%suffix?187580%_ _%a187668%_)
                         (let ((_%ms187670%_
                                (let ()
                                  (declare (not safe))
                                  (_%merge-suffix187634%_
                                   _%a187668%_
                                   _%suffix187616%_))))
                           (if (and _%suffix187616%_
                                    (_%eq187602%_
                                     _%ms187670%_
                                     _%suffix187616%_))
                               '#!void
                               (begin
                                 (let _%loop2187672%_ ((_%tl187674%_
                                                        _%al187646%_))
                                   (let* ((_%$%tl187675187684%_ _%tl187674%_)
                                          (_%$%E187678187688%_
                                           (lambda ()
                                             (error '"No clause matching"
                                                    _%$%tl187675187684%_
                                                    '([])
                                                    '([t . tr]))
                                             '#!void)))
                                     (let ((_%$%K187682187711%_
                                            (lambda () '#!void))
                                           (_%$%K187679187695%_
                                            (lambda (_%tr187692%_ _%t187693%_)
                                              (if (and _%suffix187616%_
                                                       (_%eq187602%_
                                                        _%t187693%_
                                                        _%suffix187616%_))
                                                  '#!void
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%increment-ancestor-count187637%_
                                                       _%t187693%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%loop2187672%_
                                                       _%tr187692%_)))))))
                                       (let ((_%$%try-match187677187707%_
                                              (lambda ()
                                                (if (pair? _%$%tl187675187684%_)
                                                    (let ((_%$%tl187681187700%_
                                                           (##cdr _%$%tl187675187684%_))
                                                          (_%$%hd187680187698%_
                                                           (##car _%$%tl187675187684%_)))
                                                      (let ((_%t187703%_
                                                             _%$%hd187680187698%_)
                                                            (_%tr187705%_
                                                             _%$%tl187681187700%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K187679187695%_
                                                           _%tr187705%_
                                                           _%t187703%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E187678187688%_))))))
                                         (if (null? _%$%tl187675187684%_)
                                             '#!void
                                             (let ()
                                               (declare (not safe))
                                               (_%$%try-match187677187707%_)))))))
                                 (set! _%suffix187616%_ _%a187668%_)
                                 (set! _%suffix-tail187623%_ _%al187646%_)))
                           (let () (declare (not safe)) (_%done187649%_)))
                         (begin
                           (let ()
                             (declare (not safe))
                             (_%increment-ancestor-count187637%_ _%a187668%_))
                           (let ((__tmp188506 (cons _%a187668%_ _%r187647%_)))
                             (declare (not safe))
                             (_%loop187644%_ _%ar187667%_ __tmp188506)))))))
              (let ((_%$%try-match187652187726%_
                     (lambda ()
                       (if (pair? _%$%al187650187659%_)
                           (let ((_%$%tl187656187719%_
                                  (##cdr _%$%al187650187659%_))
                                 (_%$%hd187655187717%_
                                  (##car _%$%al187650187659%_)))
                             (let ((_%a187722%_ _%$%hd187655187717%_)
                                   (_%ar187724%_ _%$%tl187656187719%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K187654187714%_
                                  _%ar187724%_
                                  _%a187722%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E187653187663%_))))))
                (if (null? _%$%al187650187659%_)
                    (let () (declare (not safe)) (_%done187649%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match187652187726%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '#!void))
                                        _%parent-list187640%_))
                                     _%parents187576%_)))
                               #!void
                               _g188504_))
                            (_%suffix-tail-index187733%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab187625%_)))
                            (_g188507_
                             (let ((_g188508_
                                    (let _%loop187735%_ ((_%i187737%_
                                                          (length _%suffix-tail187623%_))
                                                         (_%t187738%_
                                                          _%suffix-tail187623%_))
                                      (let* ((_%$%t187739187748%_ _%t187738%_)
                                             (_%$%E187742187752%_
                                              (lambda ()
                                                (error '"No clause matching"
                                                       _%$%t187739187748%_
                                                       '([])
                                                       '([a . r]))
                                                '#!void)))
                                        (let ((_%$%K187746187794%_
                                               (lambda () '#!void))
                                              (_%$%K187743187778%_
                                               (lambda (_%r187756%_
                                                        _%a187757%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tab-set!187627%_
                                                    _%suffix-tail-index187733%_
                                                    _%a187757%_
                                                    _%i187737%_))
                                                 (let ((__tmp188510
                                                        (let* ((_%x187759%_
                                                                _%i187737%_)
                                                               (_%x187766%_
                                                                (let ((_%val187763%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%x187759%_))
                          (if (number? _%val187763%_)
                              _%val187763%_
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
                                   _%val187763%_))
                                '#!void)))))
                  (##fast-call __1- _%x187766%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%loop187735%_
                                                    __tmp188510
                                                    _%r187756%_)))))
                                          (let ((_%$%try-match187741187790%_
                                                 (lambda ()
                                                   (if (pair? _%$%t187739187748%_)
                                                       (let ((_%$%tl187745187783%_
                                                              (##cdr _%$%t187739187748%_))
                                                             (_%$%hd187744187781%_
                                                              (##car _%$%t187739187748%_)))
                                                         (let ((_%a187786%_
                                                                _%$%hd187744187781%_)
                                                               (_%r187788%_
                                                                _%$%tl187745187783%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K187743187778%_
                                                              _%r187788%_
                                                              _%a187786%_))))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%E187742187752%_))))))
                                            (if (null? _%$%t187739187748%_)
                                                '#!void
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match187741187790%_)))))))))
                               #!void
                               _g188508_))
                            (_%r-local-order187796%_
                             (let* ((_%f188146%_
                                     (lambda (_%parent-list188144%_)
                                       (if (null? (cdr _%parent-list188144%_))
                                           '#f
                                           (reverse _%parent-list188144%_))))
                                    (_%lst188149%_ _%parents187576%_))
                               (##fast-call
                                __filter-map__case0
                                _%f188146%_
                                _%lst188149%_)))
                            (_g188511_
                             (let ((_g188512_
                                    (for-each
                                     (lambda (_%cl187798%_)
                                       (for-each
                                        _%increment-ancestor-count187637%_
                                        _%cl187798%_))
                                     _%r-local-order187796%_)))
                               #!void
                               _g188512_))
                            (_g188514_
                             (let ((_g188515_
                                    (set! _%rcandidates187615%_
                                          (append _%r-local-order187796%_
                                                  _%rcandidates187615%_))))
                               #!void
                               _g188515_))
                            (_%remove-suffix-tail-and-reverse187799%_
                             (lambda (_%rcl188009%_)
                               (let _%u188011%_ ((_%cl-rhead188013%_
                                                  _%rcl188009%_)
                                                 (_%suffix-pos188014%_ '-1))
                                 (let* ((_%$%cl-rhead188015188024%_
                                         _%cl-rhead188013%_)
                                        (_%$%E188018188028%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%cl-rhead188015188024%_
                                                  '([])
                                                  '([c . clrh]))
                                           '#!void)))
                                   (let ((_%$%K188022188130%_ (lambda () '()))
                                         (_%$%K188019188114%_
                                          (lambda (_%clrh188032%_ _%c188033%_)
                                            (let ((_%p188035%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%tab-ref187626%_
                                                      _%suffix-tail-index187733%_
                                                      _%c188033%_
                                                      '#f))))
                                              (letrec ((_%err2188037%_
                                                        (lambda _%a188080%_
                                                          (##apply _%err187631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'reverse-candidate-list:
                           (let ()
                             (declare (not safe))
                             (_%get-names187630%_ _%rcl188009%_))
                           'suffix-tail-index:
                           (map (lambda (_%$%e188081188083%_)
                                  (let* ((_%$%$%e188081188085188092%_
                                          _%$%e188081188083%_)
                                         (_%$%E188087188096%_
                                          (lambda ()
                                            (error '"No clause matching"
                                                   _%$%$%e188081188085188092%_
                                                   '([a . i]))
                                            '#!void))
                                         (_%$%K188088188102%_
                                          (lambda (_%i188099%_ _%a188100%_)
                                            (cons (_%get-name187604%_
                                                   _%a188100%_)
                                                  _%i188099%_))))
                                    (if (pair? _%$%$%e188081188085188092%_)
                                        (let ((_%$%hd188089188105%_
                                               (##car _%$%$%e188081188085188092%_))
                                              (_%$%tl188090188107%_
                                               (##cdr _%$%$%e188081188085188092%_)))
                                          (let* ((_%a188110%_
                                                  _%$%hd188089188105%_)
                                                 (_%i188112%_
                                                  _%$%tl188090188107%_))
                                            (declare (not safe))
                                            (_%$%K188088188102%_
                                             _%i188112%_
                                             _%a188110%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E188087188096%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%tab->list187629%_
                                   _%suffix-tail-index187733%_)))
                           'c:
                           (_%get-name187604%_ _%c188033%_)
                           'p:
                           _%p188035%_
                           'suffix-pos:
                           _%suffix-pos188014%_
                           _%a188080%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%p188035%_
                                                    (if (> _%p188035%_
                                                           _%suffix-pos188014%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%u188011%_
                                                           _%clrh188032%_
                                                           _%p188035%_))
                                                        (let ((__tmp188517
                                                               (_%get-name187604%_
                                                                _%c188033%_)))
                                                          (declare (not safe))
                                                          (_%err2188037%_
                                                           'ancestor-out-of-order-vs-suffix-tail:
                                                           __tmp188517)))
                                                    (let ((_g188518_
                                                           (let* ((_%pred188053%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g188048188050%_)
                             (let ()
                               (declare (not safe))
                               (_%tab-ref187626%_
                                _%suffix-tail-index187733%_
                                _%$%g188048188050%_
                                '#f))))
                          (_%rhead188056%_ _%clrh188032%_)
                          (_%tail188059%_ (cons _%c188033%_ '()))
                          (_%pred188066%_
                           (let ((_%val188063%_ _%pred188053%_))
                             _%val188063%_)))
                     (##fast-call
                      __append-reverse-until
                      _%pred188066%_
                      _%rhead188056%_
                      _%tail188059%_))))
              (begin
                #!void
                (let ((_%clrh2188075%_ (##values-ref _g188518_ 0))
                      (_%h188076%_ (##values-ref _g188518_ 1)))
                  (if (null? _%clrh2188075%_)
                      _%h188076%_
                      (let ((__tmp188522
                             (let ()
                               (declare (not safe))
                               (_%get-names187630%_ _%h188076%_)))
                            (__tmp188521
                             (_%get-name187604%_ (car _%clrh2188075%_)))
                            (__tmp188519
                             (let ((__tmp188520 (reverse _%clrh2188075%_)))
                               (declare (not safe))
                               (_%get-names187630%_ __tmp188520))))
                        (declare (not safe))
                        (_%err2188037%_
                         'precedence-list-tail:
                         __tmp188522
                         'ancestor-out-of-order-vs-suffix-tail:
                         __tmp188521
                         'precedence-list-head:
                         __tmp188519))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ((_%$%try-match188017188126%_
                                            (lambda ()
                                              (if (pair? _%$%cl-rhead188015188024%_)
                                                  (let ((_%$%tl188021188119%_
                                                         (##cdr _%$%cl-rhead188015188024%_))
                                                        (_%$%hd188020188117%_
                                                         (##car _%$%cl-rhead188015188024%_)))
                                                    (let ((_%c188122%_
                                                           _%$%hd188020188117%_)
                                                          (_%clrh188124%_
                                                           _%$%tl188021188119%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K188019188114%_
                                                         _%clrh188124%_
                                                         _%c188122%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E188018188028%_))))))
                                       (if (null? _%$%cl-rhead188015188024%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K188022188130%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%try-match188017188126%_)))))))))
                            (_%candidates187800%_
                             (reverse (let ((__tmp188523
                                             (map _%remove-suffix-tail-and-reverse187799%_
                                                  _%rcandidates187615%_)))
                                        (##fast-call
                                         remove-nulls!
                                         __tmp188523))))
                            (_g188524_
                             (let ((_g188525_
                                    (for-each
                                     (lambda (_%cl187802%_)
                                       (let ((__tmp188527 (car _%cl187802%_)))
                                         (declare (not safe))
                                         (_%decrement-ancestor-count187638%_
                                          __tmp188527)))
                                     _%candidates187800%_)))
                               #!void
                               _g188525_))
                            (_%c3-select-next187803%_
                             (lambda (_%tails187965%_)
                               (let _%loop187967%_ ((_%ts187969%_
                                                     _%tails187965%_))
                                 (let* ((_%$%ts187970187980%_ _%ts187969%_)
                                        (_%$%else187972187988%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%err187631%_
                                              'c3-select-next:
                                              'fail))))
                                        (_%$%K187974187994%_
                                         (lambda (_%rts187991%_ _%c187992%_)
                                           (if (zero? (let ()
                                                        (declare (not safe))
                                                        (_%get-ancestor-count187636%_
                                                         _%c187992%_)))
                                               _%c187992%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%loop187967%_
                                                  _%rts187991%_))))))
                                   (if (pair? _%$%ts187970187980%_)
                                       (let ((_%$%hd187975187997%_
                                              (##car _%$%ts187970187980%_))
                                             (_%$%tl187976187999%_
                                              (##cdr _%$%ts187970187980%_)))
                                         (if (pair? _%$%hd187975187997%_)
                                             (let* ((_%$%hd187977188002%_
                                                     (##car _%$%hd187975187997%_))
                                                    (_%c188005%_
                                                     _%$%hd187977188002%_)
                                                    (_%rts188007%_
                                                     _%$%tl187976187999%_))
                                               (declare (not safe))
                                               (_%$%K187974187994%_
                                                _%rts188007%_
                                                _%c188005%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else187972187988%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else187972187988%_)))))))
                            (_%remove-next!187804%_
                             (lambda (_%next187855%_ _%tails187856%_)
                               (let _%loop187858%_ ((_%t187860%_
                                                     _%tails187856%_))
                                 (let* ((_%$%t187861187876%_ _%t187860%_)
                                        (_%$%E187865187880%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%t187861187876%_
                                                  '([(and hd
                                                          [(? (cut eq next <>))
                                                           .
                                                           tl])
                                                     .
                                                     rr])
                                                  '([_ . rr])
                                                  '(_))
                                           '#!void)))
                                   (let ((_%$%K187870187942%_
                                          (lambda (_%rr187905%_
                                                   _%tl187906%_
                                                   _%hd187907%_)
                                            (let* ((_%$%tl187908187917%_
                                                    _%tl187906%_)
                                                   (_%$%E187911187921%_
                                                    (lambda ()
                                                      (error '"No clause matching"
                                                             _%$%tl187908187917%_
                                                             '([c . _])
                                                             '(_))
                                                      '#!void)))
                                              (let ((_%$%K187913187934%_
                                                     (lambda (_%c187932%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%decrement-ancestor-count187638%_
                                                          _%c187932%_))))
                                                    (_%$%K187912187926%_
                                                     (lambda () '#!void)))
                                                (if (pair? _%$%tl187908187917%_)
                                                    (let* ((_%$%hd187914187937%_
                                                            (##car _%$%tl187908187917%_))
                                                           (_%c187940%_
                                                            _%$%hd187914187937%_))
                                                      (declare (not safe))
                                                      (_%decrement-ancestor-count187638%_
                                                       _%c187940%_))
                                                    '#!void)))
                                            (set-car! _%t187860%_ _%tl187906%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop187858%_ _%rr187905%_))))
                                         (_%$%K187867187894%_
                                          (lambda (_%rr187892%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop187858%_ _%rr187892%_))))
                                         (_%$%K187866187885%_
                                          (lambda () _%tails187856%_)))
                                     (if (pair? _%$%t187861187876%_)
                                         (let ((_%$%tl187872187947%_
                                                (##cdr _%$%t187861187876%_))
                                               (_%$%hd187871187945%_
                                                (##car _%$%t187861187876%_)))
                                           (if (pair? _%$%hd187871187945%_)
                                               (let ((_%$%tl187874187954%_
                                                      (##cdr _%$%hd187871187945%_))
                                                     (_%$%hd187873187952%_
                                                      (##car _%$%hd187871187945%_)))
                                                 (if (_%eq187602%_
                                                      _%next187855%_
                                                      _%$%hd187873187952%_)
                                                     (let ((_%hd187950%_
                                                            _%$%hd187871187945%_)
                                                           (_%tl187961%_
                                                            _%$%tl187874187954%_)
                                                           (_%rr187963%_
                                                            _%$%tl187872187947%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%K187870187942%_
                                                          _%rr187963%_
                                                          _%tl187961%_
                                                          _%hd187950%_)))
                                                     (let ((_%rr187900%_
                                                            _%$%tl187872187947%_))
                                                       (declare (not safe))
                                                       (_%loop187858%_
                                                        _%rr187900%_))))
                                               (let ((_%rr187900%_
                                                      _%$%tl187872187947%_))
                                                 (declare (not safe))
                                                 (_%loop187858%_
                                                  _%rr187900%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K187866187885%_))))))))
                            (_%precedence-list187805%_
                             (let _%c3loop187807%_ ((_%rhead187809%_
                                                     (reverse _%head187575%_))
                                                    (_%tails187810%_
                                                     _%candidates187800%_))
                               (let* ((_%$%tails187811187821%_ _%tails187810%_)
                                      (_%$%else187814187832%_
                                       (lambda ()
                                         (let ((_%next187829%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%c3-select-next187803%_
                                                   _%tails187810%_))))
                                           (let ((__tmp188530
                                                  (cons _%next187829%_
                                                        _%rhead187809%_))
                                                 (__tmp188528
                                                  (let ((__tmp188529
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%remove-next!187804%_
                                                            _%next187829%_
                                                            _%tails187810%_))))
                                                    (##fast-call
                                                     remove-nulls!
                                                     __tmp188529))))
                                             (declare (not safe))
                                             (_%c3loop187807%_
                                              __tmp188530
                                              __tmp188528))))))
                                 (let ((_%$%K187819187852%_
                                        (lambda ()
                                          (append-reverse
                                           _%rhead187809%_
                                           _%suffix-tail187623%_)))
                                       (_%$%K187816187838%_
                                        (lambda (_%tail187836%_)
                                          (append-reverse
                                           _%rhead187809%_
                                           (append _%tail187836%_
                                                   _%suffix-tail187623%_)))))
                                   (let ((_%$%try-match187813187848%_
                                          (lambda ()
                                            (if (pair? _%$%tails187811187821%_)
                                                (let ((_%$%tl187818187843%_
                                                       (##cdr _%$%tails187811187821%_))
                                                      (_%$%hd187817187841%_
                                                       (##car _%$%tails187811187821%_)))
                                                  (if (null? _%$%tl187818187843%_)
                                                      (let ((_%tail187846%_
                                                             _%$%hd187817187841%_))
                                                        (declare (not safe))
                                                        (_%$%K187816187838%_
                                                         _%tail187846%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%else187814187832%_))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else187814187832%_))))))
                                     (if (null? _%$%tails187811187821%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K187819187852%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%try-match187813187848%_)))))))))
                    (values _%precedence-list187805%_ _%suffix187616%_))))))))
  (define c4-linearize*__@
    (letrec ((_g188536_
              (lambda (_g188537_
                       #!optional
                       (_g188539_ '#!missing-argument)
                       #!rest
                       _g188538_)
                (if (##vector? _g188537_)
                    (let _g188540_ ((_g188542_ _g188539_) (_g188543_ #f))
                      (cond ((##not (##pair? _g188542_))
                             (##apply c4-linearize*__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g188539_))
                            ((##keyword? (##car _g188542_))
                             (let _g188541_ ((_g188542_ _g188542_)
                                             (_g188531_ absent-value)
                                             (_g188532_ absent-value)
                                             (_g188533_ absent-value)
                                             (_g188534_ absent-value)
                                             (_g188535_ absent-value))
                               (if (##pair? _g188542_)
                                   (let ((_g188544_ (##car _g188542_))
                                         (_g188545_ (##cdr _g188542_)))
                                     (cond ((##not (##pair? _g188545_))
                                            (##apply keyword-dispatch
                                                     _g188537_
                                                     _g188536_
                                                     _g188539_))
                                           ((and (##eq? _g188544_
                                                        'get-precedence-list:)
                                                 (##eq? _g188531_
                                                        absent-value))
                                            (_g188541_
                                             (##cdr _g188545_)
                                             (##car _g188545_)
                                             _g188532_
                                             _g188533_
                                             _g188534_
                                             _g188535_))
                                           ((and (##eq? _g188544_ 'suffix:)
                                                 (##eq? _g188532_
                                                        absent-value))
                                            (_g188541_
                                             (##cdr _g188545_)
                                             _g188531_
                                             (##car _g188545_)
                                             _g188533_
                                             _g188534_
                                             _g188535_))
                                           ((and (##eq? _g188544_
                                                        'super-suffix:)
                                                 (##eq? _g188533_
                                                        absent-value))
                                            (_g188541_
                                             (##cdr _g188545_)
                                             _g188531_
                                             _g188532_
                                             (##car _g188545_)
                                             _g188534_
                                             _g188535_))
                                           ((and (##eq? _g188544_ 'eq:)
                                                 (##eq? _g188534_
                                                        absent-value))
                                            (_g188541_
                                             (##cdr _g188545_)
                                             _g188531_
                                             _g188532_
                                             _g188533_
                                             (##car _g188545_)
                                             _g188535_))
                                           ((and (##eq? _g188544_ 'get-name:)
                                                 (##eq? _g188535_
                                                        absent-value))
                                            (_g188541_
                                             (##cdr _g188545_)
                                             _g188531_
                                             _g188532_
                                             _g188533_
                                             _g188534_
                                             (##car _g188545_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g188537_
                                                     _g188536_
                                                     _g188539_))))
                                   (if _g188543_
                                       (begin
                                         (##set-cdr! _g188543_ '())
                                         (##apply c4-linearize*__%
                                                  #f
                                                  _g188531_
                                                  _g188532_
                                                  _g188533_
                                                  _g188534_
                                                  _g188535_
                                                  _g188539_))
                                       (c4-linearize*__%
                                        #f
                                        _g188531_
                                        _g188532_
                                        _g188533_
                                        _g188534_
                                        _g188535_)))))
                            ((or (##eq? (##car _g188542_) '#!key)
                                 (##eq? (##car _g188542_) '#!rest))
                             (##apply keyword-dispatch
                                      _g188537_
                                      _g188536_
                                      _g188539_))
                            (else (_g188540_ (##cdr _g188542_) _g188542_))))
                    (##apply c4-linearize*__%
                             _g188537_
                             (symbolic-table-ref
                              _g188537_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g188537_
                              'suffix:
                              absent-value)
                             (symbolic-table-ref
                              _g188537_
                              'super-suffix:
                              absent-value)
                             (symbolic-table-ref _g188537_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g188537_
                              'get-name:
                              absent-value)
                             (if (##eq? _g188539_ '#!missing-argument)
                                 _g188538_
                                 (##cons _g188539_ _g188538_)))))))
      _g188536_))
  (define c4-linearize*
    (lambda _%$%args187567188340%_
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
       _%$%args187567188340%_)))
  (define c4-compute-class-slots
    (lambda (_%precedence-list187519%_
             _%direct-slot-list187520%_
             _%mixin-slot-names187521%_
             _%result187522%_)
      (let* ((_%next-slot187524%_ '1)
             (_%slot-table187526%_
              (let () (##fast-call make-symbolic-table__% '#f '0)))
             (_%r-slots187528%_ (cons 'class '()))
             (_%process-slot187550%_
              (lambda (_%slot187530%_)
                (if (symbol? _%slot187530%_)
                    '#!void
                    (error '"invalid slot name" _%slot187530%_))
                (if (eq? (let ()
                           (##fast-call
                            symbolic-table-ref
                            _%slot-table187526%_
                            _%slot187530%_
                            absent-value))
                         absent-value)
                    (begin
                      (let ()
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table187526%_
                         _%slot187530%_
                         _%next-slot187524%_))
                      (let ((__tmp188546
                             (let* ((_%sym187532%_ _%slot187530%_)
                                    (_%sym187539%_
                                     (let ((_%val187536%_ _%sym187532%_))
                                       (if (symbol? _%val187536%_)
                                           _%val187536%_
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
                                                _%val187536%_))
                                             '#!void)))))
                               (##fast-call __symbol->keyword _%sym187539%_))))
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table187526%_
                         __tmp188546
                         _%next-slot187524%_))
                      (set! _%r-slots187528%_
                            (cons _%slot187530%_ _%r-slots187528%_))
                      (set! _%next-slot187524%_
                            (##fx+ _%next-slot187524%_ '1)))
                    '#!void)))
             (_%process-slots187556%_
              (lambda (_%$%g187551187553%_)
                (for-each _%process-slot187550%_ _%$%g187551187553%_))))
        (for-each
         (lambda (_%mixin187559%_)
           (let ((__tmp188547 (_%mixin-slot-names187521%_ _%mixin187559%_)))
             (declare (not safe))
             (_%process-slots187556%_ __tmp188547)))
         (reverse _%precedence-list187519%_))
        (let ()
          (declare (not safe))
          (_%process-slots187556%_ _%direct-slot-list187520%_))
        (_%result187522%_
         (reverse! _%r-slots187528%_)
         _%slot-table187526%_)))))
