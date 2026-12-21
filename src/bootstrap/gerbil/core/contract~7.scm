(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ContractRules[:0:]#maybe|
    (lambda (_%$stx83736%_)
      (let* ((_%$%g8374083754%_
              (lambda (_%$%g8374183750%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8374183750%_)))
             (_%$%g8373983796%_
              (lambda (_%$%g8374183758%_)
                (if (gx#stx-pair? _%$%g8374183758%_)
                    (let ((_%$%e8374383761%_ (gx#syntax-e _%$%g8374183758%_)))
                      (let ((_%$%hd8374483765%_ (##car _%$%e8374383761%_))
                            (_%$%tl8374583768%_ (##cdr _%$%e8374383761%_)))
                        (if (gx#stx-pair? _%$%tl8374583768%_)
                            (let ((_%$%e8374683771%_
                                   (gx#syntax-e _%$%tl8374583768%_)))
                              (let ((_%$%hd8374783775%_
                                     (##car _%$%e8374683771%_))
                                    (_%$%tl8374883778%_
                                     (##cdr _%$%e8374683771%_)))
                                (if (gx#stx-null? _%$%tl8374883778%_)
                                    (cons (gx#datum->syntax '#f '?)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'or)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'not)
                                                            (cons _%$%hd8374783775%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8374083754%_ _%$%g8374183758%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8374083754%_ _%$%g8374183758%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8374083754%_ _%$%g8374183758%_))))))
        (declare (not safe))
        (_%$%g8373983796%_ _%$stx83736%_))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range?|
    (lambda (_%$stx83800%_)
      (let* ((_%__stx149047149049%_ _%$stx83800%_)
             (_%$%g8380583834%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx149047149049%_))))
        (let ((_%__kont149050149051%_
               (lambda (_%$%g8380783930%_)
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
                         (cons _%$%g8380783930%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont149052149053%_
               (lambda (_%$%g8381883871%_ _%$%g8381983873%_)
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
                         (cons _%$%g8381983873%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'fx<)
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8381883871%_ '())))
                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   '()))))))
          (let ((_%__match149092149093%_
                 (lambda (_%$%e8382083841%_
                          _%$%hd8382183845%_
                          _%$%tl8382283848%_
                          _%$%e8382383851%_
                          _%$%hd8382483855%_
                          _%$%tl8382583858%_)
                   (if (gx#stx-pair? _%$%tl8382583858%_)
                       (let ((_%$%e8382683861%_
                              (gx#syntax-e _%$%tl8382583858%_)))
                         (let ((_%$%tl8382883868%_ (##cdr _%$%e8382683861%_))
                               (_%$%hd8382783865%_ (##car _%$%e8382683861%_)))
                           (if (gx#stx-null? _%$%tl8382883868%_)
                               (_%__kont149052149053%_
                                _%$%hd8382783865%_
                                _%$%hd8382483855%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8380583834%_)))))
                       (let () (declare (not safe)) (_%$%g8380583834%_))))))
            (if (gx#stx-pair? _%__stx149047149049%_)
                (let ((_%$%e8380883896%_ (gx#syntax-e _%__stx149047149049%_)))
                  (let ((_%$%tl8381083903%_ (##cdr _%$%e8380883896%_))
                        (_%$%hd8380983900%_ (##car _%$%e8380883896%_)))
                    (if (gx#stx-pair? _%$%tl8381083903%_)
                        (let ((_%$%e8381183906%_
                               (gx#syntax-e _%$%tl8381083903%_)))
                          (let ((_%$%tl8381383913%_ (##cdr _%$%e8381183906%_))
                                (_%$%hd8381283910%_ (##car _%$%e8381183906%_)))
                            (if (gx#stx-datum? _%$%hd8381283910%_)
                                (let ((_%$%e8381483916%_
                                       (gx#stx-e _%$%hd8381283910%_)))
                                  (if (equal? _%$%e8381483916%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8381383913%_)
                                          (let ((_%$%e8381583920%_
                                                 (gx#syntax-e
                                                  _%$%tl8381383913%_)))
                                            (let ((_%$%tl8381783927%_
                                                   (##cdr _%$%e8381583920%_))
                                                  (_%$%hd8381683924%_
                                                   (##car _%$%e8381583920%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8381783927%_)
                                                  (_%__kont149050149051%_
                                                   _%$%hd8381683924%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8380583834%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8380583834%_)))
                                      (_%__match149092149093%_
                                       _%$%e8380883896%_
                                       _%$%hd8380983900%_
                                       _%$%tl8381083903%_
                                       _%$%e8381183906%_
                                       _%$%hd8381283910%_
                                       _%$%tl8381383913%_)))
                                (_%__match149092149093%_
                                 _%$%e8380883896%_
                                 _%$%hd8380983900%_
                                 _%$%tl8381083903%_
                                 _%$%e8381183906%_
                                 _%$%hd8381283910%_
                                 _%$%tl8381383913%_))))
                        (let () (declare (not safe)) (_%$%g8380583834%_)))))
                (let () (declare (not safe)) (_%$%g8380583834%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range-inclusive?|
    (lambda (_%$stx83950%_)
      (let* ((_%__stx149103149105%_ _%$stx83950%_)
             (_%$%g8395583984%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx149103149105%_))))
        (let ((_%__kont149106149107%_
               (lambda (_%$%g8395784080%_)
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
                         (cons _%$%g8395784080%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont149108149109%_
               (lambda (_%$%g8396884021%_ _%$%g8396984023%_)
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
                                                           (cons _%$%g8396984023%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8396884021%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '()))))))
          (let ((_%__match149148149149%_
                 (lambda (_%$%e8397083991%_
                          _%$%hd8397183995%_
                          _%$%tl8397283998%_
                          _%$%e8397384001%_
                          _%$%hd8397484005%_
                          _%$%tl8397584008%_)
                   (if (gx#stx-pair? _%$%tl8397584008%_)
                       (let ((_%$%e8397684011%_
                              (gx#syntax-e _%$%tl8397584008%_)))
                         (let ((_%$%tl8397884018%_ (##cdr _%$%e8397684011%_))
                               (_%$%hd8397784015%_ (##car _%$%e8397684011%_)))
                           (if (gx#stx-null? _%$%tl8397884018%_)
                               (_%__kont149108149109%_
                                _%$%hd8397784015%_
                                _%$%hd8397484005%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8395583984%_)))))
                       (let () (declare (not safe)) (_%$%g8395583984%_))))))
            (if (gx#stx-pair? _%__stx149103149105%_)
                (let ((_%$%e8395884046%_ (gx#syntax-e _%__stx149103149105%_)))
                  (let ((_%$%tl8396084053%_ (##cdr _%$%e8395884046%_))
                        (_%$%hd8395984050%_ (##car _%$%e8395884046%_)))
                    (if (gx#stx-pair? _%$%tl8396084053%_)
                        (let ((_%$%e8396184056%_
                               (gx#syntax-e _%$%tl8396084053%_)))
                          (let ((_%$%tl8396384063%_ (##cdr _%$%e8396184056%_))
                                (_%$%hd8396284060%_ (##car _%$%e8396184056%_)))
                            (if (gx#stx-datum? _%$%hd8396284060%_)
                                (let ((_%$%e8396484066%_
                                       (gx#stx-e _%$%hd8396284060%_)))
                                  (if (equal? _%$%e8396484066%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8396384063%_)
                                          (let ((_%$%e8396584070%_
                                                 (gx#syntax-e
                                                  _%$%tl8396384063%_)))
                                            (let ((_%$%tl8396784077%_
                                                   (##cdr _%$%e8396584070%_))
                                                  (_%$%hd8396684074%_
                                                   (##car _%$%e8396584070%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8396784077%_)
                                                  (_%__kont149106149107%_
                                                   _%$%hd8396684074%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8395583984%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8395583984%_)))
                                      (_%__match149148149149%_
                                       _%$%e8395884046%_
                                       _%$%hd8395984050%_
                                       _%$%tl8396084053%_
                                       _%$%e8396184056%_
                                       _%$%hd8396284060%_
                                       _%$%tl8396384063%_)))
                                (_%__match149148149149%_
                                 _%$%e8395884046%_
                                 _%$%hd8395984050%_
                                 _%$%tl8396084053%_
                                 _%$%e8396184056%_
                                 _%$%hd8396284060%_
                                 _%$%tl8396384063%_))))
                        (let () (declare (not safe)) (_%$%g8395583984%_)))))
                (let () (declare (not safe)) (_%$%g8395583984%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#one-of|
    (lambda (_%$stx84100%_)
      (let* ((_%$%g8410484124%_
              (lambda (_%$%g8410584120%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8410584120%_)))
             (_%$%g8410384193%_
              (lambda (_%$%g8410584128%_)
                (if (gx#stx-pair? _%$%g8410584128%_)
                    (let ((_%$%e8410784131%_ (gx#syntax-e _%$%g8410584128%_)))
                      (let ((_%$%hd8410884135%_ (##car _%$%e8410784131%_))
                            (_%$%tl8410984138%_ (##cdr _%$%e8410784131%_)))
                        (if (gx#stx-pair/null? _%$%tl8410984138%_)
                            (let ((_g159130_
                                   (gx#syntax-split-splice
                                    _%$%tl8410984138%_
                                    '0)))
                              (begin
                                (let ((_g159131_
                                       (if (##values? _g159130_)
                                           (##values-length _g159130_)
                                           1)))
                                  (if (not (##fx= _g159131_ 2))
                                      (error "Context expects 2 values"
                                             _g159131_)))
                                (let ((_%$%target8411084141%_
                                       (##values-ref _g159130_ 0))
                                      (_%$%tl8411284144%_
                                       (##values-ref _g159130_ 1)))
                                  (if (gx#stx-null? _%$%tl8411284144%_)
                                      (letrec ((_%$%loop8411384147%_
                                                (lambda (_%$%hd8411184151%_
                                                         _%$%val8411784154%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd8411184151%_)
                                                      (let ((_%$%e8411484156%_
                                                             (gx#syntax-e
                                                              _%$%hd8411184151%_)))
                                                        (let ((_%$%lp-hd8411584160%_
                                                               (##car _%$%e8411484156%_))
                                                              (_%$%lp-tl8411684163%_
                                                               (##cdr _%$%e8411484156%_)))
                                                          (let ((__tmp159132
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd8411584160%_ _%$%val8411784154%_)))
                    (declare (not safe))
                    (_%$%loop8411384147%_ _%$%lp-tl8411684163%_ __tmp159132))))
              (let ((_%$%val8411884166%_ (reverse _%$%val8411784154%_)))
                (cons (gx#datum->syntax '#f 'lambda)
                      (cons (cons (gx#datum->syntax '#f 'o) '())
                            (cons (cons (gx#datum->syntax '#f 'or)
                                        (foldr (lambda (_%$%g8418484187%_
                                                        _%$%g8418584190%_)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'eq?)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'o)
                           (cons (cons (gx#datum->syntax '#f 'quasiquote)
                                       (cons _%$%g8418484187%_ '()))
                                 '())))
               _%$%g8418584190%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%val8411884166%_))
                                  '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop8411384147%_
                                           _%$%target8411084141%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g8410484124%_
                                         _%$%g8410584128%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8410484124%_ _%$%g8410584128%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8410484124%_ _%$%g8410584128%_))))))
        (declare (not safe))
        (_%$%g8410384193%_ _%$stx84100%_)))))
