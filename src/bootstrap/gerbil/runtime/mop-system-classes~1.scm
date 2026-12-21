(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g200584_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |[:0:]#defpred|
      (lambda (_%stx200095%_)
        (let* ((_%$%g200098200136%_
                (lambda (_%$%g200099200132%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g200099200132%_)))
               (_%$%g200097200303%_
                (lambda (_%$%g200099200140%_)
                  (if (gx#stx-pair? _%$%g200099200140%_)
                      (let ((_%$%e200104200143%_
                             (gx#syntax-e _%$%g200099200140%_)))
                        (let ((_%$%hd200105200147%_
                               (##car _%$%e200104200143%_))
                              (_%$%tl200106200150%_
                               (##cdr _%$%e200104200143%_)))
                          (if (gx#stx-pair? _%$%tl200106200150%_)
                              (let ((_%$%e200107200153%_
                                     (gx#syntax-e _%$%tl200106200150%_)))
                                (let ((_%$%hd200108200157%_
                                       (##car _%$%e200107200153%_))
                                      (_%$%tl200109200160%_
                                       (##cdr _%$%e200107200153%_)))
                                  (if (gx#stx-pair? _%$%hd200108200157%_)
                                      (let ((_%$%e200110200163%_
                                             (gx#syntax-e
                                              _%$%hd200108200157%_)))
                                        (let ((_%$%hd200111200167%_
                                               (##car _%$%e200110200163%_))
                                              (_%$%tl200112200170%_
                                               (##cdr _%$%e200110200163%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl200112200170%_)
                                              (let ((_%$%e200113200173%_
                                                     (gx#syntax-e
                                                      _%$%tl200112200170%_)))
                                                (let ((_%$%hd200114200177%_
                                                       (##car _%$%e200113200173%_))
                                                      (_%$%tl200115200180%_
                                                       (##cdr _%$%e200113200173%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl200115200180%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl200109200160%_)
                                                          (let ((_%$%e200116200183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl200109200160%_)))
                    (let ((_%$%hd200117200187%_ (##car _%$%e200116200183%_))
                          (_%$%tl200118200190%_ (##cdr _%$%e200116200183%_)))
                      (if (gx#identifier? _%$%hd200117200187%_)
                          (if (gx#free-identifier=?
                               |[1]#_g200584_|
                               _%$%hd200117200187%_)
                              (if (gx#stx-pair? _%$%tl200118200190%_)
                                  (let ((_%$%e200119200193%_
                                         (gx#syntax-e _%$%tl200118200190%_)))
                                    (let ((_%$%hd200120200197%_
                                           (##car _%$%e200119200193%_))
                                          (_%$%tl200121200200%_
                                           (##cdr _%$%e200119200193%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%tl200121200200%_)
                                          (let ((_g200585_
                                                 (gx#syntax-split-splice
                                                  _%$%tl200121200200%_
                                                  '0)))
                                            (begin
                                              (let ((_g200586_
                                                     (if (##values? _g200585_)
                                                         (##values-length
                                                          _g200585_)
                                                         1)))
                                                (if (not (##fx= _g200586_ 2))
                                                    (error "Context expects 2 values"
                                                           _g200586_)))
                                              (let ((_%$%target200122200203%_
                                                     (##values-ref
                                                      _g200585_
                                                      0))
                                                    (_%$%tl200124200206%_
                                                     (##values-ref
                                                      _g200585_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl200124200206%_)
                                                    (letrec ((_%$%loop200125200209%_
                                                              (lambda (_%$%hd200123200213%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body200129200216%_)
                        (if (gx#stx-pair? _%$%hd200123200213%_)
                            (let ((_%$%e200126200218%_
                                   (gx#syntax-e _%$%hd200123200213%_)))
                              (let ((_%$%lp-hd200127200222%_
                                     (##car _%$%e200126200218%_))
                                    (_%$%lp-tl200128200225%_
                                     (##cdr _%$%e200126200218%_)))
                                (let ((__tmp200587
                                       (cons _%$%lp-hd200127200222%_
                                             _%$%body200129200216%_)))
                                  (declare (not safe))
                                  (_%$%loop200125200209%_
                                   _%$%lp-tl200128200225%_
                                   __tmp200587))))
                            (let* ((_%$%body200130200228%_
                                    (reverse _%$%body200129200216%_))
                                   (_%$%g200264200272%_
                                    (lambda (_%$%g200265200268%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g200265200268%_)))
                                   (_%$%g200263200299%_
                                    (lambda (_%$%g200265200276%_)
                                      (cons (gx#datum->syntax '#f 'def)
                                            (cons _%$%hd200111200167%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'begin-annotation)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@predicate)
                                  (cons _%$%g200265200276%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'lambda)
                                        (cons (cons _%$%hd200114200177%_ '())
                                              (let ((__tmp200588
                                                     (lambda (_%$%g200290200293%_
                                                              _%$%g200291200296%_)
                                                       (cons _%$%g200290200293%_
                                                             _%$%g200291200296%_))))
                                                (declare (not safe))
                                                (foldr__0
                                                 __tmp200588
                                                 '()
                                                 _%$%body200130200228%_))))
                                  '())))
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (__tmp200589
                                    (let ()
                                      (declare (not safe))
                                      (|gerbil/core/contract~TypeReference[1]#resolve-type->type-descriptor|
                                       _%stx200095%_
                                       _%$%hd200120200197%_))))
                              (declare (not safe))
                              (_%$%g200263200299%_ __tmp200589))))))
              (let ()
                (declare (not safe))
                (_%$%loop200125200209%_ _%$%target200122200203%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g200098200136%_
                                                       _%$%g200099200140%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g200098200136%_
                                             _%$%g200099200140%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g200098200136%_ _%$%g200099200140%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g200098200136%_ _%$%g200099200140%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g200098200136%_ _%$%g200099200140%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g200098200136%_ _%$%g200099200140%_)))
              (let ()
                (declare (not safe))
                (_%$%g200098200136%_ _%$%g200099200140%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g200098200136%_
                                                 _%$%g200099200140%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g200098200136%_
                                         _%$%g200099200140%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g200098200136%_ _%$%g200099200140%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g200098200136%_ _%$%g200099200140%_))))))
          (declare (not safe))
          (_%$%g200097200303%_ _%stx200095%_))))
    (define |[:0:]#subtype-property-vector|
      (lambda (_%$stx200308%_)
        (let* ((_%$%g200312200332%_
                (lambda (_%$%g200313200328%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g200313200328%_)))
               (_%$%g200311200401%_
                (lambda (_%$%g200313200336%_)
                  (if (gx#stx-pair? _%$%g200313200336%_)
                      (let ((_%$%e200315200339%_
                             (gx#syntax-e _%$%g200313200336%_)))
                        (let ((_%$%hd200316200343%_
                               (##car _%$%e200315200339%_))
                              (_%$%tl200317200346%_
                               (##cdr _%$%e200315200339%_)))
                          (if (gx#stx-pair/null? _%$%tl200317200346%_)
                              (let ((_g200590_
                                     (gx#syntax-split-splice
                                      _%$%tl200317200346%_
                                      '0)))
                                (begin
                                  (let ((_g200591_
                                         (if (##values? _g200590_)
                                             (##values-length _g200590_)
                                             1)))
                                    (if (not (##fx= _g200591_ 2))
                                        (error "Context expects 2 values"
                                               _g200591_)))
                                  (let ((_%$%target200318200349%_
                                         (##values-ref _g200590_ 0))
                                        (_%$%tl200320200352%_
                                         (##values-ref _g200590_ 1)))
                                    (if (gx#stx-null? _%$%tl200320200352%_)
                                        (letrec ((_%$%loop200321200355%_
                                                  (lambda (_%$%hd200319200359%_
                                                           _%$%t200325200362%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd200319200359%_)
                                                        (let ((_%$%e200322200364%_
                                                               (gx#syntax-e
                                                                _%$%hd200319200359%_)))
                                                          (let ((_%$%lp-hd200323200368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e200322200364%_))
                        (_%$%lp-tl200324200371%_ (##cdr _%$%e200322200364%_)))
                    (let ((__tmp200592
                           (cons _%$%lp-hd200323200368%_ _%$%t200325200362%_)))
                      (declare (not safe))
                      (_%$%loop200321200355%_
                       _%$%lp-tl200324200371%_
                       __tmp200592))))
                (let ((_%$%t200326200374%_ (reverse _%$%t200325200362%_)))
                  (cons (gx#datum->syntax '#f 'let)
                        (cons (cons (gx#datum->syntax '#f 'vec)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-vector)
                                                (cons '32 (cons '#f '())))
                                          '()))
                              (let ((__tmp200594
                                     (lambda (_%$%g200392200395%_
                                              _%$%g200393200398%_)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'vector-set!)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'vec)
                                                         (cons _%$%g200392200395%_
                                                               (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%$%g200393200398%_)))
                                    (__tmp200593
                                     (cons (gx#datum->syntax '#f 'vec) '())))
                                (declare (not safe))
                                (foldr__0
                                 __tmp200594
                                 __tmp200593
                                 _%$%t200326200374%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop200321200355%_
                                             _%$%target200318200349%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g200312200332%_
                                           _%$%g200313200336%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g200312200332%_ _%$%g200313200336%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g200312200332%_ _%$%g200313200336%_))))))
          (declare (not safe))
          (_%$%g200311200401%_ _%$stx200308%_))))))
