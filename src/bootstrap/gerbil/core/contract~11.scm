(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159704_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159715_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159722_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159724_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|
      (lambda (_%stx121407%_)
        (let* ((_%__stx154364154366%_ _%stx121407%_)
               (_%$%g121412121497%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx154364154366%_))))
          (let ((_%__kont154367154368%_
                 (lambda (_%$%g121414121874%_
                          _%$%g121415121876%_
                          _%$%g121416121877%_)
                   (let* ((_%arm121903%_
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                              _%$%g121416121877%_
                              '#f)))
                          (_%premises121983%_
                           (filter-map
                            (lambda (_%formal121906%_)
                              (let* ((_%__stx154336154338%_
                                      (##structure-ref
                                       _%formal121906%_
                                       '4
                                       gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                       '#f))
                                     (_%$%g121910121924%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx154336154338%_))))
                                (let ((_%__kont154339154340%_
                                       (lambda (_%$%g121912121962%_)
                                         (cons (gx#core-quote-syntax
                                                (##structure-ref
                                                 _%formal121906%_
                                                 '1
                                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                 '#f))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                        _%stx121407%_
                                                        _%$%g121912121962%_))
                                                     '()))))
                                      (_%__kont154341154342%_ (lambda () '#f)))
                                  (if (gx#stx-pair? _%__stx154336154338%_)
                                      (let ((_%$%e121913121942%_
                                             (gx#syntax-e
                                              _%__stx154336154338%_)))
                                        (let ((_%$%tl121915121949%_
                                               (##cdr _%$%e121913121942%_))
                                              (_%$%hd121914121946%_
                                               (##car _%$%e121913121942%_)))
                                          (if (gx#identifier?
                                               _%$%hd121914121946%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159704_|
                                                   _%$%hd121914121946%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl121915121949%_)
                                                      (let ((_%$%e121916121952%_
                                                             (gx#syntax-e
                                                              _%$%tl121915121949%_)))
                                                        (let ((_%$%tl121918121959%_
                                                               (##cdr _%$%e121916121952%_))
                                                              (_%$%hd121917121956%_
                                                               (##car _%$%e121916121952%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl121918121959%_)
                                                              (_%__kont154339154340%_
                                                               _%$%hd121917121956%_)
                                                              (_%__kont154341154342%_))))
                                                      (_%__kont154341154342%_))
                                                  (_%__kont154341154342%_))
                                              (_%__kont154341154342%_))))
                                      (_%__kont154341154342%_)))))
                            (##structure-ref
                             _%arm121903%_
                             '1
                             gerbil/core/contract~TypeInfo#procedure-arm-info::t
                             '#f)))
                          (_%$%g121988122021%_
                           (lambda (_%$%g121989122017%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121989122017%_)))
                          (_%$%g121987122142%_
                           (lambda (_%$%g121989122025%_)
                             (if (gx#stx-pair? _%$%g121989122025%_)
                                 (let ((_%$%e121993122028%_
                                        (gx#syntax-e _%$%g121989122025%_)))
                                   (let ((_%$%hd121994122032%_
                                          (##car _%$%e121993122028%_))
                                         (_%$%tl121995122035%_
                                          (##cdr _%$%e121993122028%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%hd121994122032%_)
                                         (let ((_g159705_
                                                (gx#syntax-split-splice
                                                 _%$%hd121994122032%_
                                                 '0)))
                                           (begin
                                             (let ((_g159706_
                                                    (if (##values? _g159705_)
                                                        (##values-length
                                                         _g159705_)
                                                        1)))
                                               (if (not (##fx= _g159706_ 2))
                                                   (error "Context expects 2 values"
                                                          _g159706_)))
                                             (let ((_%$%target121996122038%_
                                                    (##values-ref _g159705_ 0))
                                                   (_%$%tl121998122041%_
                                                    (##values-ref
                                                     _g159705_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl121998122041%_)
                                                   (letrec ((_%$%loop121999122044%_
                                                             (lambda (_%$%hd121997122048%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%type122003122051%_
                              _%$%arg122004122052%_)
                       (if (gx#stx-pair? _%$%hd121997122048%_)
                           (let ((_%$%e122000122054%_
                                  (gx#syntax-e _%$%hd121997122048%_)))
                             (let ((_%$%lp-hd122001122058%_
                                    (##car _%$%e122000122054%_))
                                   (_%$%lp-tl122002122061%_
                                    (##cdr _%$%e122000122054%_)))
                               (if (gx#stx-pair? _%$%lp-hd122001122058%_)
                                   (let ((_%$%e122007122064%_
                                          (gx#syntax-e
                                           _%$%lp-hd122001122058%_)))
                                     (let ((_%$%hd122008122068%_
                                            (##car _%$%e122007122064%_))
                                           (_%$%tl122009122071%_
                                            (##cdr _%$%e122007122064%_)))
                                       (if (gx#stx-pair? _%$%tl122009122071%_)
                                           (let ((_%$%e122010122074%_
                                                  (gx#syntax-e
                                                   _%$%tl122009122071%_)))
                                             (let ((_%$%hd122011122078%_
                                                    (##car _%$%e122010122074%_))
                                                   (_%$%tl122012122081%_
                                                    (##cdr _%$%e122010122074%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl122012122081%_)
                                                   (let ((__tmp159708
                                                          (cons _%$%hd122011122078%_
                                                                _%$%type122003122051%_))
                                                         (__tmp159707
                                                          (cons _%$%hd122008122068%_
                                                                _%$%arg122004122052%_)))
                                                     (declare (not safe))
                                                     (_%$%loop121999122044%_
                                                      _%$%lp-tl122002122061%_
                                                      __tmp159708
                                                      __tmp159707))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g121988122021%_
                                                      _%$%g121989122025%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g121988122021%_
                                              _%$%g121989122025%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g121988122021%_
                                      _%$%g121989122025%_)))))
                           (let ((_%$%type122005122084%_
                                  (reverse _%$%type122003122051%_))
                                 (_%$%arg122006122086%_
                                  (reverse _%$%arg122004122052%_)))
                             (if (gx#stx-pair? _%$%tl121995122035%_)
                                 (let ((_%$%e122013122088%_
                                        (gx#syntax-e _%$%tl121995122035%_)))
                                   (let ((_%$%hd122014122092%_
                                          (##car _%$%e122013122088%_))
                                         (_%$%tl122015122095%_
                                          (##cdr _%$%e122013122088%_)))
                                     (if (gx#stx-null? _%$%tl122015122095%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'with-formal-bindings)
                                               (cons _%$%g121416121877%_
                                                     (cons '#t
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'begin-annotation)
                               (cons (cons (gx#datum->syntax '#f '@soft-return)
                                           (cons _%$%hd122014122092%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%type122005122084%_
                                                    _%$%arg122006122086%_)
                                                   (foldr (lambda (_%$%g122122122128%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g122123122131%_
                           _%$%g122124122133%_)
                    (cons (cons _%$%g122123122131%_
                                (cons _%$%g122122122128%_ '()))
                          _%$%g122124122133%_))
                  '()
                  _%$%type122005122084%_
                  _%$%arg122006122086%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g122125122136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g122126122139%_)
                        (cons _%$%g122125122136%_ _%$%g122126122139%_))
                      '()
                      _%$%g121414121874%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121988122021%_
                                            _%$%g121989122025%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121988122021%_
                                    _%$%g121989122025%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop121999122044%_
                                                        _%$%target121996122038%_
                                                        '()
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g121988122021%_
                                                      _%$%g121989122025%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121988122021%_
                                            _%$%g121989122025%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121988122021%_
                                    _%$%g121989122025%_)))))
                          (__tmp159709
                           (list _%premises121983%_
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                    _%stx121407%_
                                    _%$%g121415121876%_)))))
                     (declare (not safe))
                     (_%$%g121987122142%_ __tmp159709))))
                (_%__kont154371154372%_
                 (lambda (_%$%g121444121716%_ _%$%g121445121718%_)
                   (let* ((_%$%g121740121748%_
                           (lambda (_%$%g121741121744%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121741121744%_)))
                          (_%$%g121739121775%_
                           (lambda (_%$%g121741121752%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g121741121752%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'return-contract)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'let)
                         (cons '()
                               (foldr (lambda (_%$%g121766121769%_
                                               _%$%g121767121772%_)
                                        (cons _%$%g121766121769%_
                                              _%$%g121767121772%_))
                                      '()
                                      _%$%g121444121716%_)))
                   (cons _%$%g121445121718%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159710
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx121407%_
                              _%$%g121445121718%_))))
                     (declare (not safe))
                     (_%$%g121739121775%_ __tmp159710))))
                (_%__kont154375154376%_
                 (lambda (_%$%g121468121572%_
                          _%$%g121469121574%_
                          _%$%g121470121575%_)
                   (let* ((_%$%g121598121606%_
                           (lambda (_%$%g121599121602%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121599121602%_)))
                          (_%$%g121597121633%_
                           (lambda (_%$%g121599121610%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g121599121610%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g121470121575%_
                                                           (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons (gx#datum->syntax '#f 'return-contract)
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g121624121627%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g121625121630%_)
                        (cons _%$%g121624121627%_ _%$%g121625121630%_))
                      '()
                      _%$%g121468121572%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g121469121574%_ '())))
                               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159711
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx121407%_
                              _%$%g121469121574%_))))
                     (declare (not safe))
                     (_%$%g121597121633%_ __tmp159711)))))
            (let* ((_%__match154505154506%_
                    (lambda (_%$%e121471121504%_
                             _%$%hd121472121508%_
                             _%$%tl121473121511%_
                             _%$%e121474121514%_
                             _%$%hd121475121518%_
                             _%$%tl121476121521%_
                             _%$%e121477121524%_
                             _%$%hd121478121528%_
                             _%$%tl121479121531%_
                             _%$%e121480121534%_
                             _%$%hd121481121538%_
                             _%$%tl121482121541%_
                             _%__splice154377154378%_
                             _%$%target121483121544%_
                             _%$%tl121485121547%_)
                      (letrec ((_%$%loop121486121550%_
                                (lambda (_%$%hd121484121554%_
                                         _%$%body121490121557%_)
                                  (if (gx#stx-pair? _%$%hd121484121554%_)
                                      (let ((_%$%e121487121559%_
                                             (gx#syntax-e
                                              _%$%hd121484121554%_)))
                                        (let ((_%$%lp-tl121489121566%_
                                               (##cdr _%$%e121487121559%_))
                                              (_%$%lp-hd121488121563%_
                                               (##car _%$%e121487121559%_)))
                                          (let ((__tmp159712
                                                 (cons _%$%lp-hd121488121563%_
                                                       _%$%body121490121557%_)))
                                            (declare (not safe))
                                            (_%$%loop121486121550%_
                                             _%$%lp-tl121489121566%_
                                             __tmp159712))))
                                      (let ((_%$%body121491121569%_
                                             (reverse _%$%body121490121557%_)))
                                        (_%__kont154375154376%_
                                         _%$%body121491121569%_
                                         _%$%hd121481121538%_
                                         _%$%hd121478121528%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121486121550%_
                           _%$%target121483121544%_
                           '())))))
                   (_%__match154489154490%_
                    (lambda (_%$%e121471121504%_
                             _%$%hd121472121508%_
                             _%$%tl121473121511%_
                             _%$%e121474121514%_
                             _%$%hd121475121518%_
                             _%$%tl121476121521%_
                             _%$%e121477121524%_
                             _%$%hd121478121528%_
                             _%$%tl121479121531%_)
                      (if (gx#stx-pair? _%$%tl121479121531%_)
                          (let ((_%$%e121480121534%_
                                 (gx#syntax-e _%$%tl121479121531%_)))
                            (let ((_%$%tl121482121541%_
                                   (##cdr _%$%e121480121534%_))
                                  (_%$%hd121481121538%_
                                   (##car _%$%e121480121534%_)))
                              (if (gx#stx-null? _%$%tl121482121541%_)
                                  (if (gx#stx-pair/null? _%$%tl121476121521%_)
                                      (let ((_%__splice154377154378%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl121476121521%_
                                              '0)))
                                        (let ((_%$%tl121485121547%_
                                               (##vector-ref
                                                _%__splice154377154378%_
                                                '1))
                                              (_%$%target121483121544%_
                                               (##vector-ref
                                                _%__splice154377154378%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl121485121547%_)
                                              (_%__match154505154506%_
                                               _%$%e121471121504%_
                                               _%$%hd121472121508%_
                                               _%$%tl121473121511%_
                                               _%$%e121474121514%_
                                               _%$%hd121475121518%_
                                               _%$%tl121476121521%_
                                               _%$%e121477121524%_
                                               _%$%hd121478121528%_
                                               _%$%tl121479121531%_
                                               _%$%e121480121534%_
                                               _%$%hd121481121538%_
                                               _%$%tl121482121541%_
                                               _%__splice154377154378%_
                                               _%$%target121483121544%_
                                               _%$%tl121485121547%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g121412121497%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g121412121497%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g121412121497%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g121412121497%_)))))
                   (_%__match154471154472%_
                    (lambda (_%$%e121446121644%_
                             _%$%hd121447121648%_
                             _%$%tl121448121651%_
                             _%$%e121449121654%_
                             _%$%hd121450121658%_
                             _%$%tl121451121661%_
                             _%$%e121452121664%_
                             _%$%hd121453121668%_
                             _%$%tl121454121671%_
                             _%$%e121455121674%_
                             _%$%e121456121678%_
                             _%$%hd121457121682%_
                             _%$%tl121458121685%_
                             _%__splice154373154374%_
                             _%$%target121459121688%_
                             _%$%tl121461121691%_)
                      (letrec ((_%$%loop121462121694%_
                                (lambda (_%$%hd121460121698%_
                                         _%$%body121466121701%_)
                                  (if (gx#stx-pair? _%$%hd121460121698%_)
                                      (let ((_%$%e121463121703%_
                                             (gx#syntax-e
                                              _%$%hd121460121698%_)))
                                        (let ((_%$%lp-tl121465121710%_
                                               (##cdr _%$%e121463121703%_))
                                              (_%$%lp-hd121464121707%_
                                               (##car _%$%e121463121703%_)))
                                          (let ((__tmp159713
                                                 (cons _%$%lp-hd121464121707%_
                                                       _%$%body121466121701%_)))
                                            (declare (not safe))
                                            (_%$%loop121462121694%_
                                             _%$%lp-tl121465121710%_
                                             __tmp159713))))
                                      (let ((_%$%body121467121713%_
                                             (reverse _%$%body121466121701%_)))
                                        (_%__kont154371154372%_
                                         _%$%body121467121713%_
                                         _%$%hd121457121682%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121462121694%_
                           _%$%target121459121688%_
                           '())))))
                   (_%__match154449154450%_
                    (lambda (_%$%e121446121644%_
                             _%$%hd121447121648%_
                             _%$%tl121448121651%_
                             _%$%e121449121654%_
                             _%$%hd121450121658%_
                             _%$%tl121451121661%_
                             _%$%e121452121664%_
                             _%$%hd121453121668%_
                             _%$%tl121454121671%_)
                      (if (gx#stx-datum? _%$%hd121453121668%_)
                          (let ((_%$%e121455121674%_
                                 (gx#stx-e _%$%hd121453121668%_)))
                            (if (equal? _%$%e121455121674%_ '#f)
                                (if (gx#stx-pair? _%$%tl121454121671%_)
                                    (let ((_%$%e121456121678%_
                                           (gx#syntax-e _%$%tl121454121671%_)))
                                      (let ((_%$%tl121458121685%_
                                             (##cdr _%$%e121456121678%_))
                                            (_%$%hd121457121682%_
                                             (##car _%$%e121456121678%_)))
                                        (if (gx#stx-null? _%$%tl121458121685%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%tl121451121661%_)
                                                (let ((_%__splice154373154374%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl121451121661%_
                                                        '0)))
                                                  (let ((_%$%tl121461121691%_
                                                         (##vector-ref
                                                          _%__splice154373154374%_
                                                          '1))
                                                        (_%$%target121459121688%_
                                                         (##vector-ref
                                                          _%__splice154373154374%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl121461121691%_)
                                                        (_%__match154471154472%_
                                                         _%$%e121446121644%_
                                                         _%$%hd121447121648%_
                                                         _%$%tl121448121651%_
                                                         _%$%e121449121654%_
                                                         _%$%hd121450121658%_
                                                         _%$%tl121451121661%_
                                                         _%$%e121452121664%_
                                                         _%$%hd121453121668%_
                                                         _%$%tl121454121671%_
                                                         _%$%e121455121674%_
                                                         _%$%e121456121678%_
                                                         _%$%hd121457121682%_
                                                         _%$%tl121458121685%_
                                                         _%__splice154373154374%_
                                                         _%$%target121459121688%_
                                                         _%$%tl121461121691%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g121412121497%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g121412121497%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g121412121497%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g121412121497%_)))
                                (_%__match154489154490%_
                                 _%$%e121446121644%_
                                 _%$%hd121447121648%_
                                 _%$%tl121448121651%_
                                 _%$%e121449121654%_
                                 _%$%hd121450121658%_
                                 _%$%tl121451121661%_
                                 _%$%e121452121664%_
                                 _%$%hd121453121668%_
                                 _%$%tl121454121671%_)))
                          (_%__match154489154490%_
                           _%$%e121446121644%_
                           _%$%hd121447121648%_
                           _%$%tl121448121651%_
                           _%$%e121449121654%_
                           _%$%hd121450121658%_
                           _%$%tl121451121661%_
                           _%$%e121452121664%_
                           _%$%hd121453121668%_
                           _%$%tl121454121671%_))))
                   (_%__match154431154432%_
                    (lambda (_%$%e121417121786%_
                             _%$%hd121418121790%_
                             _%$%tl121419121793%_
                             _%$%e121420121796%_
                             _%$%hd121421121800%_
                             _%$%tl121422121803%_
                             _%$%e121423121806%_
                             _%$%hd121424121810%_
                             _%$%tl121425121813%_
                             _%$%e121426121816%_
                             _%$%hd121427121820%_
                             _%$%tl121428121823%_
                             _%$%e121429121826%_
                             _%$%hd121430121830%_
                             _%$%tl121431121833%_
                             _%$%e121432121836%_
                             _%$%hd121433121840%_
                             _%$%tl121434121843%_
                             _%__splice154369154370%_
                             _%$%target121435121846%_
                             _%$%tl121437121849%_)
                      (letrec ((_%$%loop121438121852%_
                                (lambda (_%$%hd121436121856%_
                                         _%$%body121442121859%_)
                                  (if (gx#stx-pair? _%$%hd121436121856%_)
                                      (let ((_%$%e121439121861%_
                                             (gx#syntax-e
                                              _%$%hd121436121856%_)))
                                        (let ((_%$%lp-tl121441121868%_
                                               (##cdr _%$%e121439121861%_))
                                              (_%$%lp-hd121440121865%_
                                               (##car _%$%e121439121861%_)))
                                          (let ((__tmp159714
                                                 (cons _%$%lp-hd121440121865%_
                                                       _%$%body121442121859%_)))
                                            (declare (not safe))
                                            (_%$%loop121438121852%_
                                             _%$%lp-tl121441121868%_
                                             __tmp159714))))
                                      (let ((_%$%body121443121871%_
                                             (reverse _%$%body121442121859%_)))
                                        (_%__kont154367154368%_
                                         _%$%body121443121871%_
                                         _%$%hd121433121840%_
                                         _%$%hd121424121810%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121438121852%_
                           _%$%target121435121846%_
                           '()))))))
              (if (gx#stx-pair? _%__stx154364154366%_)
                  (let ((_%$%e121417121786%_
                         (gx#syntax-e _%__stx154364154366%_)))
                    (let ((_%$%tl121419121793%_ (##cdr _%$%e121417121786%_))
                          (_%$%hd121418121790%_ (##car _%$%e121417121786%_)))
                      (if (gx#stx-pair? _%$%tl121419121793%_)
                          (let ((_%$%e121420121796%_
                                 (gx#syntax-e _%$%tl121419121793%_)))
                            (let ((_%$%tl121422121803%_
                                   (##cdr _%$%e121420121796%_))
                                  (_%$%hd121421121800%_
                                   (##car _%$%e121420121796%_)))
                              (if (gx#stx-pair? _%$%hd121421121800%_)
                                  (let ((_%$%e121423121806%_
                                         (gx#syntax-e _%$%hd121421121800%_)))
                                    (let ((_%$%tl121425121813%_
                                           (##cdr _%$%e121423121806%_))
                                          (_%$%hd121424121810%_
                                           (##car _%$%e121423121806%_)))
                                      (if (gx#stx-pair? _%$%tl121425121813%_)
                                          (let ((_%$%e121426121816%_
                                                 (gx#syntax-e
                                                  _%$%tl121425121813%_)))
                                            (let ((_%$%tl121428121823%_
                                                   (##cdr _%$%e121426121816%_))
                                                  (_%$%hd121427121820%_
                                                   (##car _%$%e121426121816%_)))
                                              (if (gx#stx-pair?
                                                   _%$%hd121427121820%_)
                                                  (let ((_%$%e121429121826%_
                                                         (gx#syntax-e
                                                          _%$%hd121427121820%_)))
                                                    (let ((_%$%tl121431121833%_
                                                           (##cdr _%$%e121429121826%_))
                                                          (_%$%hd121430121830%_
                                                           (##car _%$%e121429121826%_)))
                                                      (if (gx#identifier?
                                                           _%$%hd121430121830%_)
                                                          (if (gx#free-identifier=?
                                                               |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159715_|
                                                               _%$%hd121430121830%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%tl121431121833%_)
                          (let ((_%$%e121432121836%_
                                 (gx#syntax-e _%$%tl121431121833%_)))
                            (let ((_%$%tl121434121843%_
                                   (##cdr _%$%e121432121836%_))
                                  (_%$%hd121433121840%_
                                   (##car _%$%e121432121836%_)))
                              (if (gx#stx-null? _%$%tl121434121843%_)
                                  (if (gx#stx-null? _%$%tl121428121823%_)
                                      (if (gx#stx-pair/null?
                                           _%$%tl121422121803%_)
                                          (let ((_%__splice154369154370%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%tl121422121803%_
                                                  '0)))
                                            (let ((_%$%tl121437121849%_
                                                   (##vector-ref
                                                    _%__splice154369154370%_
                                                    '1))
                                                  (_%$%target121435121846%_
                                                   (##vector-ref
                                                    _%__splice154369154370%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl121437121849%_)
                                                  (_%__match154431154432%_
                                                   _%$%e121417121786%_
                                                   _%$%hd121418121790%_
                                                   _%$%tl121419121793%_
                                                   _%$%e121420121796%_
                                                   _%$%hd121421121800%_
                                                   _%$%tl121422121803%_
                                                   _%$%e121423121806%_
                                                   _%$%hd121424121810%_
                                                   _%$%tl121425121813%_
                                                   _%$%e121426121816%_
                                                   _%$%hd121427121820%_
                                                   _%$%tl121428121823%_
                                                   _%$%e121429121826%_
                                                   _%$%hd121430121830%_
                                                   _%$%tl121431121833%_
                                                   _%$%e121432121836%_
                                                   _%$%hd121433121840%_
                                                   _%$%tl121434121843%_
                                                   _%__splice154369154370%_
                                                   _%$%target121435121846%_
                                                   _%$%tl121437121849%_)
                                                  (_%__match154449154450%_
                                                   _%$%e121417121786%_
                                                   _%$%hd121418121790%_
                                                   _%$%tl121419121793%_
                                                   _%$%e121420121796%_
                                                   _%$%hd121421121800%_
                                                   _%$%tl121422121803%_
                                                   _%$%e121423121806%_
                                                   _%$%hd121424121810%_
                                                   _%$%tl121425121813%_))))
                                          (_%__match154449154450%_
                                           _%$%e121417121786%_
                                           _%$%hd121418121790%_
                                           _%$%tl121419121793%_
                                           _%$%e121420121796%_
                                           _%$%hd121421121800%_
                                           _%$%tl121422121803%_
                                           _%$%e121423121806%_
                                           _%$%hd121424121810%_
                                           _%$%tl121425121813%_))
                                      (_%__match154449154450%_
                                       _%$%e121417121786%_
                                       _%$%hd121418121790%_
                                       _%$%tl121419121793%_
                                       _%$%e121420121796%_
                                       _%$%hd121421121800%_
                                       _%$%tl121422121803%_
                                       _%$%e121423121806%_
                                       _%$%hd121424121810%_
                                       _%$%tl121425121813%_))
                                  (_%__match154449154450%_
                                   _%$%e121417121786%_
                                   _%$%hd121418121790%_
                                   _%$%tl121419121793%_
                                   _%$%e121420121796%_
                                   _%$%hd121421121800%_
                                   _%$%tl121422121803%_
                                   _%$%e121423121806%_
                                   _%$%hd121424121810%_
                                   _%$%tl121425121813%_))))
                          (_%__match154449154450%_
                           _%$%e121417121786%_
                           _%$%hd121418121790%_
                           _%$%tl121419121793%_
                           _%$%e121420121796%_
                           _%$%hd121421121800%_
                           _%$%tl121422121803%_
                           _%$%e121423121806%_
                           _%$%hd121424121810%_
                           _%$%tl121425121813%_))
                      (_%__match154449154450%_
                       _%$%e121417121786%_
                       _%$%hd121418121790%_
                       _%$%tl121419121793%_
                       _%$%e121420121796%_
                       _%$%hd121421121800%_
                       _%$%tl121422121803%_
                       _%$%e121423121806%_
                       _%$%hd121424121810%_
                       _%$%tl121425121813%_))
                  (_%__match154449154450%_
                   _%$%e121417121786%_
                   _%$%hd121418121790%_
                   _%$%tl121419121793%_
                   _%$%e121420121796%_
                   _%$%hd121421121800%_
                   _%$%tl121422121803%_
                   _%$%e121423121806%_
                   _%$%hd121424121810%_
                   _%$%tl121425121813%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match154449154450%_
                                                   _%$%e121417121786%_
                                                   _%$%hd121418121790%_
                                                   _%$%tl121419121793%_
                                                   _%$%e121420121796%_
                                                   _%$%hd121421121800%_
                                                   _%$%tl121422121803%_
                                                   _%$%e121423121806%_
                                                   _%$%hd121424121810%_
                                                   _%$%tl121425121813%_))))
                                          (_%__match154449154450%_
                                           _%$%e121417121786%_
                                           _%$%hd121418121790%_
                                           _%$%tl121419121793%_
                                           _%$%e121420121796%_
                                           _%$%hd121421121800%_
                                           _%$%tl121422121803%_
                                           _%$%e121423121806%_
                                           _%$%hd121424121810%_
                                           _%$%tl121425121813%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g121412121497%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g121412121497%_)))))
                  (let () (declare (not safe)) (_%$%g121412121497%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|
      (lambda (_%stx121263%_)
        (let* ((_%$%g121266121284%_
                (lambda (_%$%g121267121280%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g121267121280%_)))
               (_%$%g121265121403%_
                (lambda (_%$%g121267121288%_)
                  (if (gx#stx-pair? _%$%g121267121288%_)
                      (let ((_%$%e121270121291%_
                             (gx#syntax-e _%$%g121267121288%_)))
                        (let ((_%$%hd121271121295%_
                               (##car _%$%e121270121291%_))
                              (_%$%tl121272121298%_
                               (##cdr _%$%e121270121291%_)))
                          (if (gx#stx-pair? _%$%tl121272121298%_)
                              (let ((_%$%e121273121301%_
                                     (gx#syntax-e _%$%tl121272121298%_)))
                                (let ((_%$%hd121274121305%_
                                       (##car _%$%e121273121301%_))
                                      (_%$%tl121275121308%_
                                       (##cdr _%$%e121273121301%_)))
                                  (if (gx#stx-pair? _%$%tl121275121308%_)
                                      (let ((_%$%e121276121311%_
                                             (gx#syntax-e
                                              _%$%tl121275121308%_)))
                                        (let ((_%$%hd121277121315%_
                                               (##car _%$%e121276121311%_))
                                              (_%$%tl121278121318%_
                                               (##cdr _%$%e121276121311%_)))
                                          (if (gx#stx-null?
                                               _%$%tl121278121318%_)
                                              (let* ((_%$%g121339121354%_
                                                      (lambda (_%$%g121340121350%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g121340121350%_)))
                                                     (_%$%g121338121399%_
                                                      (lambda (_%$%g121340121358%_)
                                                        (if (gx#stx-pair?
                                                             _%$%g121340121358%_)
                                                            (let ((_%$%e121343121361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%g121340121358%_)))
                      (let ((_%$%hd121344121365%_ (##car _%$%e121343121361%_))
                            (_%$%tl121345121368%_ (##cdr _%$%e121343121361%_)))
                        (if (gx#stx-pair? _%$%tl121345121368%_)
                            (let ((_%$%e121346121371%_
                                   (gx#syntax-e _%$%tl121345121368%_)))
                              (let ((_%$%hd121347121375%_
                                     (##car _%$%e121346121371%_))
                                    (_%$%tl121348121378%_
                                     (##cdr _%$%e121346121371%_)))
                                (if (gx#stx-null? _%$%tl121348121378%_)
                                    (cons (gx#datum->syntax '#f 'using)
                                          (cons _%$%hd121344121365%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'with-template-inputs)
                                                            (cons _%$%hd121347121375%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd121277121315%_ '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g121339121354%_
                                       _%$%g121340121358%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g121339121354%_ _%$%g121340121358%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g121339121354%_ _%$%g121340121358%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp159716
                                                      (list (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                                               _%stx121263%_
                                                               _%$%hd121274121305%_
                                                               '#t
                                                               'dispatch))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#template-input-relations|
                                                               _%$%hd121274121305%_)))))
                                                (declare (not safe))
                                                (_%$%g121338121399%_
                                                 __tmp159716))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g121266121284%_
                                                 _%$%g121267121288%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g121266121284%_
                                         _%$%g121267121288%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g121266121284%_ _%$%g121267121288%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g121266121284%_ _%$%g121267121288%_))))))
          (declare (not safe))
          (_%$%g121265121403%_ _%stx121263%_))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|
      (lambda (_%stx120760%_)
        (let* ((_%__stx154508154510%_ _%stx120760%_)
               (_%$%g120765120829%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx154508154510%_))))
          (let ((_%__kont154511154512%_
                 (lambda (_%$%g120767121166%_ _%$%g120768121168%_)
                   (let* ((_%$%g121187121202%_
                           (lambda (_%$%g121188121198%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121188121198%_)))
                          (_%$%g121186121255%_
                           (lambda (_%$%g121188121206%_)
                             (if (gx#stx-pair? _%$%g121188121206%_)
                                 (let ((_%$%e121191121209%_
                                        (gx#syntax-e _%$%g121188121206%_)))
                                   (let ((_%$%hd121192121213%_
                                          (##car _%$%e121191121209%_))
                                         (_%$%tl121193121216%_
                                          (##cdr _%$%e121191121209%_)))
                                     (if (gx#stx-pair? _%$%tl121193121216%_)
                                         (let ((_%$%e121194121219%_
                                                (gx#syntax-e
                                                 _%$%tl121193121216%_)))
                                           (let ((_%$%hd121195121223%_
                                                  (##car _%$%e121194121219%_))
                                                 (_%$%tl121196121226%_
                                                  (##cdr _%$%e121194121219%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl121196121226%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd121192121213%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-formal-bindings)
                                 (cons _%$%g120768121168%_
                                       (cons 'quantified:
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          'assume-template-inputs)
                                                         (cons _%$%hd121195121223%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'let)
                                   (cons '()
                                         (foldr (lambda (_%$%g121246121249%_
                                                         _%$%g121247121252%_)
                                                  (cons _%$%g121246121249%_
                                                        _%$%g121247121252%_))
                                                '()
                                                _%$%g120767121166%_)))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g121187121202%_
                                                    _%$%g121188121206%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121187121202%_
                                            _%$%g121188121206%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121187121202%_
                                    _%$%g121188121206%_)))))
                          (__tmp159717
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx120760%_
                                    _%$%g120768121168%_
                                    '#f
                                    'unchecked))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g120768121168%_)))))
                     (declare (not safe))
                     (_%$%g121186121255%_ __tmp159717))))
                (_%__kont154515154516%_
                 (lambda (_%$%g120787121008%_ _%$%g120788121010%_)
                   (let* ((_%$%g121029121044%_
                           (lambda (_%$%g121030121040%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121030121040%_)))
                          (_%$%g121028121097%_
                           (lambda (_%$%g121030121048%_)
                             (if (gx#stx-pair? _%$%g121030121048%_)
                                 (let ((_%$%e121033121051%_
                                        (gx#syntax-e _%$%g121030121048%_)))
                                   (let ((_%$%hd121034121055%_
                                          (##car _%$%e121033121051%_))
                                         (_%$%tl121035121058%_
                                          (##cdr _%$%e121033121051%_)))
                                     (if (gx#stx-pair? _%$%tl121035121058%_)
                                         (let ((_%$%e121036121061%_
                                                (gx#syntax-e
                                                 _%$%tl121035121058%_)))
                                           (let ((_%$%hd121037121065%_
                                                  (##car _%$%e121036121061%_))
                                                 (_%$%tl121038121068%_
                                                  (##cdr _%$%e121036121061%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl121038121068%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd121034121055%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-template-inputs)
                                 (cons _%$%hd121037121065%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'with-formal-bindings)
                                                   (cons _%$%g120788121010%_
                                                         (cons 'quantified:
                                                               (foldr (lambda (_%$%g121088121091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%$%g121089121094%_)
                                (cons _%$%g121088121091%_ _%$%g121089121094%_))
                              '()
                              _%$%g120787121008%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g121029121044%_
                                                    _%$%g121030121048%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121029121044%_
                                            _%$%g121030121048%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121029121044%_
                                    _%$%g121030121048%_)))))
                          (__tmp159718
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx120760%_
                                    _%$%g120788121010%_
                                    '#t
                                    '#t))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g120788121010%_)))))
                     (declare (not safe))
                     (_%$%g121028121097%_ __tmp159718))))
                (_%__kont154519154520%_
                 (lambda (_%$%g120807120884%_ _%$%g120808120886%_)
                   (let* ((_%$%g120904120912%_
                           (lambda (_%$%g120905120908%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g120905120908%_)))
                          (_%$%g120903120939%_
                           (lambda (_%$%g120905120916%_)
                             (cons (gx#datum->syntax '#f 'using)
                                   (cons _%$%g120905120916%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g120808120886%_
                                                           (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g120930120933%_
                                         _%$%g120931120936%_)
                                  (cons _%$%g120930120933%_
                                        _%$%g120931120936%_))
                                '()
                                _%$%g120807120884%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159719
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                              _%stx120760%_
                              _%$%g120808120886%_
                              '#t))))
                     (declare (not safe))
                     (_%$%g120903120939%_ __tmp159719)))))
            (let* ((_%__match154603154604%_
                    (lambda (_%$%e120809120836%_
                             _%$%hd120810120840%_
                             _%$%tl120811120843%_
                             _%$%e120812120846%_
                             _%$%hd120813120850%_
                             _%$%tl120814120853%_
                             _%__splice154521154522%_
                             _%$%target120815120856%_
                             _%$%tl120817120859%_)
                      (letrec ((_%$%loop120818120862%_
                                (lambda (_%$%hd120816120866%_
                                         _%$%body120822120869%_)
                                  (if (gx#stx-pair? _%$%hd120816120866%_)
                                      (let ((_%$%e120819120871%_
                                             (gx#syntax-e
                                              _%$%hd120816120866%_)))
                                        (let ((_%$%lp-tl120821120878%_
                                               (##cdr _%$%e120819120871%_))
                                              (_%$%lp-hd120820120875%_
                                               (##car _%$%e120819120871%_)))
                                          (let ((__tmp159720
                                                 (cons _%$%lp-hd120820120875%_
                                                       _%$%body120822120869%_)))
                                            (declare (not safe))
                                            (_%$%loop120818120862%_
                                             _%$%lp-tl120821120878%_
                                             __tmp159720))))
                                      (let ((_%$%body120823120881%_
                                             (reverse _%$%body120822120869%_)))
                                        (_%__kont154519154520%_
                                         _%$%body120823120881%_
                                         _%$%hd120813120850%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop120818120862%_
                           _%$%target120815120856%_
                           '())))))
                   (_%__match154595154596%_
                    (lambda (_%$%e120809120836%_
                             _%$%hd120810120840%_
                             _%$%tl120811120843%_
                             _%$%e120812120846%_
                             _%$%hd120813120850%_
                             _%$%tl120814120853%_)
                      (if (gx#stx-pair/null? _%$%tl120814120853%_)
                          (let ((_%__splice154521154522%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl120814120853%_
                                  '0)))
                            (let ((_%$%tl120817120859%_
                                   (##vector-ref _%__splice154521154522%_ '1))
                                  (_%$%target120815120856%_
                                   (##vector-ref _%__splice154521154522%_ '0)))
                              (if (gx#stx-null? _%$%tl120817120859%_)
                                  (_%__match154603154604%_
                                   _%$%e120809120836%_
                                   _%$%hd120810120840%_
                                   _%$%tl120811120843%_
                                   _%$%e120812120846%_
                                   _%$%hd120813120850%_
                                   _%$%tl120814120853%_
                                   _%__splice154521154522%_
                                   _%$%target120815120856%_
                                   _%$%tl120817120859%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g120765120829%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g120765120829%_)))))
                   (_%__match154583154584%_
                    (lambda (_%$%e120789120950%_
                             _%$%hd120790120954%_
                             _%$%tl120791120957%_
                             _%$%e120792120960%_
                             _%$%hd120793120964%_
                             _%$%tl120794120967%_
                             _%$%e120795120970%_
                             _%$%hd120796120974%_
                             _%$%tl120797120977%_
                             _%__splice154517154518%_
                             _%$%target120798120980%_
                             _%$%tl120800120983%_)
                      (letrec ((_%$%loop120801120986%_
                                (lambda (_%$%hd120799120990%_
                                         _%$%body120805120993%_)
                                  (if (gx#stx-pair? _%$%hd120799120990%_)
                                      (let ((_%$%e120802120995%_
                                             (gx#syntax-e
                                              _%$%hd120799120990%_)))
                                        (let ((_%$%lp-tl120804121002%_
                                               (##cdr _%$%e120802120995%_))
                                              (_%$%lp-hd120803120999%_
                                               (##car _%$%e120802120995%_)))
                                          (let ((__tmp159721
                                                 (cons _%$%lp-hd120803120999%_
                                                       _%$%body120805120993%_)))
                                            (declare (not safe))
                                            (_%$%loop120801120986%_
                                             _%$%lp-tl120804121002%_
                                             __tmp159721))))
                                      (let ((_%$%body120806121005%_
                                             (reverse _%$%body120805120993%_)))
                                        (_%__kont154515154516%_
                                         _%$%body120806121005%_
                                         _%$%hd120796120974%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop120801120986%_
                           _%$%target120798120980%_
                           '())))))
                   (_%__match154567154568%_
                    (lambda (_%$%e120789120950%_
                             _%$%hd120790120954%_
                             _%$%tl120791120957%_
                             _%$%e120792120960%_
                             _%$%hd120793120964%_
                             _%$%tl120794120967%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159722_|
                           _%$%hd120793120964%_)
                          (if (gx#stx-pair? _%$%tl120794120967%_)
                              (let ((_%$%e120795120970%_
                                     (gx#syntax-e _%$%tl120794120967%_)))
                                (let ((_%$%tl120797120977%_
                                       (##cdr _%$%e120795120970%_))
                                      (_%$%hd120796120974%_
                                       (##car _%$%e120795120970%_)))
                                  (if (gx#stx-pair/null? _%$%tl120797120977%_)
                                      (let ((_%__splice154517154518%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl120797120977%_
                                              '0)))
                                        (let ((_%$%tl120800120983%_
                                               (##vector-ref
                                                _%__splice154517154518%_
                                                '1))
                                              (_%$%target120798120980%_
                                               (##vector-ref
                                                _%__splice154517154518%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl120800120983%_)
                                              (_%__match154583154584%_
                                               _%$%e120789120950%_
                                               _%$%hd120790120954%_
                                               _%$%tl120791120957%_
                                               _%$%e120792120960%_
                                               _%$%hd120793120964%_
                                               _%$%tl120794120967%_
                                               _%$%e120795120970%_
                                               _%$%hd120796120974%_
                                               _%$%tl120797120977%_
                                               _%__splice154517154518%_
                                               _%$%target120798120980%_
                                               _%$%tl120800120983%_)
                                              (_%__match154595154596%_
                                               _%$%e120789120950%_
                                               _%$%hd120790120954%_
                                               _%$%tl120791120957%_
                                               _%$%e120792120960%_
                                               _%$%hd120793120964%_
                                               _%$%tl120794120967%_))))
                                      (_%__match154595154596%_
                                       _%$%e120789120950%_
                                       _%$%hd120790120954%_
                                       _%$%tl120791120957%_
                                       _%$%e120792120960%_
                                       _%$%hd120793120964%_
                                       _%$%tl120794120967%_))))
                              (_%__match154595154596%_
                               _%$%e120789120950%_
                               _%$%hd120790120954%_
                               _%$%tl120791120957%_
                               _%$%e120792120960%_
                               _%$%hd120793120964%_
                               _%$%tl120794120967%_))
                          (_%__match154595154596%_
                           _%$%e120789120950%_
                           _%$%hd120790120954%_
                           _%$%tl120791120957%_
                           _%$%e120792120960%_
                           _%$%hd120793120964%_
                           _%$%tl120794120967%_))))
                   (_%__match154553154554%_
                    (lambda (_%$%e120769121108%_
                             _%$%hd120770121112%_
                             _%$%tl120771121115%_
                             _%$%e120772121118%_
                             _%$%hd120773121122%_
                             _%$%tl120774121125%_
                             _%$%e120775121128%_
                             _%$%hd120776121132%_
                             _%$%tl120777121135%_
                             _%__splice154513154514%_
                             _%$%target120778121138%_
                             _%$%tl120780121141%_)
                      (letrec ((_%$%loop120781121144%_
                                (lambda (_%$%hd120779121148%_
                                         _%$%body120785121151%_)
                                  (if (gx#stx-pair? _%$%hd120779121148%_)
                                      (let ((_%$%e120782121153%_
                                             (gx#syntax-e
                                              _%$%hd120779121148%_)))
                                        (let ((_%$%lp-tl120784121160%_
                                               (##cdr _%$%e120782121153%_))
                                              (_%$%lp-hd120783121157%_
                                               (##car _%$%e120782121153%_)))
                                          (let ((__tmp159723
                                                 (cons _%$%lp-hd120783121157%_
                                                       _%$%body120785121151%_)))
                                            (declare (not safe))
                                            (_%$%loop120781121144%_
                                             _%$%lp-tl120784121160%_
                                             __tmp159723))))
                                      (let ((_%$%body120786121163%_
                                             (reverse _%$%body120785121151%_)))
                                        (_%__kont154511154512%_
                                         _%$%body120786121163%_
                                         _%$%hd120776121132%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop120781121144%_
                           _%$%target120778121138%_
                           '()))))))
              (if (gx#stx-pair? _%__stx154508154510%_)
                  (let ((_%$%e120769121108%_
                         (gx#syntax-e _%__stx154508154510%_)))
                    (let ((_%$%tl120771121115%_ (##cdr _%$%e120769121108%_))
                          (_%$%hd120770121112%_ (##car _%$%e120769121108%_)))
                      (if (gx#stx-pair? _%$%tl120771121115%_)
                          (let ((_%$%e120772121118%_
                                 (gx#syntax-e _%$%tl120771121115%_)))
                            (let ((_%$%tl120774121125%_
                                   (##cdr _%$%e120772121118%_))
                                  (_%$%hd120773121122%_
                                   (##car _%$%e120772121118%_)))
                              (if (gx#identifier? _%$%hd120773121122%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159724_|
                                       _%$%hd120773121122%_)
                                      (if (gx#stx-pair? _%$%tl120774121125%_)
                                          (let ((_%$%e120775121128%_
                                                 (gx#syntax-e
                                                  _%$%tl120774121125%_)))
                                            (let ((_%$%tl120777121135%_
                                                   (##cdr _%$%e120775121128%_))
                                                  (_%$%hd120776121132%_
                                                   (##car _%$%e120775121128%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl120777121135%_)
                                                  (let ((_%__splice154513154514%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl120777121135%_
                                                          '0)))
                                                    (let ((_%$%tl120780121141%_
                                                           (##vector-ref
                                                            _%__splice154513154514%_
                                                            '1))
                                                          (_%$%target120778121138%_
                                                           (##vector-ref
                                                            _%__splice154513154514%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl120780121141%_)
                                                          (_%__match154553154554%_
                                                           _%$%e120769121108%_
                                                           _%$%hd120770121112%_
                                                           _%$%tl120771121115%_
                                                           _%$%e120772121118%_
                                                           _%$%hd120773121122%_
                                                           _%$%tl120774121125%_
                                                           _%$%e120775121128%_
                                                           _%$%hd120776121132%_
                                                           _%$%tl120777121135%_
                                                           _%__splice154513154514%_
                                                           _%$%target120778121138%_
                                                           _%$%tl120780121141%_)
                                                          (_%__match154595154596%_
                                                           _%$%e120769121108%_
                                                           _%$%hd120770121112%_
                                                           _%$%tl120771121115%_
                                                           _%$%e120772121118%_
                                                           _%$%hd120773121122%_
                                                           _%$%tl120774121125%_))))
                                                  (_%__match154595154596%_
                                                   _%$%e120769121108%_
                                                   _%$%hd120770121112%_
                                                   _%$%tl120771121115%_
                                                   _%$%e120772121118%_
                                                   _%$%hd120773121122%_
                                                   _%$%tl120774121125%_))))
                                          (_%__match154595154596%_
                                           _%$%e120769121108%_
                                           _%$%hd120770121112%_
                                           _%$%tl120771121115%_
                                           _%$%e120772121118%_
                                           _%$%hd120773121122%_
                                           _%$%tl120774121125%_))
                                      (_%__match154567154568%_
                                       _%$%e120769121108%_
                                       _%$%hd120770121112%_
                                       _%$%tl120771121115%_
                                       _%$%e120772121118%_
                                       _%$%hd120773121122%_
                                       _%$%tl120774121125%_))
                                  (_%__match154595154596%_
                                   _%$%e120769121108%_
                                   _%$%hd120770121112%_
                                   _%$%tl120771121115%_
                                   _%$%e120772121118%_
                                   _%$%hd120773121122%_
                                   _%$%tl120774121125%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g120765120829%_)))))
                  (let () (declare (not safe)) (_%$%g120765120829%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|
      (lambda (_%stx120614%_)
        (let* ((_%$%g120617120641%_
                (lambda (_%$%g120618120637%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g120618120637%_)))
               (_%$%g120616120756%_
                (lambda (_%$%g120618120645%_)
                  (if (gx#stx-pair? _%$%g120618120645%_)
                      (let ((_%$%e120621120648%_
                             (gx#syntax-e _%$%g120618120645%_)))
                        (let ((_%$%hd120622120652%_
                               (##car _%$%e120621120648%_))
                              (_%$%tl120623120655%_
                               (##cdr _%$%e120621120648%_)))
                          (if (gx#stx-pair? _%$%tl120623120655%_)
                              (let ((_%$%e120624120658%_
                                     (gx#syntax-e _%$%tl120623120655%_)))
                                (let ((_%$%hd120625120662%_
                                       (##car _%$%e120624120658%_))
                                      (_%$%tl120626120665%_
                                       (##cdr _%$%e120624120658%_)))
                                  (if (gx#stx-pair/null? _%$%tl120626120665%_)
                                      (let ((_g159725_
                                             (gx#syntax-split-splice
                                              _%$%tl120626120665%_
                                              '0)))
                                        (begin
                                          (let ((_g159726_
                                                 (if (##values? _g159725_)
                                                     (##values-length
                                                      _g159725_)
                                                     1)))
                                            (if (not (##fx= _g159726_ 2))
                                                (error "Context expects 2 values"
                                                       _g159726_)))
                                          (let ((_%$%target120627120668%_
                                                 (##values-ref _g159725_ 0))
                                                (_%$%tl120629120671%_
                                                 (##values-ref _g159725_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl120629120671%_)
                                                (letrec ((_%$%loop120630120674%_
                                                          (lambda (_%$%hd120628120678%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body120634120681%_)
                    (if (gx#stx-pair? _%$%hd120628120678%_)
                        (let ((_%$%e120631120683%_
                               (gx#syntax-e _%$%hd120628120678%_)))
                          (let ((_%$%lp-hd120632120687%_
                                 (##car _%$%e120631120683%_))
                                (_%$%lp-tl120633120690%_
                                 (##cdr _%$%e120631120683%_)))
                            (let ((__tmp159727
                                   (cons _%$%lp-hd120632120687%_
                                         _%$%body120634120681%_)))
                              (declare (not safe))
                              (_%$%loop120630120674%_
                               _%$%lp-tl120633120690%_
                               __tmp159727))))
                        (let* ((_%$%body120635120693%_
                                (reverse _%$%body120634120681%_))
                               (_%$%g120717120725%_
                                (lambda (_%$%g120718120721%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g120718120721%_)))
                               (_%$%g120716120752%_
                                (lambda (_%$%g120718120729%_)
                                  (cons (gx#datum->syntax '#f 'using)
                                        (cons _%$%g120718120729%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'with-formal-bindings)
                                                          (cons _%$%hd120625120662%_
                                                                (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g120743120746%_
                                              _%$%g120744120749%_)
                                       (cons _%$%g120743120746%_
                                             _%$%g120744120749%_))
                                     '()
                                     _%$%body120635120693%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                               (__tmp159728
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                                   _%stx120614%_
                                   _%$%hd120625120662%_
                                   '#f))))
                          (declare (not safe))
                          (_%$%g120716120752%_ __tmp159728))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop120630120674%_
                                                     _%$%target120627120668%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g120617120641%_
                                                   _%$%g120618120645%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g120617120641%_
                                         _%$%g120618120645%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g120617120641%_ _%$%g120618120645%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g120617120641%_ _%$%g120618120645%_))))))
          (declare (not safe))
          (_%$%g120616120756%_ _%stx120614%_))))))
