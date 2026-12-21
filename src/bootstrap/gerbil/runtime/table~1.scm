(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#do-raw-table-lock|
    (lambda (_%$stx181048%_)
      (let* ((_%$%g181052181070%_
              (lambda (_%$%g181053181066%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181053181066%_)))
             (_%$%g181051181126%_
              (lambda (_%$%g181053181074%_)
                (if (gx#stx-pair? _%$%g181053181074%_)
                    (let ((_%$%e181056181077%_
                           (gx#syntax-e _%$%g181053181074%_)))
                      (let ((_%$%hd181057181081%_ (##car _%$%e181056181077%_))
                            (_%$%tl181058181084%_ (##cdr _%$%e181056181077%_)))
                        (if (gx#stx-pair? _%$%tl181058181084%_)
                            (let ((_%$%e181059181087%_
                                   (gx#syntax-e _%$%tl181058181084%_)))
                              (let ((_%$%hd181060181091%_
                                     (##car _%$%e181059181087%_))
                                    (_%$%tl181061181094%_
                                     (##cdr _%$%e181059181087%_)))
                                (if (gx#stx-pair? _%$%tl181061181094%_)
                                    (let ((_%$%e181062181097%_
                                           (gx#syntax-e _%$%tl181061181094%_)))
                                      (let ((_%$%hd181063181101%_
                                             (##car _%$%e181062181097%_))
                                            (_%$%tl181064181104%_
                                             (##cdr _%$%e181062181097%_)))
                                        (if (gx#stx-null? _%$%tl181064181104%_)
                                            (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'lock)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '&raw-table-lock)
                                  (cons _%$%hd181060181091%_ '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__do-inline-lock!)
                            (cons (gx#datum->syntax '#f 'lock)
                                  (cons _%$%hd181063181101%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181052181070%_
                                               _%$%g181053181074%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181052181070%_
                                       _%$%g181053181074%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181052181070%_ _%$%g181053181074%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181052181070%_ _%$%g181053181074%_))))))
        (declare (not safe))
        (_%$%g181051181126%_ _%$stx181048%_))))
  (define |[:0:]#deftable|
    (lambda (_%stx181130%_)
      (let* ((_%$%g181133181155%_
              (lambda (_%$%g181134181151%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181134181151%_)))
             (_%$%g181132181468%_
              (lambda (_%$%g181134181159%_)
                (if (gx#stx-pair? _%$%g181134181159%_)
                    (let ((_%$%e181138181162%_
                           (gx#syntax-e _%$%g181134181159%_)))
                      (let ((_%$%hd181139181166%_ (##car _%$%e181138181162%_))
                            (_%$%tl181140181169%_ (##cdr _%$%e181138181162%_)))
                        (if (gx#stx-pair? _%$%tl181140181169%_)
                            (let ((_%$%e181141181172%_
                                   (gx#syntax-e _%$%tl181140181169%_)))
                              (let ((_%$%hd181142181176%_
                                     (##car _%$%e181141181172%_))
                                    (_%$%tl181143181179%_
                                     (##cdr _%$%e181141181172%_)))
                                (if (gx#stx-pair? _%$%tl181143181179%_)
                                    (let ((_%$%e181144181182%_
                                           (gx#syntax-e _%$%tl181143181179%_)))
                                      (let ((_%$%hd181145181186%_
                                             (##car _%$%e181144181182%_))
                                            (_%$%tl181146181189%_
                                             (##cdr _%$%e181144181182%_)))
                                        (if (gx#stx-pair? _%$%tl181146181189%_)
                                            (let ((_%$%e181147181192%_
                                                   (gx#syntax-e
                                                    _%$%tl181146181189%_)))
                                              (let ((_%$%hd181148181196%_
                                                     (##car _%$%e181147181192%_))
                                                    (_%$%tl181149181199%_
                                                     (##cdr _%$%e181147181192%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl181149181199%_)
                                                    (let* ((_%$%g181224181279%_
                                                            (lambda (_%$%g181225181275%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g181225181275%_)))
                                                           (_%$%g181223181464%_
                                                            (lambda (_%$%g181225181283%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g181225181283%_)
                          (let ((_%$%e181238181286%_
                                 (gx#syntax-e _%$%g181225181283%_)))
                            (let ((_%$%hd181239181290%_
                                   (##car _%$%e181238181286%_))
                                  (_%$%tl181240181293%_
                                   (##cdr _%$%e181238181286%_)))
                              (if (gx#stx-pair? _%$%tl181240181293%_)
                                  (let ((_%$%e181241181296%_
                                         (gx#syntax-e _%$%tl181240181293%_)))
                                    (let ((_%$%hd181242181300%_
                                           (##car _%$%e181241181296%_))
                                          (_%$%tl181243181303%_
                                           (##cdr _%$%e181241181296%_)))
                                      (if (gx#stx-pair? _%$%tl181243181303%_)
                                          (let ((_%$%e181244181306%_
                                                 (gx#syntax-e
                                                  _%$%tl181243181303%_)))
                                            (let ((_%$%hd181245181310%_
                                                   (##car _%$%e181244181306%_))
                                                  (_%$%tl181246181313%_
                                                   (##cdr _%$%e181244181306%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl181246181313%_)
                                                  (let ((_%$%e181247181316%_
                                                         (gx#syntax-e
                                                          _%$%tl181246181313%_)))
                                                    (let ((_%$%hd181248181320%_
                                                           (##car _%$%e181247181316%_))
                                                          (_%$%tl181249181323%_
                                                           (##cdr _%$%e181247181316%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl181249181323%_)
                                                          (let ((_%$%e181250181326%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl181249181323%_)))
                    (let ((_%$%hd181251181330%_ (##car _%$%e181250181326%_))
                          (_%$%tl181252181333%_ (##cdr _%$%e181250181326%_)))
                      (if (gx#stx-pair? _%$%tl181252181333%_)
                          (let ((_%$%e181253181336%_
                                 (gx#syntax-e _%$%tl181252181333%_)))
                            (let ((_%$%hd181254181340%_
                                   (##car _%$%e181253181336%_))
                                  (_%$%tl181255181343%_
                                   (##cdr _%$%e181253181336%_)))
                              (if (gx#stx-pair? _%$%tl181255181343%_)
                                  (let ((_%$%e181256181346%_
                                         (gx#syntax-e _%$%tl181255181343%_)))
                                    (let ((_%$%hd181257181350%_
                                           (##car _%$%e181256181346%_))
                                          (_%$%tl181258181353%_
                                           (##cdr _%$%e181256181346%_)))
                                      (if (gx#stx-pair? _%$%tl181258181353%_)
                                          (let ((_%$%e181259181356%_
                                                 (gx#syntax-e
                                                  _%$%tl181258181353%_)))
                                            (let ((_%$%hd181260181360%_
                                                   (##car _%$%e181259181356%_))
                                                  (_%$%tl181261181363%_
                                                   (##cdr _%$%e181259181356%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl181261181363%_)
                                                  (let ((_%$%e181262181366%_
                                                         (gx#syntax-e
                                                          _%$%tl181261181363%_)))
                                                    (let ((_%$%hd181263181370%_
                                                           (##car _%$%e181262181366%_))
                                                          (_%$%tl181264181373%_
                                                           (##cdr _%$%e181262181366%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl181264181373%_)
                                                          (let ((_%$%e181265181376%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl181264181373%_)))
                    (let ((_%$%hd181266181380%_ (##car _%$%e181265181376%_))
                          (_%$%tl181267181383%_ (##cdr _%$%e181265181376%_)))
                      (if (gx#stx-pair? _%$%tl181267181383%_)
                          (let ((_%$%e181268181386%_
                                 (gx#syntax-e _%$%tl181267181383%_)))
                            (let ((_%$%hd181269181390%_
                                   (##car _%$%e181268181386%_))
                                  (_%$%tl181270181393%_
                                   (##cdr _%$%e181268181386%_)))
                              (if (gx#stx-pair? _%$%tl181270181393%_)
                                  (let ((_%$%e181271181396%_
                                         (gx#syntax-e _%$%tl181270181393%_)))
                                    (let ((_%$%hd181272181400%_
                                           (##car _%$%e181271181396%_))
                                          (_%$%tl181273181403%_
                                           (##cdr _%$%e181271181396%_)))
                                      (if (gx#stx-null? _%$%tl181273181403%_)
                                          (cons (gx#datum->syntax '#f 'begin)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'def)
                                                            (cons (cons _%$%hd181239181290%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons '#f '()))
                                      (cons (cons (gx#datum->syntax '#f 'seed)
                                                  (cons '0 '()))
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'make-raw-table)
                                      (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons _%$%hd181145181186%_
                                                  (cons _%$%hd181148181196%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'seed)
                                                              '())))))
                                '())))
              (cons (cons (gx#datum->syntax '#f 'def)
                          (cons (cons _%$%hd181242181300%_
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
                                                  (cons _%$%hd181145181186%_
                                                        (cons _%$%hd181148181196%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'seed)
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'def)
                                (cons (cons _%$%hd181245181310%_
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
                                        (cons _%$%hd181145181186%_
                                              (cons _%$%hd181148181196%_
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
                                      (cons (cons _%$%hd181248181320%_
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
                                                              (cons (cons _%$%hd181245181310%_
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
                                            (cons (cons _%$%hd181251181330%_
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
                                                    (cons _%$%hd181145181186%_
                                                          (cons _%$%hd181148181196%_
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
                                                  (cons (cons _%$%hd181254181340%_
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
                      (cons (cons _%$%hd181251181330%_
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
                                                        (cons (cons _%$%hd181257181350%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'tab)
                                  (cons (gx#datum->syntax '#f 'key)
                                        (cons (gx#datum->syntax '#f 'value)
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'do-raw-table-lock)
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (cons _%$%hd181254181340%_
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
                                                              (cons (cons _%$%hd181260181360%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons _%$%hd181263181370%_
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
                              (cons _%$%hd181145181186%_
                                    (cons _%$%hd181148181196%_
                                          (cons (gx#datum->syntax '#f 'key)
                                                (cons _%$%hd181263181370%_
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
                            (cons (cons _%$%hd181263181370%_
                                        (cons (gx#datum->syntax '#f 'tab)
                                              (cons (gx#datum->syntax '#f 'key)
                                                    (cons _%$%hd181263181370%_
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
                                        (cons (cons _%$%hd181260181360%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons _%$%hd181263181370%_
                              (cons (gx#datum->syntax '#f 'default) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'def)
                                  (cons (cons _%$%hd181266181380%_
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons _%$%hd181263181370%_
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
                                                          (cons (cons _%$%hd181263181370%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'tab)
                                    (cons (gx#datum->syntax '#f 'key)
                                          (cons _%$%hd181263181370%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'default)
                                                      '())))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons (gx#datum->syntax '#f 'def)
                                        (cons (cons _%$%hd181269181390%_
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
                                                (cons _%$%hd181145181186%_
                                                      (cons _%$%hd181148181196%_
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
                                              (cons (cons _%$%hd181272181400%_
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
                              (cons (cons _%$%hd181269181390%_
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
                                            (_%$%g181224181279%_
                                             _%$%g181225181283%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g181224181279%_
                                     _%$%g181225181283%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g181224181279%_ _%$%g181225181283%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g181224181279%_ _%$%g181225181283%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g181224181279%_
                                                     _%$%g181225181283%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g181224181279%_
                                             _%$%g181225181283%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g181224181279%_
                                     _%$%g181225181283%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g181224181279%_ _%$%g181225181283%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g181224181279%_ _%$%g181225181283%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g181224181279%_
                                                     _%$%g181225181283%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g181224181279%_
                                             _%$%g181225181283%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g181224181279%_
                                     _%$%g181225181283%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g181224181279%_ _%$%g181225181283%_)))))
                   (__tmp185985
                    (list (gx#stx-identifier
                           _%$%hd181142181176%_
                           '"make-"
                           _%$%hd181142181176%_)
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           '"make-"
                           _%$%hd181142181176%_
                           '"/lock")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-ref")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-ref/lock")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           '"__"
                           _%$%hd181142181176%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-set!/lock")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           '"__"
                           _%$%hd181142181176%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-update!/lock")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-delete!")
                          (gx#stx-identifier
                           _%$%hd181142181176%_
                           _%$%hd181142181176%_
                           '"-delete!/lock"))))
              (declare (not safe))
              (_%$%g181223181464%_ __tmp185985))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181133181155%_
                                                       _%$%g181134181159%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181133181155%_
                                               _%$%g181134181159%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181133181155%_
                                       _%$%g181134181159%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181133181155%_ _%$%g181134181159%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181133181155%_ _%$%g181134181159%_))))))
        (declare (not safe))
        (_%$%g181132181468%_ _%stx181130%_))))
  (define |[:0:]#probe-step|
    (lambda (_%$stx181472%_)
      (let* ((_%$%g181476181498%_
              (lambda (_%$%g181477181494%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181477181494%_)))
             (_%$%g181475181567%_
              (lambda (_%$%g181477181502%_)
                (if (gx#stx-pair? _%$%g181477181502%_)
                    (let ((_%$%e181481181505%_
                           (gx#syntax-e _%$%g181477181502%_)))
                      (let ((_%$%hd181482181509%_ (##car _%$%e181481181505%_))
                            (_%$%tl181483181512%_ (##cdr _%$%e181481181505%_)))
                        (if (gx#stx-pair? _%$%tl181483181512%_)
                            (let ((_%$%e181484181515%_
                                   (gx#syntax-e _%$%tl181483181512%_)))
                              (let ((_%$%hd181485181519%_
                                     (##car _%$%e181484181515%_))
                                    (_%$%tl181486181522%_
                                     (##cdr _%$%e181484181515%_)))
                                (if (gx#stx-pair? _%$%tl181486181522%_)
                                    (let ((_%$%e181487181525%_
                                           (gx#syntax-e _%$%tl181486181522%_)))
                                      (let ((_%$%hd181488181529%_
                                             (##car _%$%e181487181525%_))
                                            (_%$%tl181489181532%_
                                             (##cdr _%$%e181487181525%_)))
                                        (if (gx#stx-pair? _%$%tl181489181532%_)
                                            (let ((_%$%e181490181535%_
                                                   (gx#syntax-e
                                                    _%$%tl181489181532%_)))
                                              (let ((_%$%hd181491181539%_
                                                     (##car _%$%e181490181535%_))
                                                    (_%$%tl181492181542%_
                                                     (##cdr _%$%e181490181535%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl181492181542%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'next-probe)
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons _%$%hd181485181519%_
                                                (cons _%$%hd181488181529%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fx*)
                          (cons _%$%hd181488181529%_
                                (cons _%$%hd181488181529%_ '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                    (cons (gx#datum->syntax '#f 'next-probe)
                                          (cons _%$%hd181491181539%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181476181498%_
                                                       _%$%g181477181502%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181476181498%_
                                               _%$%g181477181502%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181476181498%_
                                       _%$%g181477181502%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181476181498%_ _%$%g181477181502%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181476181498%_ _%$%g181477181502%_))))))
        (declare (not safe))
        (_%$%g181475181567%_ _%$stx181472%_))))
  (define |[:0:]#__table-ref|
    (lambda (_%$stx181571%_)
      (let* ((_%$%g181575181609%_
              (lambda (_%$%g181576181605%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181576181605%_)))
             (_%$%g181574181720%_
              (lambda (_%$%g181576181613%_)
                (if (gx#stx-pair? _%$%g181576181613%_)
                    (let ((_%$%e181583181616%_
                           (gx#syntax-e _%$%g181576181613%_)))
                      (let ((_%$%hd181584181620%_ (##car _%$%e181583181616%_))
                            (_%$%tl181585181623%_ (##cdr _%$%e181583181616%_)))
                        (if (gx#stx-pair? _%$%tl181585181623%_)
                            (let ((_%$%e181586181626%_
                                   (gx#syntax-e _%$%tl181585181623%_)))
                              (let ((_%$%hd181587181630%_
                                     (##car _%$%e181586181626%_))
                                    (_%$%tl181588181633%_
                                     (##cdr _%$%e181586181626%_)))
                                (if (gx#stx-pair? _%$%tl181588181633%_)
                                    (let ((_%$%e181589181636%_
                                           (gx#syntax-e _%$%tl181588181633%_)))
                                      (let ((_%$%hd181590181640%_
                                             (##car _%$%e181589181636%_))
                                            (_%$%tl181591181643%_
                                             (##cdr _%$%e181589181636%_)))
                                        (if (gx#stx-pair? _%$%tl181591181643%_)
                                            (let ((_%$%e181592181646%_
                                                   (gx#syntax-e
                                                    _%$%tl181591181643%_)))
                                              (let ((_%$%hd181593181650%_
                                                     (##car _%$%e181592181646%_))
                                                    (_%$%tl181594181653%_
                                                     (##cdr _%$%e181592181646%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181594181653%_)
                                                    (let ((_%$%e181595181656%_
                                                           (gx#syntax-e
                                                            _%$%tl181594181653%_)))
                                                      (let ((_%$%hd181596181660%_
                                                             (##car _%$%e181595181656%_))
                                                            (_%$%tl181597181663%_
                                                             (##cdr _%$%e181595181656%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181597181663%_)
                                                            (let ((_%$%e181598181666%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181597181663%_)))
                      (let ((_%$%hd181599181670%_ (##car _%$%e181598181666%_))
                            (_%$%tl181600181673%_ (##cdr _%$%e181598181666%_)))
                        (if (gx#stx-pair? _%$%tl181600181673%_)
                            (let ((_%$%e181601181676%_
                                   (gx#syntax-e _%$%tl181600181673%_)))
                              (let ((_%$%hd181602181680%_
                                     (##car _%$%e181601181676%_))
                                    (_%$%tl181603181683%_
                                     (##cdr _%$%e181601181676%_)))
                                (if (gx#stx-null? _%$%tl181603181683%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd181593181650%_
                                            (cons _%$%hd181599181670%_ '()))
                                      (cons _%$%hd181590181640%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd181587181630%_ '()))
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
                            (cons _%$%hd181587181630%_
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
                                  (cons _%$%hd181602181680%_ '()))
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
                                  (cons (cons (cons _%$%hd181596181660%_
                                                    (cons _%$%hd181599181670%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-ref)
                                                          (cons _%$%hd181587181630%_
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
                                      (_%$%g181575181609%_
                                       _%$%g181576181613%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181575181609%_ _%$%g181576181613%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181575181609%_ _%$%g181576181613%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181575181609%_
                                                       _%$%g181576181613%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181575181609%_
                                               _%$%g181576181613%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181575181609%_
                                       _%$%g181576181613%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181575181609%_ _%$%g181576181613%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181575181609%_ _%$%g181576181613%_))))))
        (declare (not safe))
        (_%$%g181574181720%_ _%$stx181571%_))))
  (define |[:0:]#__table-set!|
    (lambda (_%$stx181724%_)
      (let* ((_%$%g181728181770%_
              (lambda (_%$%g181729181766%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181729181766%_)))
             (_%$%g181727181909%_
              (lambda (_%$%g181729181774%_)
                (if (gx#stx-pair? _%$%g181729181774%_)
                    (let ((_%$%e181738181777%_
                           (gx#syntax-e _%$%g181729181774%_)))
                      (let ((_%$%hd181739181781%_ (##car _%$%e181738181777%_))
                            (_%$%tl181740181784%_ (##cdr _%$%e181738181777%_)))
                        (if (gx#stx-pair? _%$%tl181740181784%_)
                            (let ((_%$%e181741181787%_
                                   (gx#syntax-e _%$%tl181740181784%_)))
                              (let ((_%$%hd181742181791%_
                                     (##car _%$%e181741181787%_))
                                    (_%$%tl181743181794%_
                                     (##cdr _%$%e181741181787%_)))
                                (if (gx#stx-pair? _%$%tl181743181794%_)
                                    (let ((_%$%e181744181797%_
                                           (gx#syntax-e _%$%tl181743181794%_)))
                                      (let ((_%$%hd181745181801%_
                                             (##car _%$%e181744181797%_))
                                            (_%$%tl181746181804%_
                                             (##cdr _%$%e181744181797%_)))
                                        (if (gx#stx-pair? _%$%tl181746181804%_)
                                            (let ((_%$%e181747181807%_
                                                   (gx#syntax-e
                                                    _%$%tl181746181804%_)))
                                              (let ((_%$%hd181748181811%_
                                                     (##car _%$%e181747181807%_))
                                                    (_%$%tl181749181814%_
                                                     (##cdr _%$%e181747181807%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181749181814%_)
                                                    (let ((_%$%e181750181817%_
                                                           (gx#syntax-e
                                                            _%$%tl181749181814%_)))
                                                      (let ((_%$%hd181751181821%_
                                                             (##car _%$%e181750181817%_))
                                                            (_%$%tl181752181824%_
                                                             (##cdr _%$%e181750181817%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181752181824%_)
                                                            (let ((_%$%e181753181827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181752181824%_)))
                      (let ((_%$%hd181754181831%_ (##car _%$%e181753181827%_))
                            (_%$%tl181755181834%_ (##cdr _%$%e181753181827%_)))
                        (if (gx#stx-pair? _%$%tl181755181834%_)
                            (let ((_%$%e181756181837%_
                                   (gx#syntax-e _%$%tl181755181834%_)))
                              (let ((_%$%hd181757181841%_
                                     (##car _%$%e181756181837%_))
                                    (_%$%tl181758181844%_
                                     (##cdr _%$%e181756181837%_)))
                                (if (gx#stx-pair? _%$%tl181758181844%_)
                                    (let ((_%$%e181759181847%_
                                           (gx#syntax-e _%$%tl181758181844%_)))
                                      (let ((_%$%hd181760181851%_
                                             (##car _%$%e181759181847%_))
                                            (_%$%tl181761181854%_
                                             (##cdr _%$%e181759181847%_)))
                                        (if (gx#stx-pair? _%$%tl181761181854%_)
                                            (let ((_%$%e181762181857%_
                                                   (gx#syntax-e
                                                    _%$%tl181761181854%_)))
                                              (let ((_%$%hd181763181861%_
                                                     (##car _%$%e181762181857%_))
                                                    (_%$%tl181764181864%_
                                                     (##cdr _%$%e181762181857%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl181764181864%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let*)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'h)
                                    (cons (cons (gx#datum->syntax '#f 'fxxor)
                                                (cons (cons _%$%hd181748181811%_
                                                            (cons _%$%hd181754181831%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd181745181801%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'size)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-length)
                                                      (cons _%$%hd181742181791%_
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
                                            (cons _%$%hd181742181791%_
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
                                                    (cons _%$%hd181742181791%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'deleted)
                        (cons _%$%hd181754181831%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd181742181791%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons '1 '())))
                              (cons _%$%hd181757181841%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd181763181861%_
                                                                '())
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'begin)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd181742181791%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons _%$%hd181754181831%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd181742181791%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons _%$%hd181757181841%_ '()))))
                  (cons (cons _%$%hd181760181851%_ '()) '()))))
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
                                                  (cons (cons (cons _%$%hd181751181821%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd181754181831%_
                                  (cons (gx#datum->syntax '#f 'k) '())))
                      (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                  (cons _%$%hd181742181791%_
                                        (cons (gx#datum->syntax '#f 'probe)
                                              (cons _%$%hd181754181831%_
                                                    '()))))
                            (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                        (cons _%$%hd181742181791%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd181757181841%_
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
                                                      (_%$%g181728181770%_
                                                       _%$%g181729181774%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181728181770%_
                                               _%$%g181729181774%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181728181770%_
                                       _%$%g181729181774%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181728181770%_ _%$%g181729181774%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181728181770%_ _%$%g181729181774%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181728181770%_
                                                       _%$%g181729181774%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181728181770%_
                                               _%$%g181729181774%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181728181770%_
                                       _%$%g181729181774%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181728181770%_ _%$%g181729181774%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181728181770%_ _%$%g181729181774%_))))))
        (declare (not safe))
        (_%$%g181727181909%_ _%$stx181724%_))))
  (define |[:0:]#__table-update!|
    (lambda (_%$stx181913%_)
      (let* ((_%$%g181917181963%_
              (lambda (_%$%g181918181959%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g181918181959%_)))
             (_%$%g181916182116%_
              (lambda (_%$%g181918181967%_)
                (if (gx#stx-pair? _%$%g181918181967%_)
                    (let ((_%$%e181928181970%_
                           (gx#syntax-e _%$%g181918181967%_)))
                      (let ((_%$%hd181929181974%_ (##car _%$%e181928181970%_))
                            (_%$%tl181930181977%_ (##cdr _%$%e181928181970%_)))
                        (if (gx#stx-pair? _%$%tl181930181977%_)
                            (let ((_%$%e181931181980%_
                                   (gx#syntax-e _%$%tl181930181977%_)))
                              (let ((_%$%hd181932181984%_
                                     (##car _%$%e181931181980%_))
                                    (_%$%tl181933181987%_
                                     (##cdr _%$%e181931181980%_)))
                                (if (gx#stx-pair? _%$%tl181933181987%_)
                                    (let ((_%$%e181934181990%_
                                           (gx#syntax-e _%$%tl181933181987%_)))
                                      (let ((_%$%hd181935181994%_
                                             (##car _%$%e181934181990%_))
                                            (_%$%tl181936181997%_
                                             (##cdr _%$%e181934181990%_)))
                                        (if (gx#stx-pair? _%$%tl181936181997%_)
                                            (let ((_%$%e181937182000%_
                                                   (gx#syntax-e
                                                    _%$%tl181936181997%_)))
                                              (let ((_%$%hd181938182004%_
                                                     (##car _%$%e181937182000%_))
                                                    (_%$%tl181939182007%_
                                                     (##cdr _%$%e181937182000%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181939182007%_)
                                                    (let ((_%$%e181940182010%_
                                                           (gx#syntax-e
                                                            _%$%tl181939182007%_)))
                                                      (let ((_%$%hd181941182014%_
                                                             (##car _%$%e181940182010%_))
                                                            (_%$%tl181942182017%_
                                                             (##cdr _%$%e181940182010%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl181942182017%_)
                                                            (let ((_%$%e181943182020%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl181942182017%_)))
                      (let ((_%$%hd181944182024%_ (##car _%$%e181943182020%_))
                            (_%$%tl181945182027%_ (##cdr _%$%e181943182020%_)))
                        (if (gx#stx-pair? _%$%tl181945182027%_)
                            (let ((_%$%e181946182030%_
                                   (gx#syntax-e _%$%tl181945182027%_)))
                              (let ((_%$%hd181947182034%_
                                     (##car _%$%e181946182030%_))
                                    (_%$%tl181948182037%_
                                     (##cdr _%$%e181946182030%_)))
                                (if (gx#stx-pair? _%$%tl181948182037%_)
                                    (let ((_%$%e181949182040%_
                                           (gx#syntax-e _%$%tl181948182037%_)))
                                      (let ((_%$%hd181950182044%_
                                             (##car _%$%e181949182040%_))
                                            (_%$%tl181951182047%_
                                             (##cdr _%$%e181949182040%_)))
                                        (if (gx#stx-pair? _%$%tl181951182047%_)
                                            (let ((_%$%e181952182050%_
                                                   (gx#syntax-e
                                                    _%$%tl181951182047%_)))
                                              (let ((_%$%hd181953182054%_
                                                     (##car _%$%e181952182050%_))
                                                    (_%$%tl181954182057%_
                                                     (##cdr _%$%e181952182050%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl181954182057%_)
                                                    (let ((_%$%e181955182060%_
                                                           (gx#syntax-e
                                                            _%$%tl181954182057%_)))
                                                      (let ((_%$%hd181956182064%_
                                                             (##car _%$%e181955182060%_))
                                                            (_%$%tl181957182067%_
                                                             (##cdr _%$%e181955182060%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl181957182067%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'let*)
                          (cons (cons (cons (gx#datum->syntax '#f 'h)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fxxor)
                                                        (cons (cons _%$%hd181938182004%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd181944182024%_ '()))
                      (cons _%$%hd181935181994%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'size)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'vector-length)
                                                              (cons _%$%hd181932181984%_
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
                                                    (cons _%$%hd181932181984%_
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
                                                (cons (cons _%$%hd181947182034%_
                                                            (cons _%$%hd181950182044%_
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
                                                (cons _%$%hd181932181984%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'slot)
                                                            (cons _%$%hd181944182024%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-set!)
                                                      (cons _%$%hd181932181984%_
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
                          (cons (cons _%$%hd181956182064%_ '())
                                (cons (cons _%$%hd181953182054%_ '()) '()))))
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
                  (cons (cons (cons _%$%hd181941182014%_
                                    (cons _%$%hd181944182024%_
                                          (cons (gx#datum->syntax '#f 'k)
                                                '())))
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'value)
                                                      (cons (cons _%$%hd181947182034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                      (cons _%$%hd181932181984%_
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
                                                            (cons _%$%hd181932181984%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (gx#datum->syntax '#f 'probe)
                                (cons _%$%hd181944182024%_ '()))))
              (cons (cons (gx#datum->syntax '#f 'vector-set!)
                          (cons _%$%hd181932181984%_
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
                      (_%$%g181917181963%_ _%$%g181918181967%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181917181963%_
                                                       _%$%g181918181967%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181917181963%_
                                               _%$%g181918181967%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181917181963%_
                                       _%$%g181918181967%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181917181963%_ _%$%g181918181967%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181917181963%_ _%$%g181918181967%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g181917181963%_
                                                       _%$%g181918181967%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g181917181963%_
                                               _%$%g181918181967%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g181917181963%_
                                       _%$%g181918181967%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g181917181963%_ _%$%g181918181967%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g181917181963%_ _%$%g181918181967%_))))))
        (declare (not safe))
        (_%$%g181916182116%_ _%$stx181913%_))))
  (define |[:0:]#__table-del!|
    (lambda (_%$stx182120%_)
      (let* ((_%$%g182124182158%_
              (lambda (_%$%g182125182154%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g182125182154%_)))
             (_%$%g182123182269%_
              (lambda (_%$%g182125182162%_)
                (if (gx#stx-pair? _%$%g182125182162%_)
                    (let ((_%$%e182132182165%_
                           (gx#syntax-e _%$%g182125182162%_)))
                      (let ((_%$%hd182133182169%_ (##car _%$%e182132182165%_))
                            (_%$%tl182134182172%_ (##cdr _%$%e182132182165%_)))
                        (if (gx#stx-pair? _%$%tl182134182172%_)
                            (let ((_%$%e182135182175%_
                                   (gx#syntax-e _%$%tl182134182172%_)))
                              (let ((_%$%hd182136182179%_
                                     (##car _%$%e182135182175%_))
                                    (_%$%tl182137182182%_
                                     (##cdr _%$%e182135182175%_)))
                                (if (gx#stx-pair? _%$%tl182137182182%_)
                                    (let ((_%$%e182138182185%_
                                           (gx#syntax-e _%$%tl182137182182%_)))
                                      (let ((_%$%hd182139182189%_
                                             (##car _%$%e182138182185%_))
                                            (_%$%tl182140182192%_
                                             (##cdr _%$%e182138182185%_)))
                                        (if (gx#stx-pair? _%$%tl182140182192%_)
                                            (let ((_%$%e182141182195%_
                                                   (gx#syntax-e
                                                    _%$%tl182140182192%_)))
                                              (let ((_%$%hd182142182199%_
                                                     (##car _%$%e182141182195%_))
                                                    (_%$%tl182143182202%_
                                                     (##cdr _%$%e182141182195%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl182143182202%_)
                                                    (let ((_%$%e182144182205%_
                                                           (gx#syntax-e
                                                            _%$%tl182143182202%_)))
                                                      (let ((_%$%hd182145182209%_
                                                             (##car _%$%e182144182205%_))
                                                            (_%$%tl182146182212%_
                                                             (##cdr _%$%e182144182205%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl182146182212%_)
                                                            (let ((_%$%e182147182215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl182146182212%_)))
                      (let ((_%$%hd182148182219%_ (##car _%$%e182147182215%_))
                            (_%$%tl182149182222%_ (##cdr _%$%e182147182215%_)))
                        (if (gx#stx-pair? _%$%tl182149182222%_)
                            (let ((_%$%e182150182225%_
                                   (gx#syntax-e _%$%tl182149182222%_)))
                              (let ((_%$%hd182151182229%_
                                     (##car _%$%e182150182225%_))
                                    (_%$%tl182152182232%_
                                     (##cdr _%$%e182150182225%_)))
                                (if (gx#stx-null? _%$%tl182152182232%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd182142182199%_
                                            (cons _%$%hd182148182219%_ '()))
                                      (cons _%$%hd182139182189%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd182136182179%_ '()))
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
                            (cons _%$%hd182136182179%_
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
                                  (cons (cons (cons _%$%hd182145182209%_
                                                    (cons _%$%hd182148182219%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd182136182179%_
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
                        (cons _%$%hd182136182179%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-absent-obj)
                                                '())
                                          '()))))
                  (cons (cons _%$%hd182151182229%_ '()) '()))))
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
                                      (_%$%g182124182158%_
                                       _%$%g182125182162%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g182124182158%_ _%$%g182125182162%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g182124182158%_ _%$%g182125182162%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g182124182158%_
                                                       _%$%g182125182162%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g182124182158%_
                                               _%$%g182125182162%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g182124182158%_
                                       _%$%g182125182162%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g182124182158%_ _%$%g182125182162%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g182124182158%_ _%$%g182125182162%_))))))
        (declare (not safe))
        (_%$%g182123182269%_ _%$stx182120%_))))
  (define |[:0:]#do-gc-table-lock|
    (lambda (_%$stx182273%_)
      (let* ((_%$%g182277182295%_
              (lambda (_%$%g182278182291%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g182278182291%_)))
             (_%$%g182276182350%_
              (lambda (_%$%g182278182299%_)
                (if (gx#stx-pair? _%$%g182278182299%_)
                    (let ((_%$%e182281182302%_
                           (gx#syntax-e _%$%g182278182299%_)))
                      (let ((_%$%hd182282182306%_ (##car _%$%e182281182302%_))
                            (_%$%tl182283182309%_ (##cdr _%$%e182281182302%_)))
                        (if (gx#stx-pair? _%$%tl182283182309%_)
                            (let ((_%$%e182284182312%_
                                   (gx#syntax-e _%$%tl182283182309%_)))
                              (let ((_%$%hd182285182316%_
                                     (##car _%$%e182284182312%_))
                                    (_%$%tl182286182319%_
                                     (##cdr _%$%e182284182312%_)))
                                (if (gx#stx-pair? _%$%tl182286182319%_)
                                    (let ((_%$%e182287182322%_
                                           (gx#syntax-e _%$%tl182286182319%_)))
                                      (let ((_%$%hd182288182326%_
                                             (##car _%$%e182287182322%_))
                                            (_%$%tl182289182329%_
                                             (##cdr _%$%e182287182322%_)))
                                        (if (gx#stx-null? _%$%tl182289182329%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   '__do-inline-lock!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&gc-table-lock)
                                                              (cons _%$%hd182285182316%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons _%$%hd182288182326%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g182277182295%_
                                               _%$%g182278182299%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g182277182295%_
                                       _%$%g182278182299%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g182277182295%_ _%$%g182278182299%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g182277182295%_ _%$%g182278182299%_))))))
        (declare (not safe))
        (_%$%g182276182350%_ _%$stx182273%_)))))
