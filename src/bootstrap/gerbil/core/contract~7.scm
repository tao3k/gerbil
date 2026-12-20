(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ContractRules[:0:]#maybe|
    (lambda (_%$stx83507%_)
      (let* ((_%$%g8351183525%_
              (lambda (_%$%g8351283521%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8351283521%_)))
             (_%$%g8351083567%_
              (lambda (_%$%g8351283529%_)
                (if (gx#stx-pair? _%$%g8351283529%_)
                    (let ((_%$%e8351483532%_ (gx#syntax-e _%$%g8351283529%_)))
                      (let ((_%$%hd8351583536%_ (##car _%$%e8351483532%_))
                            (_%$%tl8351683539%_ (##cdr _%$%e8351483532%_)))
                        (if (gx#stx-pair? _%$%tl8351683539%_)
                            (let ((_%$%e8351783542%_
                                   (gx#syntax-e _%$%tl8351683539%_)))
                              (let ((_%$%hd8351883546%_
                                     (##car _%$%e8351783542%_))
                                    (_%$%tl8351983549%_
                                     (##cdr _%$%e8351783542%_)))
                                (if (gx#stx-null? _%$%tl8351983549%_)
                                    (cons (gx#datum->syntax '#f '?)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'or)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'not)
                                                            (cons _%$%hd8351883546%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8351183525%_ _%$%g8351283529%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8351183525%_ _%$%g8351283529%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8351183525%_ _%$%g8351283529%_))))))
        (declare (not safe))
        (_%$%g8351083567%_ _%$stx83507%_))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range?|
    (lambda (_%$stx83571%_)
      (let* ((_%__stx148818148820%_ _%$stx83571%_)
             (_%$%g8357683605%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx148818148820%_))))
        (let ((_%__kont148821148822%_
               (lambda (_%$%g8357883701%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8357883701%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont148823148824%_
               (lambda (_%$%g8358983642%_ _%$%g8359083644%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx>=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8359083644%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'fx<)
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8358983642%_ '())))
                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   '()))))))
          (let ((_%__match148863148864%_
                 (lambda (_%$%e8359183612%_
                          _%$%hd8359283616%_
                          _%$%tl8359383619%_
                          _%$%e8359483622%_
                          _%$%hd8359583626%_
                          _%$%tl8359683629%_)
                   (if (gx#stx-pair? _%$%tl8359683629%_)
                       (let ((_%$%e8359783632%_
                              (gx#syntax-e _%$%tl8359683629%_)))
                         (let ((_%$%tl8359983639%_ (##cdr _%$%e8359783632%_))
                               (_%$%hd8359883636%_ (##car _%$%e8359783632%_)))
                           (if (gx#stx-null? _%$%tl8359983639%_)
                               (_%__kont148823148824%_
                                _%$%hd8359883636%_
                                _%$%hd8359583626%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8357683605%_)))))
                       (let () (declare (not safe)) (_%$%g8357683605%_))))))
            (if (gx#stx-pair? _%__stx148818148820%_)
                (let ((_%$%e8357983667%_ (gx#syntax-e _%__stx148818148820%_)))
                  (let ((_%$%tl8358183674%_ (##cdr _%$%e8357983667%_))
                        (_%$%hd8358083671%_ (##car _%$%e8357983667%_)))
                    (if (gx#stx-pair? _%$%tl8358183674%_)
                        (let ((_%$%e8358283677%_
                               (gx#syntax-e _%$%tl8358183674%_)))
                          (let ((_%$%tl8358483684%_ (##cdr _%$%e8358283677%_))
                                (_%$%hd8358383681%_ (##car _%$%e8358283677%_)))
                            (if (gx#stx-datum? _%$%hd8358383681%_)
                                (let ((_%$%e8358583687%_
                                       (gx#stx-e _%$%hd8358383681%_)))
                                  (if (equal? _%$%e8358583687%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8358483684%_)
                                          (let ((_%$%e8358683691%_
                                                 (gx#syntax-e
                                                  _%$%tl8358483684%_)))
                                            (let ((_%$%tl8358883698%_
                                                   (##cdr _%$%e8358683691%_))
                                                  (_%$%hd8358783695%_
                                                   (##car _%$%e8358683691%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8358883698%_)
                                                  (_%__kont148821148822%_
                                                   _%$%hd8358783695%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8357683605%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8357683605%_)))
                                      (_%__match148863148864%_
                                       _%$%e8357983667%_
                                       _%$%hd8358083671%_
                                       _%$%tl8358183674%_
                                       _%$%e8358283677%_
                                       _%$%hd8358383681%_
                                       _%$%tl8358483684%_)))
                                (_%__match148863148864%_
                                 _%$%e8357983667%_
                                 _%$%hd8358083671%_
                                 _%$%tl8358183674%_
                                 _%$%e8358283677%_
                                 _%$%hd8358383681%_
                                 _%$%tl8358483684%_))))
                        (let () (declare (not safe)) (_%$%g8357683605%_)))))
                (let () (declare (not safe)) (_%$%g8357683605%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range-inclusive?|
    (lambda (_%$stx83721%_)
      (let* ((_%__stx148874148876%_ _%$stx83721%_)
             (_%$%g8372683755%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx148874148876%_))))
        (let ((_%__kont148877148878%_
               (lambda (_%$%g8372883851%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8372883851%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont148879148880%_
               (lambda (_%$%g8373983792%_ _%$%g8374083794%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons _%$%g8374083794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8373983792%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '()))))))
          (let ((_%__match148919148920%_
                 (lambda (_%$%e8374183762%_
                          _%$%hd8374283766%_
                          _%$%tl8374383769%_
                          _%$%e8374483772%_
                          _%$%hd8374583776%_
                          _%$%tl8374683779%_)
                   (if (gx#stx-pair? _%$%tl8374683779%_)
                       (let ((_%$%e8374783782%_
                              (gx#syntax-e _%$%tl8374683779%_)))
                         (let ((_%$%tl8374983789%_ (##cdr _%$%e8374783782%_))
                               (_%$%hd8374883786%_ (##car _%$%e8374783782%_)))
                           (if (gx#stx-null? _%$%tl8374983789%_)
                               (_%__kont148879148880%_
                                _%$%hd8374883786%_
                                _%$%hd8374583776%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8372683755%_)))))
                       (let () (declare (not safe)) (_%$%g8372683755%_))))))
            (if (gx#stx-pair? _%__stx148874148876%_)
                (let ((_%$%e8372983817%_ (gx#syntax-e _%__stx148874148876%_)))
                  (let ((_%$%tl8373183824%_ (##cdr _%$%e8372983817%_))
                        (_%$%hd8373083821%_ (##car _%$%e8372983817%_)))
                    (if (gx#stx-pair? _%$%tl8373183824%_)
                        (let ((_%$%e8373283827%_
                               (gx#syntax-e _%$%tl8373183824%_)))
                          (let ((_%$%tl8373483834%_ (##cdr _%$%e8373283827%_))
                                (_%$%hd8373383831%_ (##car _%$%e8373283827%_)))
                            (if (gx#stx-datum? _%$%hd8373383831%_)
                                (let ((_%$%e8373583837%_
                                       (gx#stx-e _%$%hd8373383831%_)))
                                  (if (equal? _%$%e8373583837%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8373483834%_)
                                          (let ((_%$%e8373683841%_
                                                 (gx#syntax-e
                                                  _%$%tl8373483834%_)))
                                            (let ((_%$%tl8373883848%_
                                                   (##cdr _%$%e8373683841%_))
                                                  (_%$%hd8373783845%_
                                                   (##car _%$%e8373683841%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8373883848%_)
                                                  (_%__kont148877148878%_
                                                   _%$%hd8373783845%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8372683755%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8372683755%_)))
                                      (_%__match148919148920%_
                                       _%$%e8372983817%_
                                       _%$%hd8373083821%_
                                       _%$%tl8373183824%_
                                       _%$%e8373283827%_
                                       _%$%hd8373383831%_
                                       _%$%tl8373483834%_)))
                                (_%__match148919148920%_
                                 _%$%e8372983817%_
                                 _%$%hd8373083821%_
                                 _%$%tl8373183824%_
                                 _%$%e8373283827%_
                                 _%$%hd8373383831%_
                                 _%$%tl8373483834%_))))
                        (let () (declare (not safe)) (_%$%g8372683755%_)))))
                (let () (declare (not safe)) (_%$%g8372683755%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#one-of|
    (lambda (_%$stx83871%_)
      (let* ((_%$%g8387583895%_
              (lambda (_%$%g8387683891%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8387683891%_)))
             (_%$%g8387483964%_
              (lambda (_%$%g8387683899%_)
                (if (gx#stx-pair? _%$%g8387683899%_)
                    (let ((_%$%e8387883902%_ (gx#syntax-e _%$%g8387683899%_)))
                      (let ((_%$%hd8387983906%_ (##car _%$%e8387883902%_))
                            (_%$%tl8388083909%_ (##cdr _%$%e8387883902%_)))
                        (if (gx#stx-pair/null? _%$%tl8388083909%_)
                            (let ((_g158901_
                                   (gx#syntax-split-splice
                                    _%$%tl8388083909%_
                                    '0)))
                              (begin
                                (let ((_g158902_
                                       (if (##values? _g158901_)
                                           (##values-length _g158901_)
                                           1)))
                                  (if (not (##fx= _g158902_ 2))
                                      (error "Context expects 2 values"
                                             _g158902_)))
                                (let ((_%$%target8388183912%_
                                       (##values-ref _g158901_ 0))
                                      (_%$%tl8388383915%_
                                       (##values-ref _g158901_ 1)))
                                  (if (gx#stx-null? _%$%tl8388383915%_)
                                      (letrec ((_%$%loop8388483918%_
                                                (lambda (_%$%hd8388283922%_
                                                         _%$%val8388883925%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd8388283922%_)
                                                      (let ((_%$%e8388583927%_
                                                             (gx#syntax-e
                                                              _%$%hd8388283922%_)))
                                                        (let ((_%$%lp-hd8388683931%_
                                                               (##car _%$%e8388583927%_))
                                                              (_%$%lp-tl8388783934%_
                                                               (##cdr _%$%e8388583927%_)))
                                                          (let ((__tmp158903
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd8388683931%_ _%$%val8388883925%_)))
                    (declare (not safe))
                    (_%$%loop8388483918%_ _%$%lp-tl8388783934%_ __tmp158903))))
              (let ((_%$%val8388983937%_ (reverse _%$%val8388883925%_)))
                (cons (gx#datum->syntax '#f 'lambda)
                      (cons (cons (gx#datum->syntax '#f 'o) '())
                            (cons (cons (gx#datum->syntax '#f 'or)
                                        (foldr (lambda (_%$%g8395583958%_
                                                        _%$%g8395683961%_)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'eq?)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'o)
                           (cons (cons (gx#datum->syntax '#f 'quasiquote)
                                       (cons _%$%g8395583958%_ '()))
                                 '())))
               _%$%g8395683961%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%val8388983937%_))
                                  '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop8388483918%_
                                           _%$%target8388183912%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g8387583895%_
                                         _%$%g8387683899%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8387583895%_ _%$%g8387683899%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8387583895%_ _%$%g8387683899%_))))))
        (declare (not safe))
        (_%$%g8387483964%_ _%$stx83871%_)))))
