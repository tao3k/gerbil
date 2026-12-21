(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g475698_|
    (##structure
     gx#syntax-quote::t
     '@list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475703_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475710_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475720_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475722_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475724_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475726_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475728_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475730_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475732_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475734_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475736_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475763_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475765_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475767_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475769_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g475771_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#declare-inference-rules|
      (lambda (_%$stx467462%_)
        (let* ((_%$%g467466467507%_
                (lambda (_%$%g467467467503%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467467467503%_))))
               (_%$%g467465467646%_
                (lambda (_%$%g467467467511%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467467467511%_))
                      (let ((_%$%e467471467514%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467467467511%_))))
                        (let ((_%$%hd467472467518%_
                               (##car _%$%e467471467514%_))
                              (_%$%tl467473467521%_
                               (##cdr _%$%e467471467514%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl467473467521%_))
                              (let ((_g475660_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl467473467521%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target467474467524%_
                                         (##values-ref _g475660_ 0))
                                        (_%$%tl467476467527%_
                                         (##values-ref _g475660_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467476467527%_))
                                        (letrec ((_%$%loop467477467530%_
                                                  (lambda (_%$%hd467475467534%_
                                                           _%$%premise467481467537%_
                                                           _%$%head467482467538%_
                                                           _%$%name467483467539%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd467475467534%_))
                                                        (let ((_%$%e467478467541%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd467475467534%_))))
                  (let ((_%$%lp-hd467479467545%_ (##car _%$%e467478467541%_))
                        (_%$%lp-tl467480467548%_ (##cdr _%$%e467478467541%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd467479467545%_))
                        (let ((_%$%e467487467551%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd467479467545%_))))
                          (let ((_%$%hd467488467555%_
                                 (##car _%$%e467487467551%_))
                                (_%$%tl467489467558%_
                                 (##cdr _%$%e467487467551%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl467489467558%_))
                                (let ((_%$%e467490467561%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl467489467558%_))))
                                  (let ((_%$%hd467491467565%_
                                         (##car _%$%e467490467561%_))
                                        (_%$%tl467492467568%_
                                         (##cdr _%$%e467490467561%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair/null?
                                           _%$%tl467492467568%_))
                                        (let ((_g475661_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-split-splice
                                                  _%$%tl467492467568%_
                                                  '0))))
                                          (begin
                                            #!void
                                            (let ((_%$%target467493467571%_
                                                   (##values-ref _g475661_ 0))
                                                  (_%$%tl467495467574%_
                                                   (##values-ref _g475661_ 1)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl467495467574%_))
                                                  (letrec ((_%$%loop467496467577%_
                                                            (lambda (_%$%hd467494467581%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%premise467500467584%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%hd467494467581%_))
                          (let ((_%$%e467497467586%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%hd467494467581%_))))
                            (let ((_%$%lp-hd467498467590%_
                                   (##car _%$%e467497467586%_))
                                  (_%$%lp-tl467499467593%_
                                   (##cdr _%$%e467497467586%_)))
                              (let ((__tmp475662
                                     (cons _%$%lp-hd467498467590%_
                                           _%$%premise467500467584%_)))
                                (declare (not safe))
                                (_%$%loop467496467577%_
                                 _%$%lp-tl467499467593%_
                                 __tmp475662))))
                          (let ((_%$%premise467501467596%_
                                 (reverse _%$%premise467500467584%_)))
                            (let ((__tmp475665
                                   (cons _%$%premise467501467596%_
                                         _%$%premise467481467537%_))
                                  (__tmp475664
                                   (cons _%$%hd467491467565%_
                                         _%$%head467482467538%_))
                                  (__tmp475663
                                   (cons _%$%hd467488467555%_
                                         _%$%name467483467539%_)))
                              (declare (not safe))
                              (_%$%loop467477467530%_
                               _%$%lp-tl467480467548%_
                               __tmp475665
                               __tmp475664
                               __tmp475663)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop467496467577%_
                                                       _%$%target467493467571%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g467466467507%_
                                                     _%$%g467467467511%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467466467507%_
                                           _%$%g467467467511%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467466467507%_ _%$%g467467467511%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g467466467507%_ _%$%g467467467511%_)))))
                (let ((_%$%premise467484467599%_
                       (reverse _%$%premise467481467537%_))
                      (_%$%head467485467601%_ (reverse _%$%head467482467538%_))
                      (_%$%name467486467602%_
                       (reverse _%$%name467483467539%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'let))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'rules))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'optimizer-info-inference-rules))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'current-compile-optimizer-info))
                                                            '())
                                                      '()))
                                          '()))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-check-splice-targets
                                   _%$%premise467484467599%_
                                   _%$%head467485467601%_
                                   _%$%name467486467602%_))
                                (let ((__tmp475666
                                       (lambda (_%$%g467623467630%_
                                                _%$%g467624467633%_
                                                _%$%g467625467635%_
                                                _%$%g467626467637%_)
                                         (cons (cons (let ()
                                                       (declare (not safe))
                                                       (gx#datum->syntax__0
                                                        '#f
                                                        'inference-add-rule!))
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'rules))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g467625467635%_ '()))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g467624467633%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons (let ((__tmp475667
                                                        (lambda (_%$%g467627467640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g467628467643%_)
                  (cons _%$%g467627467640%_ _%$%g467628467643%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp475667
                                                    '()
                                                    _%$%g467623467630%_))
                                                 '()))
                                     '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%$%g467626467637%_))))
                                  (declare (not safe))
                                  (foldr__2
                                   __tmp475666
                                   '()
                                   _%$%premise467484467599%_
                                   _%$%head467485467601%_
                                   _%$%name467486467602%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop467477467530%_
                                             _%$%target467474467524%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467466467507%_
                                           _%$%g467467467511%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467466467507%_ _%$%g467467467511%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467466467507%_ _%$%g467467467511%_))))))
          (declare (not safe))
          (_%$%g467465467646%_ _%$stx467462%_))))
    (define |gxc[:0:]#declare-type|
      (lambda (_%$stx467652%_)
        (let* ((_%$%g467656467674%_
                (lambda (_%$%g467657467670%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467657467670%_))))
               (_%$%g467655467729%_
                (lambda (_%$%g467657467678%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467657467678%_))
                      (let ((_%$%e467660467681%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467657467678%_))))
                        (let ((_%$%hd467661467685%_
                               (##car _%$%e467660467681%_))
                              (_%$%tl467662467688%_
                               (##cdr _%$%e467660467681%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467662467688%_))
                              (let ((_%$%e467663467691%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467662467688%_))))
                                (let ((_%$%hd467664467695%_
                                       (##car _%$%e467663467691%_))
                                      (_%$%tl467665467698%_
                                       (##cdr _%$%e467663467691%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467665467698%_))
                                      (let ((_%$%e467666467701%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467665467698%_))))
                                        (let ((_%$%hd467667467705%_
                                               (##car _%$%e467666467701%_))
                                              (_%$%tl467668467708%_
                                               (##cdr _%$%e467666467701%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl467668467708%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd467664467695%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-type!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd467664467695%_ '()))
                      (cons _%$%hd467667467705%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g467656467674%_
                                                     _%$%g467657467678%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467656467674%_
                                                 _%$%g467657467678%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467656467674%_
                                         _%$%g467657467678%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467656467674%_ _%$%g467657467678%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467656467674%_ _%$%g467657467678%_))))))
          (declare (not safe))
          (_%$%g467655467729%_ _%$stx467652%_))))
    (define |gxc[:0:]#declare-class|
      (lambda (_%$stx467733%_)
        (let* ((_%$%g467737467755%_
                (lambda (_%$%g467738467751%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467738467751%_))))
               (_%$%g467736467810%_
                (lambda (_%$%g467738467759%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467738467759%_))
                      (let ((_%$%e467741467762%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467738467759%_))))
                        (let ((_%$%hd467742467766%_
                               (##car _%$%e467741467762%_))
                              (_%$%tl467743467769%_
                               (##cdr _%$%e467741467762%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467743467769%_))
                              (let ((_%$%e467744467772%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467743467769%_))))
                                (let ((_%$%hd467745467776%_
                                       (##car _%$%e467744467772%_))
                                      (_%$%tl467746467779%_
                                       (##cdr _%$%e467744467772%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467746467779%_))
                                      (let ((_%$%e467747467782%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467746467779%_))))
                                        (let ((_%$%hd467748467786%_
                                               (##car _%$%e467747467782%_))
                                              (_%$%tl467749467789%_
                                               (##cdr _%$%e467747467782%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl467749467789%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd467745467776%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-class!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd467745467776%_ '()))
                      (cons _%$%hd467748467786%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g467737467755%_
                                                     _%$%g467738467759%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467737467755%_
                                                 _%$%g467738467759%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467737467755%_
                                         _%$%g467738467759%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467737467755%_ _%$%g467738467759%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467737467755%_ _%$%g467738467759%_))))))
          (declare (not safe))
          (_%$%g467736467810%_ _%$stx467733%_))))
    (define |gxc[:0:]#declare-type*|
      (lambda (_%$stx467814%_)
        (let* ((_%$%g467818467847%_
                (lambda (_%$%g467819467843%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467819467843%_))))
               (_%$%g467817467943%_
                (lambda (_%$%g467819467851%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467819467851%_))
                      (let ((_%$%e467822467854%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467819467851%_))))
                        (let ((_%$%hd467823467858%_
                               (##car _%$%e467822467854%_))
                              (_%$%tl467824467861%_
                               (##cdr _%$%e467822467854%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl467824467861%_))
                              (let ((_g475668_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl467824467861%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target467825467864%_
                                         (##values-ref _g475668_ 0))
                                        (_%$%tl467827467867%_
                                         (##values-ref _g475668_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467827467867%_))
                                        (letrec ((_%$%loop467828467870%_
                                                  (lambda (_%$%hd467826467874%_
                                                           _%$%type467832467877%_
                                                           _%$%symbol467833467878%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd467826467874%_))
                                                        (let ((_%$%e467829467880%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd467826467874%_))))
                  (let ((_%$%lp-hd467830467884%_ (##car _%$%e467829467880%_))
                        (_%$%lp-tl467831467887%_ (##cdr _%$%e467829467880%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd467830467884%_))
                        (let ((_%$%e467836467890%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd467830467884%_))))
                          (let ((_%$%hd467837467894%_
                                 (##car _%$%e467836467890%_))
                                (_%$%tl467838467897%_
                                 (##cdr _%$%e467836467890%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl467838467897%_))
                                (let ((_%$%e467839467900%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl467838467897%_))))
                                  (let ((_%$%hd467840467904%_
                                         (##car _%$%e467839467900%_))
                                        (_%$%tl467841467907%_
                                         (##cdr _%$%e467839467900%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467841467907%_))
                                        (let ((__tmp475670
                                               (cons _%$%hd467840467904%_
                                                     _%$%type467832467877%_))
                                              (__tmp475669
                                               (cons _%$%hd467837467894%_
                                                     _%$%symbol467833467878%_)))
                                          (declare (not safe))
                                          (_%$%loop467828467870%_
                                           _%$%lp-tl467831467887%_
                                           __tmp475670
                                           __tmp475669))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467818467847%_
                                           _%$%g467819467851%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467818467847%_ _%$%g467819467851%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g467818467847%_ _%$%g467819467851%_)))))
                (let ((_%$%type467834467910%_ (reverse _%$%type467832467877%_))
                      (_%$%symbol467835467912%_
                       (reverse _%$%symbol467833467878%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%type467834467910%_
                             _%$%symbol467835467912%_))
                          (let ((__tmp475671
                                 (lambda (_%$%g467931467935%_
                                          _%$%g467932467938%_
                                          _%$%g467933467940%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-type))
                                               (cons _%$%g467932467938%_
                                                     (cons _%$%g467931467935%_
                                                           '())))
                                         _%$%g467933467940%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp475671
                             '()
                             _%$%type467834467910%_
                             _%$%symbol467835467912%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop467828467870%_
                                             _%$%target467825467864%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467818467847%_
                                           _%$%g467819467851%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467818467847%_ _%$%g467819467851%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467818467847%_ _%$%g467819467851%_))))))
          (declare (not safe))
          (_%$%g467817467943%_ _%$stx467814%_))))
    (define |gxc[:0:]#declare-method|
      (lambda (_%$stx467948%_)
        (let* ((_%__stx474752474754%_ _%$stx467948%_)
               (_%$%g467953467995%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474752474754%_)))))
          (let ((_%__kont474755474756%_
                 (lambda (_%$%g467955468123%_
                          _%$%g467956468125%_
                          _%$%g467957468126%_
                          _%$%g467958468127%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-method!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g467958468127%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g467957468126%_ '()))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g467956468125%_
                                                       '()))
                                           (cons _%$%g467955468123%_ '())))))))
                (_%__kont474757474758%_
                 (lambda (_%$%g467974468042%_
                          _%$%g467975468044%_
                          _%$%g467976468045%_
                          _%$%g467977468046%_)
                   (cons _%$%g467977468046%_
                         (cons _%$%g467976468045%_
                               (cons _%$%g467975468044%_
                                     (cons _%$%g467974468042%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'rebind?))
                                                 '()))))))))
            (let* ((_%__match474815474816%_
                    (lambda (_%$%e467978468002%_
                             _%$%hd467979468006%_
                             _%$%tl467980468009%_
                             _%$%e467981468012%_
                             _%$%hd467982468016%_
                             _%$%tl467983468019%_
                             _%$%e467984468022%_
                             _%$%hd467985468026%_
                             _%$%tl467986468029%_
                             _%$%e467987468032%_
                             _%$%hd467988468036%_
                             _%$%tl467989468039%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl467989468039%_))
                          (_%__kont474757474758%_
                           _%$%hd467988468036%_
                           _%$%hd467985468026%_
                           _%$%hd467982468016%_
                           _%$%hd467979468006%_)
                          (let ()
                            (declare (not safe))
                            (_%$%g467953467995%_)))))
                   (_%__match474791474792%_
                    (lambda (_%$%e467959468073%_
                             _%$%hd467960468077%_
                             _%$%tl467961468080%_
                             _%$%e467962468083%_
                             _%$%hd467963468087%_
                             _%$%tl467964468090%_
                             _%$%e467965468093%_
                             _%$%hd467966468097%_
                             _%$%tl467967468100%_
                             _%$%e467968468103%_
                             _%$%hd467969468107%_
                             _%$%tl467970468110%_
                             _%$%e467971468113%_
                             _%$%hd467972468117%_
                             _%$%tl467973468120%_)
                      (let ((_%$%g467955468123%_ _%$%hd467972468117%_)
                            (_%$%g467956468125%_ _%$%hd467969468107%_)
                            (_%$%g467957468126%_ _%$%hd467966468097%_)
                            (_%$%g467958468127%_ _%$%hd467963468087%_))
                        (if (and (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467958468127%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467957468126%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467956468125%_)))
                            (_%__kont474755474756%_
                             _%$%g467955468123%_
                             _%$%g467956468125%_
                             _%$%g467957468126%_
                             _%$%g467958468127%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g467953467995%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474752474754%_))
                  (let ((_%$%e467959468073%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474752474754%_))))
                    (let ((_%$%tl467961468080%_ (##cdr _%$%e467959468073%_))
                          (_%$%hd467960468077%_ (##car _%$%e467959468073%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl467961468080%_))
                          (let ((_%$%e467962468083%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl467961468080%_))))
                            (let ((_%$%tl467964468090%_
                                   (##cdr _%$%e467962468083%_))
                                  (_%$%hd467963468087%_
                                   (##car _%$%e467962468083%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl467964468090%_))
                                  (let ((_%$%e467965468093%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl467964468090%_))))
                                    (let ((_%$%tl467967468100%_
                                           (##cdr _%$%e467965468093%_))
                                          (_%$%hd467966468097%_
                                           (##car _%$%e467965468093%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl467967468100%_))
                                          (let ((_%$%e467968468103%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl467967468100%_))))
                                            (let ((_%$%tl467970468110%_
                                                   (##cdr _%$%e467968468103%_))
                                                  (_%$%hd467969468107%_
                                                   (##car _%$%e467968468103%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl467970468110%_))
                                                  (let ((_%$%e467971468113%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl467970468110%_))))
                                                    (let ((_%$%tl467973468120%_
                                                           (##cdr _%$%e467971468113%_))
                                                          (_%$%hd467972468117%_
                                                           (##car _%$%e467971468113%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-null?
                                                             _%$%tl467973468120%_))
                                                          (_%__match474791474792%_
                                                           _%$%e467959468073%_
                                                           _%$%hd467960468077%_
                                                           _%$%tl467961468080%_
                                                           _%$%e467962468083%_
                                                           _%$%hd467963468087%_
                                                           _%$%tl467964468090%_
                                                           _%$%e467965468093%_
                                                           _%$%hd467966468097%_
                                                           _%$%tl467967468100%_
                                                           _%$%e467968468103%_
                                                           _%$%hd467969468107%_
                                                           _%$%tl467970468110%_
                                                           _%$%e467971468113%_
                                                           _%$%hd467972468117%_
                                                           _%$%tl467973468120%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g467953467995%_)))))
                                                  (_%__match474815474816%_
                                                   _%$%e467959468073%_
                                                   _%$%hd467960468077%_
                                                   _%$%tl467961468080%_
                                                   _%$%e467962468083%_
                                                   _%$%hd467963468087%_
                                                   _%$%tl467964468090%_
                                                   _%$%e467965468093%_
                                                   _%$%hd467966468097%_
                                                   _%$%tl467967468100%_
                                                   _%$%e467968468103%_
                                                   _%$%hd467969468107%_
                                                   _%$%tl467970468110%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g467953467995%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g467953467995%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g467953467995%_)))))
                  (let () (declare (not safe)) (_%$%g467953467995%_))))))))
    (define |gxc[:0:]#declare-method*|
      (lambda (_%$stx468152%_)
        (let* ((_%$%g468156468191%_
                (lambda (_%$%g468157468187%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468157468187%_))))
               (_%$%g468155468304%_
                (lambda (_%$%g468157468195%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468157468195%_))
                      (let ((_%$%e468161468198%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468157468195%_))))
                        (let ((_%$%hd468162468202%_
                               (##car _%$%e468161468198%_))
                              (_%$%tl468163468205%_
                               (##cdr _%$%e468161468198%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl468163468205%_))
                              (let ((_g475672_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl468163468205%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target468164468208%_
                                         (##values-ref _g475672_ 0))
                                        (_%$%tl468166468211%_
                                         (##values-ref _g475672_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl468166468211%_))
                                        (letrec ((_%$%loop468167468214%_
                                                  (lambda (_%$%hd468165468218%_
                                                           _%$%symbol468171468221%_
                                                           _%$%method468172468222%_
                                                           _%$%type-t468173468223%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd468165468218%_))
                                                        (let ((_%$%e468168468225%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd468165468218%_))))
                  (let ((_%$%lp-hd468169468229%_ (##car _%$%e468168468225%_))
                        (_%$%lp-tl468170468232%_ (##cdr _%$%e468168468225%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd468169468229%_))
                        (let ((_%$%e468177468235%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd468169468229%_))))
                          (let ((_%$%hd468178468239%_
                                 (##car _%$%e468177468235%_))
                                (_%$%tl468179468242%_
                                 (##cdr _%$%e468177468235%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl468179468242%_))
                                (let ((_%$%e468180468245%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl468179468242%_))))
                                  (let ((_%$%hd468181468249%_
                                         (##car _%$%e468180468245%_))
                                        (_%$%tl468182468252%_
                                         (##cdr _%$%e468180468245%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl468182468252%_))
                                        (let ((_%$%e468183468255%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl468182468252%_))))
                                          (let ((_%$%hd468184468259%_
                                                 (##car _%$%e468183468255%_))
                                                (_%$%tl468185468262%_
                                                 (##cdr _%$%e468183468255%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl468185468262%_))
                                                (let ((__tmp475675
                                                       (cons _%$%hd468184468259%_
                                                             _%$%symbol468171468221%_))
                                                      (__tmp475674
                                                       (cons _%$%hd468181468249%_
                                                             _%$%method468172468222%_))
                                                      (__tmp475673
                                                       (cons _%$%hd468178468239%_
                                                             _%$%type-t468173468223%_)))
                                                  (declare (not safe))
                                                  (_%$%loop468167468214%_
                                                   _%$%lp-tl468170468232%_
                                                   __tmp475675
                                                   __tmp475674
                                                   __tmp475673))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g468156468191%_
                                                   _%$%g468157468195%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468156468191%_
                                           _%$%g468157468195%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g468156468191%_ _%$%g468157468195%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g468156468191%_ _%$%g468157468195%_)))))
                (let ((_%$%symbol468174468265%_
                       (reverse _%$%symbol468171468221%_))
                      (_%$%method468175468267%_
                       (reverse _%$%method468172468222%_))
                      (_%$%type-t468176468268%_
                       (reverse _%$%type-t468173468223%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%symbol468174468265%_
                             _%$%method468175468267%_
                             _%$%type-t468176468268%_))
                          (let ((__tmp475676
                                 (lambda (_%$%g468289468294%_
                                          _%$%g468290468297%_
                                          _%$%g468291468299%_
                                          _%$%g468292468301%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-method))
                                               (cons _%$%g468291468299%_
                                                     (cons _%$%g468290468297%_
                                                           (cons _%$%g468289468294%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g468292468301%_))))
                            (declare (not safe))
                            (foldr__2
                             __tmp475676
                             '()
                             _%$%symbol468174468265%_
                             _%$%method468175468267%_
                             _%$%type-t468176468268%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop468167468214%_
                                             _%$%target468164468208%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468156468191%_
                                           _%$%g468157468195%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468156468191%_ _%$%g468157468195%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468156468191%_ _%$%g468157468195%_))))))
          (declare (not safe))
          (_%$%g468155468304%_ _%$stx468152%_))))
    (define |gxc[:0:]#declare-methods|
      (lambda (_%$stx468309%_)
        (let* ((_%$%g468313468346%_
                (lambda (_%$%g468314468342%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468314468342%_))))
               (_%$%g468312468456%_
                (lambda (_%$%g468314468350%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468314468350%_))
                      (let ((_%$%e468318468353%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468314468350%_))))
                        (let ((_%$%hd468319468357%_
                               (##car _%$%e468318468353%_))
                              (_%$%tl468320468360%_
                               (##cdr _%$%e468318468353%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468320468360%_))
                              (let ((_%$%e468321468363%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468320468360%_))))
                                (let ((_%$%hd468322468367%_
                                       (##car _%$%e468321468363%_))
                                      (_%$%tl468323468370%_
                                       (##cdr _%$%e468321468363%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl468323468370%_))
                                      (let ((_g475677_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl468323468370%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target468324468373%_
                                                 (##values-ref _g475677_ 0))
                                                (_%$%tl468326468376%_
                                                 (##values-ref _g475677_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl468326468376%_))
                                                (letrec ((_%$%loop468327468379%_
                                                          (lambda (_%$%hd468325468383%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%symbol468331468386%_
                           _%$%method468332468387%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd468325468383%_))
                        (let ((_%$%e468328468389%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd468325468383%_))))
                          (let ((_%$%lp-hd468329468393%_
                                 (##car _%$%e468328468389%_))
                                (_%$%lp-tl468330468396%_
                                 (##cdr _%$%e468328468389%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd468329468393%_))
                                (let ((_%$%e468335468399%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd468329468393%_))))
                                  (let ((_%$%hd468336468403%_
                                         (##car _%$%e468335468399%_))
                                        (_%$%tl468337468406%_
                                         (##cdr _%$%e468335468399%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl468337468406%_))
                                        (let ((_%$%e468338468409%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl468337468406%_))))
                                          (let ((_%$%hd468339468413%_
                                                 (##car _%$%e468338468409%_))
                                                (_%$%tl468340468416%_
                                                 (##cdr _%$%e468338468409%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl468340468416%_))
                                                (let ((__tmp475679
                                                       (cons _%$%hd468339468413%_
                                                             _%$%symbol468331468386%_))
                                                      (__tmp475678
                                                       (cons _%$%hd468336468403%_
                                                             _%$%method468332468387%_)))
                                                  (declare (not safe))
                                                  (_%$%loop468327468379%_
                                                   _%$%lp-tl468330468396%_
                                                   __tmp475679
                                                   __tmp475678))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g468313468346%_
                                                   _%$%g468314468350%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468313468346%_
                                           _%$%g468314468350%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g468313468346%_ _%$%g468314468350%_)))))
                        (let ((_%$%symbol468333468419%_
                               (reverse _%$%symbol468331468386%_))
                              (_%$%method468334468421%_
                               (reverse _%$%method468332468387%_)))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-check-splice-targets
                                     _%$%symbol468333468419%_
                                     _%$%method468334468421%_))
                                  (let ((__tmp475680
                                         (lambda (_%$%g468444468448%_
                                                  _%$%g468445468451%_
                                                  _%$%g468446468453%_)
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'declare-method))
                                                       (cons _%$%hd468322468367%_
                                                             (cons _%$%g468445468451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g468444468448%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g468446468453%_))))
                                    (declare (not safe))
                                    (foldr__1
                                     __tmp475680
                                     '()
                                     _%$%symbol468333468419%_
                                     _%$%method468334468421%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop468327468379%_
                                                     _%$%target468324468373%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g468313468346%_
                                                   _%$%g468314468350%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468313468346%_
                                         _%$%g468314468350%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468313468346%_ _%$%g468314468350%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468313468346%_ _%$%g468314468350%_))))))
          (declare (not safe))
          (_%$%g468312468456%_ _%$stx468309%_))))
    (define |gxc[:0:]#@alias|
      (lambda (_%$stx468461%_)
        (let* ((_%$%g468465468479%_
                (lambda (_%$%g468466468475%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468466468475%_))))
               (_%$%g468464468520%_
                (lambda (_%$%g468466468483%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468466468483%_))
                      (let ((_%$%e468468468486%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468466468483%_))))
                        (let ((_%$%hd468469468490%_
                               (##car _%$%e468468468486%_))
                              (_%$%tl468470468493%_
                               (##cdr _%$%e468468468486%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468470468493%_))
                              (let ((_%$%e468471468496%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468470468493%_))))
                                (let ((_%$%hd468472468500%_
                                       (##car _%$%e468471468496%_))
                                      (_%$%tl468473468503%_
                                       (##cdr _%$%e468471468496%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468473468503%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!alias))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468472468500%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468465468479%_
                                         _%$%g468466468483%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468465468479%_ _%$%g468466468483%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468465468479%_ _%$%g468466468483%_))))))
          (declare (not safe))
          (_%$%g468464468520%_ _%$stx468461%_))))
    (define |gxc[:0:]#@class|
      (lambda (_%$stx468524%_)
        (let* ((_%$%g468528468582%_
                (lambda (_%$%g468529468578%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468529468578%_))))
               (_%$%g468527468763%_
                (lambda (_%$%g468529468586%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468529468586%_))
                      (let ((_%$%e468541468589%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468529468586%_))))
                        (let ((_%$%hd468542468593%_
                               (##car _%$%e468541468589%_))
                              (_%$%tl468543468596%_
                               (##cdr _%$%e468541468589%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468543468596%_))
                              (let ((_%$%e468544468599%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468543468596%_))))
                                (let ((_%$%hd468545468603%_
                                       (##car _%$%e468544468599%_))
                                      (_%$%tl468546468606%_
                                       (##cdr _%$%e468544468599%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468546468606%_))
                                      (let ((_%$%e468547468609%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468546468606%_))))
                                        (let ((_%$%hd468548468613%_
                                               (##car _%$%e468547468609%_))
                                              (_%$%tl468549468616%_
                                               (##cdr _%$%e468547468609%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl468549468616%_))
                                              (let ((_%$%e468550468619%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl468549468616%_))))
                                                (let ((_%$%hd468551468623%_
                                                       (##car _%$%e468550468619%_))
                                                      (_%$%tl468552468626%_
                                                       (##cdr _%$%e468550468619%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl468552468626%_))
                                                      (let ((_%$%e468553468629%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl468552468626%_))))
                (let ((_%$%hd468554468633%_ (##car _%$%e468553468629%_))
                      (_%$%tl468555468636%_ (##cdr _%$%e468553468629%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl468555468636%_))
                      (let ((_%$%e468556468639%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl468555468636%_))))
                        (let ((_%$%hd468557468643%_
                               (##car _%$%e468556468639%_))
                              (_%$%tl468558468646%_
                               (##cdr _%$%e468556468639%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468558468646%_))
                              (let ((_%$%e468559468649%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468558468646%_))))
                                (let ((_%$%hd468560468653%_
                                       (##car _%$%e468559468649%_))
                                      (_%$%tl468561468656%_
                                       (##cdr _%$%e468559468649%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468561468656%_))
                                      (let ((_%$%e468562468659%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468561468656%_))))
                                        (let ((_%$%hd468563468663%_
                                               (##car _%$%e468562468659%_))
                                              (_%$%tl468564468666%_
                                               (##cdr _%$%e468562468659%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl468564468666%_))
                                              (let ((_%$%e468565468669%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl468564468666%_))))
                                                (let ((_%$%hd468566468673%_
                                                       (##car _%$%e468565468669%_))
                                                      (_%$%tl468567468676%_
                                                       (##cdr _%$%e468565468669%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl468567468676%_))
                                                      (let ((_%$%e468568468679%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl468567468676%_))))
                (let ((_%$%hd468569468683%_ (##car _%$%e468568468679%_))
                      (_%$%tl468570468686%_ (##cdr _%$%e468568468679%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl468570468686%_))
                      (let ((_%$%e468571468689%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl468570468686%_))))
                        (let ((_%$%hd468572468693%_
                               (##car _%$%e468571468689%_))
                              (_%$%tl468573468696%_
                               (##cdr _%$%e468571468689%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468573468696%_))
                              (let ((_%$%e468574468699%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468573468696%_))))
                                (let ((_%$%hd468575468703%_
                                       (##car _%$%e468574468699%_))
                                      (_%$%tl468576468706%_
                                       (##cdr _%$%e468574468699%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468576468706%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!class))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468545468603%_
                                                              '()))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd468548468613%_ '()))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd468551468623%_ '()))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons _%$%hd468554468633%_ '()))
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'quote))
                                        (cons _%$%hd468557468643%_ '()))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd468560468653%_ '()))
                                        (cons _%$%hd468563468663%_
                                              (cons _%$%hd468566468673%_
                                                    (cons _%$%hd468569468683%_
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd468572468693%_ '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'quote))
                                    (cons _%$%hd468575468703%_ '()))
                              '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468528468582%_
                                         _%$%g468529468586%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468528468582%_ _%$%g468529468586%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468528468582%_ _%$%g468529468586%_)))))
              (let ()
                (declare (not safe))
                (_%$%g468528468582%_ _%$%g468529468586%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468528468582%_
                                                 _%$%g468529468586%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468528468582%_
                                         _%$%g468529468586%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468528468582%_ _%$%g468529468586%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468528468582%_ _%$%g468529468586%_)))))
              (let ()
                (declare (not safe))
                (_%$%g468528468582%_ _%$%g468529468586%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468528468582%_
                                                 _%$%g468529468586%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468528468582%_
                                         _%$%g468529468586%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468528468582%_ _%$%g468529468586%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468528468582%_ _%$%g468529468586%_))))))
          (declare (not safe))
          (_%$%g468527468763%_ _%$stx468524%_))))
    (define |gxc[:0:]#@predicate|
      (lambda (_%$stx468767%_)
        (let* ((_%$%g468771468785%_
                (lambda (_%$%g468772468781%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468772468781%_))))
               (_%$%g468770468826%_
                (lambda (_%$%g468772468789%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468772468789%_))
                      (let ((_%$%e468774468792%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468772468789%_))))
                        (let ((_%$%hd468775468796%_
                               (##car _%$%e468774468792%_))
                              (_%$%tl468776468799%_
                               (##cdr _%$%e468774468792%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468776468799%_))
                              (let ((_%$%e468777468802%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468776468799%_))))
                                (let ((_%$%hd468778468806%_
                                       (##car _%$%e468777468802%_))
                                      (_%$%tl468779468809%_
                                       (##cdr _%$%e468777468802%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468779468809%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468778468806%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468771468785%_
                                         _%$%g468772468789%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468771468785%_ _%$%g468772468789%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468771468785%_ _%$%g468772468789%_))))))
          (declare (not safe))
          (_%$%g468770468826%_ _%$stx468767%_))))
    (define |gxc[:0:]#@instance-predicate|
      (lambda (_%$stx468830%_)
        (let* ((_%$%g468834468848%_
                (lambda (_%$%g468835468844%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468835468844%_))))
               (_%$%g468833468889%_
                (lambda (_%$%g468835468852%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468835468852%_))
                      (let ((_%$%e468837468855%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468835468852%_))))
                        (let ((_%$%hd468838468859%_
                               (##car _%$%e468837468855%_))
                              (_%$%tl468839468862%_
                               (##cdr _%$%e468837468855%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468839468862%_))
                              (let ((_%$%e468840468865%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468839468862%_))))
                                (let ((_%$%hd468841468869%_
                                       (##car _%$%e468840468865%_))
                                      (_%$%tl468842468872%_
                                       (##cdr _%$%e468840468865%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468842468872%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!instance-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468841468869%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468834468848%_
                                         _%$%g468835468852%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468834468848%_ _%$%g468835468852%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468834468848%_ _%$%g468835468852%_))))))
          (declare (not safe))
          (_%$%g468833468889%_ _%$stx468830%_))))
    (define |gxc[:0:]#@interface-satisfiability-predicate|
      (lambda (_%$stx468893%_)
        (let* ((_%$%g468897468911%_
                (lambda (_%$%g468898468907%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468898468907%_))))
               (_%$%g468896468952%_
                (lambda (_%$%g468898468915%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468898468915%_))
                      (let ((_%$%e468900468918%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468898468915%_))))
                        (let ((_%$%hd468901468922%_
                               (##car _%$%e468900468918%_))
                              (_%$%tl468902468925%_
                               (##cdr _%$%e468900468918%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468902468925%_))
                              (let ((_%$%e468903468928%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468902468925%_))))
                                (let ((_%$%hd468904468932%_
                                       (##car _%$%e468903468928%_))
                                      (_%$%tl468905468935%_
                                       (##cdr _%$%e468903468928%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468905468935%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!interface-satisfiability-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468904468932%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468897468911%_
                                         _%$%g468898468915%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468897468911%_ _%$%g468898468915%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468897468911%_ _%$%g468898468915%_))))))
          (declare (not safe))
          (_%$%g468896468952%_ _%$stx468893%_))))
    (define |gxc[:0:]#@constructor|
      (lambda (_%$stx468956%_)
        (let* ((_%$%g468960468974%_
                (lambda (_%$%g468961468970%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468961468970%_))))
               (_%$%g468959469015%_
                (lambda (_%$%g468961468978%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468961468978%_))
                      (let ((_%$%e468963468981%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468961468978%_))))
                        (let ((_%$%hd468964468985%_
                               (##car _%$%e468963468981%_))
                              (_%$%tl468965468988%_
                               (##cdr _%$%e468963468981%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468965468988%_))
                              (let ((_%$%e468966468991%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468965468988%_))))
                                (let ((_%$%hd468967468995%_
                                       (##car _%$%e468966468991%_))
                                      (_%$%tl468968468998%_
                                       (##cdr _%$%e468966468991%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468968468998%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!constructor))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd468967468995%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468960468974%_
                                         _%$%g468961468978%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468960468974%_ _%$%g468961468978%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468960468974%_ _%$%g468961468978%_))))))
          (declare (not safe))
          (_%$%g468959469015%_ _%$stx468956%_))))
    (define |gxc[:0:]#@accessor|
      (lambda (_%$stx469019%_)
        (let* ((_%$%g469023469045%_
                (lambda (_%$%g469024469041%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469024469041%_))))
               (_%$%g469022469114%_
                (lambda (_%$%g469024469049%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469024469049%_))
                      (let ((_%$%e469028469052%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469024469049%_))))
                        (let ((_%$%hd469029469056%_
                               (##car _%$%e469028469052%_))
                              (_%$%tl469030469059%_
                               (##cdr _%$%e469028469052%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469030469059%_))
                              (let ((_%$%e469031469062%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469030469059%_))))
                                (let ((_%$%hd469032469066%_
                                       (##car _%$%e469031469062%_))
                                      (_%$%tl469033469069%_
                                       (##cdr _%$%e469031469062%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469033469069%_))
                                      (let ((_%$%e469034469072%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469033469069%_))))
                                        (let ((_%$%hd469035469076%_
                                               (##car _%$%e469034469072%_))
                                              (_%$%tl469036469079%_
                                               (##cdr _%$%e469034469072%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469036469079%_))
                                              (let ((_%$%e469037469082%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469036469079%_))))
                                                (let ((_%$%hd469038469086%_
                                                       (##car _%$%e469037469082%_))
                                                      (_%$%tl469039469089%_
                                                       (##cdr _%$%e469037469082%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl469039469089%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!accessor))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd469032469066%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd469035469076%_ '()))
                                (cons _%$%hd469038469086%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g469023469045%_ _%$%g469024469049%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469023469045%_
                                                 _%$%g469024469049%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469023469045%_
                                         _%$%g469024469049%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469023469045%_ _%$%g469024469049%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469023469045%_ _%$%g469024469049%_))))))
          (declare (not safe))
          (_%$%g469022469114%_ _%$stx469019%_))))
    (define |gxc[:0:]#@mutator|
      (lambda (_%$stx469118%_)
        (let* ((_%$%g469122469144%_
                (lambda (_%$%g469123469140%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469123469140%_))))
               (_%$%g469121469213%_
                (lambda (_%$%g469123469148%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469123469148%_))
                      (let ((_%$%e469127469151%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469123469148%_))))
                        (let ((_%$%hd469128469155%_
                               (##car _%$%e469127469151%_))
                              (_%$%tl469129469158%_
                               (##cdr _%$%e469127469151%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469129469158%_))
                              (let ((_%$%e469130469161%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469129469158%_))))
                                (let ((_%$%hd469131469165%_
                                       (##car _%$%e469130469161%_))
                                      (_%$%tl469132469168%_
                                       (##cdr _%$%e469130469161%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469132469168%_))
                                      (let ((_%$%e469133469171%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469132469168%_))))
                                        (let ((_%$%hd469134469175%_
                                               (##car _%$%e469133469171%_))
                                              (_%$%tl469135469178%_
                                               (##cdr _%$%e469133469171%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469135469178%_))
                                              (let ((_%$%e469136469181%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469135469178%_))))
                                                (let ((_%$%hd469137469185%_
                                                       (##car _%$%e469136469181%_))
                                                      (_%$%tl469138469188%_
                                                       (##cdr _%$%e469136469181%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl469138469188%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!mutator))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd469131469165%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd469134469175%_ '()))
                                (cons _%$%hd469137469185%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g469122469144%_ _%$%g469123469148%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469122469144%_
                                                 _%$%g469123469148%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469122469144%_
                                         _%$%g469123469148%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469122469144%_ _%$%g469123469148%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469122469144%_ _%$%g469123469148%_))))))
          (declare (not safe))
          (_%$%g469121469213%_ _%$stx469118%_))))
    (define |gxc[:0:]#@primitive-predicate|
      (lambda (_%$stx469217%_)
        (let* ((_%$%g469221469235%_
                (lambda (_%$%g469222469231%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469222469231%_))))
               (_%$%g469220469276%_
                (lambda (_%$%g469222469239%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469222469239%_))
                      (let ((_%$%e469224469242%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469222469239%_))))
                        (let ((_%$%hd469225469246%_
                               (##car _%$%e469224469242%_))
                              (_%$%tl469226469249%_
                               (##cdr _%$%e469224469242%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469226469249%_))
                              (let ((_%$%e469227469252%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469226469249%_))))
                                (let ((_%$%hd469228469256%_
                                       (##car _%$%e469227469252%_))
                                      (_%$%tl469229469259%_
                                       (##cdr _%$%e469227469252%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl469229469259%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!primitive-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd469228469256%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469221469235%_
                                         _%$%g469222469239%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469221469235%_ _%$%g469222469239%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469221469235%_ _%$%g469222469239%_))))))
          (declare (not safe))
          (_%$%g469220469276%_ _%$stx469217%_))))
    (define |gxc[:0:]#@interface|
      (lambda (_%$stx469280%_)
        (let* ((_%$%g469284469302%_
                (lambda (_%$%g469285469298%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469285469298%_))))
               (_%$%g469283469357%_
                (lambda (_%$%g469285469306%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469285469306%_))
                      (let ((_%$%e469288469309%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469285469306%_))))
                        (let ((_%$%hd469289469313%_
                               (##car _%$%e469288469309%_))
                              (_%$%tl469290469316%_
                               (##cdr _%$%e469288469309%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469290469316%_))
                              (let ((_%$%e469291469319%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469290469316%_))))
                                (let ((_%$%hd469292469323%_
                                       (##car _%$%e469291469319%_))
                                      (_%$%tl469293469326%_
                                       (##cdr _%$%e469291469319%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469293469326%_))
                                      (let ((_%$%e469294469329%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469293469326%_))))
                                        (let ((_%$%hd469295469333%_
                                               (##car _%$%e469294469329%_))
                                              (_%$%tl469296469336%_
                                               (##cdr _%$%e469294469329%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469296469336%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!interface))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd469292469323%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd469295469333%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469284469302%_
                                                 _%$%g469285469306%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469284469302%_
                                         _%$%g469285469306%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469284469302%_ _%$%g469285469306%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469284469302%_ _%$%g469285469306%_))))))
          (declare (not safe))
          (_%$%g469283469357%_ _%$stx469280%_))))
    (define |gxc[:0:]#@lambda|
      (lambda (_%$stx469361%_)
        (let* ((_%__stx474820474822%_ _%$stx469361%_)
               (_%$%g469368469429%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474820474822%_)))))
          (let ((_%__kont474823474824%_
                 (lambda (_%$%g469370469667%_ _%$%g469371469669%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g469371469669%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g469370469667%_ '()))
                                     '())))))
                (_%__kont474825474826%_
                 (lambda (_%$%g469381469606%_
                          _%$%g469382469608%_
                          _%$%g469383469609%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g469383469609%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g469382469608%_ '()))
                                     (cons 'signature:
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'apply))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-!signature))
                     (cons (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f 'quote))
                                 (cons _%$%g469381469606%_ '()))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))))))
                (_%__kont474827474828%_
                 (lambda (_%$%g469400469530%_ _%$%g469401469532%_)
                   (cons _%$%g469401469532%_
                         (cons _%$%g469400469530%_ (cons '#f '())))))
                (_%__kont474829474830%_
                 (lambda (_%$%g469408469480%_
                          _%$%g469409469482%_
                          _%$%g469410469483%_)
                   (cons _%$%g469410469483%_
                         (cons _%$%g469409469482%_
                               (cons '#f
                                     (cons 'signature:
                                           (cons _%$%g469408469480%_
                                                 '()))))))))
            (let* ((_%__match474921474922%_
                    (lambda (_%$%e469411469436%_
                             _%$%hd469412469440%_
                             _%$%tl469413469443%_
                             _%$%e469414469446%_
                             _%$%hd469415469450%_
                             _%$%tl469416469453%_
                             _%$%e469417469456%_
                             _%$%hd469418469460%_
                             _%$%tl469419469463%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd469418469460%_))
                          (let ((_%$%e469420469466%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd469418469460%_))))
                            (if (equal? _%$%e469420469466%_ 'signature:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl469419469463%_))
                                    (let ((_%$%e469421469470%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl469419469463%_))))
                                      (let ((_%$%tl469423469477%_
                                             (##cdr _%$%e469421469470%_))
                                            (_%$%hd469422469474%_
                                             (##car _%$%e469421469470%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl469423469477%_))
                                            (_%__kont474829474830%_
                                             _%$%hd469422469474%_
                                             _%$%hd469415469450%_
                                             _%$%hd469412469440%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469368469429%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469368469429%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469368469429%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469368469429%_)))))
                   (_%__match474915474916%_
                    (lambda (_%$%e469411469436%_
                             _%$%hd469412469440%_
                             _%$%tl469413469443%_
                             _%$%e469414469446%_
                             _%$%hd469415469450%_
                             _%$%tl469416469453%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469416469453%_))
                          (let ((_%$%e469417469456%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469416469453%_))))
                            (let ((_%$%tl469419469463%_
                                   (##cdr _%$%e469417469456%_))
                                  (_%$%hd469418469460%_
                                   (##car _%$%e469417469456%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd469418469460%_))
                                  (let ((_%$%e469420469466%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd469418469460%_))))
                                    (if (equal? _%$%e469420469466%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl469419469463%_))
                                            (let ((_%$%e469421469470%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl469419469463%_))))
                                              (let ((_%$%tl469423469477%_
                                                     (##cdr _%$%e469421469470%_))
                                                    (_%$%hd469422469474%_
                                                     (##car _%$%e469421469470%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl469423469477%_))
                                                    (_%__kont474829474830%_
                                                     _%$%hd469422469474%_
                                                     _%$%hd469415469450%_
                                                     _%$%hd469412469440%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g469368469429%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469368469429%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469368469429%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469368469429%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469368469429%_)))))
                   (_%__match474901474902%_
                    (lambda (_%$%e469402469510%_
                             _%$%hd469403469514%_
                             _%$%tl469404469517%_
                             _%$%e469405469520%_
                             _%$%hd469406469524%_
                             _%$%tl469407469527%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469407469527%_))
                          (_%__kont474827474828%_
                           _%$%hd469406469524%_
                           _%$%hd469403469514%_)
                          (_%__match474915474916%_
                           _%$%e469402469510%_
                           _%$%hd469403469514%_
                           _%$%tl469404469517%_
                           _%$%e469405469520%_
                           _%$%hd469406469524%_
                           _%$%tl469407469527%_))))
                   (_%__match474869474870%_
                    (lambda (_%$%e469384469552%_
                             _%$%hd469385469556%_
                             _%$%tl469386469559%_
                             _%$%e469387469562%_
                             _%$%hd469388469566%_
                             _%$%tl469389469569%_
                             _%$%e469390469572%_
                             _%$%hd469391469576%_
                             _%$%tl469392469579%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469392469579%_))
                          (let ((_%$%e469393469582%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469392469579%_))))
                            (let ((_%$%tl469395469589%_
                                   (##cdr _%$%e469393469582%_))
                                  (_%$%hd469394469586%_
                                   (##car _%$%e469393469582%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd469394469586%_))
                                  (let ((_%$%e469396469592%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd469394469586%_))))
                                    (if (equal? _%$%e469396469592%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl469395469589%_))
                                            (let ((_%$%e469397469596%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl469395469589%_))))
                                              (let ((_%$%tl469399469603%_
                                                     (##cdr _%$%e469397469596%_))
                                                    (_%$%hd469398469600%_
                                                     (##car _%$%e469397469596%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl469399469603%_))
                                                    (_%__kont474825474826%_
                                                     _%$%hd469398469600%_
                                                     _%$%hd469391469576%_
                                                     _%$%hd469388469566%_)
                                                    (_%__match474921474922%_
                                                     _%$%e469384469552%_
                                                     _%$%hd469385469556%_
                                                     _%$%tl469386469559%_
                                                     _%$%e469387469562%_
                                                     _%$%hd469388469566%_
                                                     _%$%tl469389469569%_
                                                     _%$%e469390469572%_
                                                     _%$%hd469391469576%_
                                                     _%$%tl469392469579%_))))
                                            (_%__match474921474922%_
                                             _%$%e469384469552%_
                                             _%$%hd469385469556%_
                                             _%$%tl469386469559%_
                                             _%$%e469387469562%_
                                             _%$%hd469388469566%_
                                             _%$%tl469389469569%_
                                             _%$%e469390469572%_
                                             _%$%hd469391469576%_
                                             _%$%tl469392469579%_))
                                        (_%__match474921474922%_
                                         _%$%e469384469552%_
                                         _%$%hd469385469556%_
                                         _%$%tl469386469559%_
                                         _%$%e469387469562%_
                                         _%$%hd469388469566%_
                                         _%$%tl469389469569%_
                                         _%$%e469390469572%_
                                         _%$%hd469391469576%_
                                         _%$%tl469392469579%_)))
                                  (_%__match474921474922%_
                                   _%$%e469384469552%_
                                   _%$%hd469385469556%_
                                   _%$%tl469386469559%_
                                   _%$%e469387469562%_
                                   _%$%hd469388469566%_
                                   _%$%tl469389469569%_
                                   _%$%e469390469572%_
                                   _%$%hd469391469576%_
                                   _%$%tl469392469579%_))))
                          (_%__match474921474922%_
                           _%$%e469384469552%_
                           _%$%hd469385469556%_
                           _%$%tl469386469559%_
                           _%$%e469387469562%_
                           _%$%hd469388469566%_
                           _%$%tl469389469569%_
                           _%$%e469390469572%_
                           _%$%hd469391469576%_
                           _%$%tl469392469579%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474820474822%_))
                  (let ((_%$%e469372469637%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474820474822%_))))
                    (let ((_%$%tl469374469644%_ (##cdr _%$%e469372469637%_))
                          (_%$%hd469373469641%_ (##car _%$%e469372469637%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469374469644%_))
                          (let ((_%$%e469375469647%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469374469644%_))))
                            (let ((_%$%tl469377469654%_
                                   (##cdr _%$%e469375469647%_))
                                  (_%$%hd469376469651%_
                                   (##car _%$%e469375469647%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl469377469654%_))
                                  (let ((_%$%e469378469657%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl469377469654%_))))
                                    (let ((_%$%tl469380469664%_
                                           (##cdr _%$%e469378469657%_))
                                          (_%$%hd469379469661%_
                                           (##car _%$%e469378469657%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl469380469664%_))
                                          (_%__kont474823474824%_
                                           _%$%hd469379469661%_
                                           _%$%hd469376469651%_)
                                          (_%__match474869474870%_
                                           _%$%e469372469637%_
                                           _%$%hd469373469641%_
                                           _%$%tl469374469644%_
                                           _%$%e469375469647%_
                                           _%$%hd469376469651%_
                                           _%$%tl469377469654%_
                                           _%$%e469378469657%_
                                           _%$%hd469379469661%_
                                           _%$%tl469380469664%_))))
                                  (_%__match474901474902%_
                                   _%$%e469372469637%_
                                   _%$%hd469373469641%_
                                   _%$%tl469374469644%_
                                   _%$%e469375469647%_
                                   _%$%hd469376469651%_
                                   _%$%tl469377469654%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469368469429%_)))))
                  (let () (declare (not safe)) (_%$%g469368469429%_))))))))
    (define |gxc[:0:]#@case-lambda|
      (lambda (_%$stx469688%_)
        (let* ((_%$%g469692469721%_
                (lambda (_%$%g469693469717%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469693469717%_))))
               (_%$%g469691469826%_
                (lambda (_%$%g469693469725%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469693469725%_))
                      (let ((_%$%e469695469728%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469693469725%_))))
                        (let ((_%$%hd469696469732%_
                               (##car _%$%e469695469728%_))
                              (_%$%tl469697469735%_
                               (##cdr _%$%e469695469728%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl469697469735%_))
                              (let ((_g475681_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl469697469735%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target469698469738%_
                                         (##values-ref _g475681_ 0))
                                        (_%$%tl469700469741%_
                                         (##values-ref _g475681_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl469700469741%_))
                                        (letrec ((_%$%loop469701469744%_
                                                  (lambda (_%$%hd469699469748%_
                                                           _%$%clause469705469751%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd469699469748%_))
                                                        (let ((_%$%e469702469753%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd469699469748%_))))
                  (let ((_%$%lp-hd469703469757%_ (##car _%$%e469702469753%_))
                        (_%$%lp-tl469704469760%_ (##cdr _%$%e469702469753%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair/null? _%$%lp-hd469703469757%_))
                        (let ((_g475682_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-split-splice
                                  _%$%lp-hd469703469757%_
                                  '0))))
                          (begin
                            #!void
                            (let ((_%$%target469707469763%_
                                   (##values-ref _g475682_ 0))
                                  (_%$%tl469709469766%_
                                   (##values-ref _g475682_ 1)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl469709469766%_))
                                  (letrec ((_%$%loop469710469769%_
                                            (lambda (_%$%hd469708469773%_
                                                     _%$%clause469714469776%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%hd469708469773%_))
                                                  (let ((_%$%e469711469778%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%hd469708469773%_))))
                                                    (let ((_%$%lp-hd469712469782%_
                                                           (##car _%$%e469711469778%_))
                                                          (_%$%lp-tl469713469785%_
                                                           (##cdr _%$%e469711469778%_)))
                                                      (let ((__tmp475683
                                                             (cons _%$%lp-hd469712469782%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause469714469776%_)))
                (declare (not safe))
                (_%$%loop469710469769%_ _%$%lp-tl469713469785%_ __tmp475683))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%clause469715469788%_
                                                          (reverse _%$%clause469714469776%_))
                                                         (__tmp475684
                                                          (cons _%$%clause469715469788%_
                                                                _%$%clause469705469751%_)))
                                                    (declare (not safe))
                                                    (_%$%loop469701469744%_
                                                     _%$%lp-tl469704469760%_
                                                     __tmp475684))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop469710469769%_
                                       _%$%target469707469763%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469692469721%_
                                     _%$%g469693469725%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g469692469721%_ _%$%g469693469725%_)))))
                (let ((_%$%clause469706469791%_
                       (reverse _%$%clause469705469751%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (let ((__tmp475685
                                           (lambda (_%$%g469809469814%_
                                                    _%$%g469810469817%_)
                                             (cons (cons (let ()
                                                           (declare (not safe))
                                                           (gx#datum->syntax__0
                                                            '#f
                                                            '@lambda))
                                                         (let ((__tmp475686
                                                                (lambda (_%$%g469811469820%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g469812469823%_)
                          (cons _%$%g469811469820%_ _%$%g469812469823%_))))
                   (declare (not safe))
                   (foldr__0 __tmp475686 '() _%$%g469809469814%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g469810469817%_))))
                                      (declare (not safe))
                                      (foldr__0
                                       __tmp475685
                                       '()
                                       _%$%clause469706469791%_)))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop469701469744%_
                                             _%$%target469698469738%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469692469721%_
                                           _%$%g469693469725%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469692469721%_ _%$%g469693469725%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469692469721%_ _%$%g469693469725%_))))))
          (declare (not safe))
          (_%$%g469691469826%_ _%$stx469688%_))))
    (define |gxc[:0:]#@kw-lambda|
      (lambda (_%$stx469832%_)
        (let* ((_%$%g469836469854%_
                (lambda (_%$%g469837469850%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469837469850%_))))
               (_%$%g469835469909%_
                (lambda (_%$%g469837469858%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469837469858%_))
                      (let ((_%$%e469840469861%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469837469858%_))))
                        (let ((_%$%hd469841469865%_
                               (##car _%$%e469840469861%_))
                              (_%$%tl469842469868%_
                               (##cdr _%$%e469840469861%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469842469868%_))
                              (let ((_%$%e469843469871%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469842469868%_))))
                                (let ((_%$%hd469844469875%_
                                       (##car _%$%e469843469871%_))
                                      (_%$%tl469845469878%_
                                       (##cdr _%$%e469843469871%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469845469878%_))
                                      (let ((_%$%e469846469881%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469845469878%_))))
                                        (let ((_%$%hd469847469885%_
                                               (##car _%$%e469846469881%_))
                                              (_%$%tl469848469888%_
                                               (##cdr _%$%e469846469881%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469848469888%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd469844469875%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd469847469885%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469836469854%_
                                                 _%$%g469837469858%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469836469854%_
                                         _%$%g469837469858%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469836469854%_ _%$%g469837469858%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469836469854%_ _%$%g469837469858%_))))))
          (declare (not safe))
          (_%$%g469835469909%_ _%$stx469832%_))))
    (define |gxc[:0:]#@kw-lambda-dispatch|
      (lambda (_%$stx469913%_)
        (let* ((_%$%g469917469935%_
                (lambda (_%$%g469918469931%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469918469931%_))))
               (_%$%g469916469990%_
                (lambda (_%$%g469918469939%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469918469939%_))
                      (let ((_%$%e469921469942%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469918469939%_))))
                        (let ((_%$%hd469922469946%_
                               (##car _%$%e469921469942%_))
                              (_%$%tl469923469949%_
                               (##cdr _%$%e469921469942%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469923469949%_))
                              (let ((_%$%e469924469952%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469923469949%_))))
                                (let ((_%$%hd469925469956%_
                                       (##car _%$%e469924469952%_))
                                      (_%$%tl469926469959%_
                                       (##cdr _%$%e469924469952%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469926469959%_))
                                      (let ((_%$%e469927469962%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469926469959%_))))
                                        (let ((_%$%hd469928469966%_
                                               (##car _%$%e469927469962%_))
                                              (_%$%tl469929469969%_
                                               (##cdr _%$%e469927469962%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469929469969%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda-primary))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd469925469956%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd469928469966%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469917469935%_
                                                 _%$%g469918469939%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469917469935%_
                                         _%$%g469918469939%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469917469935%_ _%$%g469918469939%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469917469935%_ _%$%g469918469939%_))))))
          (declare (not safe))
          (_%$%g469916469990%_ _%$stx469913%_))))
    (define |gxc[:0:]#declare-inline-rules!|
      (lambda (_%$stx469994%_)
        (let* ((_%$%g469998470027%_
                (lambda (_%$%g469999470023%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469999470023%_))))
               (_%$%g469997470123%_
                (lambda (_%$%g469999470031%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469999470031%_))
                      (let ((_%$%e470002470034%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469999470031%_))))
                        (let ((_%$%hd470003470038%_
                               (##car _%$%e470002470034%_))
                              (_%$%tl470004470041%_
                               (##cdr _%$%e470002470034%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl470004470041%_))
                              (let ((_g475687_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl470004470041%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target470005470044%_
                                         (##values-ref _g475687_ 0))
                                        (_%$%tl470007470047%_
                                         (##values-ref _g475687_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl470007470047%_))
                                        (letrec ((_%$%loop470008470050%_
                                                  (lambda (_%$%hd470006470054%_
                                                           _%$%rule470012470057%_
                                                           _%$%proc470013470058%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd470006470054%_))
                                                        (let ((_%$%e470009470060%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd470006470054%_))))
                  (let ((_%$%lp-hd470010470064%_ (##car _%$%e470009470060%_))
                        (_%$%lp-tl470011470067%_ (##cdr _%$%e470009470060%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd470010470064%_))
                        (let ((_%$%e470016470070%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd470010470064%_))))
                          (let ((_%$%hd470017470074%_
                                 (##car _%$%e470016470070%_))
                                (_%$%tl470018470077%_
                                 (##cdr _%$%e470016470070%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl470018470077%_))
                                (let ((_%$%e470019470080%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl470018470077%_))))
                                  (let ((_%$%hd470020470084%_
                                         (##car _%$%e470019470080%_))
                                        (_%$%tl470021470087%_
                                         (##cdr _%$%e470019470080%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl470021470087%_))
                                        (let ((__tmp475689
                                               (cons _%$%hd470020470084%_
                                                     _%$%rule470012470057%_))
                                              (__tmp475688
                                               (cons _%$%hd470017470074%_
                                                     _%$%proc470013470058%_)))
                                          (declare (not safe))
                                          (_%$%loop470008470050%_
                                           _%$%lp-tl470011470067%_
                                           __tmp475689
                                           __tmp475688))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469998470027%_
                                           _%$%g469999470031%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469998470027%_ _%$%g469999470031%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g469998470027%_ _%$%g469999470031%_)))))
                (let ((_%$%rule470014470090%_ (reverse _%$%rule470012470057%_))
                      (_%$%proc470015470092%_
                       (reverse _%$%proc470013470058%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%rule470014470090%_
                             _%$%proc470015470092%_))
                          (let ((__tmp475690
                                 (lambda (_%$%g470111470115%_
                                          _%$%g470112470118%_
                                          _%$%g470113470120%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-inline-rule!))
                                               (cons _%$%g470112470118%_
                                                     (cons _%$%g470111470115%_
                                                           '())))
                                         _%$%g470113470120%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp475690
                             '()
                             _%$%rule470014470090%_
                             _%$%proc470015470092%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop470008470050%_
                                             _%$%target470005470044%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469998470027%_
                                           _%$%g469999470031%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469998470027%_ _%$%g469999470031%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469998470027%_ _%$%g469999470031%_))))))
          (declare (not safe))
          (_%$%g469997470123%_ _%$stx469994%_))))
    (define |gxc[:0:]#declare-inline-rule!|
      (lambda (_%$stx470128%_)
        (let* ((_%$%g470132470150%_
                (lambda (_%$%g470133470146%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g470133470146%_))))
               (_%$%g470131470205%_
                (lambda (_%$%g470133470154%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g470133470154%_))
                      (let ((_%$%e470136470157%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g470133470154%_))))
                        (let ((_%$%hd470137470161%_
                               (##car _%$%e470136470157%_))
                              (_%$%tl470138470164%_
                               (##cdr _%$%e470136470157%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl470138470164%_))
                              (let ((_%$%e470139470167%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl470138470164%_))))
                                (let ((_%$%hd470140470171%_
                                       (##car _%$%e470139470167%_))
                                      (_%$%tl470141470174%_
                                       (##cdr _%$%e470139470167%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl470141470174%_))
                                      (let ((_%$%e470142470177%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl470141470174%_))))
                                        (let ((_%$%hd470143470181%_
                                               (##car _%$%e470142470177%_))
                                              (_%$%tl470144470184%_
                                               (##cdr _%$%e470142470177%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl470144470184%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'let))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'type))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'optimizer-lookup-type))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd470140470171%_
                                                      '()))
                                          '()))
                              '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'if))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             '!lambda?))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'type))
                                                '()))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'compile-inline-rule!))
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'type))
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd470143470181%_ '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'displayln))
                                                      (cons '"*** WARNING unknown procedure "
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd470140470171%_ '()))
                          (cons '"; ignoring inline rule" '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g470132470150%_
                                                 _%$%g470133470154%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g470132470150%_
                                         _%$%g470133470154%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g470132470150%_ _%$%g470133470154%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g470132470150%_ _%$%g470133470154%_))))))
          (declare (not safe))
          (_%$%g470131470205%_ _%$stx470128%_))))
    (define |gxc[:0:]#declare-primitive-predicates|
      (lambda (_%$stx470209%_)
        (let* ((_%__stx474938474940%_ _%$stx470209%_)
               (_%$%g470214470239%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474938474940%_)))))
          (let ((_%__kont474941474942%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont474943474944%_
                 (lambda (_%$%g470219470286%_
                          _%$%g470220470288%_
                          _%$%g470221470289%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-predicate))
                                     (cons _%$%g470221470289%_
                                           (cons _%$%g470220470288%_ '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-predicates))
                                           _%$%g470219470286%_)
                                     '()))))))
            (let ((_%__match474959474960%_
                   (lambda (_%$%e470222470246%_
                            _%$%hd470223470250%_
                            _%$%tl470224470253%_)
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-pair? _%$%tl470224470253%_))
                         (let ((_%$%e470225470256%_
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-e _%$%tl470224470253%_))))
                           (let ((_%$%tl470227470263%_
                                  (##cdr _%$%e470225470256%_))
                                 (_%$%hd470226470260%_
                                  (##car _%$%e470225470256%_)))
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%hd470226470260%_))
                                 (let ((_%$%e470228470266%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%hd470226470260%_))))
                                   (let ((_%$%tl470230470273%_
                                          (##cdr _%$%e470228470266%_))
                                         (_%$%hd470229470270%_
                                          (##car _%$%e470228470266%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl470230470273%_))
                                         (let ((_%$%e470231470276%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl470230470273%_))))
                                           (let ((_%$%tl470233470283%_
                                                  (##cdr _%$%e470231470276%_))
                                                 (_%$%hd470232470280%_
                                                  (##car _%$%e470231470276%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-null?
                                                    _%$%tl470233470283%_))
                                                 (_%__kont474943474944%_
                                                  _%$%tl470227470263%_
                                                  _%$%hd470232470280%_
                                                  _%$%hd470229470270%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g470214470239%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g470214470239%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g470214470239%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g470214470239%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474938474940%_))
                  (let ((_%$%e470216470315%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474938474940%_))))
                    (let ((_%$%tl470218470322%_ (##cdr _%$%e470216470315%_))
                          (_%$%hd470217470319%_ (##car _%$%e470216470315%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl470218470322%_))
                          (_%__kont474941474942%_)
                          (_%__match474959474960%_
                           _%$%e470216470315%_
                           _%$%hd470217470319%_
                           _%$%tl470218470322%_))))
                  (let () (declare (not safe)) (_%$%g470214470239%_))))))))
    (define |gxc[:0:]#declare-primitive-procedures|
      (lambda (_%$stx470333%_)
        (let* ((_%__stx474982474984%_ _%$stx470333%_)
               (_%$%g470338470369%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474982474984%_)))))
          (let ((_%__kont474985474986%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont474987474988%_
                 (lambda (_%$%g470343470434%_
                          _%$%g470344470436%_
                          _%$%g470345470437%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-procedure))
                                     (cons _%$%g470345470437%_
                                           (let ((__tmp475691
                                                  (lambda (_%$%g470457470460%_
                                                           _%$%g470458470463%_)
                                                    (cons _%$%g470457470460%_
                                                          _%$%g470458470463%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp475691
                                              '()
                                              _%$%g470344470436%_))))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-procedures))
                                           _%$%g470343470434%_)
                                     '()))))))
            (let* ((_%__match475025475026%_
                    (lambda (_%$%e470346470376%_
                             _%$%hd470347470380%_
                             _%$%tl470348470383%_
                             _%$%e470349470386%_
                             _%$%hd470350470390%_
                             _%$%tl470351470393%_
                             _%$%e470352470396%_
                             _%$%hd470353470400%_
                             _%$%tl470354470403%_
                             _%__splice474989474990%_
                             _%$%target470355470406%_
                             _%$%tl470357470409%_)
                      (letrec ((_%$%loop470358470412%_
                                (lambda (_%$%hd470356470416%_
                                         _%$%sig470362470419%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd470356470416%_))
                                      (let ((_%$%e470359470421%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd470356470416%_))))
                                        (let ((_%$%lp-tl470361470428%_
                                               (##cdr _%$%e470359470421%_))
                                              (_%$%lp-hd470360470425%_
                                               (##car _%$%e470359470421%_)))
                                          (let ((__tmp475692
                                                 (cons _%$%lp-hd470360470425%_
                                                       _%$%sig470362470419%_)))
                                            (declare (not safe))
                                            (_%$%loop470358470412%_
                                             _%$%lp-tl470361470428%_
                                             __tmp475692))))
                                      (let ((_%$%sig470363470431%_
                                             (reverse _%$%sig470362470419%_)))
                                        (_%__kont474987474988%_
                                         _%$%tl470351470393%_
                                         _%$%sig470363470431%_
                                         _%$%hd470353470400%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop470358470412%_
                           _%$%target470355470406%_
                           '())))))
                   (_%__match475005475006%_
                    (lambda (_%$%e470346470376%_
                             _%$%hd470347470380%_
                             _%$%tl470348470383%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl470348470383%_))
                          (let ((_%$%e470349470386%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl470348470383%_))))
                            (let ((_%$%tl470351470393%_
                                   (##cdr _%$%e470349470386%_))
                                  (_%$%hd470350470390%_
                                   (##car _%$%e470349470386%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%hd470350470390%_))
                                  (let ((_%$%e470352470396%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%hd470350470390%_))))
                                    (let ((_%$%tl470354470403%_
                                           (##cdr _%$%e470352470396%_))
                                          (_%$%hd470353470400%_
                                           (##car _%$%e470352470396%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair/null?
                                             _%$%tl470354470403%_))
                                          (let ((_%__splice474989474990%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl470354470403%_
                                                    '0))))
                                            (let ((_%$%tl470357470409%_
                                                   (##vector-ref
                                                    _%__splice474989474990%_
                                                    '1))
                                                  (_%$%target470355470406%_
                                                   (##vector-ref
                                                    _%__splice474989474990%_
                                                    '0)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl470357470409%_))
                                                  (_%__match475025475026%_
                                                   _%$%e470346470376%_
                                                   _%$%hd470347470380%_
                                                   _%$%tl470348470383%_
                                                   _%$%e470349470386%_
                                                   _%$%hd470350470390%_
                                                   _%$%tl470351470393%_
                                                   _%$%e470352470396%_
                                                   _%$%hd470353470400%_
                                                   _%$%tl470354470403%_
                                                   _%__splice474989474990%_
                                                   _%$%target470355470406%_
                                                   _%$%tl470357470409%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g470338470369%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g470338470369%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470338470369%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470338470369%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474982474984%_))
                  (let ((_%$%e470340470473%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474982474984%_))))
                    (let ((_%$%tl470342470480%_ (##cdr _%$%e470340470473%_))
                          (_%$%hd470341470477%_ (##car _%$%e470340470473%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl470342470480%_))
                          (_%__kont474985474986%_)
                          (_%__match475005475006%_
                           _%$%e470340470473%_
                           _%$%hd470341470477%_
                           _%$%tl470342470480%_))))
                  (let () (declare (not safe)) (_%$%g470338470369%_))))))))
    (define |gxc[:0:]#declare-primitive-procedure|
      (lambda (_%$stx470492%_)
        (let* ((_%__stx475028475030%_ _%$stx470492%_)
               (_%$%g470497470544%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx475028475030%_)))))
          (let ((_%__kont475031475032%_
                 (lambda (_%$%g470499470702%_ _%$%g470500470704%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'declare-primitive-case-lambda))
                         (cons _%$%g470500470704%_
                               (let ((__tmp475693
                                      (lambda (_%$%g470724470727%_
                                               _%$%g470725470730%_)
                                        (cons _%$%g470724470727%_
                                              _%$%g470725470730%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp475693
                                  '()
                                  _%$%g470499470702%_))))))
                (_%__kont475035475036%_
                 (lambda (_%$%g470522470599%_ _%$%g470523470601%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'declare-primitive-lambda))
                         (cons _%$%g470523470601%_
                               (let ((__tmp475694
                                      (lambda (_%$%g470618470621%_
                                               _%$%g470619470624%_)
                                        (cons _%$%g470618470621%_
                                              _%$%g470619470624%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp475694
                                  '()
                                  _%$%g470522470599%_)))))))
            (let* ((_%__match475095475096%_
                    (lambda (_%$%e470524470551%_
                             _%$%hd470525470555%_
                             _%$%tl470526470558%_
                             _%$%e470527470561%_
                             _%$%hd470528470565%_
                             _%$%tl470529470568%_
                             _%__splice475037475038%_
                             _%$%target470530470571%_
                             _%$%tl470532470574%_)
                      (letrec ((_%$%loop470533470577%_
                                (lambda (_%$%hd470531470581%_
                                         _%$%sig470537470584%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd470531470581%_))
                                      (let ((_%$%e470534470586%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd470531470581%_))))
                                        (let ((_%$%lp-tl470536470593%_
                                               (##cdr _%$%e470534470586%_))
                                              (_%$%lp-hd470535470590%_
                                               (##car _%$%e470534470586%_)))
                                          (let ((__tmp475695
                                                 (cons _%$%lp-hd470535470590%_
                                                       _%$%sig470537470584%_)))
                                            (declare (not safe))
                                            (_%$%loop470533470577%_
                                             _%$%lp-tl470536470593%_
                                             __tmp475695))))
                                      (let ((_%$%sig470538470596%_
                                             (reverse _%$%sig470537470584%_)))
                                        (_%__kont475035475036%_
                                         _%$%sig470538470596%_
                                         _%$%hd470528470565%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop470533470577%_
                           _%$%target470530470571%_
                           '())))))
                   (_%__match475087475088%_
                    (lambda (_%$%e470524470551%_
                             _%$%hd470525470555%_
                             _%$%tl470526470558%_
                             _%$%e470527470561%_
                             _%$%hd470528470565%_
                             _%$%tl470529470568%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair/null? _%$%tl470529470568%_))
                          (let ((_%__splice475037475038%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-split-splice->vector
                                    _%$%tl470529470568%_
                                    '0))))
                            (let ((_%$%tl470532470574%_
                                   (##vector-ref _%__splice475037475038%_ '1))
                                  (_%$%target470530470571%_
                                   (##vector-ref _%__splice475037475038%_ '0)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl470532470574%_))
                                  (_%__match475095475096%_
                                   _%$%e470524470551%_
                                   _%$%hd470525470555%_
                                   _%$%tl470526470558%_
                                   _%$%e470527470561%_
                                   _%$%hd470528470565%_
                                   _%$%tl470529470568%_
                                   _%__splice475037475038%_
                                   _%$%target470530470571%_
                                   _%$%tl470532470574%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470497470544%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470497470544%_)))))
                   (_%__match475075475076%_
                    (lambda (_%$%e470501470634%_
                             _%$%hd470502470638%_
                             _%$%tl470503470641%_
                             _%$%e470504470644%_
                             _%$%hd470505470648%_
                             _%$%tl470506470651%_
                             _%$%e470507470654%_
                             _%$%hd470508470658%_
                             _%$%tl470509470661%_
                             _%$%e470510470664%_
                             _%$%hd470511470668%_
                             _%$%tl470512470671%_
                             _%__splice475033475034%_
                             _%$%target470513470674%_
                             _%$%tl470515470677%_)
                      (letrec ((_%$%loop470516470680%_
                                (lambda (_%$%hd470514470684%_
                                         _%$%sig470520470687%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd470514470684%_))
                                      (let ((_%$%e470517470689%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd470514470684%_))))
                                        (let ((_%$%lp-tl470519470696%_
                                               (##cdr _%$%e470517470689%_))
                                              (_%$%lp-hd470518470693%_
                                               (##car _%$%e470517470689%_)))
                                          (let ((__tmp475696
                                                 (cons _%$%lp-hd470518470693%_
                                                       _%$%sig470520470687%_)))
                                            (declare (not safe))
                                            (_%$%loop470516470680%_
                                             _%$%lp-tl470519470696%_
                                             __tmp475696))))
                                      (let ((_%$%sig470521470699%_
                                             (reverse _%$%sig470520470687%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl470509470661%_))
                                            (_%__kont475031475032%_
                                             _%$%sig470521470699%_
                                             _%$%hd470505470648%_)
                                            (_%__match475087475088%_
                                             _%$%e470501470634%_
                                             _%$%hd470502470638%_
                                             _%$%tl470503470641%_
                                             _%$%e470504470644%_
                                             _%$%hd470505470648%_
                                             _%$%tl470506470651%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop470516470680%_
                           _%$%target470513470674%_
                           '()))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx475028475030%_))
                  (let ((_%$%e470501470634%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx475028475030%_))))
                    (let ((_%$%tl470503470641%_ (##cdr _%$%e470501470634%_))
                          (_%$%hd470502470638%_ (##car _%$%e470501470634%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl470503470641%_))
                          (let ((_%$%e470504470644%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl470503470641%_))))
                            (let ((_%$%tl470506470651%_
                                   (##cdr _%$%e470504470644%_))
                                  (_%$%hd470505470648%_
                                   (##car _%$%e470504470644%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl470506470651%_))
                                  (let ((_%$%e470507470654%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl470506470651%_))))
                                    (let ((_%$%tl470509470661%_
                                           (##cdr _%$%e470507470654%_))
                                          (_%$%hd470508470658%_
                                           (##car _%$%e470507470654%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd470508470658%_))
                                          (let ((_%$%e470510470664%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd470508470658%_))))
                                            (let ((_%$%tl470512470671%_
                                                   (##cdr _%$%e470510470664%_))
                                                  (_%$%hd470511470668%_
                                                   (##car _%$%e470510470664%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd470511470668%_))
                                                  (if (let ((__tmp475697
                                                             |gxc[1]#_g475698_|))
                                                        (declare (not safe))
                                                        (gx#free-identifier=?
                                                         __tmp475697
                                                         _%$%hd470511470668%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair/null?
                                                             _%$%tl470512470671%_))
                                                          (let ((_%__splice475033475034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-split-splice->vector
                            _%$%tl470512470671%_
                            '0))))
                    (let ((_%$%tl470515470677%_
                           (##vector-ref _%__splice475033475034%_ '1))
                          (_%$%target470513470674%_
                           (##vector-ref _%__splice475033475034%_ '0)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl470515470677%_))
                          (_%__match475075475076%_
                           _%$%e470501470634%_
                           _%$%hd470502470638%_
                           _%$%tl470503470641%_
                           _%$%e470504470644%_
                           _%$%hd470505470648%_
                           _%$%tl470506470651%_
                           _%$%e470507470654%_
                           _%$%hd470508470658%_
                           _%$%tl470509470661%_
                           _%$%e470510470664%_
                           _%$%hd470511470668%_
                           _%$%tl470512470671%_
                           _%__splice475033475034%_
                           _%$%target470513470674%_
                           _%$%tl470515470677%_)
                          (_%__match475087475088%_
                           _%$%e470501470634%_
                           _%$%hd470502470638%_
                           _%$%tl470503470641%_
                           _%$%e470504470644%_
                           _%$%hd470505470648%_
                           _%$%tl470506470651%_))))
                  (_%__match475087475088%_
                   _%$%e470501470634%_
                   _%$%hd470502470638%_
                   _%$%tl470503470641%_
                   _%$%e470504470644%_
                   _%$%hd470505470648%_
                   _%$%tl470506470651%_))
              (_%__match475087475088%_
               _%$%e470501470634%_
               _%$%hd470502470638%_
               _%$%tl470503470641%_
               _%$%e470504470644%_
               _%$%hd470505470648%_
               _%$%tl470506470651%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match475087475088%_
                                                   _%$%e470501470634%_
                                                   _%$%hd470502470638%_
                                                   _%$%tl470503470641%_
                                                   _%$%e470504470644%_
                                                   _%$%hd470505470648%_
                                                   _%$%tl470506470651%_))))
                                          (_%__match475087475088%_
                                           _%$%e470501470634%_
                                           _%$%hd470502470638%_
                                           _%$%tl470503470641%_
                                           _%$%e470504470644%_
                                           _%$%hd470505470648%_
                                           _%$%tl470506470651%_))))
                                  (_%__match475087475088%_
                                   _%$%e470501470634%_
                                   _%$%hd470502470638%_
                                   _%$%tl470503470641%_
                                   _%$%e470504470644%_
                                   _%$%hd470505470648%_
                                   _%$%tl470506470651%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470497470544%_)))))
                  (let () (declare (not safe)) (_%$%g470497470544%_))))))))
    (define |gxc[1]#verify-procedure!|
      (lambda (_%ctx472180%_ _%id472182%_)
        (let ((_%proc472186%_
               (let ((__tmp475699
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id472182%_)))))
                 (declare (not safe))
                 (with-catch false __tmp475699))))
          (if (procedure? _%proc472186%_)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown procedure"
                 _%ctx472180%_
                 _%id472182%_))))))
    (define |gxc[1]#verify-class!|
      (lambda (_%ctx472171%_ _%id472173%_)
        (let ((_%klass472177%_
               (let ((__tmp475700
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id472173%_)))))
                 (declare (not safe))
                 (with-catch false __tmp475700))))
          (if (##structure-instance-of? _%klass472177%_ 'class)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown class"
                 _%ctx472171%_
                 _%id472173%_))))))
    (define |gxc[1]#primitive-type-term|
      (lambda (_%ctx471947%_ _%spec471949%_)
        (letrec ((_%project471951%_
                  (lambda (_%type472031%_)
                    (let* ((_%$%g472033472057%_
                            (let ((__method475659
                                   (let ()
                                     (declare (not safe))
                                     (method-ref _%type472031%_ ':type))))
                              (if __method475659
                                  (let ()
                                    (declare (not safe))
                                    (__method475659 _%type472031%_))
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (error '"Missing method"
                                             _%type472031%_
                                             ':type))
                                    '#!void))))
                           (_%$%else472037472069%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Unsupported primitive signature type"
                                 _%ctx471947%_
                                 _%spec471949%_)))))
                      (let ((_%$%K472049472140%_
                             (lambda (_%args472135%_
                                      _%base472137%_
                                      _%name472138%_)
                               (cons 'application
                                     (cons _%name472138%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (_%project471951%_
                                                    _%base472137%_))
                                                 (map _%project471951%_
                                                      _%args472135%_))))))
                            (_%$%K472042472110%_
                             (lambda (_%descriptor472107%_)
                               (##structure-ref
                                (let ()
                                  (declare (not safe))
                                  (gx#resolve-identifier__0
                                   _%descriptor472107%_))
                                '1
                                gx#binding::t
                                '#f)))
                            (_%$%K472039472079%_
                             (lambda (_%args472075%_ _%tag472077%_)
                               (cons _%tag472077%_
                                     (map _%project471951%_ _%args472075%_)))))
                        (let* ((_%__match475137475138%_
                                (lambda (_%$%hd472040472083%_
                                         _%$%tl472041472086%_)
                                  (if (##eq? _%$%hd472040472083%_ 'values)
                                      (let ((_%tag472089%_
                                             _%$%hd472040472083%_)
                                            (_%args472098%_
                                             _%$%tl472041472086%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K472039472079%_
                                           _%args472098%_
                                           _%tag472089%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else472037472069%_)))))
                               (_%__match475133475134%_
                                (lambda (_%$%hd472040472083%_
                                         _%$%tl472041472086%_)
                                  (if (##eq? _%$%hd472040472083%_ 'union)
                                      (let ((_%tag472089%_
                                             _%$%hd472040472083%_)
                                            (_%args472095%_
                                             _%$%tl472041472086%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K472039472079%_
                                           _%args472095%_
                                           _%tag472089%_)))
                                      (_%__match475137475138%_
                                       _%$%hd472040472083%_
                                       _%$%tl472041472086%_)))))
                          (if (pair? _%$%g472033472057%_)
                              (let ((_%$%tl472051472147%_
                                     (##cdr _%$%g472033472057%_))
                                    (_%$%hd472050472144%_
                                     (##car _%$%g472033472057%_)))
                                (if (##eq? _%$%hd472050472144%_ 'application)
                                    (if (pair? _%$%tl472051472147%_)
                                        (let ((_%$%tl472053472153%_
                                               (##cdr _%$%tl472051472147%_))
                                              (_%$%hd472052472150%_
                                               (##car _%$%tl472051472147%_)))
                                          (if (pair? _%$%tl472053472153%_)
                                              (let ((_%$%tl472055472162%_
                                                     (##cdr _%$%tl472053472153%_))
                                                    (_%$%hd472054472159%_
                                                     (##car _%$%tl472053472153%_)))
                                                (let ((_%name472156%_
                                                       _%$%hd472052472150%_)
                                                      (_%base472165%_
                                                       _%$%hd472054472159%_)
                                                      (_%args472168%_
                                                       _%$%tl472055472162%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K472049472140%_
                                                     _%args472168%_
                                                     _%base472165%_
                                                     _%name472156%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else472037472069%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else472037472069%_)))
                                    (if (##eq? _%$%hd472050472144%_ 'class)
                                        (if (pair? _%$%tl472051472147%_)
                                            (let ((_%$%tl472046472120%_
                                                   (##cdr _%$%tl472051472147%_)))
                                              (if (pair? _%$%tl472046472120%_)
                                                  (let* ((_%$%hd472047472124%_
                                                          (##car _%$%tl472046472120%_))
                                                         (_%descriptor472128%_
                                                          _%$%hd472047472124%_))
                                                    (declare (not safe))
                                                    (_%$%K472042472110%_
                                                     _%descriptor472128%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else472037472069%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else472037472069%_)))
                                        (if (##eq? _%$%hd472050472144%_
                                                   'nullable)
                                            (let ((_%tag472089%_
                                                   _%$%hd472050472144%_)
                                                  (_%args472092%_
                                                   _%$%tl472051472147%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K472039472079%_
                                                 _%args472092%_
                                                 _%tag472089%_)))
                                            (_%__match475133475134%_
                                             _%$%hd472050472144%_
                                             _%$%tl472051472147%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else472037472069%_)))))))))
          (let* ((_%__stx475142475144%_ _%spec471949%_)
                 (_%$%g471955471969%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx475142475144%_)))))
            (let ((_%__kont475145475146%_
                   (lambda (_%$%g471957472011%_)
                     (cons 'soft
                           (cons (|gxc[1]#primitive-type-term|
                                  _%ctx471947%_
                                  _%$%g471957472011%_)
                                 '()))))
                  (_%__kont475147475148%_
                   (lambda ()
                     (if (or (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%spec471949%_))
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeReference[1]#type-identifier?|
                                _%spec471949%_)))
                         (let ((__tmp475701
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                   _%ctx471947%_
                                   _%spec471949%_))))
                           (declare (not safe))
                           (_%project471951%_ __tmp475701))
                         (begin
                           (|gxc[1]#verify-class!|
                            _%ctx471947%_
                            _%spec471949%_)
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%spec471949%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx475142475144%_))
                  (let ((_%$%e471958471991%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx475142475144%_))))
                    (let ((_%$%tl471960471998%_ (##cdr _%$%e471958471991%_))
                          (_%$%hd471959471995%_ (##car _%$%e471958471991%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd471959471995%_))
                          (if (let ((__tmp475702 |gxc[1]#_g475703_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp475702
                                 _%$%hd471959471995%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl471960471998%_))
                                  (let ((_%$%e471961472001%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl471960471998%_))))
                                    (let ((_%$%tl471963472008%_
                                           (##cdr _%$%e471961472001%_))
                                          (_%$%hd471962472005%_
                                           (##car _%$%e471961472001%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl471963472008%_))
                                          (_%__kont475145475146%_
                                           _%$%hd471962472005%_)
                                          (_%__kont475147475148%_))))
                                  (_%__kont475147475148%_))
                              (_%__kont475147475148%_))
                          (_%__kont475147475148%_))))
                  (_%__kont475147475148%_)))))))
    (define |gxc[1]#parse-signature|
      (lambda (_%ctx471128%_ _%proc471130%_ _%sig471131%_)
        (letrec ((_%signature-arity471133%_
                  (lambda (_%args471879%_)
                    (let _%loop471882%_ ((_%rest471885%_ _%args471879%_)
                                         (_%count471887%_ '0))
                      (let* ((_%$%rest471888471899%_ _%rest471885%_)
                             (_%$%E471892471905%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%rest471888471899%_
                                         '([_ . rest])
                                         '([])
                                         '(_)))
                                '#!void)))
                        (let ((_%$%K471895471936%_
                               (lambda (_%rest471933%_)
                                 (let ((__tmp475704 (fx+ _%count471887%_ '1)))
                                   (declare (not safe))
                                   (_%loop471882%_
                                    _%rest471933%_
                                    __tmp475704))))
                              (_%$%K471894471925%_ (lambda () _%count471887%_))
                              (_%$%K471893471913%_
                               (lambda () (cons _%count471887%_ '()))))
                          (let ((_%$%try-match471890471929%_
                                 (lambda ()
                                   (if (null? _%$%rest471888471899%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471894471925%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471893471913%_))))))
                            (if (pair? _%$%rest471888471899%_)
                                (let* ((_%$%tl471897471940%_
                                        (##cdr _%$%rest471888471899%_))
                                       (_%rest471944%_ _%$%tl471897471940%_))
                                  (declare (not safe))
                                  (_%$%K471895471936%_ _%rest471944%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match471890471929%_)))))))))
                 (_%make-signature471135%_
                  (lambda (_%args471692%_
                           _%return471694%_
                           _%effect471695%_
                           _%unchecked471696%_)
                    (letrec* ((_%domain471698%_
                               (lambda (_%formals471870%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%formals471870%_))
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%ctx471128%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-car _%formals471870%_)))
                                           (let ((__tmp475705
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-cdr
                                                     _%formals471870%_))))
                                             (declare (not safe))
                                             (_%domain471698%_ __tmp475705)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-null? _%formals471870%_))
                                         '()
                                         (|gxc[1]#primitive-type-term|
                                          _%ctx471128%_
                                          _%formals471870%_)))))
                              (_g475706_
                               (let ((_g475707_
                                      (if _%unchecked471696%_
                                          (|gxc[1]#verify-procedure!|
                                           _%ctx471128%_
                                           _%unchecked471696%_)
                                          '#!void)))
                                 #!void
                                 _g475707_))
                              (_%soft-rest?471700%_
                               (let* ((_%__stx475178475180%_ _%args471692%_)
                                      (_%$%g471811471824%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx475178475180%_)))))
                                 (let ((_%__kont475181475182%_ (lambda () '#t))
                                       (_%__kont475183475184%_
                                        (lambda () '#f)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-pair? _%__stx475178475180%_))
                                       (let ((_%$%e471813471842%_
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-e
                                                 _%__stx475178475180%_))))
                                         (let ((_%$%tl471815471849%_
                                                (##cdr _%$%e471813471842%_))
                                               (_%$%hd471814471846%_
                                                (##car _%$%e471813471842%_)))
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#identifier?
                                                  _%$%hd471814471846%_))
                                               (if (let ((__tmp475709
                                                          |gxc[1]#_g475710_|))
                                                     (declare (not safe))
                                                     (gx#free-identifier=?
                                                      __tmp475709
                                                      _%$%hd471814471846%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl471815471849%_))
                                                       (let ((_%$%e471816471852%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl471815471849%_))))
                 (let ((_%$%tl471818471859%_ (##cdr _%$%e471816471852%_))
                       (_%$%hd471817471856%_ (##car _%$%e471816471852%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-null? _%$%tl471818471859%_))
                       (_%__kont475181475182%_)
                       (_%__kont475183475184%_))))
               (_%__kont475183475184%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont475183475184%_))
                                               (_%__kont475183475184%_))))
                                       (_%__kont475183475184%_))))))
                      (let ((_%arity471704%_
                             (if _%soft-rest?471700%_
                                 (cons '0 '())
                                 (let ((__tmp475711
                                        (let ()
                                          (declare (not safe))
                                          (gx#stx-map1
                                           gx#stx-e
                                           _%args471692%_))))
                                   (declare (not safe))
                                   (_%signature-arity471133%_ __tmp475711)))))
                        (if _%effect471695%_
                            (let ((_%effect471707%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax->datum _%effect471695%_))))
                              (if (and (list? _%effect471707%_)
                                       (let ()
                                         (declare (not safe))
                                         (andmap__0 symbol? _%effect471707%_)))
                                  '#!void
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"bad effect"
                                     _%ctx471128%_
                                     _%proc471130%_
                                     _%effect471707%_))))
                            '#!void)
                        (cons _%arity471704%_
                              (cons (let* ((_%$%g471710471733%_
                                            (lambda (_%$%g471711471729%_)
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g471711471729%_))))
                                           (_%$%g471709471806%_
                                            (lambda (_%$%g471711471737%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%g471711471737%_))
                                                  (let ((_%$%e471716471740%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%g471711471737%_))))
                                                    (let ((_%$%hd471717471744%_
                                                           (##car _%$%e471716471740%_))
                                                          (_%$%tl471718471747%_
                                                           (##cdr _%$%e471716471740%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl471718471747%_))
                                                          (let ((_%$%e471719471750%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl471718471747%_))))
                    (let ((_%$%hd471720471754%_ (##car _%$%e471719471750%_))
                          (_%$%tl471721471757%_ (##cdr _%$%e471719471750%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl471721471757%_))
                          (let ((_%$%e471722471760%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl471721471757%_))))
                            (let ((_%$%hd471723471764%_
                                   (##car _%$%e471722471760%_))
                                  (_%$%tl471724471767%_
                                   (##cdr _%$%e471722471760%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl471724471767%_))
                                  (let ((_%$%e471725471770%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl471724471767%_))))
                                    (let ((_%$%hd471726471774%_
                                           (##car _%$%e471725471770%_))
                                          (_%$%tl471727471777%_
                                           (##cdr _%$%e471725471770%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl471727471777%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'make-!signature))
                                                (cons 'arguments:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd471717471744%_ '()))
                    (cons 'return:
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd471720471754%_ '()))
                                (cons 'effect:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'quote))
                                                  (cons _%$%hd471723471764%_
                                                        '()))
                                            (cons 'unchecked:
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd471726471774%_ '()))
                (cons 'origin:
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'builtin))
                                        '()))
                            '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g471710471733%_
                                             _%$%g471711471737%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g471710471733%_
                                     _%$%g471711471737%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g471710471733%_ _%$%g471711471737%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g471710471733%_ _%$%g471711471737%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g471710471733%_
                                                     _%$%g471711471737%_)))))
                                           (__tmp475712
                                            (list (if _%soft-rest?471700%_
                                                      (|gxc[1]#primitive-type-term|
                                                       _%ctx471128%_
                                                       _%args471692%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%domain471698%_
                                                         _%args471692%_)))
                                                  (|gxc[1]#primitive-type-term|
                                                   _%ctx471128%_
                                                   _%return471694%_)
                                                  _%effect471695%_
                                                  _%unchecked471696%_)))
                                      (declare (not safe))
                                      (_%$%g471709471806%_ __tmp475712))
                                    '())))))))
          (|gxc[1]#verify-procedure!| _%ctx471128%_ _%proc471130%_)
          (let* ((_%__stx475206475208%_ _%sig471131%_)
                 (_%$%g471142471245%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx475206475208%_)))))
            (let ((_%__kont475209475210%_
                   (lambda (_%$%g471144471673%_ _%$%g471145471675%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471145471675%_
                        _%$%g471144471673%_
                        '#f
                        '#f))))
                  (_%__kont475211475212%_
                   (lambda (_%$%g471152471624%_
                            _%$%g471153471626%_
                            _%$%g471154471627%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471154471627%_
                        _%$%g471153471626%_
                        _%$%g471152471624%_
                        '#f))))
                  (_%__kont475213475214%_
                   (lambda (_%$%g471168471548%_
                            _%$%g471169471550%_
                            _%$%g471170471551%_)
                     (let ((__tmp475713
                            (let ((__tmp475714
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc471130%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp475714))))
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471170471551%_
                        _%$%g471169471550%_
                        _%$%g471168471548%_
                        __tmp475713))))
                  (_%__kont475215475216%_
                   (lambda (_%$%g471188471454%_
                            _%$%g471189471456%_
                            _%$%g471190471457%_
                            _%$%g471191471458%_)
                     (let ((__tmp475715
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g471188471454%_))))
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471191471458%_
                        _%$%g471190471457%_
                        _%$%g471189471456%_
                        __tmp475715))))
                  (_%__kont475217475218%_
                   (lambda (_%$%g471212471361%_ _%$%g471213471363%_)
                     (let ((__tmp475716
                            (let ((__tmp475717
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc471130%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp475717))))
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471213471363%_
                        _%$%g471212471361%_
                        '#f
                        __tmp475716))))
                  (_%__kont475219475220%_
                   (lambda (_%$%g471224471296%_
                            _%$%g471225471298%_
                            _%$%g471226471299%_)
                     (let ((__tmp475718
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g471224471296%_))))
                       (declare (not safe))
                       (_%make-signature471135%_
                        _%$%g471226471299%_
                        _%$%g471225471298%_
                        '#f
                        __tmp475718)))))
              (let* ((_%__match475411475412%_
                      (lambda (_%$%e471227471252%_
                               _%$%hd471228471256%_
                               _%$%tl471229471259%_
                               _%$%e471230471262%_
                               _%$%hd471231471266%_
                               _%$%tl471232471269%_
                               _%$%e471233471272%_
                               _%$%hd471234471276%_
                               _%$%tl471235471279%_
                               _%$%e471236471282%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl471235471279%_))
                            (let ((_%$%e471237471286%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl471235471279%_))))
                              (let ((_%$%tl471239471293%_
                                     (##cdr _%$%e471237471286%_))
                                    (_%$%hd471238471290%_
                                     (##car _%$%e471237471286%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl471239471293%_))
                                    (_%__kont475219475220%_
                                     _%$%hd471238471290%_
                                     _%$%hd471231471266%_
                                     _%$%hd471228471256%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g471142471245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_)))))
                     (_%__match475383475384%_
                      (lambda (_%$%e471214471327%_
                               _%$%hd471215471331%_
                               _%$%tl471216471334%_
                               _%$%e471217471337%_
                               _%$%hd471218471341%_
                               _%$%tl471219471344%_
                               _%$%e471220471347%_
                               _%$%hd471221471351%_
                               _%$%tl471222471354%_
                               _%$%e471223471357%_)
                        (if (equal? _%$%e471223471357%_ 'unchecked:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl471222471354%_))
                                (_%__kont475217475218%_
                                 _%$%hd471218471341%_
                                 _%$%hd471215471331%_)
                                (_%__match475411475412%_
                                 _%$%e471214471327%_
                                 _%$%hd471215471331%_
                                 _%$%tl471216471334%_
                                 _%$%e471217471337%_
                                 _%$%hd471218471341%_
                                 _%$%tl471219471344%_
                                 _%$%e471220471347%_
                                 _%$%hd471221471351%_
                                 _%$%tl471222471354%_
                                 _%$%e471223471357%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_)))))
                     (_%__match475353475354%_
                      (lambda (_%$%e471192471386%_
                               _%$%hd471193471390%_
                               _%$%tl471194471393%_
                               _%$%e471195471396%_
                               _%$%hd471196471400%_
                               _%$%tl471197471403%_
                               _%$%e471198471406%_
                               _%$%hd471199471410%_
                               _%$%tl471200471413%_
                               _%$%e471201471416%_
                               _%$%e471202471420%_
                               _%$%hd471203471424%_
                               _%$%tl471204471427%_
                               _%$%e471205471430%_
                               _%$%hd471206471434%_
                               _%$%tl471207471437%_
                               _%$%e471208471440%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl471207471437%_))
                            (let ((_%$%e471209471444%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl471207471437%_))))
                              (let ((_%$%tl471211471451%_
                                     (##cdr _%$%e471209471444%_))
                                    (_%$%hd471210471448%_
                                     (##car _%$%e471209471444%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl471211471451%_))
                                    (_%__kont475215475216%_
                                     _%$%hd471210471448%_
                                     _%$%hd471203471424%_
                                     _%$%hd471196471400%_
                                     _%$%hd471193471390%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g471142471245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_)))))
                     (_%__match475297475298%_
                      (lambda (_%$%e471171471490%_
                               _%$%hd471172471494%_
                               _%$%tl471173471497%_
                               _%$%e471174471500%_
                               _%$%hd471175471504%_
                               _%$%tl471176471507%_
                               _%$%e471177471510%_
                               _%$%hd471178471514%_
                               _%$%tl471179471517%_
                               _%$%e471180471520%_
                               _%$%e471181471524%_
                               _%$%hd471182471528%_
                               _%$%tl471183471531%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl471183471531%_))
                            (let ((_%$%e471184471534%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl471183471531%_))))
                              (let ((_%$%tl471186471541%_
                                     (##cdr _%$%e471184471534%_))
                                    (_%$%hd471185471538%_
                                     (##car _%$%e471184471534%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd471185471538%_))
                                    (let ((_%$%e471187471544%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd471185471538%_))))
                                      (if (equal? _%$%e471187471544%_
                                                  'unchecked:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl471186471541%_))
                                              (_%__kont475213475214%_
                                               _%$%hd471182471528%_
                                               _%$%hd471175471504%_
                                               _%$%hd471172471494%_)
                                              (_%__match475353475354%_
                                               _%$%e471171471490%_
                                               _%$%hd471172471494%_
                                               _%$%tl471173471497%_
                                               _%$%e471174471500%_
                                               _%$%hd471175471504%_
                                               _%$%tl471176471507%_
                                               _%$%e471177471510%_
                                               _%$%hd471178471514%_
                                               _%$%tl471179471517%_
                                               _%$%e471180471520%_
                                               _%$%e471181471524%_
                                               _%$%hd471182471528%_
                                               _%$%tl471183471531%_
                                               _%$%e471184471534%_
                                               _%$%hd471185471538%_
                                               _%$%tl471186471541%_
                                               _%$%e471187471544%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g471142471245%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g471142471245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_)))))
                     (_%__match475247475248%_
                      (lambda (_%$%e471155471580%_
                               _%$%hd471156471584%_
                               _%$%tl471157471587%_
                               _%$%e471158471590%_
                               _%$%hd471159471594%_
                               _%$%tl471160471597%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl471160471597%_))
                            (let ((_%$%e471161471600%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl471160471597%_))))
                              (let ((_%$%tl471163471607%_
                                     (##cdr _%$%e471161471600%_))
                                    (_%$%hd471162471604%_
                                     (##car _%$%e471161471600%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd471162471604%_))
                                    (let ((_%$%e471164471610%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd471162471604%_))))
                                      (if (equal? _%$%e471164471610%_ 'effect:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl471163471607%_))
                                              (let ((_%$%e471165471614%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl471163471607%_))))
                                                (let ((_%$%tl471167471621%_
                                                       (##cdr _%$%e471165471614%_))
                                                      (_%$%hd471166471618%_
                                                       (##car _%$%e471165471614%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl471167471621%_))
                                                      (_%__kont475211475212%_
                                                       _%$%hd471166471618%_
                                                       _%$%hd471159471594%_
                                                       _%$%hd471156471584%_)
                                                      (_%__match475297475298%_
                                                       _%$%e471155471580%_
                                                       _%$%hd471156471584%_
                                                       _%$%tl471157471587%_
                                                       _%$%e471158471590%_
                                                       _%$%hd471159471594%_
                                                       _%$%tl471160471597%_
                                                       _%$%e471161471600%_
                                                       _%$%hd471162471604%_
                                                       _%$%tl471163471607%_
                                                       _%$%e471164471610%_
                                                       _%$%e471165471614%_
                                                       _%$%hd471166471618%_
                                                       _%$%tl471167471621%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471142471245%_)))
                                          (_%__match475383475384%_
                                           _%$%e471155471580%_
                                           _%$%hd471156471584%_
                                           _%$%tl471157471587%_
                                           _%$%e471158471590%_
                                           _%$%hd471159471594%_
                                           _%$%tl471160471597%_
                                           _%$%e471161471600%_
                                           _%$%hd471162471604%_
                                           _%$%tl471163471607%_
                                           _%$%e471164471610%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g471142471245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_))))))
                (if (let ()
                      (declare (not safe))
                      (gx#stx-pair? _%__stx475206475208%_))
                    (let ((_%$%e471146471653%_
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%__stx475206475208%_))))
                      (let ((_%$%tl471148471660%_ (##cdr _%$%e471146471653%_))
                            (_%$%hd471147471657%_ (##car _%$%e471146471653%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl471148471660%_))
                            (let ((_%$%e471149471663%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl471148471660%_))))
                              (let ((_%$%tl471151471670%_
                                     (##cdr _%$%e471149471663%_))
                                    (_%$%hd471150471667%_
                                     (##car _%$%e471149471663%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl471151471670%_))
                                    (_%__kont475209475210%_
                                     _%$%hd471150471667%_
                                     _%$%hd471147471657%_)
                                    (_%__match475247475248%_
                                     _%$%e471146471653%_
                                     _%$%hd471147471657%_
                                     _%$%tl471148471660%_
                                     _%$%e471149471663%_
                                     _%$%hd471150471667%_
                                     _%$%tl471151471670%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471142471245%_)))))
                    (let () (declare (not safe)) (_%$%g471142471245%_)))))))))
    (define |gxc[1]#signature->unchecked-signature|
      (lambda (_%sig470739%_)
        (let* ((_%$%g470742470822%_
                (lambda (_%$%g470743470818%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g470743470818%_))))
               (_%$%g470741471124%_
                (lambda (_%$%g470743470826%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g470743470826%_))
                      (let ((_%$%e470749470829%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g470743470826%_))))
                        (let ((_%$%hd470750470833%_
                               (##car _%$%e470749470829%_))
                              (_%$%tl470751470836%_
                               (##cdr _%$%e470749470829%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl470751470836%_))
                              (let ((_%$%e470752470839%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl470751470836%_))))
                                (let ((_%$%hd470753470843%_
                                       (##car _%$%e470752470839%_))
                                      (_%$%tl470754470846%_
                                       (##cdr _%$%e470752470839%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-datum? _%$%hd470753470843%_))
                                      (let ((_%$%e470755470849%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#stx-e
                                                _%$%hd470753470843%_))))
                                        (if (equal? _%$%e470755470849%_
                                                    'arguments:)
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl470754470846%_))
                                                (let ((_%$%e470756470853%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl470754470846%_))))
                                                  (let ((_%$%hd470757470857%_
                                                         (##car _%$%e470756470853%_))
                                                        (_%$%tl470758470860%_
                                                         (##cdr _%$%e470756470853%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd470757470857%_))
                                                        (let ((_%$%e470759470863%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd470757470857%_))))
                  (let ((_%$%hd470760470867%_ (##car _%$%e470759470863%_))
                        (_%$%tl470761470870%_ (##cdr _%$%e470759470863%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#identifier? _%$%hd470760470867%_))
                        (if (let ((__tmp475719 |gxc[1]#_g475720_|))
                              (declare (not safe))
                              (gx#free-identifier=?
                               __tmp475719
                               _%$%hd470760470867%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl470761470870%_))
                                (let ((_%$%e470762470873%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl470761470870%_))))
                                  (let ((_%$%hd470763470877%_
                                         (##car _%$%e470762470873%_))
                                        (_%$%tl470764470880%_
                                         (##cdr _%$%e470762470873%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl470764470880%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl470758470860%_))
                                            (let ((_%$%e470765470883%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl470758470860%_))))
                                              (let ((_%$%hd470766470887%_
                                                     (##car _%$%e470765470883%_))
                                                    (_%$%tl470767470890%_
                                                     (##cdr _%$%e470765470883%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-datum?
                                                       _%$%hd470766470887%_))
                                                    (let ((_%$%e470768470893%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-e
                                                              _%$%hd470766470887%_))))
                                                      (if (equal? _%$%e470768470893%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'return:)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl470767470890%_))
                      (let ((_%$%e470769470897%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl470767470890%_))))
                        (let ((_%$%hd470770470901%_
                               (##car _%$%e470769470897%_))
                              (_%$%tl470771470904%_
                               (##cdr _%$%e470769470897%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd470770470901%_))
                              (let ((_%$%e470772470907%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd470770470901%_))))
                                (let ((_%$%hd470773470911%_
                                       (##car _%$%e470772470907%_))
                                      (_%$%tl470774470914%_
                                       (##cdr _%$%e470772470907%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd470773470911%_))
                                      (if (let ((__tmp475721
                                                 |gxc[1]#_g475722_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp475721
                                             _%$%hd470773470911%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl470774470914%_))
                                              (let ((_%$%e470775470917%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl470774470914%_))))
                                                (let ((_%$%hd470776470921%_
                                                       (##car _%$%e470775470917%_))
                                                      (_%$%tl470777470924%_
                                                       (##cdr _%$%e470775470917%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl470777470924%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl470771470904%_))
                                                          (let ((_%$%e470778470927%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl470771470904%_))))
                    (let ((_%$%hd470779470931%_ (##car _%$%e470778470927%_))
                          (_%$%tl470780470934%_ (##cdr _%$%e470778470927%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd470779470931%_))
                          (let ((_%$%e470781470937%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd470779470931%_))))
                            (if (equal? _%$%e470781470937%_ 'effect:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl470780470934%_))
                                    (let ((_%$%e470782470941%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl470780470934%_))))
                                      (let ((_%$%hd470783470945%_
                                             (##car _%$%e470782470941%_))
                                            (_%$%tl470784470948%_
                                             (##cdr _%$%e470782470941%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%hd470783470945%_))
                                            (let ((_%$%e470785470951%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%hd470783470945%_))))
                                              (let ((_%$%hd470786470955%_
                                                     (##car _%$%e470785470951%_))
                                                    (_%$%tl470787470958%_
                                                     (##cdr _%$%e470785470951%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#identifier?
                                                       _%$%hd470786470955%_))
                                                    (if (let ((__tmp475723
                                                               |gxc[1]#_g475724_|))
                                                          (declare (not safe))
                                                          (gx#free-identifier=?
                                                           __tmp475723
                                                           _%$%hd470786470955%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-pair?
                                                               _%$%tl470787470958%_))
                                                            (let ((_%$%e470788470961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%$%tl470787470958%_))))
                      (let ((_%$%hd470789470965%_ (##car _%$%e470788470961%_))
                            (_%$%tl470790470968%_ (##cdr _%$%e470788470961%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-null? _%$%tl470790470968%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl470784470948%_))
                                (let ((_%$%e470791470971%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl470784470948%_))))
                                  (let ((_%$%hd470792470975%_
                                         (##car _%$%e470791470971%_))
                                        (_%$%tl470793470978%_
                                         (##cdr _%$%e470791470971%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-datum? _%$%hd470792470975%_))
                                        (let ((_%$%e470794470981%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#stx-e
                                                  _%$%hd470792470975%_))))
                                          (if (equal? _%$%e470794470981%_
                                                      'unchecked:)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl470793470978%_))
                                                  (let ((_%$%e470795470985%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl470793470978%_))))
                                                    (let ((_%$%hd470796470989%_
                                                           (##car _%$%e470795470985%_))
                                                          (_%$%tl470797470992%_
                                                           (##cdr _%$%e470795470985%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%hd470796470989%_))
                                                          (let ((_%$%e470798470995%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%hd470796470989%_))))
                    (let ((_%$%hd470799470999%_ (##car _%$%e470798470995%_))
                          (_%$%tl470800471002%_ (##cdr _%$%e470798470995%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd470799470999%_))
                          (if (let ((__tmp475725 |gxc[1]#_g475726_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp475725
                                 _%$%hd470799470999%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl470800471002%_))
                                  (let ((_%$%e470801471005%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl470800471002%_))))
                                    (let ((_%$%hd470802471009%_
                                           (##car _%$%e470801471005%_))
                                          (_%$%tl470803471012%_
                                           (##cdr _%$%e470801471005%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl470803471012%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl470797470992%_))
                                              (let ((_%$%e470804471015%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl470797470992%_))))
                                                (let ((_%$%hd470805471019%_
                                                       (##car _%$%e470804471015%_))
                                                      (_%$%tl470806471022%_
                                                       (##cdr _%$%e470804471015%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-datum?
                                                         _%$%hd470805471019%_))
                                                      (let ((_%$%e470807471025%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-e _%$%hd470805471019%_))))
                (if (equal? _%$%e470807471025%_ 'origin:)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl470806471022%_))
                        (let ((_%$%e470808471029%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl470806471022%_))))
                          (let ((_%$%hd470809471033%_
                                 (##car _%$%e470808471029%_))
                                (_%$%tl470810471036%_
                                 (##cdr _%$%e470808471029%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%hd470809471033%_))
                                (let ((_%$%e470811471039%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%hd470809471033%_))))
                                  (let ((_%$%hd470812471043%_
                                         (##car _%$%e470811471039%_))
                                        (_%$%tl470813471046%_
                                         (##cdr _%$%e470811471039%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#identifier?
                                           _%$%hd470812471043%_))
                                        (if (let ((__tmp475727
                                                   |gxc[1]#_g475728_|))
                                              (declare (not safe))
                                              (gx#free-identifier=?
                                               __tmp475727
                                               _%$%hd470812471043%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl470813471046%_))
                                                (let ((_%$%e470814471049%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl470813471046%_))))
                                                  (let ((_%$%hd470815471053%_
                                                         (##car _%$%e470814471049%_))
                                                        (_%$%tl470816471056%_
                                                         (##cdr _%$%e470814471049%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-null?
                                                           _%$%tl470816471056%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl470810471036%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#stx-e _%$%hd470802471009%_))
                        (cons _%$%hd470802471009%_
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'make-!signature))
                                          (cons 'return:
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'quote))
                                                            (cons _%$%hd470776470921%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons 'effect:
                    (cons (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd470789470965%_ '()))
                          (cons 'origin:
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd470815471053%_ '()))
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '#f)
                    (let ()
                      (declare (not safe))
                      (_%$%g470742470822%_ _%$%g470743470826%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g470742470822%_ _%$%g470743470826%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g470742470822%_
                                                   _%$%g470743470826%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470742470822%_
                                               _%$%g470743470826%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g470742470822%_
                                           _%$%g470743470826%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g470742470822%_ _%$%g470743470826%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g470742470822%_ _%$%g470743470826%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g470742470822%_ _%$%g470743470826%_))))
              (let ()
                (declare (not safe))
                (_%$%g470742470822%_ _%$%g470743470826%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g470742470822%_
                                                 _%$%g470743470826%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g470742470822%_
                                             _%$%g470743470826%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470742470822%_ _%$%g470743470826%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g470742470822%_ _%$%g470743470826%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g470742470822%_ _%$%g470743470826%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g470742470822%_ _%$%g470743470826%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g470742470822%_
                                                     _%$%g470743470826%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g470742470822%_
                                                 _%$%g470743470826%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g470742470822%_
                                           _%$%g470743470826%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g470742470822%_ _%$%g470743470826%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g470742470822%_ _%$%g470743470826%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g470742470822%_ _%$%g470743470826%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g470742470822%_ _%$%g470743470826%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g470742470822%_
                                                       _%$%g470743470826%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470742470822%_
                                               _%$%g470743470826%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470742470822%_
                                       _%$%g470743470826%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g470742470822%_ _%$%g470743470826%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470742470822%_ _%$%g470743470826%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g470742470822%_ _%$%g470743470826%_)))
              (let ()
                (declare (not safe))
                (_%$%g470742470822%_ _%$%g470743470826%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g470742470822%_
                                                 _%$%g470743470826%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g470742470822%_
                                             _%$%g470743470826%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g470742470822%_
                                         _%$%g470743470826%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g470742470822%_ _%$%g470743470826%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g470742470822%_ _%$%g470743470826%_)))
                  (let ()
                    (declare (not safe))
                    (_%$%g470742470822%_ _%$%g470743470826%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g470742470822%_
                                                       _%$%g470743470826%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470742470822%_
                                               _%$%g470743470826%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g470742470822%_
                                           _%$%g470743470826%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g470742470822%_ _%$%g470743470826%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g470742470822%_ _%$%g470743470826%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g470742470822%_ _%$%g470743470826%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g470742470822%_ _%$%g470743470826%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g470742470822%_
                                                   _%$%g470743470826%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470742470822%_
                                               _%$%g470743470826%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g470742470822%_
                                         _%$%g470743470826%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g470742470822%_ _%$%g470743470826%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g470742470822%_ _%$%g470743470826%_))))))
          (declare (not safe))
          (_%$%g470741471124%_ _%sig470739%_))))
    (define |gxc[:0:]#declare-primitive-predicate|
      (lambda (_%stx472190%_)
        (let* ((_%$%g472193472211%_
                (lambda (_%$%g472194472207%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g472194472207%_))))
               (_%$%g472192472266%_
                (lambda (_%$%g472194472215%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g472194472215%_))
                      (let ((_%$%e472197472218%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g472194472215%_))))
                        (let ((_%$%hd472198472222%_
                               (##car _%$%e472197472218%_))
                              (_%$%tl472199472225%_
                               (##cdr _%$%e472197472218%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl472199472225%_))
                              (let ((_%$%e472200472228%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl472199472225%_))))
                                (let ((_%$%hd472201472232%_
                                       (##car _%$%e472200472228%_))
                                      (_%$%tl472202472235%_
                                       (##cdr _%$%e472200472228%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl472202472235%_))
                                      (let ((_%$%e472203472238%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl472202472235%_))))
                                        (let ((_%$%hd472204472242%_
                                               (##car _%$%e472203472238%_))
                                              (_%$%tl472205472245%_
                                               (##cdr _%$%e472203472238%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl472205472245%_))
                                              (if (and (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd472201472232%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd472204472242%_)))
                                                  (begin
                                                    (|gxc[1]#verify-procedure!|
                                                     _%stx472190%_
                                                     _%$%hd472201472232%_)
                                                    (|gxc[1]#verify-class!|
                                                     _%stx472190%_
                                                     _%$%hd472204472242%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'declare-type))
                                                          (cons _%$%hd472201472232%_
                                                                (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'make-!primitive-predicate))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd472204472242%_
                                                      '()))
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g472193472211%_
                                                     _%$%g472194472215%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g472193472211%_
                                                 _%$%g472194472215%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472193472211%_
                                         _%$%g472194472215%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g472193472211%_ _%$%g472194472215%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g472193472211%_ _%$%g472194472215%_))))))
          (declare (not safe))
          (_%$%g472192472266%_ _%stx472190%_))))
    (define |gxc[:0:]#declare-primitive-lambda|
      (lambda (_%stx472270%_)
        (letrec ((_%predicate472273%_
                  (lambda (_%spec473349%_)
                    (let* ((_%__stx475422475424%_ _%spec473349%_)
                           (_%$%g473353473367%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx475422475424%_)))))
                      (let ((_%__kont475425475426%_
                             (lambda (_%$%g473355473405%_)
                               _%$%g473355473405%_))
                            (_%__kont475427475428%_ (lambda () '#f)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx475422475424%_))
                            (let ((_%$%e473356473385%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx475422475424%_))))
                              (let ((_%$%tl473358473392%_
                                     (##cdr _%$%e473356473385%_))
                                    (_%$%hd473357473389%_
                                     (##car _%$%e473356473385%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd473357473389%_))
                                    (if (let ((__tmp475729 |gxc[1]#_g475730_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp475729
                                           _%$%hd473357473389%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl473358473392%_))
                                            (let ((_%$%e473359473395%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl473358473392%_))))
                                              (let ((_%$%tl473361473402%_
                                                     (##cdr _%$%e473359473395%_))
                                                    (_%$%hd473360473399%_
                                                     (##car _%$%e473359473395%_)))
                                                (_%__kont475425475426%_
                                                 _%$%hd473360473399%_)))
                                            (_%__kont475427475428%_))
                                        (_%__kont475427475428%_))
                                    (_%__kont475427475428%_))))
                            (_%__kont475427475428%_))))))
                 (_%nominal472275%_
                  (lambda (_%spec473193%_)
                    (let* ((_%__stx475448475450%_ _%spec473193%_)
                           (_%$%g473198473226%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx475448475450%_)))))
                      (let ((_%__kont475451475452%_
                             (lambda (_%$%g473200473332%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 't::t))))
                            (_%__kont475453475454%_
                             (lambda (_%$%g473207473284%_ _%$%g473208473286%_)
                               _%$%g473207473284%_))
                            (_%__kont475455475456%_
                             (lambda () _%spec473193%_)))
                        (let ((_%__match475491475492%_
                               (lambda (_%$%e473209473244%_
                                        _%$%hd473210473248%_
                                        _%$%tl473211473251%_
                                        _%$%e473212473254%_
                                        _%$%hd473213473258%_
                                        _%$%tl473214473261%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%$%tl473214473261%_))
                                     (let ((_%$%e473215473264%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#syntax-e
                                               _%$%tl473214473261%_))))
                                       (let ((_%$%tl473217473271%_
                                              (##cdr _%$%e473215473264%_))
                                             (_%$%hd473216473268%_
                                              (##car _%$%e473215473264%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#identifier?
                                                _%$%hd473216473268%_))
                                             (if (let ((__tmp475731
                                                        |gxc[1]#_g475732_|))
                                                   (declare (not safe))
                                                   (gx#free-identifier=?
                                                    __tmp475731
                                                    _%$%hd473216473268%_))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%tl473217473271%_))
                                                     (let ((_%$%e473218473274%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%tl473217473271%_))))
                                                       (let ((_%$%tl473220473281%_
                                                              (##cdr _%$%e473218473274%_))
                                                             (_%$%hd473219473278%_
                                                              (##car _%$%e473218473274%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl473220473281%_))
                     (_%__kont475453475454%_
                      _%$%hd473219473278%_
                      _%$%hd473213473258%_)
                     (_%__kont475455475456%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont475455475456%_))
                                                 (_%__kont475455475456%_))
                                             (_%__kont475455475456%_))))
                                     (_%__kont475455475456%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%__stx475448475450%_))
                              (let ((_%$%e473201473312%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%__stx475448475450%_))))
                                (let ((_%$%tl473203473319%_
                                       (##cdr _%$%e473201473312%_))
                                      (_%$%hd473202473316%_
                                       (##car _%$%e473201473312%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd473202473316%_))
                                      (if (let ((__tmp475733
                                                 |gxc[1]#_g475734_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp475733
                                             _%$%hd473202473316%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473203473319%_))
                                              (let ((_%$%e473204473322%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473203473319%_))))
                                                (let ((_%$%tl473206473329%_
                                                       (##cdr _%$%e473204473322%_))
                                                      (_%$%hd473205473326%_
                                                       (##car _%$%e473204473322%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473206473329%_))
                                                      (_%__kont475451475452%_
                                                       _%$%hd473205473326%_)
                                                      (_%__match475491475492%_
                                                       _%$%e473201473312%_
                                                       _%$%hd473202473316%_
                                                       _%$%tl473203473319%_
                                                       _%$%e473204473322%_
                                                       _%$%hd473205473326%_
                                                       _%$%tl473206473329%_))))
                                              (_%__kont475455475456%_))
                                          (_%__kont475455475456%_))
                                      (_%__kont475455475456%_))))
                              (_%__kont475455475456%_)))))))
                 (_%project472276%_
                  (lambda (_%spec473118%_)
                    (let* ((_%__stx475512475514%_ _%spec473118%_)
                           (_%$%g473122473136%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx475512475514%_)))))
                      (let ((_%__kont475515475516%_
                             (lambda (_%$%g473124473174%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'builtin-predicate-type))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g473124473174%_
                                                       '()))
                                           '()))))
                            (_%__kont475517475518%_
                             (lambda ()
                               (cons 'quote
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%stx472270%_
                                            (let ()
                                              (declare (not safe))
                                              (_%nominal472275%_
                                               _%spec473118%_)))
                                           '())))))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx475512475514%_))
                            (let ((_%$%e473125473154%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx475512475514%_))))
                              (let ((_%$%tl473127473161%_
                                     (##cdr _%$%e473125473154%_))
                                    (_%$%hd473126473158%_
                                     (##car _%$%e473125473154%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd473126473158%_))
                                    (if (let ((__tmp475735 |gxc[1]#_g475736_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp475735
                                           _%$%hd473126473158%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl473127473161%_))
                                            (let ((_%$%e473128473164%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl473127473161%_))))
                                              (let ((_%$%tl473130473171%_
                                                     (##cdr _%$%e473128473164%_))
                                                    (_%$%hd473129473168%_
                                                     (##car _%$%e473128473164%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl473130473171%_))
                                                    (_%__kont475515475516%_
                                                     _%$%hd473129473168%_)
                                                    (_%__kont475517475518%_))))
                                            (_%__kont475517475518%_))
                                        (_%__kont475517475518%_))
                                    (_%__kont475517475518%_))))
                            (_%__kont475517475518%_)))))))
          (let* ((_%$%g472278472310%_
                  (lambda (_%$%g472279472306%_)
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%$%g472279472306%_))))
                 (_%$%g472277473114%_
                  (lambda (_%$%g472279472314%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%g472279472314%_))
                        (let ((_%$%e472284472317%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%g472279472314%_))))
                          (let ((_%$%hd472285472321%_
                                 (##car _%$%e472284472317%_))
                                (_%$%tl472286472324%_
                                 (##cdr _%$%e472284472317%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl472286472324%_))
                                (let ((_%$%e472287472327%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl472286472324%_))))
                                  (let ((_%$%hd472288472331%_
                                         (##car _%$%e472287472327%_))
                                        (_%$%tl472289472334%_
                                         (##cdr _%$%e472287472327%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl472289472334%_))
                                        (let ((_%$%e472290472337%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl472289472334%_))))
                                          (let ((_%$%hd472291472341%_
                                                 (##car _%$%e472290472337%_))
                                                (_%$%tl472292472344%_
                                                 (##cdr _%$%e472290472337%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl472292472344%_))
                                                (let ((_%$%e472293472347%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl472292472344%_))))
                                                  (let ((_%$%hd472294472351%_
                                                         (##car _%$%e472293472347%_))
                                                        (_%$%tl472295472354%_
                                                         (##cdr _%$%e472293472347%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair/null?
                                                           _%$%tl472295472354%_))
                                                        (let ((_g475737_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-split-splice _%$%tl472295472354%_ '0))))
                  (begin
                    #!void
                    (let ((_%$%target472296472357%_ (##values-ref _g475737_ 0))
                          (_%$%tl472298472360%_ (##values-ref _g475737_ 1)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl472298472360%_))
                          (letrec ((_%$%loop472299472363%_
                                    (lambda (_%$%hd472297472367%_
                                             _%$%option472303472370%_)
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd472297472367%_))
                                          (let ((_%$%e472300472372%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd472297472367%_))))
                                            (let ((_%$%lp-hd472301472376%_
                                                   (##car _%$%e472300472372%_))
                                                  (_%$%lp-tl472302472379%_
                                                   (##cdr _%$%e472300472372%_)))
                                              (let ((__tmp475738
                                                     (cons _%$%lp-hd472301472376%_
                                                           _%$%option472303472370%_)))
                                                (declare (not safe))
                                                (_%$%loop472299472363%_
                                                 _%$%lp-tl472302472379%_
                                                 __tmp475738))))
                                          (let* ((_%$%option472304472382%_
                                                  (reverse _%$%option472303472370%_))
                                                 (_%fixed?472414%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-list?
                                                     _%$%hd472291472341%_)))
                                                 (_%args472417%_
                                                  (if _%fixed?472414%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#stx-map1
                                                         identity
                                                         _%$%hd472291472341%_))
                                                      '#f))
                                                 (_%domains472420%_
                                                  (if _%fixed?472414%_
                                                      (map _%nominal472275%_
                                                           _%args472417%_)
                                                      _%$%hd472291472341%_))
                                                 (_%checks472434%_
                                                  (if _%fixed?472414%_
                                                      (let ((__tmp475740
                                                             (lambda (_%arg472423%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%pos472425%_)
                       (let ((_%$%pred472426472428%_
                              (let ()
                                (declare (not safe))
                                (_%predicate472273%_ _%arg472423%_))))
                         (if _%$%pred472426472428%_
                             (let ((_%pred472431%_ _%$%pred472426472428%_))
                               (cons _%pos472425%_ (cons _%pred472431%_ '())))
                             '#f))))
                    (__tmp475739 (##iota (length _%args472417%_))))
                (declare (not safe))
                (filter-map__1 __tmp475740 _%args472417%_ __tmp475739))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%$%g472439472454%_
                                                  (lambda (_%$%g472440472450%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g472440472450%_))))
                                                 (_%$%g472438473102%_
                                                  (lambda (_%$%g472440472458%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%g472440472458%_))
                                                        (let ((_%$%e472443472461%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%g472440472458%_))))
                  (let ((_%$%hd472444472465%_ (##car _%$%e472443472461%_))
                        (_%$%tl472445472468%_ (##cdr _%$%e472443472461%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl472445472468%_))
                        (let ((_%$%e472446472471%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl472445472468%_))))
                          (let ((_%$%hd472447472475%_
                                 (##car _%$%e472446472471%_))
                                (_%$%tl472448472478%_
                                 (##cdr _%$%e472446472471%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl472448472478%_))
                                (let* ((_%$%g472504472555%_
                                        (lambda (_%$%g472505472551%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g472505472551%_))))
                                       (_%$%g472503473098%_
                                        (lambda (_%$%g472505472559%_)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%g472505472559%_))
                                              (let ((_%$%e472512472562%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%g472505472559%_))))
                                                (let ((_%$%hd472513472566%_
                                                       (##car _%$%e472512472562%_))
                                                      (_%$%tl472514472569%_
                                                       (##cdr _%$%e472512472562%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl472514472569%_))
                                                      (let ((_%$%e472515472572%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl472514472569%_))))
                (let ((_%$%hd472516472576%_ (##car _%$%e472515472572%_))
                      (_%$%tl472517472579%_ (##cdr _%$%e472515472572%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-datum? _%$%hd472516472576%_))
                      (let ((_%$%e472518472582%_
                             (let ()
                               (declare (not safe))
                               (gx#stx-e _%$%hd472516472576%_))))
                        (if (equal? _%$%e472518472582%_ 'arguments:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl472517472579%_))
                                (let ((_%$%e472519472586%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl472517472579%_))))
                                  (let ((_%$%hd472520472590%_
                                         (##car _%$%e472519472586%_))
                                        (_%$%tl472521472593%_
                                         (##cdr _%$%e472519472586%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl472521472593%_))
                                        (let ((_%$%e472522472596%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl472521472593%_))))
                                          (let ((_%$%hd472523472600%_
                                                 (##car _%$%e472522472596%_))
                                                (_%$%tl472524472603%_
                                                 (##cdr _%$%e472522472596%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-datum?
                                                   _%$%hd472523472600%_))
                                                (let ((_%$%e472525472606%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#stx-e
                                                          _%$%hd472523472600%_))))
                                                  (if (equal? _%$%e472525472606%_
                                                              'return:)
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl472524472603%_))
                                                          (let ((_%$%e472526472610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl472524472603%_))))
                    (let ((_%$%hd472527472614%_ (##car _%$%e472526472610%_))
                          (_%$%tl472528472617%_ (##cdr _%$%e472526472610%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl472528472617%_))
                          (let ((_%$%e472529472620%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl472528472617%_))))
                            (let ((_%$%hd472530472624%_
                                   (##car _%$%e472529472620%_))
                                  (_%$%tl472531472627%_
                                   (##cdr _%$%e472529472620%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd472530472624%_))
                                  (let ((_%$%e472532472630%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd472530472624%_))))
                                    (if (equal? _%$%e472532472630%_ 'effect:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl472531472627%_))
                                            (let ((_%$%e472533472634%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl472531472627%_))))
                                              (let ((_%$%hd472534472638%_
                                                     (##car _%$%e472533472634%_))
                                                    (_%$%tl472535472641%_
                                                     (##cdr _%$%e472533472634%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl472535472641%_))
                                                    (let ((_%$%e472536472644%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl472535472641%_))))
                                                      (let ((_%$%hd472537472648%_
                                                             (##car _%$%e472536472644%_))
                                                            (_%$%tl472538472651%_
                                                             (##cdr _%$%e472536472644%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-datum?
                                                               _%$%hd472537472648%_))
                                                            (let ((_%$%e472539472654%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%$%hd472537472648%_))))
                      (if (equal? _%$%e472539472654%_ 'unchecked:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl472538472651%_))
                              (let ((_%$%e472540472658%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl472538472651%_))))
                                (let ((_%$%hd472541472662%_
                                       (##car _%$%e472540472658%_))
                                      (_%$%tl472542472665%_
                                       (##cdr _%$%e472540472658%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl472542472665%_))
                                      (let ((_%$%e472543472668%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl472542472665%_))))
                                        (let ((_%$%hd472544472672%_
                                               (##car _%$%e472543472668%_))
                                              (_%$%tl472545472675%_
                                               (##cdr _%$%e472543472668%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-datum?
                                                 _%$%hd472544472672%_))
                                              (let ((_%$%e472546472678%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#stx-e
                                                        _%$%hd472544472672%_))))
                                                (if (equal? _%$%e472546472678%_
                                                            'origin:)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%tl472545472675%_))
                                                        (let ((_%$%e472547472682%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%tl472545472675%_))))
                  (let ((_%$%hd472548472686%_ (##car _%$%e472547472682%_))
                        (_%$%tl472549472689%_ (##cdr _%$%e472547472682%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-null? _%$%tl472549472689%_))
                        (let* ((_%$%g472742472750%_
                                (lambda (_%$%g472743472746%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g472743472746%_))))
                               (_%$%g472741473094%_
                                (lambda (_%$%g472743472754%_)
                                  (let* ((_%$%g472770472778%_
                                          (lambda (_%$%g472771472774%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g472771472774%_))))
                                         (_%$%g472769473090%_
                                          (lambda (_%$%g472771472782%_)
                                            (let* ((_%$%g472798472806%_
                                                    (lambda (_%$%g472799472802%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g472799472802%_))))
                                                   (_%$%g472797473086%_
                                                    (lambda (_%$%g472799472810%_)
                                                      (let* ((_%raw472826%_
                                                              (|gxc[1]#signature->unchecked-signature|
                                                               _%$%hd472447472475%_))
                                                             (_%$%g472829472837%_
                                                              (lambda (_%$%g472830472833%_)
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g472830472833%_))))
                     (_%$%g472828473051%_
                      (lambda (_%$%g472830472841%_)
                        (let* ((_%$%g472858472884%_
                                (lambda (_%$%g472859472880%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g472859472880%_))))
                               (_%$%g472857473047%_
                                (lambda (_%$%g472859472888%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%g472859472888%_))
                                      (let ((_g475741_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%g472859472888%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target472862472891%_
                                                 (##values-ref _g475741_ 0))
                                                (_%$%tl472864472894%_
                                                 (##values-ref _g475741_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472864472894%_))
                                                (letrec ((_%$%loop472865472897%_
                                                          (lambda (_%$%hd472863472901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%pred472869472904%_
                           _%$%pos472870472905%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd472863472901%_))
                        (let ((_%$%e472866472907%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd472863472901%_))))
                          (let ((_%$%lp-hd472867472911%_
                                 (##car _%$%e472866472907%_))
                                (_%$%lp-tl472868472914%_
                                 (##cdr _%$%e472866472907%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd472867472911%_))
                                (let ((_%$%e472873472917%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd472867472911%_))))
                                  (let ((_%$%hd472874472921%_
                                         (##car _%$%e472873472917%_))
                                        (_%$%tl472875472924%_
                                         (##cdr _%$%e472873472917%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl472875472924%_))
                                        (let ((_%$%e472876472927%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl472875472924%_))))
                                          (let ((_%$%hd472877472931%_
                                                 (##car _%$%e472876472927%_))
                                                (_%$%tl472878472934%_
                                                 (##cdr _%$%e472876472927%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472878472934%_))
                                                (let ((__tmp475743
                                                       (cons _%$%hd472877472931%_
                                                             _%$%pred472869472904%_))
                                                      (__tmp475742
                                                       (cons _%$%hd472874472921%_
                                                             _%$%pos472870472905%_)))
                                                  (declare (not safe))
                                                  (_%$%loop472865472897%_
                                                   _%$%lp-tl472868472914%_
                                                   __tmp475743
                                                   __tmp475742))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472858472884%_
                                                   _%$%g472859472888%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472858472884%_
                                           _%$%g472859472888%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472858472884%_ _%$%g472859472888%_)))))
                        (let ((_%$%pred472871472937%_
                               (reverse _%$%pred472869472904%_))
                              (_%$%pos472872472939%_
                               (reverse _%$%pos472870472905%_)))
                          (let* ((_%$%g472960472968%_
                                  (lambda (_%$%g472961472964%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g472961472964%_))))
                                 (_%$%g472959473001%_
                                  (lambda (_%$%g472961472972%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'begin))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'declare-type))
                                                      (cons _%$%hd472288472331%_
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0
                                   '#f
                                   'make-!primitive-lambda))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd472444472465%_ '()))
                                      (cons '#f
                                            (cons 'signature:
                                                  (cons (cons _%$%hd472513472566%_
                                                              (cons 'arguments:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g472743472754%_
                                  (cons 'return:
                                        (cons _%$%g472771472782%_
                                              (cons 'effect:
                                                    (cons _%$%hd472534472638%_
                                                          (cons 'unchecked:
                                                                (cons _%$%g472799472810%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons 'origin:
                                    (cons _%$%hd472548472686%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons _%$%g472830472841%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#syntax-check-splice-targets
                                                           _%$%pred472871472937%_
                                                           _%$%pos472872472939%_))
                                                        (let ((__tmp475745
                                                               (lambda (_%$%g472989472993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g472990472996%_
                                _%$%g472991472998%_)
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-inference-rules))
                                     (cons (cons _%$%hd472288472331%_
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'argument-predicate))
                     (cons _%$%hd472288472331%_
                           (cons _%$%hd472444472465%_
                                 (cons _%$%g472990472996%_
                                       (cons _%$%g472989472993%_ '())))))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))
                               _%$%g472991472998%_)))
                      (__tmp475744 (cons _%$%g472961472972%_ '())))
                  (declare (not safe))
                  (foldr__1
                   __tmp475745
                   __tmp475744
                   _%$%pred472871472937%_
                   _%$%pos472872472939%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp475746
                                  (let ((_%$e473005%_
                                         (let ()
                                           (declare (not safe))
                                           (_%predicate472273%_
                                            _%$%hd472294472351%_))))
                                    (if _%$e473005%_
                                        (let* ((_%p473009%_ _%$e473005%_)
                                               (_%$%g473012473020%_
                                                (lambda (_%$%g473013473016%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g473013473016%_))))
                                               (_%$%g473011473041%_
                                                (lambda (_%$%g473013473024%_)
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'declare-inference-rules))
                                                        (cons (cons _%$%hd472288472331%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0
                                           '#f
                                           'result-predicate))
                                        (cons _%$%hd472288472331%_
                                              (cons _%$%hd472444472465%_
                                                    (cons _%$%g473013473024%_
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g473011473041%_ _%p473009%_))
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'begin))
                                              '())))))
                            (declare (not safe))
                            (_%$%g472959473001%_ __tmp475746)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop472865472897%_
                                                     _%$%target472862472891%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472858472884%_
                                                   _%$%g472859472888%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472858472884%_
                                         _%$%g472859472888%_))))))
                          (declare (not safe))
                          (_%$%g472857473047%_ _%checks472434%_))))
                     (__tmp475747
                      (if _%raw472826%_
                          (let* ((_%$%g473055473063%_
                                  (lambda (_%$%g473056473059%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g473056473059%_))))
                                 (_%$%g473054473082%_
                                  (lambda (_%$%g473056473067%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'declare-type))
                                          (cons _%$%g473056473067%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!primitive-lambda))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd472444472465%_ '()))
                          (cons '#f
                                (cons 'signature:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'make-!signature))
                                                  (cons 'return:
                                                        (cons _%$%g472771472782%_
                                                              (cons 'effect:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd472534472638%_
                                  (cons 'origin:
                                        (cons _%$%hd472548472686%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp475748
                                  (let ()
                                    (declare (not safe))
                                    (gx#stx-car _%raw472826%_))))
                            (declare (not safe))
                            (_%$%g473054473082%_ __tmp475748))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                '()))))
                (declare (not safe))
                (_%$%g472828473051%_ __tmp475747))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp475749
                                                    (if (pair? _%checks472434%_)
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons '#f '()))
                _%$%hd472541472662%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g472797473086%_
                                               __tmp475749))))
                                         (__tmp475750
                                          (let ()
                                            (declare (not safe))
                                            (_%project472276%_
                                             _%$%hd472294472351%_))))
                                    (declare (not safe))
                                    (_%$%g472769473090%_ __tmp475750))))
                               (__tmp475751
                                (if (pair? _%checks472434%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'list))
                                          (map _%project472276%_
                                               _%args472417%_))
                                    _%$%hd472520472590%_)))
                          (declare (not safe))
                          (_%$%g472741473094%_ __tmp475751))
                        (let ()
                          (declare (not safe))
                          (_%$%g472504472555%_ _%$%g472505472559%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g472504472555%_ _%$%g472505472559%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g472504472555%_
                                                       _%$%g472505472559%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g472504472555%_
                                                 _%$%g472505472559%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472504472555%_
                                         _%$%g472505472559%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g472504472555%_ _%$%g472505472559%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g472504472555%_ _%$%g472505472559%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g472504472555%_ _%$%g472505472559%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g472504472555%_
                                                       _%$%g472505472559%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g472504472555%_
                                               _%$%g472505472559%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472504472555%_
                                           _%$%g472505472559%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g472504472555%_
                                     _%$%g472505472559%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g472504472555%_ _%$%g472505472559%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g472504472555%_ _%$%g472505472559%_)))
              (let ()
                (declare (not safe))
                (_%$%g472504472555%_ _%$%g472505472559%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472504472555%_
                                                   _%$%g472505472559%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472504472555%_
                                           _%$%g472505472559%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472504472555%_ _%$%g472505472559%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g472504472555%_ _%$%g472505472559%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g472504472555%_ _%$%g472505472559%_)))))
              (let ()
                (declare (not safe))
                (_%$%g472504472555%_ _%$%g472505472559%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g472504472555%_
                                                 _%$%g472505472559%_))))))
                                  (declare (not safe))
                                  (_%$%g472503473098%_ _%$%hd472447472475%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472439472454%_ _%$%g472440472458%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g472439472454%_ _%$%g472440472458%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g472439472454%_ _%$%g472440472458%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp475752
                                                  (|gxc[1]#parse-signature|
                                                   _%stx472270%_
                                                   _%$%hd472288472331%_
                                                   (cons _%domains472420%_
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%nominal472275%_ _%$%hd472294472351%_))
                       (let ((__tmp475753
                              (lambda (_%$%g473105473108%_ _%$%g473106473111%_)
                                (cons _%$%g473105473108%_
                                      _%$%g473106473111%_))))
                         (declare (not safe))
                         (foldr__0
                          __tmp475753
                          '()
                          _%$%option472304472382%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g472438473102%_
                                             __tmp475752))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop472299472363%_
                               _%$%target472296472357%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g472278472310%_ _%$%g472279472314%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g472278472310%_ _%$%g472279472314%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472278472310%_
                                                   _%$%g472279472314%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472278472310%_
                                           _%$%g472279472314%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472278472310%_ _%$%g472279472314%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g472278472310%_ _%$%g472279472314%_))))))
            (declare (not safe))
            (_%$%g472277473114%_ _%stx472270%_)))))
    (define |gxc[:0:]#declare-primitive-case-lambda|
      (lambda (_%stx473426%_)
        (let* ((_%$%g473429473453%_
                (lambda (_%$%g473430473449%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g473430473449%_))))
               (_%$%g473428474328%_
                (lambda (_%$%g473430473457%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g473430473457%_))
                      (let ((_%$%e473433473460%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g473430473457%_))))
                        (let ((_%$%hd473434473464%_
                               (##car _%$%e473433473460%_))
                              (_%$%tl473435473467%_
                               (##cdr _%$%e473433473460%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl473435473467%_))
                              (let ((_%$%e473436473470%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl473435473467%_))))
                                (let ((_%$%hd473437473474%_
                                       (##car _%$%e473436473470%_))
                                      (_%$%tl473438473477%_
                                       (##cdr _%$%e473436473470%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl473438473477%_))
                                      (let ((_g475754_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl473438473477%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target473439473480%_
                                                 (##values-ref _g475754_ 0))
                                                (_%$%tl473441473483%_
                                                 (##values-ref _g475754_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl473441473483%_))
                                                (letrec ((_%$%loop473442473486%_
                                                          (lambda (_%$%hd473440473490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%case-signature473446473493%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd473440473490%_))
                        (let ((_%$%e473443473495%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd473440473490%_))))
                          (let ((_%$%lp-hd473444473499%_
                                 (##car _%$%e473443473495%_))
                                (_%$%lp-tl473445473502%_
                                 (##cdr _%$%e473443473495%_)))
                            (let ((__tmp475755
                                   (cons _%$%lp-hd473444473499%_
                                         _%$%case-signature473446473493%_)))
                              (declare (not safe))
                              (_%$%loop473442473486%_
                               _%$%lp-tl473445473502%_
                               __tmp475755))))
                        (let ((_%$%case-signature473447473505%_
                               (reverse _%$%case-signature473446473493%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#identifier? _%$%hd473437473474%_))
                              (let* ((_%signatures473541%_
                                      (map (lambda (_%$%g473527473529%_)
                                             (|gxc[1]#parse-signature|
                                              _%stx473426%_
                                              _%$%hd473437473474%_
                                              _%$%g473527473529%_))
                                           (let ((__tmp475756
                                                  (lambda (_%$%g473532473535%_
                                                           _%$%g473533473538%_)
                                                    (cons _%$%g473532473535%_
                                                          _%$%g473533473538%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp475756
                                              '()
                                              _%$%case-signature473447473505%_))))
                                     (_%$%g473544473570%_
                                      (lambda (_%$%g473545473566%_)
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g473545473566%_))))
                                     (_%$%g473543474324%_
                                      (lambda (_%$%g473545473574%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair/null?
                                               _%$%g473545473574%_))
                                            (let ((_g475757_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-split-splice
                                                      _%$%g473545473574%_
                                                      '0))))
                                              (begin
                                                #!void
                                                (let ((_%$%target473548473577%_
                                                       (##values-ref
                                                        _g475757_
                                                        0))
                                                      (_%$%tl473550473580%_
                                                       (##values-ref
                                                        _g475757_
                                                        1)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473550473580%_))
                                                      (letrec ((_%$%loop473551473583%_
                                                                (lambda (_%$%hd473549473587%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%sig473555473590%_
                                 _%$%arity473556473591%_)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd473549473587%_))
                              (let ((_%$%e473552473593%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd473549473587%_))))
                                (let ((_%$%lp-hd473553473597%_
                                       (##car _%$%e473552473593%_))
                                      (_%$%lp-tl473554473600%_
                                       (##cdr _%$%e473552473593%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%lp-hd473553473597%_))
                                      (let ((_%$%e473559473603%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%lp-hd473553473597%_))))
                                        (let ((_%$%hd473560473607%_
                                               (##car _%$%e473559473603%_))
                                              (_%$%tl473561473610%_
                                               (##cdr _%$%e473559473603%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473561473610%_))
                                              (let ((_%$%e473562473613%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473561473610%_))))
                                                (let ((_%$%hd473563473617%_
                                                       (##car _%$%e473562473613%_))
                                                      (_%$%tl473564473620%_
                                                       (##cdr _%$%e473562473613%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473564473620%_))
                                                      (let ((__tmp475759
                                                             (cons _%$%hd473563473617%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%sig473555473590%_))
                    (__tmp475758
                     (cons _%$%hd473560473607%_ _%$%arity473556473591%_)))
                (declare (not safe))
                (_%$%loop473551473583%_
                 _%$%lp-tl473554473600%_
                 __tmp475759
                 __tmp475758))
              (let ()
                (declare (not safe))
                (_%$%g473544473570%_ _%$%g473545473574%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g473544473570%_
                                                 _%$%g473545473574%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473544473570%_
                                         _%$%g473545473574%_)))))
                              (let ((_%$%sig473557473623%_
                                     (reverse _%$%sig473555473590%_))
                                    (_%$%arity473558473625%_
                                     (reverse _%$%arity473556473591%_)))
                                (let* ((_%$%g473646473654%_
                                        (lambda (_%$%g473647473650%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g473647473650%_))))
                                       (_%$%g473645474309%_
                                        (lambda (_%$%g473647473658%_)
                                          (let* ((_%$%g473674473682%_
                                                  (lambda (_%$%g473675473678%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g473675473678%_))))
                                                 (_%$%g473673473704%_
                                                  (lambda (_%$%g473675473686%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'begin))
                                                          (cons _%$%g473647473658%_
                                                                (cons _%$%g473675473686%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp475760
                                                  (let ((_g475761_
                                                         (let _%loop473708%_ ((_%rest473711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%signatures473541%_)
                                      (_%unchecked-proc473713%_ '#f)
                                      (_%unchecked-clauses473714%_ '()))
                   (let* ((_%$%rest473715473723%_ _%rest473711%_)
                          (_%$%else473717473735%_
                           (lambda ()
                             (values _%unchecked-proc473713%_
                                     (reverse! _%unchecked-clauses473714%_))))
                          (_%$%K473719474176%_
                           (lambda (_%rest473739%_ _%hd473741%_)
                             (let* ((_%$%g473743473830%_
                                     (lambda (_%$%g473744473826%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g473744473826%_))))
                                    (_%$%g473742474172%_
                                     (lambda (_%$%g473744473834%_)
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%g473744473834%_))
                                           (let ((_%$%e473751473837%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%g473744473834%_))))
                                             (let ((_%$%hd473752473841%_
                                                    (##car _%$%e473751473837%_))
                                                   (_%$%tl473753473844%_
                                                    (##cdr _%$%e473751473837%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-pair?
                                                      _%$%tl473753473844%_))
                                                   (let ((_%$%e473754473847%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-e
                                                             _%$%tl473753473844%_))))
                                                     (let ((_%$%hd473755473851%_
                                                            (##car _%$%e473754473847%_))
                                                           (_%$%tl473756473854%_
                                                            (##cdr _%$%e473754473847%_)))
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%hd473755473851%_))
                                                           (let ((_%$%e473757473857%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%hd473755473851%_))))
                     (let ((_%$%hd473758473861%_ (##car _%$%e473757473857%_))
                           (_%$%tl473759473864%_ (##cdr _%$%e473757473857%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%tl473759473864%_))
                           (let ((_%$%e473760473867%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%tl473759473864%_))))
                             (let ((_%$%hd473761473871%_
                                    (##car _%$%e473760473867%_))
                                   (_%$%tl473762473874%_
                                    (##cdr _%$%e473760473867%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#stx-datum? _%$%hd473761473871%_))
                                   (let ((_%$%e473763473877%_
                                          (let ()
                                            (declare (not safe))
                                            (gx#stx-e _%$%hd473761473871%_))))
                                     (if (equal? _%$%e473763473877%_
                                                 'arguments:)
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl473762473874%_))
                                             (let ((_%$%e473764473881%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl473762473874%_))))
                                               (let ((_%$%hd473765473885%_
                                                      (##car _%$%e473764473881%_))
                                                     (_%$%tl473766473888%_
                                                      (##cdr _%$%e473764473881%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%hd473765473885%_))
                                                     (let ((_%$%e473767473891%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%hd473765473885%_))))
                                                       (let ((_%$%hd473768473895%_
                                                              (##car _%$%e473767473891%_))
                                                             (_%$%tl473769473898%_
                                                              (##cdr _%$%e473767473891%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#identifier? _%$%hd473768473895%_))
                     (if (let ((__tmp475762 |gxc[1]#_g475763_|))
                           (declare (not safe))
                           (gx#free-identifier=?
                            __tmp475762
                            _%$%hd473768473895%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl473769473898%_))
                             (let ((_%$%e473770473901%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl473769473898%_))))
                               (let ((_%$%hd473771473905%_
                                      (##car _%$%e473770473901%_))
                                     (_%$%tl473772473908%_
                                      (##cdr _%$%e473770473901%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-null? _%$%tl473772473908%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl473766473888%_))
                                         (let ((_%$%e473773473911%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl473766473888%_))))
                                           (let ((_%$%hd473774473915%_
                                                  (##car _%$%e473773473911%_))
                                                 (_%$%tl473775473918%_
                                                  (##cdr _%$%e473773473911%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-datum?
                                                    _%$%hd473774473915%_))
                                                 (let ((_%$%e473776473921%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#stx-e
                                                           _%$%hd473774473915%_))))
                                                   (if (equal? _%$%e473776473921%_
                                                               'return:)
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%tl473775473918%_))
                                                           (let ((_%$%e473777473925%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%tl473775473918%_))))
                     (let ((_%$%hd473778473929%_ (##car _%$%e473777473925%_))
                           (_%$%tl473779473932%_ (##cdr _%$%e473777473925%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%hd473778473929%_))
                           (let ((_%$%e473780473935%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%hd473778473929%_))))
                             (let ((_%$%hd473781473939%_
                                    (##car _%$%e473780473935%_))
                                   (_%$%tl473782473942%_
                                    (##cdr _%$%e473780473935%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#identifier? _%$%hd473781473939%_))
                                   (if (let ((__tmp475764 |gxc[1]#_g475765_|))
                                         (declare (not safe))
                                         (gx#free-identifier=?
                                          __tmp475764
                                          _%$%hd473781473939%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl473782473942%_))
                                           (let ((_%$%e473783473945%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl473782473942%_))))
                                             (let ((_%$%hd473784473949%_
                                                    (##car _%$%e473783473945%_))
                                                   (_%$%tl473785473952%_
                                                    (##cdr _%$%e473783473945%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-null?
                                                      _%$%tl473785473952%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl473779473932%_))
                                                       (let ((_%$%e473786473955%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl473779473932%_))))
                 (let ((_%$%hd473787473959%_ (##car _%$%e473786473955%_))
                       (_%$%tl473788473962%_ (##cdr _%$%e473786473955%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-datum? _%$%hd473787473959%_))
                       (let ((_%$%e473789473965%_
                              (let ()
                                (declare (not safe))
                                (gx#stx-e _%$%hd473787473959%_))))
                         (if (equal? _%$%e473789473965%_ 'effect:)
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%tl473788473962%_))
                                 (let ((_%$%e473790473969%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%tl473788473962%_))))
                                   (let ((_%$%hd473791473973%_
                                          (##car _%$%e473790473969%_))
                                         (_%$%tl473792473976%_
                                          (##cdr _%$%e473790473969%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%hd473791473973%_))
                                         (let ((_%$%e473793473979%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%hd473791473973%_))))
                                           (let ((_%$%hd473794473983%_
                                                  (##car _%$%e473793473979%_))
                                                 (_%$%tl473795473986%_
                                                  (##cdr _%$%e473793473979%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#identifier?
                                                    _%$%hd473794473983%_))
                                                 (if (let ((__tmp475766
                                                            |gxc[1]#_g475767_|))
                                                       (declare (not safe))
                                                       (gx#free-identifier=?
                                                        __tmp475766
                                                        _%$%hd473794473983%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-pair?
                                                            _%$%tl473795473986%_))
                                                         (let ((_%$%e473796473989%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#syntax-e _%$%tl473795473986%_))))
                   (let ((_%$%hd473797473993%_ (##car _%$%e473796473989%_))
                         (_%$%tl473798473996%_ (##cdr _%$%e473796473989%_)))
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-null? _%$%tl473798473996%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl473792473976%_))
                             (let ((_%$%e473799473999%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl473792473976%_))))
                               (let ((_%$%hd473800474003%_
                                      (##car _%$%e473799473999%_))
                                     (_%$%tl473801474006%_
                                      (##cdr _%$%e473799473999%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-datum? _%$%hd473800474003%_))
                                     (let ((_%$%e473802474009%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-e
                                               _%$%hd473800474003%_))))
                                       (if (equal? _%$%e473802474009%_
                                                   'unchecked:)
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#stx-pair?
                                                  _%$%tl473801474006%_))
                                               (let ((_%$%e473803474013%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#syntax-e
                                                         _%$%tl473801474006%_))))
                                                 (let ((_%$%hd473804474017%_
                                                        (##car _%$%e473803474013%_))
                                                       (_%$%tl473805474020%_
                                                        (##cdr _%$%e473803474013%_)))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%hd473804474017%_))
                                                       (let ((_%$%e473806474023%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%hd473804474017%_))))
                 (let ((_%$%hd473807474027%_ (##car _%$%e473806474023%_))
                       (_%$%tl473808474030%_ (##cdr _%$%e473806474023%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#identifier? _%$%hd473807474027%_))
                       (if (let ((__tmp475768 |gxc[1]#_g475769_|))
                             (declare (not safe))
                             (gx#free-identifier=?
                              __tmp475768
                              _%$%hd473807474027%_))
                           (if (let ()
                                 (declare (not safe))
                                 (gx#stx-pair? _%$%tl473808474030%_))
                               (let ((_%$%e473809474033%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-e _%$%tl473808474030%_))))
                                 (let ((_%$%hd473810474037%_
                                        (##car _%$%e473809474033%_))
                                       (_%$%tl473811474040%_
                                        (##cdr _%$%e473809474033%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-null? _%$%tl473811474040%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl473805474020%_))
                                           (let ((_%$%e473812474043%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl473805474020%_))))
                                             (let ((_%$%hd473813474047%_
                                                    (##car _%$%e473812474043%_))
                                                   (_%$%tl473814474050%_
                                                    (##cdr _%$%e473812474043%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-datum?
                                                      _%$%hd473813474047%_))
                                                   (let ((_%$%e473815474053%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-e
                                                             _%$%hd473813474047%_))))
                                                     (if (equal? _%$%e473815474053%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'origin:)
                 (if (let ()
                       (declare (not safe))
                       (gx#stx-pair? _%$%tl473814474050%_))
                     (let ((_%$%e473816474057%_
                            (let ()
                              (declare (not safe))
                              (gx#syntax-e _%$%tl473814474050%_))))
                       (let ((_%$%hd473817474061%_ (##car _%$%e473816474057%_))
                             (_%$%tl473818474064%_
                              (##cdr _%$%e473816474057%_)))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%hd473817474061%_))
                             (let ((_%$%e473819474067%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%hd473817474061%_))))
                               (let ((_%$%hd473820474071%_
                                      (##car _%$%e473819474067%_))
                                     (_%$%tl473821474074%_
                                      (##cdr _%$%e473819474067%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#identifier? _%$%hd473820474071%_))
                                     (if (let ((__tmp475770
                                                |gxc[1]#_g475771_|))
                                           (declare (not safe))
                                           (gx#free-identifier=?
                                            __tmp475770
                                            _%$%hd473820474071%_))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl473821474074%_))
                                             (let ((_%$%e473822474077%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl473821474074%_))))
                                               (let ((_%$%hd473823474081%_
                                                      (##car _%$%e473822474077%_))
                                                     (_%$%tl473824474084%_
                                                      (##cdr _%$%e473822474077%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-null?
                                                        _%$%tl473824474084%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-null?
                                                            _%$%tl473818474064%_))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl473756473854%_))
                     (let ((_%clause474164%_
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0
                                     '#f
                                     'make-!primitive-lambda))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd473752473841%_ '()))
                                        (cons '#f
                                              (cons 'signature:
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!signature))
                        (cons 'return:
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'quote))
                                          (cons _%$%hd473784473949%_ '()))
                                    (cons 'effect:
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'quote))
                                                      (cons _%$%hd473797473993%_
                                                            '()))
                                                (cons 'origin:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd473823474081%_ '()))
                    '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%unchecked474166%_
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%hd473810474037%_))))
                       (let ((__tmp475773
                              (let ((_%$e474168%_ _%unchecked474166%_))
                                (if _%$e474168%_
                                    _%$e474168%_
                                    _%unchecked-proc473713%_)))
                             (__tmp475772
                              (cons _%clause474164%_
                                    _%unchecked-clauses473714%_)))
                         (declare (not safe))
                         (_%loop473708%_
                          _%rest473739%_
                          __tmp475773
                          __tmp475772)))
                     (let ()
                       (declare (not safe))
                       (_%$%g473743473830%_ _%$%g473744473834%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g473743473830%_ _%$%g473744473834%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g473743473830%_
                                                        _%$%g473744473834%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g473743473830%_
                                                _%$%g473744473834%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g473743473830%_
                                            _%$%g473744473834%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g473743473830%_
                                        _%$%g473744473834%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g473743473830%_ _%$%g473744473834%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g473743473830%_ _%$%g473744473834%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g473743473830%_ _%$%g473744473834%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g473743473830%_
                                                      _%$%g473744473834%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g473743473830%_
                                              _%$%g473744473834%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g473743473830%_
                                          _%$%g473744473834%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g473743473830%_ _%$%g473744473834%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g473743473830%_ _%$%g473744473834%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g473743473830%_ _%$%g473744473834%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g473743473830%_ _%$%g473744473834%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g473743473830%_
                                                  _%$%g473744473834%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g473743473830%_
                                              _%$%g473744473834%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g473743473830%_
                                        _%$%g473744473834%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g473743473830%_ _%$%g473744473834%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g473743473830%_ _%$%g473744473834%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g473743473830%_ _%$%g473744473834%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g473743473830%_
                                                        _%$%g473744473834%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g473743473830%_
                                                    _%$%g473744473834%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g473743473830%_
                                            _%$%g473744473834%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g473743473830%_ _%$%g473744473834%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g473743473830%_ _%$%g473744473834%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%g473743473830%_ _%$%g473744473834%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g473743473830%_ _%$%g473744473834%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g473743473830%_
                                                      _%$%g473744473834%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g473743473830%_
                                              _%$%g473744473834%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g473743473830%_
                                          _%$%g473744473834%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g473743473830%_
                                      _%$%g473744473834%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g473743473830%_ _%$%g473744473834%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g473743473830%_ _%$%g473744473834%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g473743473830%_ _%$%g473744473834%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g473743473830%_
                                                    _%$%g473744473834%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g473743473830%_
                                            _%$%g473744473834%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g473743473830%_
                                        _%$%g473744473834%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g473743473830%_ _%$%g473744473834%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g473743473830%_ _%$%g473744473834%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g473743473830%_ _%$%g473744473834%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g473743473830%_
                                                        _%$%g473744473834%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g473743473830%_
                                                _%$%g473744473834%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g473743473830%_
                                            _%$%g473744473834%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g473743473830%_
                                      _%$%g473744473834%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g473743473830%_ _%$%g473744473834%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g473743473830%_ _%$%g473744473834%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g473743473830%_
                                                      _%$%g473744473834%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g473743473830%_
                                              _%$%g473744473834%_))))))
                               (declare (not safe))
                               (_%$%g473742474172%_ _%hd473741%_)))))
                     (if (pair? _%$%rest473715473723%_)
                         (let ((_%$%hd473720474180%_
                                (##car _%$%rest473715473723%_))
                               (_%$%tl473721474183%_
                                (##cdr _%$%rest473715473723%_)))
                           (let* ((_%hd474186%_ _%$%hd473720474180%_)
                                  (_%rest474189%_ _%$%tl473721474183%_))
                             (declare (not safe))
                             (_%$%K473719474176%_
                              _%rest474189%_
                              _%hd474186%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else473717473735%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%unchecked-proc474192%_
                                                             (##values-ref
                                                              _g475761_
                                                              0))
                                                            (_%unchecked-clauses474194%_
                                                             (##values-ref
                                                              _g475761_
                                                              1)))
                                                        (if _%unchecked-proc474192%_
                                                            (let* ((_%$%g474196474220%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g474197474216%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g474197474216%_))))
                           (_%$%g474195474305%_
                            (lambda (_%$%g474197474224%_)
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%g474197474224%_))
                                  (let ((_%$%e474200474227%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e _%$%g474197474224%_))))
                                    (let ((_%$%hd474201474231%_
                                           (##car _%$%e474200474227%_))
                                          (_%$%tl474202474234%_
                                           (##cdr _%$%e474200474227%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl474202474234%_))
                                          (let ((_%$%e474203474237%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl474202474234%_))))
                                            (let ((_%$%hd474204474241%_
                                                   (##car _%$%e474203474237%_))
                                                  (_%$%tl474205474244%_
                                                   (##cdr _%$%e474203474237%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair/null?
                                                     _%$%hd474204474241%_))
                                                  (let ((_g475774_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-split-splice
                                                            _%$%hd474204474241%_
                                                            '0))))
                                                    (begin
                                                      #!void
                                                      (let ((_%$%target474206474247%_
                                                             (##values-ref
                                                              _g475774_
                                                              0))
                                                            (_%$%tl474208474250%_
                                                             (##values-ref
                                                              _g475774_
                                                              1)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl474208474250%_))
                                                            (letrec ((_%$%loop474209474253%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd474207474257%_
                                       _%$%clause474213474260%_)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%hd474207474257%_))
                                    (let ((_%$%e474210474262%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%hd474207474257%_))))
                                      (let ((_%$%lp-hd474211474266%_
                                             (##car _%$%e474210474262%_))
                                            (_%$%lp-tl474212474269%_
                                             (##cdr _%$%e474210474262%_)))
                                        (let ((__tmp475775
                                               (cons _%$%lp-hd474211474266%_
                                                     _%$%clause474213474260%_)))
                                          (declare (not safe))
                                          (_%$%loop474209474253%_
                                           _%$%lp-tl474212474269%_
                                           __tmp475775))))
                                    (let ((_%$%clause474214474272%_
                                           (reverse _%$%clause474213474260%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl474205474244%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'declare-type))
                                                (cons _%$%hd474201474231%_
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0
                             '#f
                             'make-!primitive-case-lambda))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f '@list))
                                      (let ((__tmp475776
                                             (lambda (_%$%g474296474299%_
                                                      _%$%g474297474302%_)
                                               (cons _%$%g474296474299%_
                                                     _%$%g474297474302%_))))
                                        (declare (not safe))
                                        (foldr__0
                                         __tmp475776
                                         '()
                                         _%$%clause474214474272%_)))
                                '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g474196474220%_
                                             _%$%g474197474224%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop474209474253%_ _%$%target474206474247%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g474196474220%_ _%$%g474197474224%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g474196474220%_
                                                     _%$%g474197474224%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g474196474220%_
                                             _%$%g474197474224%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g474196474220%_
                                     _%$%g474197474224%_)))))
                           (__tmp475777
                            (list _%unchecked-proc474192%_
                                  _%unchecked-clauses474194%_)))
                      (declare (not safe))
                      (_%$%g474195474305%_ __tmp475777))
                    '(begin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g473673473704%_
                                             __tmp475760))))
                                       (__tmp475778
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'declare-type))
                                              (cons _%$%hd473437473474%_
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0
                           '#f
                           'make-!primitive-case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%sig473557473623%_
                                         _%$%arity473558473625%_))
                                      (let ((__tmp475779
                                             (lambda (_%$%g474312474316%_
                                                      _%$%g474313474319%_
                                                      _%$%g474314474321%_)
                                               (cons (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'make-!primitive-lambda))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g474313474319%_ '()))
                         (cons '#f
                               (cons 'signature:
                                     (cons _%$%g474312474316%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g474314474321%_))))
                                        (declare (not safe))
                                        (foldr__1
                                         __tmp475779
                                         '()
                                         _%$%sig473557473623%_
                                         _%$%arity473558473625%_))))
                              '()))
                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g473645474309%_ __tmp475778)))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop473551473583%_ _%$%target473548473577%_ '() '())))
              (let ()
                (declare (not safe))
                (_%$%g473544473570%_ _%$%g473545473574%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g473544473570%_
                                               _%$%g473545473574%_))))))
                                (declare (not safe))
                                (_%$%g473543474324%_ _%signatures473541%_))
                              (let ()
                                (declare (not safe))
                                (_%$%g473429473453%_
                                 _%$%g473430473457%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop473442473486%_
                                                     _%$%target473439473480%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g473429473453%_
                                                   _%$%g473430473457%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473429473453%_
                                         _%$%g473430473457%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473429473453%_ _%$%g473430473457%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g473429473453%_ _%$%g473430473457%_))))))
          (declare (not safe))
          (_%$%g473428474328%_ _%stx473426%_))))
    (define |gxc[:0:]#declare-builtin-class|
      (lambda (_%$stx474336%_)
        (let* ((_%__stx475540475542%_ _%$stx474336%_)
               (_%$%g474342474402%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx475540475542%_)))))
          (let ((_%__kont475543475544%_
                 (lambda (_%$%g474344474624%_ _%$%g474345474626%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g474345474626%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g474345474626%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g474344474624%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f '@list))
                           '())
                     (cons '#f
                           (cons '#f (cons '#f (cons '#t (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont475545475546%_
                 (lambda (_%$%g474359474549%_
                          _%$%g474360474551%_
                          _%$%g474361474552%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g474361474552%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g474361474552%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g474360474551%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g474359474549%_ '()))
                     (cons '#f
                           (cons '#f (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont475547475548%_
                 (lambda (_%$%g474378474463%_
                          _%$%g474379474465%_
                          _%$%g474380474466%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g474380474466%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g474380474466%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g474379474465%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g474378474463%_ '()))
                     (cons '#f
                           (cons '#t (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match475635475636%_
                    (lambda (_%$%e474381474409%_
                             _%$%hd474382474413%_
                             _%$%tl474383474416%_
                             _%$%e474384474419%_
                             _%$%hd474385474423%_
                             _%$%tl474386474426%_
                             _%$%e474387474429%_)
                      (if (equal? _%$%e474387474429%_ 'struct:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl474386474426%_))
                              (let ((_%$%e474388474433%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl474386474426%_))))
                                (let ((_%$%tl474390474440%_
                                       (##cdr _%$%e474388474433%_))
                                      (_%$%hd474389474437%_
                                       (##car _%$%e474388474433%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl474390474440%_))
                                      (let ((_%$%e474391474443%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl474390474440%_))))
                                        (let ((_%$%tl474393474450%_
                                               (##cdr _%$%e474391474443%_))
                                              (_%$%hd474392474447%_
                                               (##car _%$%e474391474443%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl474393474450%_))
                                              (let ((_%$%e474394474453%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl474393474450%_))))
                                                (let ((_%$%tl474396474460%_
                                                       (##cdr _%$%e474394474453%_))
                                                      (_%$%hd474395474457%_
                                                       (##car _%$%e474394474453%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl474396474460%_))
                                                      (_%__kont475547475548%_
                                                       _%$%hd474395474457%_
                                                       _%$%hd474392474447%_
                                                       _%$%hd474389474437%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g474342474402%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g474342474402%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g474342474402%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g474342474402%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g474342474402%_)))))
                   (_%__match475597475598%_
                    (lambda (_%$%e474362474495%_
                             _%$%hd474363474499%_
                             _%$%tl474364474502%_
                             _%$%e474365474505%_
                             _%$%hd474366474509%_
                             _%$%tl474367474512%_
                             _%$%e474368474515%_)
                      (if (equal? _%$%e474368474515%_ 'class:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl474367474512%_))
                              (let ((_%$%e474369474519%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl474367474512%_))))
                                (let ((_%$%tl474371474526%_
                                       (##cdr _%$%e474369474519%_))
                                      (_%$%hd474370474523%_
                                       (##car _%$%e474369474519%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl474371474526%_))
                                      (let ((_%$%e474372474529%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl474371474526%_))))
                                        (let ((_%$%tl474374474536%_
                                               (##cdr _%$%e474372474529%_))
                                              (_%$%hd474373474533%_
                                               (##car _%$%e474372474529%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl474374474536%_))
                                              (let ((_%$%e474375474539%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl474374474536%_))))
                                                (let ((_%$%tl474377474546%_
                                                       (##cdr _%$%e474375474539%_))
                                                      (_%$%hd474376474543%_
                                                       (##car _%$%e474375474539%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl474377474546%_))
                                                      (_%__kont475545475546%_
                                                       _%$%hd474376474543%_
                                                       _%$%hd474373474533%_
                                                       _%$%hd474370474523%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g474342474402%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g474342474402%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g474342474402%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g474342474402%_)))
                          (_%__match475635475636%_
                           _%$%e474362474495%_
                           _%$%hd474363474499%_
                           _%$%tl474364474502%_
                           _%$%e474365474505%_
                           _%$%hd474366474509%_
                           _%$%tl474367474512%_
                           _%$%e474368474515%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx475540475542%_))
                  (let ((_%$%e474346474580%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx475540475542%_))))
                    (let ((_%$%tl474348474587%_ (##cdr _%$%e474346474580%_))
                          (_%$%hd474347474584%_ (##car _%$%e474346474580%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl474348474587%_))
                          (let ((_%$%e474349474590%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl474348474587%_))))
                            (let ((_%$%tl474351474597%_
                                   (##cdr _%$%e474349474590%_))
                                  (_%$%hd474350474594%_
                                   (##car _%$%e474349474590%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd474350474594%_))
                                  (let ((_%$%e474352474600%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd474350474594%_))))
                                    (if (equal? _%$%e474352474600%_ 'system:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl474351474597%_))
                                            (let ((_%$%e474353474604%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl474351474597%_))))
                                              (let ((_%$%tl474355474611%_
                                                     (##cdr _%$%e474353474604%_))
                                                    (_%$%hd474354474608%_
                                                     (##car _%$%e474353474604%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl474355474611%_))
                                                    (let ((_%$%e474356474614%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl474355474611%_))))
                                                      (let ((_%$%tl474358474621%_
                                                             (##cdr _%$%e474356474614%_))
                                                            (_%$%hd474357474618%_
                                                             (##car _%$%e474356474614%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl474358474621%_))
                                                            (_%__kont475543475544%_
                                                             _%$%hd474357474618%_
                                                             _%$%hd474354474608%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g474342474402%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g474342474402%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g474342474402%_)))
                                        (_%__match475597475598%_
                                         _%$%e474346474580%_
                                         _%$%hd474347474584%_
                                         _%$%tl474348474587%_
                                         _%$%e474349474590%_
                                         _%$%hd474350474594%_
                                         _%$%tl474351474597%_
                                         _%$%e474352474600%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g474342474402%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g474342474402%_)))))
                  (let () (declare (not safe)) (_%$%g474342474402%_))))))))
    (define |gxc[:0:]#declare-builtin-classes|
      (lambda (_%$stx474648%_)
        (let* ((_%$%g474652474672%_
                (lambda (_%$%g474653474668%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g474653474668%_))))
               (_%$%g474651474741%_
                (lambda (_%$%g474653474676%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g474653474676%_))
                      (let ((_%$%e474655474679%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g474653474676%_))))
                        (let ((_%$%hd474656474683%_
                               (##car _%$%e474655474679%_))
                              (_%$%tl474657474686%_
                               (##cdr _%$%e474655474679%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl474657474686%_))
                              (let ((_g475780_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl474657474686%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target474658474689%_
                                         (##values-ref _g475780_ 0))
                                        (_%$%tl474660474692%_
                                         (##values-ref _g475780_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl474660474692%_))
                                        (letrec ((_%$%loop474661474695%_
                                                  (lambda (_%$%hd474659474699%_
                                                           _%$%decl474665474702%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd474659474699%_))
                                                        (let ((_%$%e474662474704%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd474659474699%_))))
                  (let ((_%$%lp-hd474663474708%_ (##car _%$%e474662474704%_))
                        (_%$%lp-tl474664474711%_ (##cdr _%$%e474662474704%_)))
                    (let ((__tmp475781
                           (cons _%$%lp-hd474663474708%_
                                 _%$%decl474665474702%_)))
                      (declare (not safe))
                      (_%$%loop474661474695%_
                       _%$%lp-tl474664474711%_
                       __tmp475781))))
                (let ((_%$%decl474666474714%_
                       (reverse _%$%decl474665474702%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (let ((__tmp475782
                               (lambda (_%$%g474732474735%_
                                        _%$%g474733474738%_)
                                 (cons (cons (let ()
                                               (declare (not safe))
                                               (gx#datum->syntax__0
                                                '#f
                                                'declare-builtin-class))
                                             _%$%g474732474735%_)
                                       _%$%g474733474738%_))))
                          (declare (not safe))
                          (foldr__0
                           __tmp475782
                           '()
                           _%$%decl474666474714%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop474661474695%_
                                             _%$%target474658474689%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g474652474672%_
                                           _%$%g474653474676%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g474652474672%_ _%$%g474653474676%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g474652474672%_ _%$%g474653474676%_))))))
          (declare (not safe))
          (_%$%g474651474741%_ _%$stx474648%_))))))
