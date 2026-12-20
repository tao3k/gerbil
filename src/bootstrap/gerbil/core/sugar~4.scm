(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-quote|
    (lambda (_%$stx19067%_)
      (let* ((_%$%g1907119085%_
              (lambda (_%$%g1907219081%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1907219081%_)))
             (_%$%g1907019127%_
              (lambda (_%$%g1907219089%_)
                (if (gx#stx-pair? _%$%g1907219089%_)
                    (let ((_%$%e1907419092%_ (gx#syntax-e _%$%g1907219089%_)))
                      (let ((_%$%hd1907519096%_ (##car _%$%e1907419092%_))
                            (_%$%tl1907619099%_ (##cdr _%$%e1907419092%_)))
                        (if (gx#stx-pair? _%$%tl1907619099%_)
                            (let ((_%$%e1907719102%_
                                   (gx#syntax-e _%$%tl1907619099%_)))
                              (let ((_%$%hd1907819106%_
                                     (##car _%$%e1907719102%_))
                                    (_%$%tl1907919109%_
                                     (##cdr _%$%e1907719102%_)))
                                (if (gx#stx-null? _%$%tl1907919109%_)
                                    (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%hd1907819106%_ '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1907119085%_ _%$%g1907219089%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1907119085%_ _%$%g1907219089%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1907119085%_ _%$%g1907219089%_))))))
        (declare (not safe))
        (_%$%g1907019127%_ _%$stx19067%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list|
    (lambda (_%$stx19131%_)
      (let* ((_%$%g1913519155%_
              (lambda (_%$%g1913619151%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1913619151%_)))
             (_%$%g1913419224%_
              (lambda (_%$%g1913619159%_)
                (if (gx#stx-pair? _%$%g1913619159%_)
                    (let ((_%$%e1913819162%_ (gx#syntax-e _%$%g1913619159%_)))
                      (let ((_%$%hd1913919166%_ (##car _%$%e1913819162%_))
                            (_%$%tl1914019169%_ (##cdr _%$%e1913819162%_)))
                        (if (gx#stx-pair/null? _%$%tl1914019169%_)
                            (let ((_g24066_
                                   (gx#syntax-split-splice
                                    _%$%tl1914019169%_
                                    '0)))
                              (begin
                                (let ((_g24067_
                                       (if (##values? _g24066_)
                                           (##values-length _g24066_)
                                           1)))
                                  (if (not (##fx= _g24067_ 2))
                                      (error "Context expects 2 values"
                                             _g24067_)))
                                (let ((_%$%target1914119172%_
                                       (##values-ref _g24066_ 0))
                                      (_%$%tl1914319175%_
                                       (##values-ref _g24066_ 1)))
                                  (if (gx#stx-null? _%$%tl1914319175%_)
                                      (letrec ((_%$%loop1914419178%_
                                                (lambda (_%$%hd1914219182%_
                                                         _%$%x1914819185%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1914219182%_)
                                                      (let ((_%$%e1914519187%_
                                                             (gx#syntax-e
                                                              _%$%hd1914219182%_)))
                                                        (let ((_%$%lp-hd1914619191%_
                                                               (##car _%$%e1914519187%_))
                                                              (_%$%lp-tl1914719194%_
                                                               (##cdr _%$%e1914519187%_)))
                                                          (let ((__tmp24068
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1914619191%_ _%$%x1914819185%_)))
                    (declare (not safe))
                    (_%$%loop1914419178%_ _%$%lp-tl1914719194%_ __tmp24068))))
              (let ((_%$%x1914919197%_ (reverse _%$%x1914819185%_)))
                (cons (gx#datum->syntax '#f 'list)
                      (foldr (lambda (_%$%g1921519218%_ _%$%g1921619221%_)
                               (cons _%$%g1921519218%_ _%$%g1921619221%_))
                             '()
                             _%$%x1914919197%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1914419178%_
                                           _%$%target1914119172%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1913519155%_
                                         _%$%g1913619159%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1913519155%_ _%$%g1913619159%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1913519155%_ _%$%g1913619159%_))))))
        (declare (not safe))
        (_%$%g1913419224%_ _%$stx19131%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list*|
    (lambda (_%$stx19229%_)
      (let* ((_%$%g1923319257%_
              (lambda (_%$%g1923419253%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1923419253%_)))
             (_%$%g1923219340%_
              (lambda (_%$%g1923419261%_)
                (if (gx#stx-pair? _%$%g1923419261%_)
                    (let ((_%$%e1923719264%_ (gx#syntax-e _%$%g1923419261%_)))
                      (let ((_%$%hd1923819268%_ (##car _%$%e1923719264%_))
                            (_%$%tl1923919271%_ (##cdr _%$%e1923719264%_)))
                        (if (gx#stx-pair? _%$%tl1923919271%_)
                            (let ((_%$%e1924019274%_
                                   (gx#syntax-e _%$%tl1923919271%_)))
                              (let ((_%$%hd1924119278%_
                                     (##car _%$%e1924019274%_))
                                    (_%$%tl1924219281%_
                                     (##cdr _%$%e1924019274%_)))
                                (if (gx#stx-pair/null? _%$%tl1924219281%_)
                                    (let ((_g24069_
                                           (gx#syntax-split-splice
                                            _%$%tl1924219281%_
                                            '0)))
                                      (begin
                                        (let ((_g24070_
                                               (if (##values? _g24069_)
                                                   (##values-length _g24069_)
                                                   1)))
                                          (if (not (##fx= _g24070_ 2))
                                              (error "Context expects 2 values"
                                                     _g24070_)))
                                        (let ((_%$%target1924319284%_
                                               (##values-ref _g24069_ 0))
                                              (_%$%tl1924519287%_
                                               (##values-ref _g24069_ 1)))
                                          (if (gx#stx-null? _%$%tl1924519287%_)
                                              (letrec ((_%$%loop1924619290%_
                                                        (lambda (_%$%hd1924419294%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%y1925019297%_)
                  (if (gx#stx-pair? _%$%hd1924419294%_)
                      (let ((_%$%e1924719299%_
                             (gx#syntax-e _%$%hd1924419294%_)))
                        (let ((_%$%lp-hd1924819303%_ (##car _%$%e1924719299%_))
                              (_%$%lp-tl1924919306%_
                               (##cdr _%$%e1924719299%_)))
                          (let ((__tmp24071
                                 (cons _%$%lp-hd1924819303%_
                                       _%$%y1925019297%_)))
                            (declare (not safe))
                            (_%$%loop1924619290%_
                             _%$%lp-tl1924919306%_
                             __tmp24071))))
                      (let ((_%$%y1925119309%_ (reverse _%$%y1925019297%_)))
                        (cons (gx#datum->syntax '#f 'cons*)
                              (cons _%$%hd1924119278%_
                                    (foldr (lambda (_%$%g1933119334%_
                                                    _%$%g1933219337%_)
                                             (cons _%$%g1933119334%_
                                                   _%$%g1933219337%_))
                                           '()
                                           _%$%y1925119309%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1924619290%_
                                                   _%$%target1924319284%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1923319257%_
                                                 _%$%g1923419261%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1923319257%_ _%$%g1923419261%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1923319257%_ _%$%g1923419261%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1923319257%_ _%$%g1923419261%_))))))
        (declare (not safe))
        (_%$%g1923219340%_ _%$stx19229%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-append|
    (lambda (_%$stx19345%_)
      (let* ((_%$%g1934919369%_
              (lambda (_%$%g1935019365%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1935019365%_)))
             (_%$%g1934819438%_
              (lambda (_%$%g1935019373%_)
                (if (gx#stx-pair? _%$%g1935019373%_)
                    (let ((_%$%e1935219376%_ (gx#syntax-e _%$%g1935019373%_)))
                      (let ((_%$%hd1935319380%_ (##car _%$%e1935219376%_))
                            (_%$%tl1935419383%_ (##cdr _%$%e1935219376%_)))
                        (if (gx#stx-pair/null? _%$%tl1935419383%_)
                            (let ((_g24072_
                                   (gx#syntax-split-splice
                                    _%$%tl1935419383%_
                                    '0)))
                              (begin
                                (let ((_g24073_
                                       (if (##values? _g24072_)
                                           (##values-length _g24072_)
                                           1)))
                                  (if (not (##fx= _g24073_ 2))
                                      (error "Context expects 2 values"
                                             _g24073_)))
                                (let ((_%$%target1935519386%_
                                       (##values-ref _g24072_ 0))
                                      (_%$%tl1935719389%_
                                       (##values-ref _g24072_ 1)))
                                  (if (gx#stx-null? _%$%tl1935719389%_)
                                      (letrec ((_%$%loop1935819392%_
                                                (lambda (_%$%hd1935619396%_
                                                         _%$%x1936219399%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1935619396%_)
                                                      (let ((_%$%e1935919401%_
                                                             (gx#syntax-e
                                                              _%$%hd1935619396%_)))
                                                        (let ((_%$%lp-hd1936019405%_
                                                               (##car _%$%e1935919401%_))
                                                              (_%$%lp-tl1936119408%_
                                                               (##cdr _%$%e1935919401%_)))
                                                          (let ((__tmp24074
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1936019405%_ _%$%x1936219399%_)))
                    (declare (not safe))
                    (_%$%loop1935819392%_ _%$%lp-tl1936119408%_ __tmp24074))))
              (let ((_%$%x1936319411%_ (reverse _%$%x1936219399%_)))
                (cons (gx#datum->syntax '#f 'append)
                      (foldr (lambda (_%$%g1942919432%_ _%$%g1943019435%_)
                               (cons _%$%g1942919432%_ _%$%g1943019435%_))
                             '()
                             _%$%x1936319411%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1935819392%_
                                           _%$%target1935519386%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1934919369%_
                                         _%$%g1935019373%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1934919369%_ _%$%g1935019373%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1934919369%_ _%$%g1935019373%_))))))
        (declare (not safe))
        (_%$%g1934819438%_ _%$stx19345%_)))))
