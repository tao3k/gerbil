(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g230197_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#check-procedure|
      (lambda (_%$stx228782%_)
        (let* ((_%$%g228786228800%_
                (lambda (_%$%g228787228796%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g228787228796%_)))
               (_%$%g228785228842%_
                (lambda (_%$%g228787228804%_)
                  (if (gx#stx-pair? _%$%g228787228804%_)
                      (let ((_%$%e228789228807%_
                             (gx#syntax-e _%$%g228787228804%_)))
                        (let ((_%$%hd228790228811%_
                               (##car _%$%e228789228807%_))
                              (_%$%tl228791228814%_
                               (##cdr _%$%e228789228807%_)))
                          (if (gx#stx-pair? _%$%tl228791228814%_)
                              (let ((_%$%e228792228817%_
                                     (gx#syntax-e _%$%tl228791228814%_)))
                                (let ((_%$%hd228793228821%_
                                       (##car _%$%e228792228817%_))
                                      (_%$%tl228794228824%_
                                       (##cdr _%$%e228792228817%_)))
                                  (if (gx#stx-null? _%$%tl228794228824%_)
                                      (cons (gx#datum->syntax '#f 'unless)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'procedure?)
                                                        (cons _%$%hd228793228821%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'error)
                                                              (cons '"expected procedure"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd228793228821%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g228786228800%_
                                         _%$%g228787228804%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g228786228800%_ _%$%g228787228804%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g228786228800%_ _%$%g228787228804%_))))))
          (declare (not safe))
          (_%$%g228785228842%_ _%$stx228782%_))))
    (define |gx[:0:]#core-syntax-case|
      (lambda (_%stx228846%_)
        (letrec ((_%generate228849%_
                  (lambda (_%tgt228998%_ _%kws229000%_ _%clauses229001%_)
                    (letrec ((_%generate-clause229003%_
                              (lambda (_%hd229936%_ _%E229938%_)
                                (let* ((_%__stx230085230087%_ _%hd229936%_)
                                       (_%$%g229942229969%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx230085230087%_))))
                                  (let ((_%__kont230088230089%_
                                         (lambda (_%$%g229944230065%_
                                                  _%$%g229945230067%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1229005%_
                                              _%hd229936%_
                                              _%$%g229945230067%_
                                              '#t
                                              _%$%g229944230065%_
                                              _%E229938%_))))
                                        (_%__kont230090230091%_
                                         (lambda (_%$%g229952230017%_
                                                  _%$%g229953230019%_
                                                  _%$%g229954230020%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1229005%_
                                              _%hd229936%_
                                              _%$%g229954230020%_
                                              _%$%g229953230019%_
                                              _%$%g229952230017%_
                                              _%E229938%_))))
                                        (_%__kont230092230093%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid syntax-case pattern"
                                            _%stx228846%_
                                            _%hd229936%_))))
                                    (let ((_%__match230120230121%_
                                           (lambda (_%$%e229955229987%_
                                                    _%$%hd229956229991%_
                                                    _%$%tl229957229994%_
                                                    _%$%e229958229997%_
                                                    _%$%hd229959230001%_
                                                    _%$%tl229960230004%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl229960230004%_)
                                                 (let ((_%$%e229961230007%_
                                                        (gx#syntax-e
                                                         _%$%tl229960230004%_)))
                                                   (let ((_%$%tl229963230014%_
                                                          (##cdr _%$%e229961230007%_))
                                                         (_%$%hd229962230011%_
                                                          (##car _%$%e229961230007%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl229963230014%_)
                                                         (_%__kont230090230091%_
                                                          _%$%hd229962230011%_
                                                          _%$%hd229959230001%_
                                                          _%$%hd229956229991%_)
                                                         (_%__kont230092230093%_))))
                                                 (_%__kont230092230093%_)))))
                                      (if (gx#stx-pair? _%__stx230085230087%_)
                                          (let ((_%$%e229946230045%_
                                                 (gx#syntax-e
                                                  _%__stx230085230087%_)))
                                            (let ((_%$%tl229948230052%_
                                                   (##cdr _%$%e229946230045%_))
                                                  (_%$%hd229947230049%_
                                                   (##car _%$%e229946230045%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl229948230052%_)
                                                  (let ((_%$%e229949230055%_
                                                         (gx#syntax-e
                                                          _%$%tl229948230052%_)))
                                                    (let ((_%$%tl229951230062%_
                                                           (##cdr _%$%e229949230055%_))
                                                          (_%$%hd229950230059%_
                                                           (##car _%$%e229949230055%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl229951230062%_)
                                                          (_%__kont230088230089%_
                                                           _%$%hd229950230059%_
                                                           _%$%hd229947230049%_)
                                                          (_%__match230120230121%_
                                                           _%$%e229946230045%_
                                                           _%$%hd229947230049%_
                                                           _%$%tl229948230052%_
                                                           _%$%e229949230055%_
                                                           _%$%hd229950230059%_
                                                           _%$%tl229951230062%_))))
                                                  (_%__kont230092230093%_))))
                                          (_%__kont230092230093%_)))))))
                             (_%generate1229005%_
                              (lambda (_%where229389%_
                                       _%hd229391%_
                                       _%fender229392%_
                                       _%body229393%_
                                       _%E229394%_)
                                (letrec ((_%recur229396%_
                                          (lambda (_%hd229399%_
                                                   _%tgt229401%_
                                                   _%K229402%_)
                                            (let* ((_%__stx230131230133%_
                                                    _%hd229399%_)
                                                   (_%$%g229405229417%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx230131230133%_))))
                                              (let ((_%__kont230134230135%_
                                                     (lambda (_%$%g229407229726%_
                                                              _%$%g229408229728%_)
                                                       (let* ((_%$%g229739229747%_
                                                               (lambda (_%$%g229740229743%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g229740229743%_)))
                      (_%$%g229738229928%_
                       (lambda (_%$%g229740229751%_)
                         (let* ((_%$%g229766229774%_
                                 (lambda (_%$%g229767229770%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g229767229770%_)))
                                (_%$%g229765229924%_
                                 (lambda (_%$%g229767229778%_)
                                   (let* ((_%$%g229794229802%_
                                           (lambda (_%$%g229795229798%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g229795229798%_)))
                                          (_%$%g229793229920%_
                                           (lambda (_%$%g229795229806%_)
                                             (let* ((_%$%g229822229830%_
                                                     (lambda (_%$%g229823229826%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g229823229826%_)))
                                                    (_%$%g229821229916%_
                                                     (lambda (_%$%g229823229834%_)
                                                       (let* ((_%$%g229850229858%_
                                                               (lambda (_%$%g229851229854%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g229851229854%_)))
                      (_%$%g229849229912%_
                       (lambda (_%$%g229851229862%_)
                         (let* ((_%$%g229878229886%_
                                 (lambda (_%$%g229879229882%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g229879229882%_)))
                                (_%$%g229877229908%_
                                 (lambda (_%$%g229879229890%_)
                                   (cons (gx#datum->syntax '#f 'if)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'stx-pair?)
                                                     (cons _%$%g229740229751%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons (cons (cons _%$%g229767229778%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'syntax-e)
                                                 (cons _%$%g229740229751%_
                                                       '()))
                                           '()))
                               '())
                         (cons (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%g229795229806%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##car)
                           (cons _%$%g229767229778%_ '()))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%g229823229834%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '##cdr)
                                 (cons _%$%g229767229778%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g229851229862%_ '())))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g229879229890%_
                                                           '())))))))
                           (declare (not safe))
                           (_%$%g229877229908%_ _%E229394%_))))
                      (__tmp230182
                       (let ((__tmp230183
                              (let ()
                                (declare (not safe))
                                (_%recur229396%_
                                 _%$%g229407229726%_
                                 _%$%g229823229834%_
                                 _%K229402%_))))
                         (declare (not safe))
                         (_%recur229396%_
                          _%$%g229408229728%_
                          _%$%g229795229806%_
                          __tmp230183))))
                 (declare (not safe))
                 (_%$%g229849229912%_ __tmp230182))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp230184
                                                     (gx#genident 'tl)))
                                               (declare (not safe))
                                               (_%$%g229821229916%_
                                                __tmp230184))))
                                          (__tmp230185 (gx#genident 'hd)))
                                     (declare (not safe))
                                     (_%$%g229793229920%_ __tmp230185))))
                                (__tmp230186 (gx#genident 'e)))
                           (declare (not safe))
                           (_%$%g229765229924%_ __tmp230186)))))
                 (declare (not safe))
                 (_%$%g229738229928%_ _%tgt229401%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont230136230137%_
                                                     (lambda ()
                                                       (if (gx#identifier?
                                                            _%hd229399%_)
                                                           (if (gx#underscore?
                                                                _%hd229399%_)
                                                               _%K229402%_
                                                               (if (let ((__tmp230187
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g229431229433%_)
                                    (gx#bound-identifier=?
                                     _%$%g229431229433%_
                                     _%hd229399%_))))
                             (declare (not safe))
                             (find __tmp230187 _%kws229000%_))
                           (let* ((_%$%g229439229454%_
                                   (lambda (_%$%g229440229450%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g229440229450%_)))
                                  (_%$%g229438229507%_
                                   (lambda (_%$%g229440229458%_)
                                     (if (gx#stx-pair? _%$%g229440229458%_)
                                         (let ((_%$%e229443229461%_
                                                (gx#syntax-e
                                                 _%$%g229440229458%_)))
                                           (let ((_%$%hd229444229465%_
                                                  (##car _%$%e229443229461%_))
                                                 (_%$%tl229445229468%_
                                                  (##cdr _%$%e229443229461%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl229445229468%_)
                                                 (let ((_%$%e229446229471%_
                                                        (gx#syntax-e
                                                         _%$%tl229445229468%_)))
                                                   (let ((_%$%hd229447229475%_
                                                          (##car _%$%e229446229471%_))
                                                         (_%$%tl229448229478%_
                                                          (##cdr _%$%e229446229471%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl229448229478%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'if)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'and)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'identifier?)
                                               (cons _%$%hd229444229465%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'core-identifier=?)
                                                     (cons _%$%hd229444229465%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%hd229447229475%_ '()))
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))
                             (cons _%K229402%_ (cons _%E229394%_ '()))))
                 (let ()
                   (declare (not safe))
                   (_%$%g229439229454%_ _%$%g229440229458%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g229439229454%_
                                                    _%$%g229440229458%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g229439229454%_
                                            _%$%g229440229458%_)))))
                                  (__tmp230188
                                   (list _%tgt229401%_ _%hd229399%_)))
                             (declare (not safe))
                             (_%$%g229438229507%_ __tmp230188))
                           (let* ((_%$%g229513229528%_
                                   (lambda (_%$%g229514229524%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g229514229524%_)))
                                  (_%$%g229512229573%_
                                   (lambda (_%$%g229514229532%_)
                                     (if (gx#stx-pair? _%$%g229514229532%_)
                                         (let ((_%$%e229517229535%_
                                                (gx#syntax-e
                                                 _%$%g229514229532%_)))
                                           (let ((_%$%hd229518229539%_
                                                  (##car _%$%e229517229535%_))
                                                 (_%$%tl229519229542%_
                                                  (##cdr _%$%e229517229535%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl229519229542%_)
                                                 (let ((_%$%e229520229545%_
                                                        (gx#syntax-e
                                                         _%$%tl229519229542%_)))
                                                   (let ((_%$%hd229521229549%_
                                                          (##car _%$%e229520229545%_))
                                                         (_%$%tl229522229552%_
                                                          (##cdr _%$%e229520229545%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl229522229552%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'let)
                                                               (cons (cons (cons _%$%hd229521229549%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         (cons _%$%hd229518229539%_ '()))
                                   '())
                             (cons _%K229402%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g229513229528%_ _%$%g229514229532%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g229513229528%_
                                                    _%$%g229514229532%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g229513229528%_
                                            _%$%g229514229532%_)))))
                                  (__tmp230189
                                   (list _%tgt229401%_ _%hd229399%_)))
                             (declare (not safe))
                             (_%$%g229512229573%_ __tmp230189))))
                   (if (gx#stx-null? _%hd229399%_)
                       (let* ((_%$%g229579229587%_
                               (lambda (_%$%g229580229583%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g229580229583%_)))
                              (_%$%g229578229606%_
                               (lambda (_%$%g229580229591%_)
                                 (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'stx-null?)
                                                   (cons _%$%g229580229591%_
                                                         '()))
                                             (cons _%K229402%_
                                                   (cons _%E229394%_ '())))))))
                         (declare (not safe))
                         (_%$%g229578229606%_ _%tgt229401%_))
                       (if (gx#stx-datum? _%hd229399%_)
                           (let* ((_%$%g229612229631%_
                                   (lambda (_%$%g229613229627%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g229613229627%_)))
                                  (_%$%g229611229690%_
                                   (lambda (_%$%g229613229635%_)
                                     (if (gx#stx-pair? _%$%g229613229635%_)
                                         (let ((_%$%e229617229638%_
                                                (gx#syntax-e
                                                 _%$%g229613229635%_)))
                                           (let ((_%$%hd229618229642%_
                                                  (##car _%$%e229617229638%_))
                                                 (_%$%tl229619229645%_
                                                  (##cdr _%$%e229617229638%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl229619229645%_)
                                                 (let ((_%$%e229620229648%_
                                                        (gx#syntax-e
                                                         _%$%tl229619229645%_)))
                                                   (let ((_%$%hd229621229652%_
                                                          (##car _%$%e229620229648%_))
                                                         (_%$%tl229622229655%_
                                                          (##cdr _%$%e229620229648%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl229622229655%_)
                                                         (let ((_%$%e229623229658%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl229622229655%_)))
                   (let ((_%$%hd229624229662%_ (##car _%$%e229623229658%_))
                         (_%$%tl229625229665%_ (##cdr _%$%e229623229658%_)))
                     (if (gx#stx-null? _%$%tl229625229665%_)
                         (cons (gx#datum->syntax '#f 'if)
                               (cons (cons _%$%hd229624229662%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'stx-e)
                                                       (cons _%$%hd229618229642%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote)
                                                             (cons _%$%hd229621229652%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons _%K229402%_
                                           (cons _%E229394%_ '()))))
                         (let ()
                           (declare (not safe))
                           (_%$%g229612229631%_ _%$%g229613229635%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g229612229631%_ _%$%g229613229635%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g229612229631%_
                                                    _%$%g229613229635%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g229612229631%_
                                            _%$%g229613229635%_)))))
                                  (__tmp230190
                                   (list _%tgt229401%_
                                         _%hd229399%_
                                         (let ((_%e229694%_
                                                (gx#stx-e _%hd229399%_)))
                                           (if (or (keyword? _%e229694%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (immediate? _%e229694%_)))
                                               (gx#datum->syntax '#f 'eq?)
                                               (if (number? _%e229694%_)
                                                   (gx#datum->syntax '#f 'eqv?)
                                                   (gx#datum->syntax
                                                    '#f
                                                    'equal?)))))))
                             (declare (not safe))
                             (_%$%g229611229690%_ __tmp230190))
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid syntax-case head"
                            _%stx228846%_
                            _%where229389%_
                            _%hd229399%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx230131230133%_)
                                                    (let ((_%$%e229409229716%_
                                                           (gx#syntax-e
                                                            _%__stx230131230133%_)))
                                                      (let ((_%$%tl229411229723%_
                                                             (##cdr _%$%e229409229716%_))
                                                            (_%$%hd229410229720%_
                                                             (##car _%$%e229409229716%_)))
                                                        (_%__kont230134230135%_
                                                         _%$%tl229411229723%_
                                                         _%$%hd229410229720%_)))
                                                    (_%__kont230136230137%_)))))))
                                  (let ((__tmp230191
                                         (cons (gx#datum->syntax '#f 'if)
                                               (cons _%fender229392%_
                                                     (cons _%body229393%_
                                                           (cons _%E229394%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%recur229396%_
                                     _%hd229391%_
                                     _%tgt228998%_
                                     __tmp230191)))))
                             (_%generate-clauses229006%_
                              (lambda (_%clauses229127%_)
                                (let _%lp229130%_ ((_%rest229133%_
                                                    _%clauses229127%_)
                                                   (_%E229135%_
                                                    (gx#genident 'E))
                                                   (_%r229136%_ '()))
                                  (let* ((_%__stx230167230169%_ _%rest229133%_)
                                         (_%$%g229139229151%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx230167230169%_))))
                                    (let ((_%__kont230170230171%_
                                           (lambda (_%$%g229141229216%_
                                                    _%$%g229142229218%_)
                                             (let* ((_%__stx230147230149%_
                                                     _%$%g229142229218%_)
                                                    (_%$%g229230229241%_
                                                     (lambda ()
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%__stx230147230149%_))))
                                               (let ((_%__kont230150230151%_
                                                      (lambda (_%$%g229232229370%_)
                                                        (if (gx#stx-null?
                                                             _%$%g229141229216%_)
                                                            (if (and (gx#stx-list?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g229232229370%_)
                             (not (gx#stx-null? _%$%g229232229370%_)))
                        (cons (cons _%E229135%_
                                    (cons (gx#stx-wrap-source
                                           (cons (gx#datum->syntax '#f 'lambda)
                                                 (cons '()
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'begin)
                           _%$%g229232229370%_)
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%$%g229142229218%_))
                                          '()))
                              _%r229136%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid else body"
                         _%stx228846%_
                         _%$%g229142229218%_))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; misplaced else"
                     _%stx228846%_
                     _%$%g229142229218%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont230152230153%_
                                                      (lambda ()
                                                        (let* ((_%$%g229252229260%_
                                                                (lambda (_%$%g229253229256%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g229253229256%_)))
                       (_%$%g229251229349%_
                        (lambda (_%$%g229253229264%_)
                          (let* ((_%$%g229283229291%_
                                  (lambda (_%$%g229284229287%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g229284229287%_)))
                                 (_%$%g229282229345%_
                                  (lambda (_%$%g229284229295%_)
                                    (let* ((_%$%g229311229319%_
                                            (lambda (_%$%g229312229315%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g229312229315%_)))
                                           (_%$%g229310229341%_
                                            (lambda (_%$%g229312229323%_)
                                              (let ((__tmp230192
                                                     (cons (cons _%E229135%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g229312229323%_ '()))
                   _%r229136%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%lp229130%_
                                                 _%$%g229141229216%_
                                                 _%$%g229253229264%_
                                                 __tmp230192))))
                                           (__tmp230193
                                            (gx#stx-wrap-source
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'lambda)
                                                   (cons '()
                                                         (cons _%$%g229284229295%_
                                                               '())))
                                             (gx#stx-source
                                              _%$%g229142229218%_))))
                                      (declare (not safe))
                                      (_%$%g229310229341%_ __tmp230193))))
                                 (__tmp230194
                                  (let ((__tmp230195
                                         (cons _%$%g229253229264%_ '())))
                                    (declare (not safe))
                                    (_%generate-clause229003%_
                                     _%$%g229142229218%_
                                     __tmp230195))))
                            (declare (not safe))
                            (_%$%g229282229345%_ __tmp230194))))
                       (__tmp230196 (gx#genident 'E)))
                  (declare (not safe))
                  (_%$%g229251229349%_ __tmp230196)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (gx#stx-pair?
                                                      _%__stx230147230149%_)
                                                     (let ((_%$%e229233229360%_
                                                            (gx#syntax-e
                                                             _%__stx230147230149%_)))
                                                       (let ((_%$%tl229235229367%_
                                                              (##cdr _%$%e229233229360%_))
                                                             (_%$%hd229234229364%_
                                                              (##car _%$%e229233229360%_)))
                                                         (if (gx#identifier?
                                                              _%$%hd229234229364%_)
                                                             (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          |gx[1]#_g230197_|
                          _%$%hd229234229364%_)
                         (_%__kont230150230151%_ _%$%tl229235229367%_)
                         (_%__kont230152230153%_))
                     (_%__kont230152230153%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont230152230153%_))))))
                                          (_%__kont230172230173%_
                                           (lambda ()
                                             (let* ((_%$%g229162229170%_
                                                     (lambda (_%$%g229163229166%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g229163229166%_)))
                                                    (_%$%g229161229195%_
                                                     (lambda (_%$%g229163229174%_)
                                                       (cons (cons _%E229135%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (gx#stx-wrap-source
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'raise-syntax-error)
                                                          (cons '#f
                                                                (cons '"Bad syntax; invalid syntax-case clause"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g229163229174%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (gx#stx-source _%stx228846%_))
                                 '()))
                     _%r229136%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g229161229195%_
                                                _%tgt228998%_)))))
                                      (if (gx#stx-pair? _%__stx230167230169%_)
                                          (let ((_%$%e229143229206%_
                                                 (gx#syntax-e
                                                  _%__stx230167230169%_)))
                                            (let ((_%$%tl229145229213%_
                                                   (##cdr _%$%e229143229206%_))
                                                  (_%$%hd229144229210%_
                                                   (##car _%$%e229143229206%_)))
                                              (_%__kont230170230171%_
                                               _%$%tl229145229213%_
                                               _%$%hd229144229210%_)))
                                          (_%__kont230172230173%_))))))))
                      (let* ((_%bind229008%_
                              (let ()
                                (declare (not safe))
                                (_%generate-clauses229006%_
                                 _%clauses229001%_)))
                             (_%$%g229011229028%_
                              (lambda (_%$%g229012229024%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g229012229024%_)))
                             (_%$%g229010229123%_
                              (lambda (_%$%g229012229032%_)
                                (if (gx#stx-pair/null? _%$%g229012229032%_)
                                    (let ((_g230198_
                                           (gx#syntax-split-splice
                                            _%$%g229012229032%_
                                            '0)))
                                      (begin
                                        (let ((_g230199_
                                               (if (##values? _g230198_)
                                                   (##values-length _g230198_)
                                                   1)))
                                          (if (not (##fx= _g230199_ 2))
                                              (error "Context expects 2 values"
                                                     _g230199_)))
                                        (let ((_%$%target229014229035%_
                                               (##values-ref _g230198_ 0))
                                              (_%$%tl229016229038%_
                                               (##values-ref _g230198_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl229016229038%_)
                                              (letrec ((_%$%loop229017229041%_
                                                        (lambda (_%$%hd229015229045%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%bind-try229021229048%_)
                  (if (gx#stx-pair? _%$%hd229015229045%_)
                      (let ((_%$%e229018229050%_
                             (gx#syntax-e _%$%hd229015229045%_)))
                        (let ((_%$%lp-hd229019229054%_
                               (##car _%$%e229018229050%_))
                              (_%$%lp-tl229020229057%_
                               (##cdr _%$%e229018229050%_)))
                          (let ((__tmp230200
                                 (cons _%$%lp-hd229019229054%_
                                       _%$%bind-try229021229048%_)))
                            (declare (not safe))
                            (_%$%loop229017229041%_
                             _%$%lp-tl229020229057%_
                             __tmp230200))))
                      (let* ((_%$%bind-try229022229060%_
                              (reverse _%$%bind-try229021229048%_))
                             (_%$%g229081229089%_
                              (lambda (_%$%g229082229085%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g229082229085%_)))
                             (_%$%g229080229119%_
                              (lambda (_%$%g229082229093%_)
                                (cons (gx#datum->syntax '#f 'let*)
                                      (cons (let ((__tmp230201
                                                   (lambda (_%$%g229110229113%_
                                                            _%$%g229111229116%_)
                                                     (cons _%$%g229110229113%_
                                                           _%$%g229111229116%_))))
                                              (declare (not safe))
                                              (foldr__0
                                               __tmp230201
                                               '()
                                               _%$%bind-try229022229060%_))
                                            (cons (cons _%$%g229082229093%_
                                                        '())
                                                  '())))))
                             (__tmp230202 (car (last _%bind229008%_))))
                        (declare (not safe))
                        (_%$%g229080229119%_ __tmp230202))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop229017229041%_
                                                   _%$%target229014229035%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g229011229028%_
                                                 _%$%g229012229032%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g229011229028%_
                                       _%$%g229012229032%_))))))
                        (declare (not safe))
                        (_%$%g229010229123%_ _%bind229008%_))))))
          (let* ((_%$%g228852228871%_
                  (lambda (_%$%g228853228867%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g228853228867%_)))
                 (_%$%g228851228994%_
                  (lambda (_%$%g228853228875%_)
                    (if (gx#stx-pair? _%$%g228853228875%_)
                        (let ((_%$%e228857228878%_
                               (gx#syntax-e _%$%g228853228875%_)))
                          (let ((_%$%hd228858228882%_
                                 (##car _%$%e228857228878%_))
                                (_%$%tl228859228885%_
                                 (##cdr _%$%e228857228878%_)))
                            (if (gx#stx-pair? _%$%tl228859228885%_)
                                (let ((_%$%e228860228888%_
                                       (gx#syntax-e _%$%tl228859228885%_)))
                                  (let ((_%$%hd228861228892%_
                                         (##car _%$%e228860228888%_))
                                        (_%$%tl228862228895%_
                                         (##cdr _%$%e228860228888%_)))
                                    (if (gx#stx-pair? _%$%tl228862228895%_)
                                        (let ((_%$%e228863228898%_
                                               (gx#syntax-e
                                                _%$%tl228862228895%_)))
                                          (let ((_%$%hd228864228902%_
                                                 (##car _%$%e228863228898%_))
                                                (_%$%tl228865228905%_
                                                 (##cdr _%$%e228863228898%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd228864228902%_)
                                                     (gx#stx-list?
                                                      _%$%tl228865228905%_))
                                                (let* ((_%$%g228929228937%_
                                                        (lambda (_%$%g228930228933%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g228930228933%_)))
                                                       (_%$%g228928228990%_
                                                        (lambda (_%$%g228930228941%_)
                                                          (let* ((_%$%g228956228964%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g228957228960%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g228957228960%_)))
                         (_%$%g228955228986%_
                          (lambda (_%$%g228957228968%_)
                            (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (cons _%$%g228930228941%_
                                                    (cons _%$%hd228861228892%_
                                                          '()))
                                              '())
                                        (cons _%$%g228957228968%_ '())))))
                         (__tmp230203
                          (let ((__tmp230204
                                 (gx#syntax->list _%$%hd228864228902%_)))
                            (declare (not safe))
                            (_%generate228849%_
                             _%$%g228930228941%_
                             __tmp230204
                             _%$%tl228865228905%_))))
                    (declare (not safe))
                    (_%$%g228955228986%_ __tmp230203))))
               (__tmp230205 (gx#genident 'e)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g228928228990%_
                                                   __tmp230205))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g228852228871%_
                                                   _%$%g228853228875%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g228852228871%_
                                           _%$%g228853228875%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g228852228871%_ _%$%g228853228875%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g228852228871%_ _%$%g228853228875%_))))))
            (declare (not safe))
            (_%$%g228851228994%_ _%stx228846%_)))))))
