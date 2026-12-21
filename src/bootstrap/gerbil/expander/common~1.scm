(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g230960_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#check-procedure|
      (lambda (_%$stx229545%_)
        (let* ((_%$%g229549229563%_
                (lambda (_%$%g229550229559%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g229550229559%_)))
               (_%$%g229548229605%_
                (lambda (_%$%g229550229567%_)
                  (if (gx#stx-pair? _%$%g229550229567%_)
                      (let ((_%$%e229552229570%_
                             (gx#syntax-e _%$%g229550229567%_)))
                        (let ((_%$%hd229553229574%_
                               (##car _%$%e229552229570%_))
                              (_%$%tl229554229577%_
                               (##cdr _%$%e229552229570%_)))
                          (if (gx#stx-pair? _%$%tl229554229577%_)
                              (let ((_%$%e229555229580%_
                                     (gx#syntax-e _%$%tl229554229577%_)))
                                (let ((_%$%hd229556229584%_
                                       (##car _%$%e229555229580%_))
                                      (_%$%tl229557229587%_
                                       (##cdr _%$%e229555229580%_)))
                                  (if (gx#stx-null? _%$%tl229557229587%_)
                                      (cons (gx#datum->syntax '#f 'unless)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'procedure?)
                                                        (cons _%$%hd229556229584%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'error)
                                                              (cons '"expected procedure"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd229556229584%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g229549229563%_
                                         _%$%g229550229567%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g229549229563%_ _%$%g229550229567%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g229549229563%_ _%$%g229550229567%_))))))
          (declare (not safe))
          (_%$%g229548229605%_ _%$stx229545%_))))
    (define |gx[:0:]#core-syntax-case|
      (lambda (_%stx229609%_)
        (letrec ((_%generate229612%_
                  (lambda (_%tgt229761%_ _%kws229763%_ _%clauses229764%_)
                    (letrec ((_%generate-clause229766%_
                              (lambda (_%hd230699%_ _%E230701%_)
                                (let* ((_%__stx230848230850%_ _%hd230699%_)
                                       (_%$%g230705230732%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx230848230850%_))))
                                  (let ((_%__kont230851230852%_
                                         (lambda (_%$%g230707230828%_
                                                  _%$%g230708230830%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1229768%_
                                              _%hd230699%_
                                              _%$%g230708230830%_
                                              '#t
                                              _%$%g230707230828%_
                                              _%E230701%_))))
                                        (_%__kont230853230854%_
                                         (lambda (_%$%g230715230780%_
                                                  _%$%g230716230782%_
                                                  _%$%g230717230783%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1229768%_
                                              _%hd230699%_
                                              _%$%g230717230783%_
                                              _%$%g230716230782%_
                                              _%$%g230715230780%_
                                              _%E230701%_))))
                                        (_%__kont230855230856%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid syntax-case pattern"
                                            _%stx229609%_
                                            _%hd230699%_))))
                                    (let ((_%__match230883230884%_
                                           (lambda (_%$%e230718230750%_
                                                    _%$%hd230719230754%_
                                                    _%$%tl230720230757%_
                                                    _%$%e230721230760%_
                                                    _%$%hd230722230764%_
                                                    _%$%tl230723230767%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl230723230767%_)
                                                 (let ((_%$%e230724230770%_
                                                        (gx#syntax-e
                                                         _%$%tl230723230767%_)))
                                                   (let ((_%$%tl230726230777%_
                                                          (##cdr _%$%e230724230770%_))
                                                         (_%$%hd230725230774%_
                                                          (##car _%$%e230724230770%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl230726230777%_)
                                                         (_%__kont230853230854%_
                                                          _%$%hd230725230774%_
                                                          _%$%hd230722230764%_
                                                          _%$%hd230719230754%_)
                                                         (_%__kont230855230856%_))))
                                                 (_%__kont230855230856%_)))))
                                      (if (gx#stx-pair? _%__stx230848230850%_)
                                          (let ((_%$%e230709230808%_
                                                 (gx#syntax-e
                                                  _%__stx230848230850%_)))
                                            (let ((_%$%tl230711230815%_
                                                   (##cdr _%$%e230709230808%_))
                                                  (_%$%hd230710230812%_
                                                   (##car _%$%e230709230808%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl230711230815%_)
                                                  (let ((_%$%e230712230818%_
                                                         (gx#syntax-e
                                                          _%$%tl230711230815%_)))
                                                    (let ((_%$%tl230714230825%_
                                                           (##cdr _%$%e230712230818%_))
                                                          (_%$%hd230713230822%_
                                                           (##car _%$%e230712230818%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl230714230825%_)
                                                          (_%__kont230851230852%_
                                                           _%$%hd230713230822%_
                                                           _%$%hd230710230812%_)
                                                          (_%__match230883230884%_
                                                           _%$%e230709230808%_
                                                           _%$%hd230710230812%_
                                                           _%$%tl230711230815%_
                                                           _%$%e230712230818%_
                                                           _%$%hd230713230822%_
                                                           _%$%tl230714230825%_))))
                                                  (_%__kont230855230856%_))))
                                          (_%__kont230855230856%_)))))))
                             (_%generate1229768%_
                              (lambda (_%where230152%_
                                       _%hd230154%_
                                       _%fender230155%_
                                       _%body230156%_
                                       _%E230157%_)
                                (letrec ((_%recur230159%_
                                          (lambda (_%hd230162%_
                                                   _%tgt230164%_
                                                   _%K230165%_)
                                            (let* ((_%__stx230894230896%_
                                                    _%hd230162%_)
                                                   (_%$%g230168230180%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx230894230896%_))))
                                              (let ((_%__kont230897230898%_
                                                     (lambda (_%$%g230170230489%_
                                                              _%$%g230171230491%_)
                                                       (let* ((_%$%g230502230510%_
                                                               (lambda (_%$%g230503230506%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g230503230506%_)))
                      (_%$%g230501230691%_
                       (lambda (_%$%g230503230514%_)
                         (let* ((_%$%g230529230537%_
                                 (lambda (_%$%g230530230533%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g230530230533%_)))
                                (_%$%g230528230687%_
                                 (lambda (_%$%g230530230541%_)
                                   (let* ((_%$%g230557230565%_
                                           (lambda (_%$%g230558230561%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g230558230561%_)))
                                          (_%$%g230556230683%_
                                           (lambda (_%$%g230558230569%_)
                                             (let* ((_%$%g230585230593%_
                                                     (lambda (_%$%g230586230589%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g230586230589%_)))
                                                    (_%$%g230584230679%_
                                                     (lambda (_%$%g230586230597%_)
                                                       (let* ((_%$%g230613230621%_
                                                               (lambda (_%$%g230614230617%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g230614230617%_)))
                      (_%$%g230612230675%_
                       (lambda (_%$%g230614230625%_)
                         (let* ((_%$%g230641230649%_
                                 (lambda (_%$%g230642230645%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g230642230645%_)))
                                (_%$%g230640230671%_
                                 (lambda (_%$%g230642230653%_)
                                   (cons (gx#datum->syntax '#f 'if)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'stx-pair?)
                                                     (cons _%$%g230503230514%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons (cons (cons _%$%g230530230541%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'syntax-e)
                                                 (cons _%$%g230503230514%_
                                                       '()))
                                           '()))
                               '())
                         (cons (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%g230558230569%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##car)
                           (cons _%$%g230530230541%_ '()))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%g230586230597%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '##cdr)
                                 (cons _%$%g230530230541%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g230614230625%_ '())))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g230642230653%_
                                                           '())))))))
                           (declare (not safe))
                           (_%$%g230640230671%_ _%E230157%_))))
                      (__tmp230945
                       (let ((__tmp230946
                              (let ()
                                (declare (not safe))
                                (_%recur230159%_
                                 _%$%g230170230489%_
                                 _%$%g230586230597%_
                                 _%K230165%_))))
                         (declare (not safe))
                         (_%recur230159%_
                          _%$%g230171230491%_
                          _%$%g230558230569%_
                          __tmp230946))))
                 (declare (not safe))
                 (_%$%g230612230675%_ __tmp230945))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp230947
                                                     (gx#genident 'tl)))
                                               (declare (not safe))
                                               (_%$%g230584230679%_
                                                __tmp230947))))
                                          (__tmp230948 (gx#genident 'hd)))
                                     (declare (not safe))
                                     (_%$%g230556230683%_ __tmp230948))))
                                (__tmp230949 (gx#genident 'e)))
                           (declare (not safe))
                           (_%$%g230528230687%_ __tmp230949)))))
                 (declare (not safe))
                 (_%$%g230501230691%_ _%tgt230164%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont230899230900%_
                                                     (lambda ()
                                                       (if (gx#identifier?
                                                            _%hd230162%_)
                                                           (if (gx#underscore?
                                                                _%hd230162%_)
                                                               _%K230165%_
                                                               (if (let ((__tmp230950
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g230194230196%_)
                                    (gx#bound-identifier=?
                                     _%$%g230194230196%_
                                     _%hd230162%_))))
                             (declare (not safe))
                             (find __tmp230950 _%kws229763%_))
                           (let* ((_%$%g230202230217%_
                                   (lambda (_%$%g230203230213%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g230203230213%_)))
                                  (_%$%g230201230270%_
                                   (lambda (_%$%g230203230221%_)
                                     (if (gx#stx-pair? _%$%g230203230221%_)
                                         (let ((_%$%e230206230224%_
                                                (gx#syntax-e
                                                 _%$%g230203230221%_)))
                                           (let ((_%$%hd230207230228%_
                                                  (##car _%$%e230206230224%_))
                                                 (_%$%tl230208230231%_
                                                  (##cdr _%$%e230206230224%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl230208230231%_)
                                                 (let ((_%$%e230209230234%_
                                                        (gx#syntax-e
                                                         _%$%tl230208230231%_)))
                                                   (let ((_%$%hd230210230238%_
                                                          (##car _%$%e230209230234%_))
                                                         (_%$%tl230211230241%_
                                                          (##cdr _%$%e230209230234%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl230211230241%_)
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
                                               (cons _%$%hd230207230228%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'core-identifier=?)
                                                     (cons _%$%hd230207230228%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%hd230210230238%_ '()))
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))
                             (cons _%K230165%_ (cons _%E230157%_ '()))))
                 (let ()
                   (declare (not safe))
                   (_%$%g230202230217%_ _%$%g230203230221%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g230202230217%_
                                                    _%$%g230203230221%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g230202230217%_
                                            _%$%g230203230221%_)))))
                                  (__tmp230951
                                   (list _%tgt230164%_ _%hd230162%_)))
                             (declare (not safe))
                             (_%$%g230201230270%_ __tmp230951))
                           (let* ((_%$%g230276230291%_
                                   (lambda (_%$%g230277230287%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g230277230287%_)))
                                  (_%$%g230275230336%_
                                   (lambda (_%$%g230277230295%_)
                                     (if (gx#stx-pair? _%$%g230277230295%_)
                                         (let ((_%$%e230280230298%_
                                                (gx#syntax-e
                                                 _%$%g230277230295%_)))
                                           (let ((_%$%hd230281230302%_
                                                  (##car _%$%e230280230298%_))
                                                 (_%$%tl230282230305%_
                                                  (##cdr _%$%e230280230298%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl230282230305%_)
                                                 (let ((_%$%e230283230308%_
                                                        (gx#syntax-e
                                                         _%$%tl230282230305%_)))
                                                   (let ((_%$%hd230284230312%_
                                                          (##car _%$%e230283230308%_))
                                                         (_%$%tl230285230315%_
                                                          (##cdr _%$%e230283230308%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl230285230315%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'let)
                                                               (cons (cons (cons _%$%hd230284230312%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         (cons _%$%hd230281230302%_ '()))
                                   '())
                             (cons _%K230165%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g230276230291%_ _%$%g230277230295%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g230276230291%_
                                                    _%$%g230277230295%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g230276230291%_
                                            _%$%g230277230295%_)))))
                                  (__tmp230952
                                   (list _%tgt230164%_ _%hd230162%_)))
                             (declare (not safe))
                             (_%$%g230275230336%_ __tmp230952))))
                   (if (gx#stx-null? _%hd230162%_)
                       (let* ((_%$%g230342230350%_
                               (lambda (_%$%g230343230346%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g230343230346%_)))
                              (_%$%g230341230369%_
                               (lambda (_%$%g230343230354%_)
                                 (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'stx-null?)
                                                   (cons _%$%g230343230354%_
                                                         '()))
                                             (cons _%K230165%_
                                                   (cons _%E230157%_ '())))))))
                         (declare (not safe))
                         (_%$%g230341230369%_ _%tgt230164%_))
                       (if (gx#stx-datum? _%hd230162%_)
                           (let* ((_%$%g230375230394%_
                                   (lambda (_%$%g230376230390%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g230376230390%_)))
                                  (_%$%g230374230453%_
                                   (lambda (_%$%g230376230398%_)
                                     (if (gx#stx-pair? _%$%g230376230398%_)
                                         (let ((_%$%e230380230401%_
                                                (gx#syntax-e
                                                 _%$%g230376230398%_)))
                                           (let ((_%$%hd230381230405%_
                                                  (##car _%$%e230380230401%_))
                                                 (_%$%tl230382230408%_
                                                  (##cdr _%$%e230380230401%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl230382230408%_)
                                                 (let ((_%$%e230383230411%_
                                                        (gx#syntax-e
                                                         _%$%tl230382230408%_)))
                                                   (let ((_%$%hd230384230415%_
                                                          (##car _%$%e230383230411%_))
                                                         (_%$%tl230385230418%_
                                                          (##cdr _%$%e230383230411%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl230385230418%_)
                                                         (let ((_%$%e230386230421%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl230385230418%_)))
                   (let ((_%$%hd230387230425%_ (##car _%$%e230386230421%_))
                         (_%$%tl230388230428%_ (##cdr _%$%e230386230421%_)))
                     (if (gx#stx-null? _%$%tl230388230428%_)
                         (cons (gx#datum->syntax '#f 'if)
                               (cons (cons _%$%hd230387230425%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'stx-e)
                                                       (cons _%$%hd230381230405%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote)
                                                             (cons _%$%hd230384230415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons _%K230165%_
                                           (cons _%E230157%_ '()))))
                         (let ()
                           (declare (not safe))
                           (_%$%g230375230394%_ _%$%g230376230398%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g230375230394%_ _%$%g230376230398%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g230375230394%_
                                                    _%$%g230376230398%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g230375230394%_
                                            _%$%g230376230398%_)))))
                                  (__tmp230953
                                   (list _%tgt230164%_
                                         _%hd230162%_
                                         (let ((_%e230457%_
                                                (gx#stx-e _%hd230162%_)))
                                           (if (or (keyword? _%e230457%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (immediate? _%e230457%_)))
                                               (gx#datum->syntax '#f 'eq?)
                                               (if (number? _%e230457%_)
                                                   (gx#datum->syntax '#f 'eqv?)
                                                   (gx#datum->syntax
                                                    '#f
                                                    'equal?)))))))
                             (declare (not safe))
                             (_%$%g230374230453%_ __tmp230953))
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid syntax-case head"
                            _%stx229609%_
                            _%where230152%_
                            _%hd230162%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx230894230896%_)
                                                    (let ((_%$%e230172230479%_
                                                           (gx#syntax-e
                                                            _%__stx230894230896%_)))
                                                      (let ((_%$%tl230174230486%_
                                                             (##cdr _%$%e230172230479%_))
                                                            (_%$%hd230173230483%_
                                                             (##car _%$%e230172230479%_)))
                                                        (_%__kont230897230898%_
                                                         _%$%tl230174230486%_
                                                         _%$%hd230173230483%_)))
                                                    (_%__kont230899230900%_)))))))
                                  (let ((__tmp230954
                                         (cons (gx#datum->syntax '#f 'if)
                                               (cons _%fender230155%_
                                                     (cons _%body230156%_
                                                           (cons _%E230157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%recur230159%_
                                     _%hd230154%_
                                     _%tgt229761%_
                                     __tmp230954)))))
                             (_%generate-clauses229769%_
                              (lambda (_%clauses229890%_)
                                (let _%lp229893%_ ((_%rest229896%_
                                                    _%clauses229890%_)
                                                   (_%E229898%_
                                                    (gx#genident 'E))
                                                   (_%r229899%_ '()))
                                  (let* ((_%__stx230930230932%_ _%rest229896%_)
                                         (_%$%g229902229914%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx230930230932%_))))
                                    (let ((_%__kont230933230934%_
                                           (lambda (_%$%g229904229979%_
                                                    _%$%g229905229981%_)
                                             (let* ((_%__stx230910230912%_
                                                     _%$%g229905229981%_)
                                                    (_%$%g229993230004%_
                                                     (lambda ()
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%__stx230910230912%_))))
                                               (let ((_%__kont230913230914%_
                                                      (lambda (_%$%g229995230133%_)
                                                        (if (gx#stx-null?
                                                             _%$%g229904229979%_)
                                                            (if (and (gx#stx-list?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g229995230133%_)
                             (not (gx#stx-null? _%$%g229995230133%_)))
                        (cons (cons _%E229898%_
                                    (cons (gx#stx-wrap-source
                                           (cons (gx#datum->syntax '#f 'lambda)
                                                 (cons '()
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'begin)
                           _%$%g229995230133%_)
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%$%g229905229981%_))
                                          '()))
                              _%r229899%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid else body"
                         _%stx229609%_
                         _%$%g229905229981%_))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; misplaced else"
                     _%stx229609%_
                     _%$%g229905229981%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont230915230916%_
                                                      (lambda ()
                                                        (let* ((_%$%g230015230023%_
                                                                (lambda (_%$%g230016230019%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g230016230019%_)))
                       (_%$%g230014230112%_
                        (lambda (_%$%g230016230027%_)
                          (let* ((_%$%g230046230054%_
                                  (lambda (_%$%g230047230050%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g230047230050%_)))
                                 (_%$%g230045230108%_
                                  (lambda (_%$%g230047230058%_)
                                    (let* ((_%$%g230074230082%_
                                            (lambda (_%$%g230075230078%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g230075230078%_)))
                                           (_%$%g230073230104%_
                                            (lambda (_%$%g230075230086%_)
                                              (let ((__tmp230955
                                                     (cons (cons _%E229898%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g230075230086%_ '()))
                   _%r229899%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%lp229893%_
                                                 _%$%g229904229979%_
                                                 _%$%g230016230027%_
                                                 __tmp230955))))
                                           (__tmp230956
                                            (gx#stx-wrap-source
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'lambda)
                                                   (cons '()
                                                         (cons _%$%g230047230058%_
                                                               '())))
                                             (gx#stx-source
                                              _%$%g229905229981%_))))
                                      (declare (not safe))
                                      (_%$%g230073230104%_ __tmp230956))))
                                 (__tmp230957
                                  (let ((__tmp230958
                                         (cons _%$%g230016230027%_ '())))
                                    (declare (not safe))
                                    (_%generate-clause229766%_
                                     _%$%g229905229981%_
                                     __tmp230958))))
                            (declare (not safe))
                            (_%$%g230045230108%_ __tmp230957))))
                       (__tmp230959 (gx#genident 'E)))
                  (declare (not safe))
                  (_%$%g230014230112%_ __tmp230959)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (gx#stx-pair?
                                                      _%__stx230910230912%_)
                                                     (let ((_%$%e229996230123%_
                                                            (gx#syntax-e
                                                             _%__stx230910230912%_)))
                                                       (let ((_%$%tl229998230130%_
                                                              (##cdr _%$%e229996230123%_))
                                                             (_%$%hd229997230127%_
                                                              (##car _%$%e229996230123%_)))
                                                         (if (gx#identifier?
                                                              _%$%hd229997230127%_)
                                                             (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          |gx[1]#_g230960_|
                          _%$%hd229997230127%_)
                         (_%__kont230913230914%_ _%$%tl229998230130%_)
                         (_%__kont230915230916%_))
                     (_%__kont230915230916%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont230915230916%_))))))
                                          (_%__kont230935230936%_
                                           (lambda ()
                                             (let* ((_%$%g229925229933%_
                                                     (lambda (_%$%g229926229929%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g229926229929%_)))
                                                    (_%$%g229924229958%_
                                                     (lambda (_%$%g229926229937%_)
                                                       (cons (cons _%E229898%_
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
                              (cons _%$%g229926229937%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (gx#stx-source _%stx229609%_))
                                 '()))
                     _%r229899%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g229924229958%_
                                                _%tgt229761%_)))))
                                      (if (gx#stx-pair? _%__stx230930230932%_)
                                          (let ((_%$%e229906229969%_
                                                 (gx#syntax-e
                                                  _%__stx230930230932%_)))
                                            (let ((_%$%tl229908229976%_
                                                   (##cdr _%$%e229906229969%_))
                                                  (_%$%hd229907229973%_
                                                   (##car _%$%e229906229969%_)))
                                              (_%__kont230933230934%_
                                               _%$%tl229908229976%_
                                               _%$%hd229907229973%_)))
                                          (_%__kont230935230936%_))))))))
                      (let* ((_%bind229771%_
                              (let ()
                                (declare (not safe))
                                (_%generate-clauses229769%_
                                 _%clauses229764%_)))
                             (_%$%g229774229791%_
                              (lambda (_%$%g229775229787%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g229775229787%_)))
                             (_%$%g229773229886%_
                              (lambda (_%$%g229775229795%_)
                                (if (gx#stx-pair/null? _%$%g229775229795%_)
                                    (let ((_g230961_
                                           (gx#syntax-split-splice
                                            _%$%g229775229795%_
                                            '0)))
                                      (begin
                                        (let ((_g230962_
                                               (if (##values? _g230961_)
                                                   (##values-length _g230961_)
                                                   1)))
                                          (if (not (##fx= _g230962_ 2))
                                              (error "Context expects 2 values"
                                                     _g230962_)))
                                        (let ((_%$%target229777229798%_
                                               (##values-ref _g230961_ 0))
                                              (_%$%tl229779229801%_
                                               (##values-ref _g230961_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl229779229801%_)
                                              (letrec ((_%$%loop229780229804%_
                                                        (lambda (_%$%hd229778229808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%bind-try229784229811%_)
                  (if (gx#stx-pair? _%$%hd229778229808%_)
                      (let ((_%$%e229781229813%_
                             (gx#syntax-e _%$%hd229778229808%_)))
                        (let ((_%$%lp-hd229782229817%_
                               (##car _%$%e229781229813%_))
                              (_%$%lp-tl229783229820%_
                               (##cdr _%$%e229781229813%_)))
                          (let ((__tmp230963
                                 (cons _%$%lp-hd229782229817%_
                                       _%$%bind-try229784229811%_)))
                            (declare (not safe))
                            (_%$%loop229780229804%_
                             _%$%lp-tl229783229820%_
                             __tmp230963))))
                      (let* ((_%$%bind-try229785229823%_
                              (reverse _%$%bind-try229784229811%_))
                             (_%$%g229844229852%_
                              (lambda (_%$%g229845229848%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g229845229848%_)))
                             (_%$%g229843229882%_
                              (lambda (_%$%g229845229856%_)
                                (cons (gx#datum->syntax '#f 'let*)
                                      (cons (let ((__tmp230964
                                                   (lambda (_%$%g229873229876%_
                                                            _%$%g229874229879%_)
                                                     (cons _%$%g229873229876%_
                                                           _%$%g229874229879%_))))
                                              (declare (not safe))
                                              (foldr__0
                                               __tmp230964
                                               '()
                                               _%$%bind-try229785229823%_))
                                            (cons (cons _%$%g229845229856%_
                                                        '())
                                                  '())))))
                             (__tmp230965 (car (last _%bind229771%_))))
                        (declare (not safe))
                        (_%$%g229843229882%_ __tmp230965))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop229780229804%_
                                                   _%$%target229777229798%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g229774229791%_
                                                 _%$%g229775229795%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g229774229791%_
                                       _%$%g229775229795%_))))))
                        (declare (not safe))
                        (_%$%g229773229886%_ _%bind229771%_))))))
          (let* ((_%$%g229615229634%_
                  (lambda (_%$%g229616229630%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g229616229630%_)))
                 (_%$%g229614229757%_
                  (lambda (_%$%g229616229638%_)
                    (if (gx#stx-pair? _%$%g229616229638%_)
                        (let ((_%$%e229620229641%_
                               (gx#syntax-e _%$%g229616229638%_)))
                          (let ((_%$%hd229621229645%_
                                 (##car _%$%e229620229641%_))
                                (_%$%tl229622229648%_
                                 (##cdr _%$%e229620229641%_)))
                            (if (gx#stx-pair? _%$%tl229622229648%_)
                                (let ((_%$%e229623229651%_
                                       (gx#syntax-e _%$%tl229622229648%_)))
                                  (let ((_%$%hd229624229655%_
                                         (##car _%$%e229623229651%_))
                                        (_%$%tl229625229658%_
                                         (##cdr _%$%e229623229651%_)))
                                    (if (gx#stx-pair? _%$%tl229625229658%_)
                                        (let ((_%$%e229626229661%_
                                               (gx#syntax-e
                                                _%$%tl229625229658%_)))
                                          (let ((_%$%hd229627229665%_
                                                 (##car _%$%e229626229661%_))
                                                (_%$%tl229628229668%_
                                                 (##cdr _%$%e229626229661%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd229627229665%_)
                                                     (gx#stx-list?
                                                      _%$%tl229628229668%_))
                                                (let* ((_%$%g229692229700%_
                                                        (lambda (_%$%g229693229696%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g229693229696%_)))
                                                       (_%$%g229691229753%_
                                                        (lambda (_%$%g229693229704%_)
                                                          (let* ((_%$%g229719229727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g229720229723%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g229720229723%_)))
                         (_%$%g229718229749%_
                          (lambda (_%$%g229720229731%_)
                            (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (cons _%$%g229693229704%_
                                                    (cons _%$%hd229624229655%_
                                                          '()))
                                              '())
                                        (cons _%$%g229720229731%_ '())))))
                         (__tmp230966
                          (let ((__tmp230967
                                 (gx#syntax->list _%$%hd229627229665%_)))
                            (declare (not safe))
                            (_%generate229612%_
                             _%$%g229693229704%_
                             __tmp230967
                             _%$%tl229628229668%_))))
                    (declare (not safe))
                    (_%$%g229718229749%_ __tmp230966))))
               (__tmp230968 (gx#genident 'e)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g229691229753%_
                                                   __tmp230968))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g229615229634%_
                                                   _%$%g229616229638%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g229615229634%_
                                           _%$%g229616229638%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g229615229634%_ _%$%g229616229638%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g229615229634%_ _%$%g229616229638%_))))))
            (declare (not safe))
            (_%$%g229614229757%_ _%stx229609%_)))))))
