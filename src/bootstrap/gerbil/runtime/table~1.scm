(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#do-raw-table-lock|
    (lambda (_%$stx180815%_)
      (let* ((_%$%g180819180837%_
              (lambda (_%$%g180820180833%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g180820180833%_)))
             (_%$%g180818180893%_
              (lambda (_%$%g180820180841%_)
                (if (gx#stx-pair? _%$%g180820180841%_)
                    (let ((_%$%e180823180844%_
                           (gx#syntax-e _%$%g180820180841%_)))
                      (let ((_%$%hd180824180848%_ (##car _%$%e180823180844%_))
                            (_%$%tl180825180851%_ (##cdr _%$%e180823180844%_)))
                        (if (gx#stx-pair? _%$%tl180825180851%_)
                            (let ((_%$%e180826180854%_
                                   (gx#syntax-e _%$%tl180825180851%_)))
                              (let ((_%$%hd180827180858%_
                                     (##car _%$%e180826180854%_))
                                    (_%$%tl180828180861%_
                                     (##cdr _%$%e180826180854%_)))
                                (if (gx#stx-pair? _%$%tl180828180861%_)
                                    (let ((_%$%e180829180864%_
                                           (gx#syntax-e _%$%tl180828180861%_)))
                                      (let ((_%$%hd180830180868%_
                                             (##car _%$%e180829180864%_))
                                            (_%$%tl180831180871%_
                                             (##cdr _%$%e180829180864%_)))
                                        (if (gx#stx-null? _%$%tl180831180871%_)
                                            (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'lock)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '&raw-table-lock)
                                  (cons _%$%hd180827180858%_ '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__do-inline-lock!)
                            (cons (gx#datum->syntax '#f 'lock)
                                  (cons _%$%hd180830180868%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g180819180837%_
                                               _%$%g180820180841%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g180819180837%_
                                       _%$%g180820180841%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g180819180837%_ _%$%g180820180841%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g180819180837%_ _%$%g180820180841%_))))))
        (declare (not safe))
        (_%$%g180818180893%_ _%$stx180815%_))))
  (define |[:0:]#deftable|
    (lambda (_%stx180897%_)
      (let* ((_%$%g180900180922%_
              (lambda (_%$%g180901180918%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g180901180918%_)))
             (_%$%g180899181235%_
              (lambda (_%$%g180901180926%_)
                (if (gx#stx-pair? _%$%g180901180926%_)
                    (let ((_%$%e180905180929%_
                           (gx#syntax-e _%$%g180901180926%_)))
                      (let ((_%$%hd180906180933%_ (##car _%$%e180905180929%_))
                            (_%$%tl180907180936%_ (##cdr _%$%e180905180929%_)))
                        (if (gx#stx-pair? _%$%tl180907180936%_)
                            (let ((_%$%e180908180939%_
                                   (gx#syntax-e _%$%tl180907180936%_)))
                              (let ((_%$%hd180909180943%_
                                     (##car _%$%e180908180939%_))
                                    (_%$%tl180910180946%_
                                     (##cdr _%$%e180908180939%_)))
                                (if (gx#stx-pair? _%$%tl180910180946%_)
                                    (let ((_%$%e180911180949%_
                                           (gx#syntax-e _%$%tl180910180946%_)))
                                      (let ((_%$%hd180912180953%_
                                             (##car _%$%e180911180949%_))
                                            (_%$%tl180913180956%_
                                             (##cdr _%$%e180911180949%_)))
                                        (if (gx#stx-pair? _%$%tl180913180956%_)
                                            (let ((_%$%e180914180959%_
                                                   (gx#syntax-e
                                                    _%$%tl180913180956%_)))
                                              (let ((_%$%hd180915180963%_
                                                     (##car _%$%e180914180959%_))
                                                    (_%$%tl180916180966%_
                                                     (##cdr _%$%e180914180959%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl180916180966%_)
                                                    (let* ((_%$%g180991181046%_
                                                            (lambda (_%$%g180992181042%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g180992181042%_)))
                                                           (_%$%g180990181231%_
                                                            (lambda (_%$%g180992181050%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g180992181050%_)
                          (let ((_%$%e181005181053%_
                                 (gx#syntax-e _%$%g180992181050%_)))
                            (let ((_%$%hd181006181057%_
                                   (##car _%$%e181005181053%_))
                                  (_%$%tl181007181060%_
                                   (##cdr _%$%e181005181053%_)))
                              (if (gx#stx-pair? _%$%tl181007181060%_)
                                  (let ((_%$%e181008181063%_
                                         (gx#syntax-e _%$%tl181007181060%_)))
                                    (let ((_%$%hd181009181067%_
                                           (##car _%$%e181008181063%_))
                                          (_%$%tl181010181070%_
                                           (##cdr _%$%e181008181063%_)))
                                      (if (gx#stx-pair? _%$%tl181010181070%_)
                                          (let ((_%$%e181011181073%_
                                                 (gx#syntax-e
                                                  _%$%tl181010181070%_)))
                                            (let ((_%$%hd181012181077%_
                                                   (##car _%$%e181011181073%_))
                                                  (_%$%tl181013181080%_
                                                   (##cdr _%$%e181011181073%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl181013181080%_)
                                                  (let ((_%$%e181014181083%_
                                                         (gx#syntax-e
                                                          _%$%tl181013181080%_)))
                                                    (let ((_%$%hd181015181087%_
                                                           (##car _%$%e181014181083%_))
                                                          (_%$%tl181016181090%_
                                                           (##cdr _%$%e181014181083%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl181016181090%_)
                                                          (let ((_%$%e181017181093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl181016181090%_)))
                    (let ((_%$%hd181018181097%_ (##car _%$%e181017181093%_))
                          (_%$%tl181019181100%_ (##cdr _%$%e181017181093%_)))
                      (if (gx#stx-pair? _%$%tl181019181100%_)
                          (let ((_%$%e181020181103%_
                                 (gx#syntax-e _%$%tl181019181100%_)))
                            (let ((_%$%hd181021181107%_
                                   (##car _%$%e181020181103%_))
                                  (_%$%tl181022181110%_
                                   (##cdr _%$%e181020181103%_)))
                              (if (gx#stx-pair? _%$%tl181022181110%_)
                                  (let ((_%$%e181023181113%_
                                         (gx#syntax-e _%$%tl181022181110%_)))
                                    (let ((_%$%hd181024181117%_
                                           (##car _%$%e181023181113%_))
                                          (_%$%tl181025181120%_
                                           (##cdr _%$%e181023181113%_)))
                                      (if (gx#stx-pair? _%$%tl181025181120%_)
                                          (let ((_%$%e181026181123%_
                                                 (gx#syntax-e
                                                  _%$%tl181025181120%_)))
                                            (let ((_%$%hd181027181127%_
                                                   (##car _%$%e181026181123%_))
                                                  (_%$%tl181028181130%_
                                                   (##cdr _%$%e181026181123%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl181028181130%_)
                                                  (let ((_%$%e181029181133%_
                                                         (gx#syntax-e
                                                          _%$%tl181028181130%_)))
                                                    (let ((_%$%hd181030181137%_
                                                           (##car _%$%e181029181133%_))
                                                          (_%$%tl181031181140%_
                                                           (##cdr _%$%e181029181133%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl181031181140%_)
                                                          (let ((_%$%e181032181143%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl181031181140%_)))
                    (let ((_%$%hd181033181147%_ (##car _%$%e181032181143%_))
                          (_%$%tl181034181150%_ (##cdr _%$%e181032181143%_)))
                      (if (gx#stx-pair? _%$%tl181034181150%_)
                          (let ((_%$%e181035181153%_
                                 (gx#syntax-e _%$%tl181034181150%_)))
                            (let ((_%$%hd181036181157%_
                                   (##car _%$%e181035181153%_))
                                  (_%$%tl181037181160%_
                                   (##cdr _%$%e181035181153%_)))
                              (if (gx#stx-pair? _%$%tl181037181160%_)
                                  (let ((_%$%e181038181163%_
                                         (gx#syntax-e _%$%tl181037181160%_)))
                                    (let ((_%$%hd181039181167%_
                                           (##car _%$%e181038181163%_))
                                          (_%$%tl181040181170%_
                                           (##cdr _%$%e181038181163%_)))
                                      (if (gx#stx-null? _%$%tl181040181170%_)
                                          (cons (gx#datum->syntax '#f 'begin)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'def)
                                                            (cons (cons _%$%hd181006181057%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons '#f '()))
                                      (cons (cons (gx#datum->syntax '#f 'seed)
                                                  (cons '0 '()))
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'make-raw-table)
                                      (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons _%$%hd180912180953%_
                                                  (cons _%$%hd180915180963%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'seed)
                                                              '())))))
                                '())))
              (cons (cons (gx#datum->syntax '#f 'def)
                          (cons (cons _%$%hd181009181067%_
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons '#f '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'seed)
                                                        (cons '0 '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-raw-table/lock)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons _%$%hd180912180953%_
                                                        (cons _%$%hd180915180963%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'seed)
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'def)
                                (cons (cons _%$%hd181012181077%_
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'key)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'default)
                                                              '()))))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'table)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&raw-table-table)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'seed)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-seed)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__table-ref)
                            (cons (gx#datum->syntax '#f 'table)
                                  (cons (gx#datum->syntax '#f 'seed)
                                        (cons _%$%hd180912180953%_
                                              (cons _%$%hd180915180963%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'def)
                                      (cons (cons _%$%hd181015181087%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'tab)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'key)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'default)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'do-raw-table-lock)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (cons _%$%hd181012181077%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'default)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'def)
                                            (cons (cons _%$%hd181018181097%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'key)
                            (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'table)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-table)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'seed)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '&raw-table-seed)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f '__table-set!)
                                        (cons (gx#datum->syntax '#f 'table)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'seed)
                                                    (cons _%$%hd180912180953%_
                                                          (cons _%$%hd180915180963%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'key)
                              (cons (gx#datum->syntax '#f 'value)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'set!)
                          (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                      (cons (gx#datum->syntax '#f 'tab) '()))
                                (cons (cons (gx#datum->syntax '#f 'fx-)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '&raw-table-free)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              '()))
                                                  (cons '1 '())))
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons (gx#datum->syntax '#f 'def)
                                                  (cons (cons _%$%hd181021181107%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            (cons (gx#datum->syntax '#f 'key)
                                  (cons (gx#datum->syntax '#f 'value) '()))))
                (cons (cons (gx#datum->syntax '#f 'when)
                            (cons (cons (gx#datum->syntax '#f '<)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-free)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fxquotient)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'vector-length)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '&raw-table-table)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                '()))
                                    '()))
                        (cons '4 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '__raw-table-rehash!)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '())))
                      (cons (cons _%$%hd181018181097%_
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'value)
                                                    '()))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd181024181117%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'tab)
                                  (cons (gx#datum->syntax '#f 'key)
                                        (cons (gx#datum->syntax '#f 'value)
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'do-raw-table-lock)
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (cons _%$%hd181021181107%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'def)
                                                              (cons (cons _%$%hd181027181127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons _%$%hd181030181137%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'default)
                                                          '())))))
                            (cons (cons (gx#datum->syntax '#f 'let)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'table)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-table)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'seed)
                        (cons (cons (gx#datum->syntax '#f '&raw-table-seed)
                                    (cons (gx#datum->syntax '#f 'tab) '()))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '__table-update!)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'table)
                        (cons (gx#datum->syntax '#f 'seed)
                              (cons _%$%hd180912180953%_
                                    (cons _%$%hd180915180963%_
                                          (cons (gx#datum->syntax '#f 'key)
                                                (cons _%$%hd181030181137%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'default)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'lambda)
                                (cons '()
                                      (cons (cons (gx#datum->syntax '#f 'set!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-free)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'fx-)
                            (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  (cons '1 '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'def)
                            (cons (cons _%$%hd181030181137%_
                                        (cons (gx#datum->syntax '#f 'tab)
                                              (cons (gx#datum->syntax '#f 'key)
                                                    (cons _%$%hd181030181137%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (cons (cons (gx#datum->syntax '#f 'when)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '<)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-free)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-length)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '&raw-table-table)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'tab)
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons '4 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__raw-table-rehash!)
                        (cons (gx#datum->syntax '#f 'tab) '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd181027181127%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons _%$%hd181030181137%_
                              (cons (gx#datum->syntax '#f 'default) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'def)
                                  (cons (cons _%$%hd181033181147%_
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons _%$%hd181030181137%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'default)
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'do-raw-table-lock)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (cons _%$%hd181030181137%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'tab)
                                    (cons (gx#datum->syntax '#f 'key)
                                          (cons _%$%hd181030181137%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'default)
                                                      '())))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons (gx#datum->syntax '#f 'def)
                                        (cons (cons _%$%hd181036181157%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'table)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '&raw-table-table)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'tab)
                                                      '()))
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'seed)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '&raw-table-seed)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'tab)
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f '__table-del!)
                                    (cons (gx#datum->syntax '#f 'table)
                                          (cons (gx#datum->syntax '#f 'seed)
                                                (cons _%$%hd180912180953%_
                                                      (cons _%$%hd180915180963%_
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'key)
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx-)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons (cons _%$%hd181039181167%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        (cons (gx#datum->syntax '#f 'key) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'do-raw-table-lock)
                        (cons (gx#datum->syntax '#f 'tab)
                              (cons (cons _%$%hd181036181157%_
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'key)
                                                      '())))
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g180991181046%_
                                             _%$%g180992181050%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g180991181046%_
                                     _%$%g180992181050%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g180991181046%_ _%$%g180992181050%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g180991181046%_ _%$%g180992181050%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g180991181046%_
                                                     _%$%g180992181050%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g180991181046%_
                                             _%$%g180992181050%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g180991181046%_
                                     _%$%g180992181050%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g180991181046%_ _%$%g180992181050%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g180991181046%_ _%$%g180992181050%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g180991181046%_
                                                     _%$%g180992181050%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g180991181046%_
                                             _%$%g180992181050%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g180991181046%_
                                     _%$%g180992181050%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g180991181046%_ _%$%g180992181050%_)))))
                   (__tmp185742
                    (list (gx#stx-identifier
                           _%$%hd180909180943%_
                           '"make-"
                           _%$%hd180909180943%_)
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           '"make-"
                           _%$%hd180909180943%_
                           '"/lock")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-ref")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-ref/lock")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           '"__"
                           _%$%hd180909180943%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-set!/lock")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           '"__"
                           _%$%hd180909180943%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-update!/lock")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-delete!")
                          (gx#stx-identifier
                           _%$%hd180909180943%_
                           _%$%hd180909180943%_
                           '"-delete!/lock"))))
              (declare (not safe))
              (_%$%g180990181231%_ __tmp185742))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g180900180922%_
                                                       _%$%g180901180926%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g180900180922%_
                                               _%$%g180901180926%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g180900180922%_
                                       _%$%g180901180926%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g180900180922%_ _%$%g180901180926%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g180900180922%_ _%$%g180901180926%_))))))
        (declare (not safe))
        (_%$%g180899181235%_ _%stx180897%_))))
  (define |[:0:]#probe-step|
    (lambda (_%$stx181239%_)
      (let* ((_%$%g181243181265%_
              (lambda (_%$%g181244181261%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181244181261%_)))
             (_%$%g181242181334%_
              (lambda (_%$%g181244181269%_)
                (if (gx#stx-pair? _%$%g181244181269%_)
                    (let ((_%$%e181248181272%_
                           (gx#syntax-e _%$%g181244181269%_)))
                      (let ((_%$%hd181249181276%_ (##car _%$%e181248181272%_))
                            (_%$%tl181250181279%_ (##cdr _%$%e181248181272%_)))
                        (if (gx#stx-pair? _%$%tl181250181279%_)
                            (let ((_%$%e181251181282%_
                                   (gx#syntax-e _%$%tl181250181279%_)))
                              (let ((_%$%hd181252181286%_
                                     (##car _%$%e181251181282%_))
                                    (_%$%tl181253181289%_
                                     (##cdr _%$%e181251181282%_)))
                                (if (gx#stx-pair? _%$%tl181253181289%_)
                                    (let ((_%$%e181254181292%_
                                           (gx#syntax-e _%$%tl181253181289%_)))
                                      (let ((_%$%hd181255181296%_
                                             (##car _%$%e181254181292%_))
                                            (_%$%tl181256181299%_
                                             (##cdr _%$%e181254181292%_)))
                                        (if (gx#stx-pair? _%$%tl181256181299%_)
                                            (let ((_%$%e181257181302%_
                                                   (gx#syntax-e
                                                    _%$%tl181256181299%_)))
                                              (let ((_%$%hd181258181306%_
                                                     (##car _%$%e181257181302%_))
                                                    (_%$%tl181259181309%_
                                                     (##cdr _%$%e181257181302%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl181259181309%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'next-probe)
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons _%$%hd181252181286%_
                                                (cons _%$%hd181255181296%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fx*)
                          (cons _%$%hd181255181296%_
                                (cons _%$%hd181255181296%_ '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                    (cons (gx#datum->syntax '#f 'next-probe)
                                          (cons _%$%hd181258181306%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181243181265%_
                                                       _%$%g181244181269%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181243181265%_
                                               _%$%g181244181269%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181243181265%_
                                       _%$%g181244181269%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181243181265%_ _%$%g181244181269%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181243181265%_ _%$%g181244181269%_))))))
        (declare (not safe))
        (_%$%g181242181334%_ _%$stx181239%_))))
  (define |[:0:]#__table-ref|
    (lambda (_%$stx181338%_)
      (let* ((_%$%g181342181376%_
              (lambda (_%$%g181343181372%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181343181372%_)))
             (_%$%g181341181487%_
              (lambda (_%$%g181343181380%_)
                (if (gx#stx-pair? _%$%g181343181380%_)
                    (let ((_%$%e181350181383%_
                           (gx#syntax-e _%$%g181343181380%_)))
                      (let ((_%$%hd181351181387%_ (##car _%$%e181350181383%_))
                            (_%$%tl181352181390%_ (##cdr _%$%e181350181383%_)))
                        (if (gx#stx-pair? _%$%tl181352181390%_)
                            (let ((_%$%e181353181393%_
                                   (gx#syntax-e _%$%tl181352181390%_)))
                              (let ((_%$%hd181354181397%_
                                     (##car _%$%e181353181393%_))
                                    (_%$%tl181355181400%_
                                     (##cdr _%$%e181353181393%_)))
                                (if (gx#stx-pair? _%$%tl181355181400%_)
                                    (let ((_%$%e181356181403%_
                                           (gx#syntax-e _%$%tl181355181400%_)))
                                      (let ((_%$%hd181357181407%_
                                             (##car _%$%e181356181403%_))
                                            (_%$%tl181358181410%_
                                             (##cdr _%$%e181356181403%_)))
                                        (if (gx#stx-pair? _%$%tl181358181410%_)
                                            (let ((_%$%e181359181413%_
                                                   (gx#syntax-e
                                                    _%$%tl181358181410%_)))
                                              (let ((_%$%hd181360181417%_
                                                     (##car _%$%e181359181413%_))
                                                    (_%$%tl181361181420%_
                                                     (##cdr _%$%e181359181413%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181361181420%_)
                                                    (let ((_%$%e181362181423%_
                                                           (gx#syntax-e
                                                            _%$%tl181361181420%_)))
                                                      (let ((_%$%hd181363181427%_
                                                             (##car _%$%e181362181423%_))
                                                            (_%$%tl181364181430%_
                                                             (##cdr _%$%e181362181423%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181364181430%_)
                                                            (let ((_%$%e181365181433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181364181430%_)))
                      (let ((_%$%hd181366181437%_ (##car _%$%e181365181433%_))
                            (_%$%tl181367181440%_ (##cdr _%$%e181365181433%_)))
                        (if (gx#stx-pair? _%$%tl181367181440%_)
                            (let ((_%$%e181368181443%_
                                   (gx#syntax-e _%$%tl181367181440%_)))
                              (let ((_%$%hd181369181447%_
                                     (##car _%$%e181368181443%_))
                                    (_%$%tl181370181450%_
                                     (##cdr _%$%e181368181443%_)))
                                (if (gx#stx-null? _%$%tl181370181450%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd181360181417%_
                                            (cons _%$%hd181366181437%_ '()))
                                      (cons _%$%hd181357181407%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd181354181397%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'deleted)
                                                        (cons '#f '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd181354181397%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons _%$%hd181369181447%_ '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        (cons (cons (gx#datum->syntax '#f 'or)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                '())))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd181363181427%_
                                                    (cons _%$%hd181366181437%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-ref)
                                                          (cons _%$%hd181354181397%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'probe)
                                          (cons '1 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181342181376%_
                                       _%$%g181343181380%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181342181376%_ _%$%g181343181380%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181342181376%_ _%$%g181343181380%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181342181376%_
                                                       _%$%g181343181380%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181342181376%_
                                               _%$%g181343181380%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181342181376%_
                                       _%$%g181343181380%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181342181376%_ _%$%g181343181380%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181342181376%_ _%$%g181343181380%_))))))
        (declare (not safe))
        (_%$%g181341181487%_ _%$stx181338%_))))
  (define |[:0:]#__table-set!|
    (lambda (_%$stx181491%_)
      (let* ((_%$%g181495181537%_
              (lambda (_%$%g181496181533%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181496181533%_)))
             (_%$%g181494181676%_
              (lambda (_%$%g181496181541%_)
                (if (gx#stx-pair? _%$%g181496181541%_)
                    (let ((_%$%e181505181544%_
                           (gx#syntax-e _%$%g181496181541%_)))
                      (let ((_%$%hd181506181548%_ (##car _%$%e181505181544%_))
                            (_%$%tl181507181551%_ (##cdr _%$%e181505181544%_)))
                        (if (gx#stx-pair? _%$%tl181507181551%_)
                            (let ((_%$%e181508181554%_
                                   (gx#syntax-e _%$%tl181507181551%_)))
                              (let ((_%$%hd181509181558%_
                                     (##car _%$%e181508181554%_))
                                    (_%$%tl181510181561%_
                                     (##cdr _%$%e181508181554%_)))
                                (if (gx#stx-pair? _%$%tl181510181561%_)
                                    (let ((_%$%e181511181564%_
                                           (gx#syntax-e _%$%tl181510181561%_)))
                                      (let ((_%$%hd181512181568%_
                                             (##car _%$%e181511181564%_))
                                            (_%$%tl181513181571%_
                                             (##cdr _%$%e181511181564%_)))
                                        (if (gx#stx-pair? _%$%tl181513181571%_)
                                            (let ((_%$%e181514181574%_
                                                   (gx#syntax-e
                                                    _%$%tl181513181571%_)))
                                              (let ((_%$%hd181515181578%_
                                                     (##car _%$%e181514181574%_))
                                                    (_%$%tl181516181581%_
                                                     (##cdr _%$%e181514181574%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181516181581%_)
                                                    (let ((_%$%e181517181584%_
                                                           (gx#syntax-e
                                                            _%$%tl181516181581%_)))
                                                      (let ((_%$%hd181518181588%_
                                                             (##car _%$%e181517181584%_))
                                                            (_%$%tl181519181591%_
                                                             (##cdr _%$%e181517181584%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181519181591%_)
                                                            (let ((_%$%e181520181594%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181519181591%_)))
                      (let ((_%$%hd181521181598%_ (##car _%$%e181520181594%_))
                            (_%$%tl181522181601%_ (##cdr _%$%e181520181594%_)))
                        (if (gx#stx-pair? _%$%tl181522181601%_)
                            (let ((_%$%e181523181604%_
                                   (gx#syntax-e _%$%tl181522181601%_)))
                              (let ((_%$%hd181524181608%_
                                     (##car _%$%e181523181604%_))
                                    (_%$%tl181525181611%_
                                     (##cdr _%$%e181523181604%_)))
                                (if (gx#stx-pair? _%$%tl181525181611%_)
                                    (let ((_%$%e181526181614%_
                                           (gx#syntax-e _%$%tl181525181611%_)))
                                      (let ((_%$%hd181527181618%_
                                             (##car _%$%e181526181614%_))
                                            (_%$%tl181528181621%_
                                             (##cdr _%$%e181526181614%_)))
                                        (if (gx#stx-pair? _%$%tl181528181621%_)
                                            (let ((_%$%e181529181624%_
                                                   (gx#syntax-e
                                                    _%$%tl181528181621%_)))
                                              (let ((_%$%hd181530181628%_
                                                     (##car _%$%e181529181624%_))
                                                    (_%$%tl181531181631%_
                                                     (##cdr _%$%e181529181624%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl181531181631%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let*)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'h)
                                    (cons (cons (gx#datum->syntax '#f 'fxxor)
                                                (cons (cons _%$%hd181515181578%_
                                                            (cons _%$%hd181521181598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd181512181568%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'size)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-length)
                                                      (cons _%$%hd181509181558%_
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax '#f 'entries)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'fxquotient)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          (cons '2 '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fxarithmetic-shift-left)
                          (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                      (cons (gx#datum->syntax '#f 'h)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'entries)
                                                  '())))
                                (cons '1 '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f 'loop)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          '()))
              (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                    (cons (cons (gx#datum->syntax '#f 'deleted) (cons '#f '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'k)
                                (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                            (cons _%$%hd181509181558%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'probe)
                                                        '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'eq?)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'k)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'macro-unused-obj)
                                  '())
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'deleted)
                            (cons (cons (gx#datum->syntax '#f 'begin)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-set!)
                                                    (cons _%$%hd181509181558%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'deleted)
                        (cons _%$%hd181521181598%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd181509181558%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons '1 '())))
                              (cons _%$%hd181524181608%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd181530181628%_
                                                                '())
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'begin)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd181509181558%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons _%$%hd181521181598%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd181509181558%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons _%$%hd181524181608%_ '()))))
                  (cons (cons _%$%hd181527181618%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'eq?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'k)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'macro-deleted-obj)
                                        '())
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'loop)
                            (cons (cons (gx#datum->syntax '#f 'probe-step)
                                        (cons (gx#datum->syntax '#f 'start)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'size)
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'fx+)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons '1 '())))
                                        (cons (cons (gx#datum->syntax '#f 'or)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (cons _%$%hd181518181588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd181521181598%_
                                  (cons (gx#datum->syntax '#f 'k) '())))
                      (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                  (cons _%$%hd181509181558%_
                                        (cons (gx#datum->syntax '#f 'probe)
                                              (cons _%$%hd181521181598%_
                                                    '()))))
                            (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                        (cons _%$%hd181509181558%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd181524181608%_
                                                          '()))))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'else)
                            (cons (cons (gx#datum->syntax '#f 'loop)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'probe-step)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'start)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons (gx#datum->syntax '#f 'size) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181495181537%_
                                                       _%$%g181496181541%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181495181537%_
                                               _%$%g181496181541%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181495181537%_
                                       _%$%g181496181541%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181495181537%_ _%$%g181496181541%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181495181537%_ _%$%g181496181541%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181495181537%_
                                                       _%$%g181496181541%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181495181537%_
                                               _%$%g181496181541%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181495181537%_
                                       _%$%g181496181541%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181495181537%_ _%$%g181496181541%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181495181537%_ _%$%g181496181541%_))))))
        (declare (not safe))
        (_%$%g181494181676%_ _%$stx181491%_))))
  (define |[:0:]#__table-update!|
    (lambda (_%$stx181680%_)
      (let* ((_%$%g181684181730%_
              (lambda (_%$%g181685181726%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181685181726%_)))
             (_%$%g181683181883%_
              (lambda (_%$%g181685181734%_)
                (if (gx#stx-pair? _%$%g181685181734%_)
                    (let ((_%$%e181695181737%_
                           (gx#syntax-e _%$%g181685181734%_)))
                      (let ((_%$%hd181696181741%_ (##car _%$%e181695181737%_))
                            (_%$%tl181697181744%_ (##cdr _%$%e181695181737%_)))
                        (if (gx#stx-pair? _%$%tl181697181744%_)
                            (let ((_%$%e181698181747%_
                                   (gx#syntax-e _%$%tl181697181744%_)))
                              (let ((_%$%hd181699181751%_
                                     (##car _%$%e181698181747%_))
                                    (_%$%tl181700181754%_
                                     (##cdr _%$%e181698181747%_)))
                                (if (gx#stx-pair? _%$%tl181700181754%_)
                                    (let ((_%$%e181701181757%_
                                           (gx#syntax-e _%$%tl181700181754%_)))
                                      (let ((_%$%hd181702181761%_
                                             (##car _%$%e181701181757%_))
                                            (_%$%tl181703181764%_
                                             (##cdr _%$%e181701181757%_)))
                                        (if (gx#stx-pair? _%$%tl181703181764%_)
                                            (let ((_%$%e181704181767%_
                                                   (gx#syntax-e
                                                    _%$%tl181703181764%_)))
                                              (let ((_%$%hd181705181771%_
                                                     (##car _%$%e181704181767%_))
                                                    (_%$%tl181706181774%_
                                                     (##cdr _%$%e181704181767%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181706181774%_)
                                                    (let ((_%$%e181707181777%_
                                                           (gx#syntax-e
                                                            _%$%tl181706181774%_)))
                                                      (let ((_%$%hd181708181781%_
                                                             (##car _%$%e181707181777%_))
                                                            (_%$%tl181709181784%_
                                                             (##cdr _%$%e181707181777%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181709181784%_)
                                                            (let ((_%$%e181710181787%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181709181784%_)))
                      (let ((_%$%hd181711181791%_ (##car _%$%e181710181787%_))
                            (_%$%tl181712181794%_ (##cdr _%$%e181710181787%_)))
                        (if (gx#stx-pair? _%$%tl181712181794%_)
                            (let ((_%$%e181713181797%_
                                   (gx#syntax-e _%$%tl181712181794%_)))
                              (let ((_%$%hd181714181801%_
                                     (##car _%$%e181713181797%_))
                                    (_%$%tl181715181804%_
                                     (##cdr _%$%e181713181797%_)))
                                (if (gx#stx-pair? _%$%tl181715181804%_)
                                    (let ((_%$%e181716181807%_
                                           (gx#syntax-e _%$%tl181715181804%_)))
                                      (let ((_%$%hd181717181811%_
                                             (##car _%$%e181716181807%_))
                                            (_%$%tl181718181814%_
                                             (##cdr _%$%e181716181807%_)))
                                        (if (gx#stx-pair? _%$%tl181718181814%_)
                                            (let ((_%$%e181719181817%_
                                                   (gx#syntax-e
                                                    _%$%tl181718181814%_)))
                                              (let ((_%$%hd181720181821%_
                                                     (##car _%$%e181719181817%_))
                                                    (_%$%tl181721181824%_
                                                     (##cdr _%$%e181719181817%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181721181824%_)
                                                    (let ((_%$%e181722181827%_
                                                           (gx#syntax-e
                                                            _%$%tl181721181824%_)))
                                                      (let ((_%$%hd181723181831%_
                                                             (##car _%$%e181722181827%_))
                                                            (_%$%tl181724181834%_
                                                             (##cdr _%$%e181722181827%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl181724181834%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'let*)
                          (cons (cons (cons (gx#datum->syntax '#f 'h)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fxxor)
                                                        (cons (cons _%$%hd181705181771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd181711181791%_ '()))
                      (cons _%$%hd181702181761%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'size)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'vector-length)
                                                              (cons _%$%hd181699181751%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'entries)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'fxquotient)
                            (cons (gx#datum->syntax '#f 'size) (cons '2 '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'start)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'fxarithmetic-shift-left)
                                  (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                              (cons (gx#datum->syntax '#f 'h)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'entries)
                                                          '())))
                                        (cons '1 '())))
                            '()))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (gx#datum->syntax '#f 'loop)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'probe)
                            (cons (gx#datum->syntax '#f 'start) '()))
                      (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                            (cons (cons (gx#datum->syntax '#f 'deleted)
                                        (cons '#f '()))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'k)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-ref)
                                                    (cons _%$%hd181699181751%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (gx#datum->syntax '#f 'k)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-unused-obj)
                                          '())
                                    '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (cons (gx#datum->syntax '#f 'value)
                                                (cons (cons _%$%hd181714181801%_
                                                            (cons _%$%hd181717181811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'slot)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'or)
                          (cons (gx#datum->syntax '#f 'deleted)
                                (cons (gx#datum->syntax '#f 'probe) '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-set!)
                                                (cons _%$%hd181699181751%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'slot)
                                                            (cons _%$%hd181711181791%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-set!)
                                                      (cons _%$%hd181699181751%_
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx+)
                                (cons (gx#datum->syntax '#f 'slot)
                                      (cons '1 '())))
                          (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (cons _%$%hd181723181831%_ '())
                                (cons (cons _%$%hd181720181821%_ '()) '()))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'k)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-deleted-obj)
                                                '())
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'loop)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'probe-step)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'fx+)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons '1 '())))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'or)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (gx#datum->syntax '#f 'probe) '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))
                  (cons (cons (cons _%$%hd181708181781%_
                                    (cons _%$%hd181711181791%_
                                          (cons (gx#datum->syntax '#f 'k)
                                                '())))
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'value)
                                                      (cons (cons _%$%hd181714181801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                      (cons _%$%hd181699181751%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fx+)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'probe)
                                                              (cons '1 '())))
                                                  '())))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'vector-set!)
                                                            (cons _%$%hd181699181751%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (gx#datum->syntax '#f 'probe)
                                (cons _%$%hd181711181791%_ '()))))
              (cons (cons (gx#datum->syntax '#f 'vector-set!)
                          (cons _%$%hd181699181751%_
                                (cons (cons (gx#datum->syntax '#f 'fx+)
                                            (cons (gx#datum->syntax '#f 'probe)
                                                  (cons '1 '())))
                                      (cons (gx#datum->syntax '#f 'value)
                                            '()))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'else)
                                    (cons (cons (gx#datum->syntax '#f 'loop)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe-step)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          (cons (gx#datum->syntax '#f 'i)
                                (cons (gx#datum->syntax '#f 'size) '()))))
              (cons (cons (gx#datum->syntax '#f 'fx+)
                          (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                    (cons (gx#datum->syntax '#f 'deleted) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g181684181730%_ _%$%g181685181734%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181684181730%_
                                                       _%$%g181685181734%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181684181730%_
                                               _%$%g181685181734%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181684181730%_
                                       _%$%g181685181734%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181684181730%_ _%$%g181685181734%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181684181730%_ _%$%g181685181734%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181684181730%_
                                                       _%$%g181685181734%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181684181730%_
                                               _%$%g181685181734%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181684181730%_
                                       _%$%g181685181734%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181684181730%_ _%$%g181685181734%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181684181730%_ _%$%g181685181734%_))))))
        (declare (not safe))
        (_%$%g181683181883%_ _%$stx181680%_))))
  (define |[:0:]#__table-del!|
    (lambda (_%$stx181887%_)
      (let* ((_%$%g181891181925%_
              (lambda (_%$%g181892181921%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181892181921%_)))
             (_%$%g181890182036%_
              (lambda (_%$%g181892181929%_)
                (if (gx#stx-pair? _%$%g181892181929%_)
                    (let ((_%$%e181899181932%_
                           (gx#syntax-e _%$%g181892181929%_)))
                      (let ((_%$%hd181900181936%_ (##car _%$%e181899181932%_))
                            (_%$%tl181901181939%_ (##cdr _%$%e181899181932%_)))
                        (if (gx#stx-pair? _%$%tl181901181939%_)
                            (let ((_%$%e181902181942%_
                                   (gx#syntax-e _%$%tl181901181939%_)))
                              (let ((_%$%hd181903181946%_
                                     (##car _%$%e181902181942%_))
                                    (_%$%tl181904181949%_
                                     (##cdr _%$%e181902181942%_)))
                                (if (gx#stx-pair? _%$%tl181904181949%_)
                                    (let ((_%$%e181905181952%_
                                           (gx#syntax-e _%$%tl181904181949%_)))
                                      (let ((_%$%hd181906181956%_
                                             (##car _%$%e181905181952%_))
                                            (_%$%tl181907181959%_
                                             (##cdr _%$%e181905181952%_)))
                                        (if (gx#stx-pair? _%$%tl181907181959%_)
                                            (let ((_%$%e181908181962%_
                                                   (gx#syntax-e
                                                    _%$%tl181907181959%_)))
                                              (let ((_%$%hd181909181966%_
                                                     (##car _%$%e181908181962%_))
                                                    (_%$%tl181910181969%_
                                                     (##cdr _%$%e181908181962%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181910181969%_)
                                                    (let ((_%$%e181911181972%_
                                                           (gx#syntax-e
                                                            _%$%tl181910181969%_)))
                                                      (let ((_%$%hd181912181976%_
                                                             (##car _%$%e181911181972%_))
                                                            (_%$%tl181913181979%_
                                                             (##cdr _%$%e181911181972%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181913181979%_)
                                                            (let ((_%$%e181914181982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181913181979%_)))
                      (let ((_%$%hd181915181986%_ (##car _%$%e181914181982%_))
                            (_%$%tl181916181989%_ (##cdr _%$%e181914181982%_)))
                        (if (gx#stx-pair? _%$%tl181916181989%_)
                            (let ((_%$%e181917181992%_
                                   (gx#syntax-e _%$%tl181916181989%_)))
                              (let ((_%$%hd181918181996%_
                                     (##car _%$%e181917181992%_))
                                    (_%$%tl181919181999%_
                                     (##cdr _%$%e181917181992%_)))
                                (if (gx#stx-null? _%$%tl181919181999%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd181909181966%_
                                            (cons _%$%hd181915181986%_ '()))
                                      (cons _%$%hd181906181956%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd181903181946%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd181903181946%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'void) '())
                                        '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd181912181976%_
                                                    (cons _%$%hd181915181986%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd181903181946%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-deleted-obj)
                                          '())
                                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd181903181946%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-absent-obj)
                                                '())
                                          '()))))
                  (cons (cons _%$%hd181918181996%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    '())))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181891181925%_
                                       _%$%g181892181929%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181891181925%_ _%$%g181892181929%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181891181925%_ _%$%g181892181929%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181891181925%_
                                                       _%$%g181892181929%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181891181925%_
                                               _%$%g181892181929%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181891181925%_
                                       _%$%g181892181929%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181891181925%_ _%$%g181892181929%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181891181925%_ _%$%g181892181929%_))))))
        (declare (not safe))
        (_%$%g181890182036%_ _%$stx181887%_))))
  (define |[:0:]#do-gc-table-lock|
    (lambda (_%$stx182040%_)
      (let* ((_%$%g182044182062%_
              (lambda (_%$%g182045182058%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g182045182058%_)))
             (_%$%g182043182117%_
              (lambda (_%$%g182045182066%_)
                (if (gx#stx-pair? _%$%g182045182066%_)
                    (let ((_%$%e182048182069%_
                           (gx#syntax-e _%$%g182045182066%_)))
                      (let ((_%$%hd182049182073%_ (##car _%$%e182048182069%_))
                            (_%$%tl182050182076%_ (##cdr _%$%e182048182069%_)))
                        (if (gx#stx-pair? _%$%tl182050182076%_)
                            (let ((_%$%e182051182079%_
                                   (gx#syntax-e _%$%tl182050182076%_)))
                              (let ((_%$%hd182052182083%_
                                     (##car _%$%e182051182079%_))
                                    (_%$%tl182053182086%_
                                     (##cdr _%$%e182051182079%_)))
                                (if (gx#stx-pair? _%$%tl182053182086%_)
                                    (let ((_%$%e182054182089%_
                                           (gx#syntax-e _%$%tl182053182086%_)))
                                      (let ((_%$%hd182055182093%_
                                             (##car _%$%e182054182089%_))
                                            (_%$%tl182056182096%_
                                             (##cdr _%$%e182054182089%_)))
                                        (if (gx#stx-null? _%$%tl182056182096%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   '__do-inline-lock!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&gc-table-lock)
                                                              (cons _%$%hd182052182083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons _%$%hd182055182093%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g182044182062%_
                                               _%$%g182045182066%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g182044182062%_
                                       _%$%g182045182066%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g182044182062%_ _%$%g182045182066%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g182044182062%_ _%$%g182045182066%_))))))
        (declare (not safe))
        (_%$%g182043182117%_ _%$stx182040%_)))))
