(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-quote|
    (lambda (_%$stx19064%_)
      (let* ((_%$%g1906819082%_
              (lambda (_%$%g1906919078%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1906919078%_)))
             (_%$%g1906719124%_
              (lambda (_%$%g1906919086%_)
                (if (gx#stx-pair? _%$%g1906919086%_)
                    (let ((_%$%e1907119089%_ (gx#syntax-e _%$%g1906919086%_)))
                      (let ((_%$%hd1907219093%_ (##car _%$%e1907119089%_))
                            (_%$%tl1907319096%_ (##cdr _%$%e1907119089%_)))
                        (if (gx#stx-pair? _%$%tl1907319096%_)
                            (let ((_%$%e1907419099%_
                                   (gx#syntax-e _%$%tl1907319096%_)))
                              (let ((_%$%hd1907519103%_
                                     (##car _%$%e1907419099%_))
                                    (_%$%tl1907619106%_
                                     (##cdr _%$%e1907419099%_)))
                                (if (gx#stx-null? _%$%tl1907619106%_)
                                    (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%hd1907519103%_ '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1906819082%_ _%$%g1906919086%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1906819082%_ _%$%g1906919086%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1906819082%_ _%$%g1906919086%_))))))
        (declare (not safe))
        (_%$%g1906719124%_ _%$stx19064%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list|
    (lambda (_%$stx19128%_)
      (let* ((_%$%g1913219152%_
              (lambda (_%$%g1913319148%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1913319148%_)))
             (_%$%g1913119221%_
              (lambda (_%$%g1913319156%_)
                (if (gx#stx-pair? _%$%g1913319156%_)
                    (let ((_%$%e1913519159%_ (gx#syntax-e _%$%g1913319156%_)))
                      (let ((_%$%hd1913619163%_ (##car _%$%e1913519159%_))
                            (_%$%tl1913719166%_ (##cdr _%$%e1913519159%_)))
                        (if (gx#stx-pair/null? _%$%tl1913719166%_)
                            (let ((_g24064_
                                   (gx#syntax-split-splice
                                    _%$%tl1913719166%_
                                    '0)))
                              (begin
                                (let ((_g24065_
                                       (if (##values? _g24064_)
                                           (##values-length _g24064_)
                                           1)))
                                  (if (not (##fx= _g24065_ 2))
                                      (error "Context expects 2 values"
                                             _g24065_)))
                                (let ((_%$%target1913819169%_
                                       (##values-ref _g24064_ 0))
                                      (_%$%tl1914019172%_
                                       (##values-ref _g24064_ 1)))
                                  (if (gx#stx-null? _%$%tl1914019172%_)
                                      (letrec ((_%$%loop1914119175%_
                                                (lambda (_%$%hd1913919179%_
                                                         _%$%x1914519182%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1913919179%_)
                                                      (let ((_%$%e1914219184%_
                                                             (gx#syntax-e
                                                              _%$%hd1913919179%_)))
                                                        (let ((_%$%lp-hd1914319188%_
                                                               (##car _%$%e1914219184%_))
                                                              (_%$%lp-tl1914419191%_
                                                               (##cdr _%$%e1914219184%_)))
                                                          (let ((__tmp24066
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1914319188%_ _%$%x1914519182%_)))
                    (declare (not safe))
                    (_%$%loop1914119175%_ _%$%lp-tl1914419191%_ __tmp24066))))
              (let ((_%$%x1914619194%_ (reverse _%$%x1914519182%_)))
                (cons (gx#datum->syntax '#f 'list)
                      (foldr (lambda (_%$%g1921219215%_ _%$%g1921319218%_)
                               (cons _%$%g1921219215%_ _%$%g1921319218%_))
                             '()
                             _%$%x1914619194%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1914119175%_
                                           _%$%target1913819169%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1913219152%_
                                         _%$%g1913319156%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1913219152%_ _%$%g1913319156%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1913219152%_ _%$%g1913319156%_))))))
        (declare (not safe))
        (_%$%g1913119221%_ _%$stx19128%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list*|
    (lambda (_%$stx19226%_)
      (let* ((_%$%g1923019254%_
              (lambda (_%$%g1923119250%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1923119250%_)))
             (_%$%g1922919337%_
              (lambda (_%$%g1923119258%_)
                (if (gx#stx-pair? _%$%g1923119258%_)
                    (let ((_%$%e1923419261%_ (gx#syntax-e _%$%g1923119258%_)))
                      (let ((_%$%hd1923519265%_ (##car _%$%e1923419261%_))
                            (_%$%tl1923619268%_ (##cdr _%$%e1923419261%_)))
                        (if (gx#stx-pair? _%$%tl1923619268%_)
                            (let ((_%$%e1923719271%_
                                   (gx#syntax-e _%$%tl1923619268%_)))
                              (let ((_%$%hd1923819275%_
                                     (##car _%$%e1923719271%_))
                                    (_%$%tl1923919278%_
                                     (##cdr _%$%e1923719271%_)))
                                (if (gx#stx-pair/null? _%$%tl1923919278%_)
                                    (let ((_g24067_
                                           (gx#syntax-split-splice
                                            _%$%tl1923919278%_
                                            '0)))
                                      (begin
                                        (let ((_g24068_
                                               (if (##values? _g24067_)
                                                   (##values-length _g24067_)
                                                   1)))
                                          (if (not (##fx= _g24068_ 2))
                                              (error "Context expects 2 values"
                                                     _g24068_)))
                                        (let ((_%$%target1924019281%_
                                               (##values-ref _g24067_ 0))
                                              (_%$%tl1924219284%_
                                               (##values-ref _g24067_ 1)))
                                          (if (gx#stx-null? _%$%tl1924219284%_)
                                              (letrec ((_%$%loop1924319287%_
                                                        (lambda (_%$%hd1924119291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%y1924719294%_)
                  (if (gx#stx-pair? _%$%hd1924119291%_)
                      (let ((_%$%e1924419296%_
                             (gx#syntax-e _%$%hd1924119291%_)))
                        (let ((_%$%lp-hd1924519300%_ (##car _%$%e1924419296%_))
                              (_%$%lp-tl1924619303%_
                               (##cdr _%$%e1924419296%_)))
                          (let ((__tmp24069
                                 (cons _%$%lp-hd1924519300%_
                                       _%$%y1924719294%_)))
                            (declare (not safe))
                            (_%$%loop1924319287%_
                             _%$%lp-tl1924619303%_
                             __tmp24069))))
                      (let ((_%$%y1924819306%_ (reverse _%$%y1924719294%_)))
                        (cons (gx#datum->syntax '#f 'cons*)
                              (cons _%$%hd1923819275%_
                                    (foldr (lambda (_%$%g1932819331%_
                                                    _%$%g1932919334%_)
                                             (cons _%$%g1932819331%_
                                                   _%$%g1932919334%_))
                                           '()
                                           _%$%y1924819306%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1924319287%_
                                                   _%$%target1924019281%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1923019254%_
                                                 _%$%g1923119258%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1923019254%_ _%$%g1923119258%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1923019254%_ _%$%g1923119258%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1923019254%_ _%$%g1923119258%_))))))
        (declare (not safe))
        (_%$%g1922919337%_ _%$stx19226%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-append|
    (lambda (_%$stx19342%_)
      (let* ((_%$%g1934619366%_
              (lambda (_%$%g1934719362%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1934719362%_)))
             (_%$%g1934519435%_
              (lambda (_%$%g1934719370%_)
                (if (gx#stx-pair? _%$%g1934719370%_)
                    (let ((_%$%e1934919373%_ (gx#syntax-e _%$%g1934719370%_)))
                      (let ((_%$%hd1935019377%_ (##car _%$%e1934919373%_))
                            (_%$%tl1935119380%_ (##cdr _%$%e1934919373%_)))
                        (if (gx#stx-pair/null? _%$%tl1935119380%_)
                            (let ((_g24070_
                                   (gx#syntax-split-splice
                                    _%$%tl1935119380%_
                                    '0)))
                              (begin
                                (let ((_g24071_
                                       (if (##values? _g24070_)
                                           (##values-length _g24070_)
                                           1)))
                                  (if (not (##fx= _g24071_ 2))
                                      (error "Context expects 2 values"
                                             _g24071_)))
                                (let ((_%$%target1935219383%_
                                       (##values-ref _g24070_ 0))
                                      (_%$%tl1935419386%_
                                       (##values-ref _g24070_ 1)))
                                  (if (gx#stx-null? _%$%tl1935419386%_)
                                      (letrec ((_%$%loop1935519389%_
                                                (lambda (_%$%hd1935319393%_
                                                         _%$%x1935919396%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1935319393%_)
                                                      (let ((_%$%e1935619398%_
                                                             (gx#syntax-e
                                                              _%$%hd1935319393%_)))
                                                        (let ((_%$%lp-hd1935719402%_
                                                               (##car _%$%e1935619398%_))
                                                              (_%$%lp-tl1935819405%_
                                                               (##cdr _%$%e1935619398%_)))
                                                          (let ((__tmp24072
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1935719402%_ _%$%x1935919396%_)))
                    (declare (not safe))
                    (_%$%loop1935519389%_ _%$%lp-tl1935819405%_ __tmp24072))))
              (let ((_%$%x1936019408%_ (reverse _%$%x1935919396%_)))
                (cons (gx#datum->syntax '#f 'append)
                      (foldr (lambda (_%$%g1942619429%_ _%$%g1942719432%_)
                               (cons _%$%g1942619429%_ _%$%g1942719432%_))
                             '()
                             _%$%x1936019408%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1935519389%_
                                           _%$%target1935219383%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1934619366%_
                                         _%$%g1934719370%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1934619366%_ _%$%g1934719370%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1934619366%_ _%$%g1934719370%_))))))
        (declare (not safe))
        (_%$%g1934519435%_ _%$stx19342%_)))))
