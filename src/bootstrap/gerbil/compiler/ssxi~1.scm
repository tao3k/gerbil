(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g474888_|
    (##structure
     gx#syntax-quote::t
     '@list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474893_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474900_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474910_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474912_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474914_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474916_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474918_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474920_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474922_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474924_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474926_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474953_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474955_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474957_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474959_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474961_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#declare-inference-rules|
      (lambda (_%$stx466652%_)
        (let* ((_%$%g466656466697%_
                (lambda (_%$%g466657466693%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466657466693%_))))
               (_%$%g466655466836%_
                (lambda (_%$%g466657466701%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466657466701%_))
                      (let ((_%$%e466661466704%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466657466701%_))))
                        (let ((_%$%hd466662466708%_
                               (##car _%$%e466661466704%_))
                              (_%$%tl466663466711%_
                               (##cdr _%$%e466661466704%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl466663466711%_))
                              (let ((_g474850_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl466663466711%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target466664466714%_
                                         (##values-ref _g474850_ 0))
                                        (_%$%tl466666466717%_
                                         (##values-ref _g474850_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl466666466717%_))
                                        (letrec ((_%$%loop466667466720%_
                                                  (lambda (_%$%hd466665466724%_
                                                           _%$%premise466671466727%_
                                                           _%$%head466672466728%_
                                                           _%$%name466673466729%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd466665466724%_))
                                                        (let ((_%$%e466668466731%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd466665466724%_))))
                  (let ((_%$%lp-hd466669466735%_ (##car _%$%e466668466731%_))
                        (_%$%lp-tl466670466738%_ (##cdr _%$%e466668466731%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd466669466735%_))
                        (let ((_%$%e466677466741%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd466669466735%_))))
                          (let ((_%$%hd466678466745%_
                                 (##car _%$%e466677466741%_))
                                (_%$%tl466679466748%_
                                 (##cdr _%$%e466677466741%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl466679466748%_))
                                (let ((_%$%e466680466751%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl466679466748%_))))
                                  (let ((_%$%hd466681466755%_
                                         (##car _%$%e466680466751%_))
                                        (_%$%tl466682466758%_
                                         (##cdr _%$%e466680466751%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair/null?
                                           _%$%tl466682466758%_))
                                        (let ((_g474851_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-split-splice
                                                  _%$%tl466682466758%_
                                                  '0))))
                                          (begin
                                            #!void
                                            (let ((_%$%target466683466761%_
                                                   (##values-ref _g474851_ 0))
                                                  (_%$%tl466685466764%_
                                                   (##values-ref _g474851_ 1)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl466685466764%_))
                                                  (letrec ((_%$%loop466686466767%_
                                                            (lambda (_%$%hd466684466771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%premise466690466774%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%hd466684466771%_))
                          (let ((_%$%e466687466776%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%hd466684466771%_))))
                            (let ((_%$%lp-hd466688466780%_
                                   (##car _%$%e466687466776%_))
                                  (_%$%lp-tl466689466783%_
                                   (##cdr _%$%e466687466776%_)))
                              (let ((__tmp474852
                                     (cons _%$%lp-hd466688466780%_
                                           _%$%premise466690466774%_)))
                                (declare (not safe))
                                (_%$%loop466686466767%_
                                 _%$%lp-tl466689466783%_
                                 __tmp474852))))
                          (let ((_%$%premise466691466786%_
                                 (reverse _%$%premise466690466774%_)))
                            (let ((__tmp474855
                                   (cons _%$%premise466691466786%_
                                         _%$%premise466671466727%_))
                                  (__tmp474854
                                   (cons _%$%hd466681466755%_
                                         _%$%head466672466728%_))
                                  (__tmp474853
                                   (cons _%$%hd466678466745%_
                                         _%$%name466673466729%_)))
                              (declare (not safe))
                              (_%$%loop466667466720%_
                               _%$%lp-tl466670466738%_
                               __tmp474855
                               __tmp474854
                               __tmp474853)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop466686466767%_
                                                       _%$%target466683466761%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466656466697%_
                                                     _%$%g466657466701%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466656466697%_
                                           _%$%g466657466701%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g466656466697%_ _%$%g466657466701%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g466656466697%_ _%$%g466657466701%_)))))
                (let ((_%$%premise466674466789%_
                       (reverse _%$%premise466671466727%_))
                      (_%$%head466675466791%_ (reverse _%$%head466672466728%_))
                      (_%$%name466676466792%_
                       (reverse _%$%name466673466729%_)))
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
                                   _%$%premise466674466789%_
                                   _%$%head466675466791%_
                                   _%$%name466676466792%_))
                                (let ((__tmp474856
                                       (lambda (_%$%g466813466820%_
                                                _%$%g466814466823%_
                                                _%$%g466815466825%_
                                                _%$%g466816466827%_)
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
                               (cons _%$%g466815466825%_ '()))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g466814466823%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons (let ((__tmp474857
                                                        (lambda (_%$%g466817466830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g466818466833%_)
                  (cons _%$%g466817466830%_ _%$%g466818466833%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp474857
                                                    '()
                                                    _%$%g466813466820%_))
                                                 '()))
                                     '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%$%g466816466827%_))))
                                  (declare (not safe))
                                  (foldr__2
                                   __tmp474856
                                   '()
                                   _%$%premise466674466789%_
                                   _%$%head466675466791%_
                                   _%$%name466676466792%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop466667466720%_
                                             _%$%target466664466714%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466656466697%_
                                           _%$%g466657466701%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466656466697%_ _%$%g466657466701%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466656466697%_ _%$%g466657466701%_))))))
          (declare (not safe))
          (_%$%g466655466836%_ _%$stx466652%_))))
    (define |gxc[:0:]#declare-type|
      (lambda (_%$stx466842%_)
        (let* ((_%$%g466846466864%_
                (lambda (_%$%g466847466860%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466847466860%_))))
               (_%$%g466845466919%_
                (lambda (_%$%g466847466868%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466847466868%_))
                      (let ((_%$%e466850466871%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466847466868%_))))
                        (let ((_%$%hd466851466875%_
                               (##car _%$%e466850466871%_))
                              (_%$%tl466852466878%_
                               (##cdr _%$%e466850466871%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl466852466878%_))
                              (let ((_%$%e466853466881%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl466852466878%_))))
                                (let ((_%$%hd466854466885%_
                                       (##car _%$%e466853466881%_))
                                      (_%$%tl466855466888%_
                                       (##cdr _%$%e466853466881%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl466855466888%_))
                                      (let ((_%$%e466856466891%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl466855466888%_))))
                                        (let ((_%$%hd466857466895%_
                                               (##car _%$%e466856466891%_))
                                              (_%$%tl466858466898%_
                                               (##cdr _%$%e466856466891%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl466858466898%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd466854466885%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-type!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd466854466885%_ '()))
                      (cons _%$%hd466857466895%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466846466864%_
                                                     _%$%g466847466868%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g466846466864%_
                                                 _%$%g466847466868%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g466846466864%_
                                         _%$%g466847466868%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466846466864%_ _%$%g466847466868%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466846466864%_ _%$%g466847466868%_))))))
          (declare (not safe))
          (_%$%g466845466919%_ _%$stx466842%_))))
    (define |gxc[:0:]#declare-class|
      (lambda (_%$stx466923%_)
        (let* ((_%$%g466927466945%_
                (lambda (_%$%g466928466941%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466928466941%_))))
               (_%$%g466926467000%_
                (lambda (_%$%g466928466949%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466928466949%_))
                      (let ((_%$%e466931466952%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466928466949%_))))
                        (let ((_%$%hd466932466956%_
                               (##car _%$%e466931466952%_))
                              (_%$%tl466933466959%_
                               (##cdr _%$%e466931466952%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl466933466959%_))
                              (let ((_%$%e466934466962%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl466933466959%_))))
                                (let ((_%$%hd466935466966%_
                                       (##car _%$%e466934466962%_))
                                      (_%$%tl466936466969%_
                                       (##cdr _%$%e466934466962%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl466936466969%_))
                                      (let ((_%$%e466937466972%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl466936466969%_))))
                                        (let ((_%$%hd466938466976%_
                                               (##car _%$%e466937466972%_))
                                              (_%$%tl466939466979%_
                                               (##cdr _%$%e466937466972%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl466939466979%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd466935466966%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-class!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd466935466966%_ '()))
                      (cons _%$%hd466938466976%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466927466945%_
                                                     _%$%g466928466949%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g466927466945%_
                                                 _%$%g466928466949%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g466927466945%_
                                         _%$%g466928466949%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466927466945%_ _%$%g466928466949%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466927466945%_ _%$%g466928466949%_))))))
          (declare (not safe))
          (_%$%g466926467000%_ _%$stx466923%_))))
    (define |gxc[:0:]#declare-type*|
      (lambda (_%$stx467004%_)
        (let* ((_%$%g467008467037%_
                (lambda (_%$%g467009467033%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467009467033%_))))
               (_%$%g467007467133%_
                (lambda (_%$%g467009467041%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467009467041%_))
                      (let ((_%$%e467012467044%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467009467041%_))))
                        (let ((_%$%hd467013467048%_
                               (##car _%$%e467012467044%_))
                              (_%$%tl467014467051%_
                               (##cdr _%$%e467012467044%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl467014467051%_))
                              (let ((_g474858_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl467014467051%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target467015467054%_
                                         (##values-ref _g474858_ 0))
                                        (_%$%tl467017467057%_
                                         (##values-ref _g474858_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467017467057%_))
                                        (letrec ((_%$%loop467018467060%_
                                                  (lambda (_%$%hd467016467064%_
                                                           _%$%type467022467067%_
                                                           _%$%symbol467023467068%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd467016467064%_))
                                                        (let ((_%$%e467019467070%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd467016467064%_))))
                  (let ((_%$%lp-hd467020467074%_ (##car _%$%e467019467070%_))
                        (_%$%lp-tl467021467077%_ (##cdr _%$%e467019467070%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd467020467074%_))
                        (let ((_%$%e467026467080%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd467020467074%_))))
                          (let ((_%$%hd467027467084%_
                                 (##car _%$%e467026467080%_))
                                (_%$%tl467028467087%_
                                 (##cdr _%$%e467026467080%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl467028467087%_))
                                (let ((_%$%e467029467090%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl467028467087%_))))
                                  (let ((_%$%hd467030467094%_
                                         (##car _%$%e467029467090%_))
                                        (_%$%tl467031467097%_
                                         (##cdr _%$%e467029467090%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467031467097%_))
                                        (let ((__tmp474860
                                               (cons _%$%hd467030467094%_
                                                     _%$%type467022467067%_))
                                              (__tmp474859
                                               (cons _%$%hd467027467084%_
                                                     _%$%symbol467023467068%_)))
                                          (declare (not safe))
                                          (_%$%loop467018467060%_
                                           _%$%lp-tl467021467077%_
                                           __tmp474860
                                           __tmp474859))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467008467037%_
                                           _%$%g467009467041%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467008467037%_ _%$%g467009467041%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g467008467037%_ _%$%g467009467041%_)))))
                (let ((_%$%type467024467100%_ (reverse _%$%type467022467067%_))
                      (_%$%symbol467025467102%_
                       (reverse _%$%symbol467023467068%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%type467024467100%_
                             _%$%symbol467025467102%_))
                          (let ((__tmp474861
                                 (lambda (_%$%g467121467125%_
                                          _%$%g467122467128%_
                                          _%$%g467123467130%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-type))
                                               (cons _%$%g467122467128%_
                                                     (cons _%$%g467121467125%_
                                                           '())))
                                         _%$%g467123467130%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp474861
                             '()
                             _%$%type467024467100%_
                             _%$%symbol467025467102%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop467018467060%_
                                             _%$%target467015467054%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467008467037%_
                                           _%$%g467009467041%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467008467037%_ _%$%g467009467041%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467008467037%_ _%$%g467009467041%_))))))
          (declare (not safe))
          (_%$%g467007467133%_ _%$stx467004%_))))
    (define |gxc[:0:]#declare-method|
      (lambda (_%$stx467138%_)
        (let* ((_%__stx473942473944%_ _%$stx467138%_)
               (_%$%g467143467185%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473942473944%_)))))
          (let ((_%__kont473945473946%_
                 (lambda (_%$%g467145467313%_
                          _%$%g467146467315%_
                          _%$%g467147467316%_
                          _%$%g467148467317%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-method!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g467148467317%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g467147467316%_ '()))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g467146467315%_
                                                       '()))
                                           (cons _%$%g467145467313%_ '())))))))
                (_%__kont473947473948%_
                 (lambda (_%$%g467164467232%_
                          _%$%g467165467234%_
                          _%$%g467166467235%_
                          _%$%g467167467236%_)
                   (cons _%$%g467167467236%_
                         (cons _%$%g467166467235%_
                               (cons _%$%g467165467234%_
                                     (cons _%$%g467164467232%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'rebind?))
                                                 '()))))))))
            (let* ((_%__match474005474006%_
                    (lambda (_%$%e467168467192%_
                             _%$%hd467169467196%_
                             _%$%tl467170467199%_
                             _%$%e467171467202%_
                             _%$%hd467172467206%_
                             _%$%tl467173467209%_
                             _%$%e467174467212%_
                             _%$%hd467175467216%_
                             _%$%tl467176467219%_
                             _%$%e467177467222%_
                             _%$%hd467178467226%_
                             _%$%tl467179467229%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl467179467229%_))
                          (_%__kont473947473948%_
                           _%$%hd467178467226%_
                           _%$%hd467175467216%_
                           _%$%hd467172467206%_
                           _%$%hd467169467196%_)
                          (let ()
                            (declare (not safe))
                            (_%$%g467143467185%_)))))
                   (_%__match473981473982%_
                    (lambda (_%$%e467149467263%_
                             _%$%hd467150467267%_
                             _%$%tl467151467270%_
                             _%$%e467152467273%_
                             _%$%hd467153467277%_
                             _%$%tl467154467280%_
                             _%$%e467155467283%_
                             _%$%hd467156467287%_
                             _%$%tl467157467290%_
                             _%$%e467158467293%_
                             _%$%hd467159467297%_
                             _%$%tl467160467300%_
                             _%$%e467161467303%_
                             _%$%hd467162467307%_
                             _%$%tl467163467310%_)
                      (let ((_%$%g467145467313%_ _%$%hd467162467307%_)
                            (_%$%g467146467315%_ _%$%hd467159467297%_)
                            (_%$%g467147467316%_ _%$%hd467156467287%_)
                            (_%$%g467148467317%_ _%$%hd467153467277%_))
                        (if (and (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467148467317%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467147467316%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g467146467315%_)))
                            (_%__kont473945473946%_
                             _%$%g467145467313%_
                             _%$%g467146467315%_
                             _%$%g467147467316%_
                             _%$%g467148467317%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g467143467185%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473942473944%_))
                  (let ((_%$%e467149467263%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473942473944%_))))
                    (let ((_%$%tl467151467270%_ (##cdr _%$%e467149467263%_))
                          (_%$%hd467150467267%_ (##car _%$%e467149467263%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl467151467270%_))
                          (let ((_%$%e467152467273%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl467151467270%_))))
                            (let ((_%$%tl467154467280%_
                                   (##cdr _%$%e467152467273%_))
                                  (_%$%hd467153467277%_
                                   (##car _%$%e467152467273%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl467154467280%_))
                                  (let ((_%$%e467155467283%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl467154467280%_))))
                                    (let ((_%$%tl467157467290%_
                                           (##cdr _%$%e467155467283%_))
                                          (_%$%hd467156467287%_
                                           (##car _%$%e467155467283%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl467157467290%_))
                                          (let ((_%$%e467158467293%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl467157467290%_))))
                                            (let ((_%$%tl467160467300%_
                                                   (##cdr _%$%e467158467293%_))
                                                  (_%$%hd467159467297%_
                                                   (##car _%$%e467158467293%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl467160467300%_))
                                                  (let ((_%$%e467161467303%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl467160467300%_))))
                                                    (let ((_%$%tl467163467310%_
                                                           (##cdr _%$%e467161467303%_))
                                                          (_%$%hd467162467307%_
                                                           (##car _%$%e467161467303%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-null?
                                                             _%$%tl467163467310%_))
                                                          (_%__match473981473982%_
                                                           _%$%e467149467263%_
                                                           _%$%hd467150467267%_
                                                           _%$%tl467151467270%_
                                                           _%$%e467152467273%_
                                                           _%$%hd467153467277%_
                                                           _%$%tl467154467280%_
                                                           _%$%e467155467283%_
                                                           _%$%hd467156467287%_
                                                           _%$%tl467157467290%_
                                                           _%$%e467158467293%_
                                                           _%$%hd467159467297%_
                                                           _%$%tl467160467300%_
                                                           _%$%e467161467303%_
                                                           _%$%hd467162467307%_
                                                           _%$%tl467163467310%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g467143467185%_)))))
                                                  (_%__match474005474006%_
                                                   _%$%e467149467263%_
                                                   _%$%hd467150467267%_
                                                   _%$%tl467151467270%_
                                                   _%$%e467152467273%_
                                                   _%$%hd467153467277%_
                                                   _%$%tl467154467280%_
                                                   _%$%e467155467283%_
                                                   _%$%hd467156467287%_
                                                   _%$%tl467157467290%_
                                                   _%$%e467158467293%_
                                                   _%$%hd467159467297%_
                                                   _%$%tl467160467300%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g467143467185%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g467143467185%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g467143467185%_)))))
                  (let () (declare (not safe)) (_%$%g467143467185%_))))))))
    (define |gxc[:0:]#declare-method*|
      (lambda (_%$stx467342%_)
        (let* ((_%$%g467346467381%_
                (lambda (_%$%g467347467377%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467347467377%_))))
               (_%$%g467345467494%_
                (lambda (_%$%g467347467385%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467347467385%_))
                      (let ((_%$%e467351467388%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467347467385%_))))
                        (let ((_%$%hd467352467392%_
                               (##car _%$%e467351467388%_))
                              (_%$%tl467353467395%_
                               (##cdr _%$%e467351467388%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl467353467395%_))
                              (let ((_g474862_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl467353467395%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target467354467398%_
                                         (##values-ref _g474862_ 0))
                                        (_%$%tl467356467401%_
                                         (##values-ref _g474862_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467356467401%_))
                                        (letrec ((_%$%loop467357467404%_
                                                  (lambda (_%$%hd467355467408%_
                                                           _%$%symbol467361467411%_
                                                           _%$%method467362467412%_
                                                           _%$%type-t467363467413%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd467355467408%_))
                                                        (let ((_%$%e467358467415%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd467355467408%_))))
                  (let ((_%$%lp-hd467359467419%_ (##car _%$%e467358467415%_))
                        (_%$%lp-tl467360467422%_ (##cdr _%$%e467358467415%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd467359467419%_))
                        (let ((_%$%e467367467425%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd467359467419%_))))
                          (let ((_%$%hd467368467429%_
                                 (##car _%$%e467367467425%_))
                                (_%$%tl467369467432%_
                                 (##cdr _%$%e467367467425%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl467369467432%_))
                                (let ((_%$%e467370467435%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl467369467432%_))))
                                  (let ((_%$%hd467371467439%_
                                         (##car _%$%e467370467435%_))
                                        (_%$%tl467372467442%_
                                         (##cdr _%$%e467370467435%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl467372467442%_))
                                        (let ((_%$%e467373467445%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl467372467442%_))))
                                          (let ((_%$%hd467374467449%_
                                                 (##car _%$%e467373467445%_))
                                                (_%$%tl467375467452%_
                                                 (##cdr _%$%e467373467445%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467375467452%_))
                                                (let ((__tmp474865
                                                       (cons _%$%hd467374467449%_
                                                             _%$%symbol467361467411%_))
                                                      (__tmp474864
                                                       (cons _%$%hd467371467439%_
                                                             _%$%method467362467412%_))
                                                      (__tmp474863
                                                       (cons _%$%hd467368467429%_
                                                             _%$%type-t467363467413%_)))
                                                  (declare (not safe))
                                                  (_%$%loop467357467404%_
                                                   _%$%lp-tl467360467422%_
                                                   __tmp474865
                                                   __tmp474864
                                                   __tmp474863))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467346467381%_
                                                   _%$%g467347467385%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467346467381%_
                                           _%$%g467347467385%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467346467381%_ _%$%g467347467385%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g467346467381%_ _%$%g467347467385%_)))))
                (let ((_%$%symbol467364467455%_
                       (reverse _%$%symbol467361467411%_))
                      (_%$%method467365467457%_
                       (reverse _%$%method467362467412%_))
                      (_%$%type-t467366467458%_
                       (reverse _%$%type-t467363467413%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%symbol467364467455%_
                             _%$%method467365467457%_
                             _%$%type-t467366467458%_))
                          (let ((__tmp474866
                                 (lambda (_%$%g467479467484%_
                                          _%$%g467480467487%_
                                          _%$%g467481467489%_
                                          _%$%g467482467491%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-method))
                                               (cons _%$%g467481467489%_
                                                     (cons _%$%g467480467487%_
                                                           (cons _%$%g467479467484%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g467482467491%_))))
                            (declare (not safe))
                            (foldr__2
                             __tmp474866
                             '()
                             _%$%symbol467364467455%_
                             _%$%method467365467457%_
                             _%$%type-t467366467458%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop467357467404%_
                                             _%$%target467354467398%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467346467381%_
                                           _%$%g467347467385%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467346467381%_ _%$%g467347467385%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467346467381%_ _%$%g467347467385%_))))))
          (declare (not safe))
          (_%$%g467345467494%_ _%$stx467342%_))))
    (define |gxc[:0:]#declare-methods|
      (lambda (_%$stx467499%_)
        (let* ((_%$%g467503467536%_
                (lambda (_%$%g467504467532%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467504467532%_))))
               (_%$%g467502467646%_
                (lambda (_%$%g467504467540%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467504467540%_))
                      (let ((_%$%e467508467543%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467504467540%_))))
                        (let ((_%$%hd467509467547%_
                               (##car _%$%e467508467543%_))
                              (_%$%tl467510467550%_
                               (##cdr _%$%e467508467543%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467510467550%_))
                              (let ((_%$%e467511467553%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467510467550%_))))
                                (let ((_%$%hd467512467557%_
                                       (##car _%$%e467511467553%_))
                                      (_%$%tl467513467560%_
                                       (##cdr _%$%e467511467553%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl467513467560%_))
                                      (let ((_g474867_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl467513467560%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target467514467563%_
                                                 (##values-ref _g474867_ 0))
                                                (_%$%tl467516467566%_
                                                 (##values-ref _g474867_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467516467566%_))
                                                (letrec ((_%$%loop467517467569%_
                                                          (lambda (_%$%hd467515467573%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%symbol467521467576%_
                           _%$%method467522467577%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd467515467573%_))
                        (let ((_%$%e467518467579%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd467515467573%_))))
                          (let ((_%$%lp-hd467519467583%_
                                 (##car _%$%e467518467579%_))
                                (_%$%lp-tl467520467586%_
                                 (##cdr _%$%e467518467579%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd467519467583%_))
                                (let ((_%$%e467525467589%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd467519467583%_))))
                                  (let ((_%$%hd467526467593%_
                                         (##car _%$%e467525467589%_))
                                        (_%$%tl467527467596%_
                                         (##cdr _%$%e467525467589%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl467527467596%_))
                                        (let ((_%$%e467528467599%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl467527467596%_))))
                                          (let ((_%$%hd467529467603%_
                                                 (##car _%$%e467528467599%_))
                                                (_%$%tl467530467606%_
                                                 (##cdr _%$%e467528467599%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467530467606%_))
                                                (let ((__tmp474869
                                                       (cons _%$%hd467529467603%_
                                                             _%$%symbol467521467576%_))
                                                      (__tmp474868
                                                       (cons _%$%hd467526467593%_
                                                             _%$%method467522467577%_)))
                                                  (declare (not safe))
                                                  (_%$%loop467517467569%_
                                                   _%$%lp-tl467520467586%_
                                                   __tmp474869
                                                   __tmp474868))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467503467536%_
                                                   _%$%g467504467540%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467503467536%_
                                           _%$%g467504467540%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467503467536%_ _%$%g467504467540%_)))))
                        (let ((_%$%symbol467523467609%_
                               (reverse _%$%symbol467521467576%_))
                              (_%$%method467524467611%_
                               (reverse _%$%method467522467577%_)))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-check-splice-targets
                                     _%$%symbol467523467609%_
                                     _%$%method467524467611%_))
                                  (let ((__tmp474870
                                         (lambda (_%$%g467634467638%_
                                                  _%$%g467635467641%_
                                                  _%$%g467636467643%_)
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'declare-method))
                                                       (cons _%$%hd467512467557%_
                                                             (cons _%$%g467635467641%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g467634467638%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g467636467643%_))))
                                    (declare (not safe))
                                    (foldr__1
                                     __tmp474870
                                     '()
                                     _%$%symbol467523467609%_
                                     _%$%method467524467611%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop467517467569%_
                                                     _%$%target467514467563%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467503467536%_
                                                   _%$%g467504467540%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467503467536%_
                                         _%$%g467504467540%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467503467536%_ _%$%g467504467540%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467503467536%_ _%$%g467504467540%_))))))
          (declare (not safe))
          (_%$%g467502467646%_ _%$stx467499%_))))
    (define |gxc[:0:]#@alias|
      (lambda (_%$stx467651%_)
        (let* ((_%$%g467655467669%_
                (lambda (_%$%g467656467665%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467656467665%_))))
               (_%$%g467654467710%_
                (lambda (_%$%g467656467673%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467656467673%_))
                      (let ((_%$%e467658467676%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467656467673%_))))
                        (let ((_%$%hd467659467680%_
                               (##car _%$%e467658467676%_))
                              (_%$%tl467660467683%_
                               (##cdr _%$%e467658467676%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467660467683%_))
                              (let ((_%$%e467661467686%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467660467683%_))))
                                (let ((_%$%hd467662467690%_
                                       (##car _%$%e467661467686%_))
                                      (_%$%tl467663467693%_
                                       (##cdr _%$%e467661467686%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467663467693%_))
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
                                                        (cons _%$%hd467662467690%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467655467669%_
                                         _%$%g467656467673%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467655467669%_ _%$%g467656467673%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467655467669%_ _%$%g467656467673%_))))))
          (declare (not safe))
          (_%$%g467654467710%_ _%$stx467651%_))))
    (define |gxc[:0:]#@class|
      (lambda (_%$stx467714%_)
        (let* ((_%$%g467718467772%_
                (lambda (_%$%g467719467768%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467719467768%_))))
               (_%$%g467717467953%_
                (lambda (_%$%g467719467776%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467719467776%_))
                      (let ((_%$%e467731467779%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467719467776%_))))
                        (let ((_%$%hd467732467783%_
                               (##car _%$%e467731467779%_))
                              (_%$%tl467733467786%_
                               (##cdr _%$%e467731467779%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467733467786%_))
                              (let ((_%$%e467734467789%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467733467786%_))))
                                (let ((_%$%hd467735467793%_
                                       (##car _%$%e467734467789%_))
                                      (_%$%tl467736467796%_
                                       (##cdr _%$%e467734467789%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467736467796%_))
                                      (let ((_%$%e467737467799%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467736467796%_))))
                                        (let ((_%$%hd467738467803%_
                                               (##car _%$%e467737467799%_))
                                              (_%$%tl467739467806%_
                                               (##cdr _%$%e467737467799%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467739467806%_))
                                              (let ((_%$%e467740467809%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467739467806%_))))
                                                (let ((_%$%hd467741467813%_
                                                       (##car _%$%e467740467809%_))
                                                      (_%$%tl467742467816%_
                                                       (##cdr _%$%e467740467809%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl467742467816%_))
                                                      (let ((_%$%e467743467819%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl467742467816%_))))
                (let ((_%$%hd467744467823%_ (##car _%$%e467743467819%_))
                      (_%$%tl467745467826%_ (##cdr _%$%e467743467819%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl467745467826%_))
                      (let ((_%$%e467746467829%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl467745467826%_))))
                        (let ((_%$%hd467747467833%_
                               (##car _%$%e467746467829%_))
                              (_%$%tl467748467836%_
                               (##cdr _%$%e467746467829%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467748467836%_))
                              (let ((_%$%e467749467839%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467748467836%_))))
                                (let ((_%$%hd467750467843%_
                                       (##car _%$%e467749467839%_))
                                      (_%$%tl467751467846%_
                                       (##cdr _%$%e467749467839%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467751467846%_))
                                      (let ((_%$%e467752467849%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467751467846%_))))
                                        (let ((_%$%hd467753467853%_
                                               (##car _%$%e467752467849%_))
                                              (_%$%tl467754467856%_
                                               (##cdr _%$%e467752467849%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467754467856%_))
                                              (let ((_%$%e467755467859%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467754467856%_))))
                                                (let ((_%$%hd467756467863%_
                                                       (##car _%$%e467755467859%_))
                                                      (_%$%tl467757467866%_
                                                       (##cdr _%$%e467755467859%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl467757467866%_))
                                                      (let ((_%$%e467758467869%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl467757467866%_))))
                (let ((_%$%hd467759467873%_ (##car _%$%e467758467869%_))
                      (_%$%tl467760467876%_ (##cdr _%$%e467758467869%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl467760467876%_))
                      (let ((_%$%e467761467879%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl467760467876%_))))
                        (let ((_%$%hd467762467883%_
                               (##car _%$%e467761467879%_))
                              (_%$%tl467763467886%_
                               (##cdr _%$%e467761467879%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467763467886%_))
                              (let ((_%$%e467764467889%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467763467886%_))))
                                (let ((_%$%hd467765467893%_
                                       (##car _%$%e467764467889%_))
                                      (_%$%tl467766467896%_
                                       (##cdr _%$%e467764467889%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467766467896%_))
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
                                                        (cons _%$%hd467735467793%_
                                                              '()))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd467738467803%_ '()))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd467741467813%_ '()))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons _%$%hd467744467823%_ '()))
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'quote))
                                        (cons _%$%hd467747467833%_ '()))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd467750467843%_ '()))
                                        (cons _%$%hd467753467853%_
                                              (cons _%$%hd467756467863%_
                                                    (cons _%$%hd467759467873%_
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd467762467883%_ '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'quote))
                                    (cons _%$%hd467765467893%_ '()))
                              '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467718467772%_
                                         _%$%g467719467776%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467718467772%_ _%$%g467719467776%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467718467772%_ _%$%g467719467776%_)))))
              (let ()
                (declare (not safe))
                (_%$%g467718467772%_ _%$%g467719467776%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467718467772%_
                                                 _%$%g467719467776%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467718467772%_
                                         _%$%g467719467776%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467718467772%_ _%$%g467719467776%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467718467772%_ _%$%g467719467776%_)))))
              (let ()
                (declare (not safe))
                (_%$%g467718467772%_ _%$%g467719467776%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467718467772%_
                                                 _%$%g467719467776%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467718467772%_
                                         _%$%g467719467776%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467718467772%_ _%$%g467719467776%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467718467772%_ _%$%g467719467776%_))))))
          (declare (not safe))
          (_%$%g467717467953%_ _%$stx467714%_))))
    (define |gxc[:0:]#@predicate|
      (lambda (_%$stx467957%_)
        (let* ((_%$%g467961467975%_
                (lambda (_%$%g467962467971%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467962467971%_))))
               (_%$%g467960468016%_
                (lambda (_%$%g467962467979%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467962467979%_))
                      (let ((_%$%e467964467982%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467962467979%_))))
                        (let ((_%$%hd467965467986%_
                               (##car _%$%e467964467982%_))
                              (_%$%tl467966467989%_
                               (##cdr _%$%e467964467982%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467966467989%_))
                              (let ((_%$%e467967467992%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467966467989%_))))
                                (let ((_%$%hd467968467996%_
                                       (##car _%$%e467967467992%_))
                                      (_%$%tl467969467999%_
                                       (##cdr _%$%e467967467992%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467969467999%_))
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
                                                        (cons _%$%hd467968467996%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467961467975%_
                                         _%$%g467962467979%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467961467975%_ _%$%g467962467979%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467961467975%_ _%$%g467962467979%_))))))
          (declare (not safe))
          (_%$%g467960468016%_ _%$stx467957%_))))
    (define |gxc[:0:]#@instance-predicate|
      (lambda (_%$stx468020%_)
        (let* ((_%$%g468024468038%_
                (lambda (_%$%g468025468034%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468025468034%_))))
               (_%$%g468023468079%_
                (lambda (_%$%g468025468042%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468025468042%_))
                      (let ((_%$%e468027468045%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468025468042%_))))
                        (let ((_%$%hd468028468049%_
                               (##car _%$%e468027468045%_))
                              (_%$%tl468029468052%_
                               (##cdr _%$%e468027468045%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468029468052%_))
                              (let ((_%$%e468030468055%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468029468052%_))))
                                (let ((_%$%hd468031468059%_
                                       (##car _%$%e468030468055%_))
                                      (_%$%tl468032468062%_
                                       (##cdr _%$%e468030468055%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468032468062%_))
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
                                                        (cons _%$%hd468031468059%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468024468038%_
                                         _%$%g468025468042%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468024468038%_ _%$%g468025468042%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468024468038%_ _%$%g468025468042%_))))))
          (declare (not safe))
          (_%$%g468023468079%_ _%$stx468020%_))))
    (define |gxc[:0:]#@interface-satisfiability-predicate|
      (lambda (_%$stx468083%_)
        (let* ((_%$%g468087468101%_
                (lambda (_%$%g468088468097%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468088468097%_))))
               (_%$%g468086468142%_
                (lambda (_%$%g468088468105%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468088468105%_))
                      (let ((_%$%e468090468108%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468088468105%_))))
                        (let ((_%$%hd468091468112%_
                               (##car _%$%e468090468108%_))
                              (_%$%tl468092468115%_
                               (##cdr _%$%e468090468108%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468092468115%_))
                              (let ((_%$%e468093468118%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468092468115%_))))
                                (let ((_%$%hd468094468122%_
                                       (##car _%$%e468093468118%_))
                                      (_%$%tl468095468125%_
                                       (##cdr _%$%e468093468118%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468095468125%_))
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
                                                        (cons _%$%hd468094468122%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468087468101%_
                                         _%$%g468088468105%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468087468101%_ _%$%g468088468105%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468087468101%_ _%$%g468088468105%_))))))
          (declare (not safe))
          (_%$%g468086468142%_ _%$stx468083%_))))
    (define |gxc[:0:]#@constructor|
      (lambda (_%$stx468146%_)
        (let* ((_%$%g468150468164%_
                (lambda (_%$%g468151468160%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468151468160%_))))
               (_%$%g468149468205%_
                (lambda (_%$%g468151468168%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468151468168%_))
                      (let ((_%$%e468153468171%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468151468168%_))))
                        (let ((_%$%hd468154468175%_
                               (##car _%$%e468153468171%_))
                              (_%$%tl468155468178%_
                               (##cdr _%$%e468153468171%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468155468178%_))
                              (let ((_%$%e468156468181%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468155468178%_))))
                                (let ((_%$%hd468157468185%_
                                       (##car _%$%e468156468181%_))
                                      (_%$%tl468158468188%_
                                       (##cdr _%$%e468156468181%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468158468188%_))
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
                                                        (cons _%$%hd468157468185%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468150468164%_
                                         _%$%g468151468168%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468150468164%_ _%$%g468151468168%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468150468164%_ _%$%g468151468168%_))))))
          (declare (not safe))
          (_%$%g468149468205%_ _%$stx468146%_))))
    (define |gxc[:0:]#@accessor|
      (lambda (_%$stx468209%_)
        (let* ((_%$%g468213468235%_
                (lambda (_%$%g468214468231%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468214468231%_))))
               (_%$%g468212468304%_
                (lambda (_%$%g468214468239%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468214468239%_))
                      (let ((_%$%e468218468242%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468214468239%_))))
                        (let ((_%$%hd468219468246%_
                               (##car _%$%e468218468242%_))
                              (_%$%tl468220468249%_
                               (##cdr _%$%e468218468242%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468220468249%_))
                              (let ((_%$%e468221468252%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468220468249%_))))
                                (let ((_%$%hd468222468256%_
                                       (##car _%$%e468221468252%_))
                                      (_%$%tl468223468259%_
                                       (##cdr _%$%e468221468252%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468223468259%_))
                                      (let ((_%$%e468224468262%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468223468259%_))))
                                        (let ((_%$%hd468225468266%_
                                               (##car _%$%e468224468262%_))
                                              (_%$%tl468226468269%_
                                               (##cdr _%$%e468224468262%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl468226468269%_))
                                              (let ((_%$%e468227468272%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl468226468269%_))))
                                                (let ((_%$%hd468228468276%_
                                                       (##car _%$%e468227468272%_))
                                                      (_%$%tl468229468279%_
                                                       (##cdr _%$%e468227468272%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl468229468279%_))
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
                                (cons _%$%hd468222468256%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd468225468266%_ '()))
                                (cons _%$%hd468228468276%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g468213468235%_ _%$%g468214468239%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468213468235%_
                                                 _%$%g468214468239%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468213468235%_
                                         _%$%g468214468239%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468213468235%_ _%$%g468214468239%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468213468235%_ _%$%g468214468239%_))))))
          (declare (not safe))
          (_%$%g468212468304%_ _%$stx468209%_))))
    (define |gxc[:0:]#@mutator|
      (lambda (_%$stx468308%_)
        (let* ((_%$%g468312468334%_
                (lambda (_%$%g468313468330%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468313468330%_))))
               (_%$%g468311468403%_
                (lambda (_%$%g468313468338%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468313468338%_))
                      (let ((_%$%e468317468341%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468313468338%_))))
                        (let ((_%$%hd468318468345%_
                               (##car _%$%e468317468341%_))
                              (_%$%tl468319468348%_
                               (##cdr _%$%e468317468341%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468319468348%_))
                              (let ((_%$%e468320468351%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468319468348%_))))
                                (let ((_%$%hd468321468355%_
                                       (##car _%$%e468320468351%_))
                                      (_%$%tl468322468358%_
                                       (##cdr _%$%e468320468351%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468322468358%_))
                                      (let ((_%$%e468323468361%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468322468358%_))))
                                        (let ((_%$%hd468324468365%_
                                               (##car _%$%e468323468361%_))
                                              (_%$%tl468325468368%_
                                               (##cdr _%$%e468323468361%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl468325468368%_))
                                              (let ((_%$%e468326468371%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl468325468368%_))))
                                                (let ((_%$%hd468327468375%_
                                                       (##car _%$%e468326468371%_))
                                                      (_%$%tl468328468378%_
                                                       (##cdr _%$%e468326468371%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl468328468378%_))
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
                                (cons _%$%hd468321468355%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd468324468365%_ '()))
                                (cons _%$%hd468327468375%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g468312468334%_ _%$%g468313468338%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468312468334%_
                                                 _%$%g468313468338%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468312468334%_
                                         _%$%g468313468338%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468312468334%_ _%$%g468313468338%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468312468334%_ _%$%g468313468338%_))))))
          (declare (not safe))
          (_%$%g468311468403%_ _%$stx468308%_))))
    (define |gxc[:0:]#@primitive-predicate|
      (lambda (_%$stx468407%_)
        (let* ((_%$%g468411468425%_
                (lambda (_%$%g468412468421%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468412468421%_))))
               (_%$%g468410468466%_
                (lambda (_%$%g468412468429%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468412468429%_))
                      (let ((_%$%e468414468432%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468412468429%_))))
                        (let ((_%$%hd468415468436%_
                               (##car _%$%e468414468432%_))
                              (_%$%tl468416468439%_
                               (##cdr _%$%e468414468432%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468416468439%_))
                              (let ((_%$%e468417468442%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468416468439%_))))
                                (let ((_%$%hd468418468446%_
                                       (##car _%$%e468417468442%_))
                                      (_%$%tl468419468449%_
                                       (##cdr _%$%e468417468442%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468419468449%_))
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
                                                        (cons _%$%hd468418468446%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468411468425%_
                                         _%$%g468412468429%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468411468425%_ _%$%g468412468429%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468411468425%_ _%$%g468412468429%_))))))
          (declare (not safe))
          (_%$%g468410468466%_ _%$stx468407%_))))
    (define |gxc[:0:]#@interface|
      (lambda (_%$stx468470%_)
        (let* ((_%$%g468474468492%_
                (lambda (_%$%g468475468488%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468475468488%_))))
               (_%$%g468473468547%_
                (lambda (_%$%g468475468496%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468475468496%_))
                      (let ((_%$%e468478468499%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468475468496%_))))
                        (let ((_%$%hd468479468503%_
                               (##car _%$%e468478468499%_))
                              (_%$%tl468480468506%_
                               (##cdr _%$%e468478468499%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468480468506%_))
                              (let ((_%$%e468481468509%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468480468506%_))))
                                (let ((_%$%hd468482468513%_
                                       (##car _%$%e468481468509%_))
                                      (_%$%tl468483468516%_
                                       (##cdr _%$%e468481468509%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468483468516%_))
                                      (let ((_%$%e468484468519%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468483468516%_))))
                                        (let ((_%$%hd468485468523%_
                                               (##car _%$%e468484468519%_))
                                              (_%$%tl468486468526%_
                                               (##cdr _%$%e468484468519%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl468486468526%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!interface))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd468482468513%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd468485468523%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468474468492%_
                                                 _%$%g468475468496%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468474468492%_
                                         _%$%g468475468496%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468474468492%_ _%$%g468475468496%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468474468492%_ _%$%g468475468496%_))))))
          (declare (not safe))
          (_%$%g468473468547%_ _%$stx468470%_))))
    (define |gxc[:0:]#@lambda|
      (lambda (_%$stx468551%_)
        (let* ((_%__stx474010474012%_ _%$stx468551%_)
               (_%$%g468558468619%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474010474012%_)))))
          (let ((_%__kont474013474014%_
                 (lambda (_%$%g468560468857%_ _%$%g468561468859%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g468561468859%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g468560468857%_ '()))
                                     '())))))
                (_%__kont474015474016%_
                 (lambda (_%$%g468571468796%_
                          _%$%g468572468798%_
                          _%$%g468573468799%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g468573468799%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g468572468798%_ '()))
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
                                 (cons _%$%g468571468796%_ '()))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))))))
                (_%__kont474017474018%_
                 (lambda (_%$%g468590468720%_ _%$%g468591468722%_)
                   (cons _%$%g468591468722%_
                         (cons _%$%g468590468720%_ (cons '#f '())))))
                (_%__kont474019474020%_
                 (lambda (_%$%g468598468670%_
                          _%$%g468599468672%_
                          _%$%g468600468673%_)
                   (cons _%$%g468600468673%_
                         (cons _%$%g468599468672%_
                               (cons '#f
                                     (cons 'signature:
                                           (cons _%$%g468598468670%_
                                                 '()))))))))
            (let* ((_%__match474111474112%_
                    (lambda (_%$%e468601468626%_
                             _%$%hd468602468630%_
                             _%$%tl468603468633%_
                             _%$%e468604468636%_
                             _%$%hd468605468640%_
                             _%$%tl468606468643%_
                             _%$%e468607468646%_
                             _%$%hd468608468650%_
                             _%$%tl468609468653%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd468608468650%_))
                          (let ((_%$%e468610468656%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd468608468650%_))))
                            (if (equal? _%$%e468610468656%_ 'signature:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl468609468653%_))
                                    (let ((_%$%e468611468660%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl468609468653%_))))
                                      (let ((_%$%tl468613468667%_
                                             (##cdr _%$%e468611468660%_))
                                            (_%$%hd468612468664%_
                                             (##car _%$%e468611468660%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl468613468667%_))
                                            (_%__kont474019474020%_
                                             _%$%hd468612468664%_
                                             _%$%hd468605468640%_
                                             _%$%hd468602468630%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g468558468619%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g468558468619%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g468558468619%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468558468619%_)))))
                   (_%__match474105474106%_
                    (lambda (_%$%e468601468626%_
                             _%$%hd468602468630%_
                             _%$%tl468603468633%_
                             _%$%e468604468636%_
                             _%$%hd468605468640%_
                             _%$%tl468606468643%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468606468643%_))
                          (let ((_%$%e468607468646%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468606468643%_))))
                            (let ((_%$%tl468609468653%_
                                   (##cdr _%$%e468607468646%_))
                                  (_%$%hd468608468650%_
                                   (##car _%$%e468607468646%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd468608468650%_))
                                  (let ((_%$%e468610468656%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd468608468650%_))))
                                    (if (equal? _%$%e468610468656%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl468609468653%_))
                                            (let ((_%$%e468611468660%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl468609468653%_))))
                                              (let ((_%$%tl468613468667%_
                                                     (##cdr _%$%e468611468660%_))
                                                    (_%$%hd468612468664%_
                                                     (##car _%$%e468611468660%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl468613468667%_))
                                                    (_%__kont474019474020%_
                                                     _%$%hd468612468664%_
                                                     _%$%hd468605468640%_
                                                     _%$%hd468602468630%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g468558468619%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g468558468619%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468558468619%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g468558468619%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468558468619%_)))))
                   (_%__match474091474092%_
                    (lambda (_%$%e468592468700%_
                             _%$%hd468593468704%_
                             _%$%tl468594468707%_
                             _%$%e468595468710%_
                             _%$%hd468596468714%_
                             _%$%tl468597468717%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl468597468717%_))
                          (_%__kont474017474018%_
                           _%$%hd468596468714%_
                           _%$%hd468593468704%_)
                          (_%__match474105474106%_
                           _%$%e468592468700%_
                           _%$%hd468593468704%_
                           _%$%tl468594468707%_
                           _%$%e468595468710%_
                           _%$%hd468596468714%_
                           _%$%tl468597468717%_))))
                   (_%__match474059474060%_
                    (lambda (_%$%e468574468742%_
                             _%$%hd468575468746%_
                             _%$%tl468576468749%_
                             _%$%e468577468752%_
                             _%$%hd468578468756%_
                             _%$%tl468579468759%_
                             _%$%e468580468762%_
                             _%$%hd468581468766%_
                             _%$%tl468582468769%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468582468769%_))
                          (let ((_%$%e468583468772%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468582468769%_))))
                            (let ((_%$%tl468585468779%_
                                   (##cdr _%$%e468583468772%_))
                                  (_%$%hd468584468776%_
                                   (##car _%$%e468583468772%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd468584468776%_))
                                  (let ((_%$%e468586468782%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd468584468776%_))))
                                    (if (equal? _%$%e468586468782%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl468585468779%_))
                                            (let ((_%$%e468587468786%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl468585468779%_))))
                                              (let ((_%$%tl468589468793%_
                                                     (##cdr _%$%e468587468786%_))
                                                    (_%$%hd468588468790%_
                                                     (##car _%$%e468587468786%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl468589468793%_))
                                                    (_%__kont474015474016%_
                                                     _%$%hd468588468790%_
                                                     _%$%hd468581468766%_
                                                     _%$%hd468578468756%_)
                                                    (_%__match474111474112%_
                                                     _%$%e468574468742%_
                                                     _%$%hd468575468746%_
                                                     _%$%tl468576468749%_
                                                     _%$%e468577468752%_
                                                     _%$%hd468578468756%_
                                                     _%$%tl468579468759%_
                                                     _%$%e468580468762%_
                                                     _%$%hd468581468766%_
                                                     _%$%tl468582468769%_))))
                                            (_%__match474111474112%_
                                             _%$%e468574468742%_
                                             _%$%hd468575468746%_
                                             _%$%tl468576468749%_
                                             _%$%e468577468752%_
                                             _%$%hd468578468756%_
                                             _%$%tl468579468759%_
                                             _%$%e468580468762%_
                                             _%$%hd468581468766%_
                                             _%$%tl468582468769%_))
                                        (_%__match474111474112%_
                                         _%$%e468574468742%_
                                         _%$%hd468575468746%_
                                         _%$%tl468576468749%_
                                         _%$%e468577468752%_
                                         _%$%hd468578468756%_
                                         _%$%tl468579468759%_
                                         _%$%e468580468762%_
                                         _%$%hd468581468766%_
                                         _%$%tl468582468769%_)))
                                  (_%__match474111474112%_
                                   _%$%e468574468742%_
                                   _%$%hd468575468746%_
                                   _%$%tl468576468749%_
                                   _%$%e468577468752%_
                                   _%$%hd468578468756%_
                                   _%$%tl468579468759%_
                                   _%$%e468580468762%_
                                   _%$%hd468581468766%_
                                   _%$%tl468582468769%_))))
                          (_%__match474111474112%_
                           _%$%e468574468742%_
                           _%$%hd468575468746%_
                           _%$%tl468576468749%_
                           _%$%e468577468752%_
                           _%$%hd468578468756%_
                           _%$%tl468579468759%_
                           _%$%e468580468762%_
                           _%$%hd468581468766%_
                           _%$%tl468582468769%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474010474012%_))
                  (let ((_%$%e468562468827%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474010474012%_))))
                    (let ((_%$%tl468564468834%_ (##cdr _%$%e468562468827%_))
                          (_%$%hd468563468831%_ (##car _%$%e468562468827%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468564468834%_))
                          (let ((_%$%e468565468837%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468564468834%_))))
                            (let ((_%$%tl468567468844%_
                                   (##cdr _%$%e468565468837%_))
                                  (_%$%hd468566468841%_
                                   (##car _%$%e468565468837%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl468567468844%_))
                                  (let ((_%$%e468568468847%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl468567468844%_))))
                                    (let ((_%$%tl468570468854%_
                                           (##cdr _%$%e468568468847%_))
                                          (_%$%hd468569468851%_
                                           (##car _%$%e468568468847%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl468570468854%_))
                                          (_%__kont474013474014%_
                                           _%$%hd468569468851%_
                                           _%$%hd468566468841%_)
                                          (_%__match474059474060%_
                                           _%$%e468562468827%_
                                           _%$%hd468563468831%_
                                           _%$%tl468564468834%_
                                           _%$%e468565468837%_
                                           _%$%hd468566468841%_
                                           _%$%tl468567468844%_
                                           _%$%e468568468847%_
                                           _%$%hd468569468851%_
                                           _%$%tl468570468854%_))))
                                  (_%__match474091474092%_
                                   _%$%e468562468827%_
                                   _%$%hd468563468831%_
                                   _%$%tl468564468834%_
                                   _%$%e468565468837%_
                                   _%$%hd468566468841%_
                                   _%$%tl468567468844%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468558468619%_)))))
                  (let () (declare (not safe)) (_%$%g468558468619%_))))))))
    (define |gxc[:0:]#@case-lambda|
      (lambda (_%$stx468878%_)
        (let* ((_%$%g468882468911%_
                (lambda (_%$%g468883468907%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468883468907%_))))
               (_%$%g468881469016%_
                (lambda (_%$%g468883468915%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468883468915%_))
                      (let ((_%$%e468885468918%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468883468915%_))))
                        (let ((_%$%hd468886468922%_
                               (##car _%$%e468885468918%_))
                              (_%$%tl468887468925%_
                               (##cdr _%$%e468885468918%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl468887468925%_))
                              (let ((_g474871_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl468887468925%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target468888468928%_
                                         (##values-ref _g474871_ 0))
                                        (_%$%tl468890468931%_
                                         (##values-ref _g474871_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl468890468931%_))
                                        (letrec ((_%$%loop468891468934%_
                                                  (lambda (_%$%hd468889468938%_
                                                           _%$%clause468895468941%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd468889468938%_))
                                                        (let ((_%$%e468892468943%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd468889468938%_))))
                  (let ((_%$%lp-hd468893468947%_ (##car _%$%e468892468943%_))
                        (_%$%lp-tl468894468950%_ (##cdr _%$%e468892468943%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair/null? _%$%lp-hd468893468947%_))
                        (let ((_g474872_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-split-splice
                                  _%$%lp-hd468893468947%_
                                  '0))))
                          (begin
                            #!void
                            (let ((_%$%target468897468953%_
                                   (##values-ref _g474872_ 0))
                                  (_%$%tl468899468956%_
                                   (##values-ref _g474872_ 1)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl468899468956%_))
                                  (letrec ((_%$%loop468900468959%_
                                            (lambda (_%$%hd468898468963%_
                                                     _%$%clause468904468966%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%hd468898468963%_))
                                                  (let ((_%$%e468901468968%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%hd468898468963%_))))
                                                    (let ((_%$%lp-hd468902468972%_
                                                           (##car _%$%e468901468968%_))
                                                          (_%$%lp-tl468903468975%_
                                                           (##cdr _%$%e468901468968%_)))
                                                      (let ((__tmp474873
                                                             (cons _%$%lp-hd468902468972%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause468904468966%_)))
                (declare (not safe))
                (_%$%loop468900468959%_ _%$%lp-tl468903468975%_ __tmp474873))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%clause468905468978%_
                                                          (reverse _%$%clause468904468966%_))
                                                         (__tmp474874
                                                          (cons _%$%clause468905468978%_
                                                                _%$%clause468895468941%_)))
                                                    (declare (not safe))
                                                    (_%$%loop468891468934%_
                                                     _%$%lp-tl468894468950%_
                                                     __tmp474874))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop468900468959%_
                                       _%$%target468897468953%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g468882468911%_
                                     _%$%g468883468915%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g468882468911%_ _%$%g468883468915%_)))))
                (let ((_%$%clause468896468981%_
                       (reverse _%$%clause468895468941%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (let ((__tmp474875
                                           (lambda (_%$%g468999469004%_
                                                    _%$%g469000469007%_)
                                             (cons (cons (let ()
                                                           (declare (not safe))
                                                           (gx#datum->syntax__0
                                                            '#f
                                                            '@lambda))
                                                         (let ((__tmp474876
                                                                (lambda (_%$%g469001469010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g469002469013%_)
                          (cons _%$%g469001469010%_ _%$%g469002469013%_))))
                   (declare (not safe))
                   (foldr__0 __tmp474876 '() _%$%g468999469004%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g469000469007%_))))
                                      (declare (not safe))
                                      (foldr__0
                                       __tmp474875
                                       '()
                                       _%$%clause468896468981%_)))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop468891468934%_
                                             _%$%target468888468928%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468882468911%_
                                           _%$%g468883468915%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468882468911%_ _%$%g468883468915%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468882468911%_ _%$%g468883468915%_))))))
          (declare (not safe))
          (_%$%g468881469016%_ _%$stx468878%_))))
    (define |gxc[:0:]#@kw-lambda|
      (lambda (_%$stx469022%_)
        (let* ((_%$%g469026469044%_
                (lambda (_%$%g469027469040%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469027469040%_))))
               (_%$%g469025469099%_
                (lambda (_%$%g469027469048%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469027469048%_))
                      (let ((_%$%e469030469051%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469027469048%_))))
                        (let ((_%$%hd469031469055%_
                               (##car _%$%e469030469051%_))
                              (_%$%tl469032469058%_
                               (##cdr _%$%e469030469051%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469032469058%_))
                              (let ((_%$%e469033469061%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469032469058%_))))
                                (let ((_%$%hd469034469065%_
                                       (##car _%$%e469033469061%_))
                                      (_%$%tl469035469068%_
                                       (##cdr _%$%e469033469061%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469035469068%_))
                                      (let ((_%$%e469036469071%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469035469068%_))))
                                        (let ((_%$%hd469037469075%_
                                               (##car _%$%e469036469071%_))
                                              (_%$%tl469038469078%_
                                               (##cdr _%$%e469036469071%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469038469078%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd469034469065%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd469037469075%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469026469044%_
                                                 _%$%g469027469048%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469026469044%_
                                         _%$%g469027469048%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469026469044%_ _%$%g469027469048%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469026469044%_ _%$%g469027469048%_))))))
          (declare (not safe))
          (_%$%g469025469099%_ _%$stx469022%_))))
    (define |gxc[:0:]#@kw-lambda-dispatch|
      (lambda (_%$stx469103%_)
        (let* ((_%$%g469107469125%_
                (lambda (_%$%g469108469121%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469108469121%_))))
               (_%$%g469106469180%_
                (lambda (_%$%g469108469129%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469108469129%_))
                      (let ((_%$%e469111469132%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469108469129%_))))
                        (let ((_%$%hd469112469136%_
                               (##car _%$%e469111469132%_))
                              (_%$%tl469113469139%_
                               (##cdr _%$%e469111469132%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469113469139%_))
                              (let ((_%$%e469114469142%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469113469139%_))))
                                (let ((_%$%hd469115469146%_
                                       (##car _%$%e469114469142%_))
                                      (_%$%tl469116469149%_
                                       (##cdr _%$%e469114469142%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469116469149%_))
                                      (let ((_%$%e469117469152%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469116469149%_))))
                                        (let ((_%$%hd469118469156%_
                                               (##car _%$%e469117469152%_))
                                              (_%$%tl469119469159%_
                                               (##cdr _%$%e469117469152%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469119469159%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda-primary))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd469115469146%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd469118469156%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469107469125%_
                                                 _%$%g469108469129%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469107469125%_
                                         _%$%g469108469129%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469107469125%_ _%$%g469108469129%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469107469125%_ _%$%g469108469129%_))))))
          (declare (not safe))
          (_%$%g469106469180%_ _%$stx469103%_))))
    (define |gxc[:0:]#declare-inline-rules!|
      (lambda (_%$stx469184%_)
        (let* ((_%$%g469188469217%_
                (lambda (_%$%g469189469213%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469189469213%_))))
               (_%$%g469187469313%_
                (lambda (_%$%g469189469221%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469189469221%_))
                      (let ((_%$%e469192469224%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469189469221%_))))
                        (let ((_%$%hd469193469228%_
                               (##car _%$%e469192469224%_))
                              (_%$%tl469194469231%_
                               (##cdr _%$%e469192469224%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl469194469231%_))
                              (let ((_g474877_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl469194469231%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target469195469234%_
                                         (##values-ref _g474877_ 0))
                                        (_%$%tl469197469237%_
                                         (##values-ref _g474877_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl469197469237%_))
                                        (letrec ((_%$%loop469198469240%_
                                                  (lambda (_%$%hd469196469244%_
                                                           _%$%rule469202469247%_
                                                           _%$%proc469203469248%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd469196469244%_))
                                                        (let ((_%$%e469199469250%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd469196469244%_))))
                  (let ((_%$%lp-hd469200469254%_ (##car _%$%e469199469250%_))
                        (_%$%lp-tl469201469257%_ (##cdr _%$%e469199469250%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd469200469254%_))
                        (let ((_%$%e469206469260%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd469200469254%_))))
                          (let ((_%$%hd469207469264%_
                                 (##car _%$%e469206469260%_))
                                (_%$%tl469208469267%_
                                 (##cdr _%$%e469206469260%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl469208469267%_))
                                (let ((_%$%e469209469270%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl469208469267%_))))
                                  (let ((_%$%hd469210469274%_
                                         (##car _%$%e469209469270%_))
                                        (_%$%tl469211469277%_
                                         (##cdr _%$%e469209469270%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl469211469277%_))
                                        (let ((__tmp474879
                                               (cons _%$%hd469210469274%_
                                                     _%$%rule469202469247%_))
                                              (__tmp474878
                                               (cons _%$%hd469207469264%_
                                                     _%$%proc469203469248%_)))
                                          (declare (not safe))
                                          (_%$%loop469198469240%_
                                           _%$%lp-tl469201469257%_
                                           __tmp474879
                                           __tmp474878))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469188469217%_
                                           _%$%g469189469221%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469188469217%_ _%$%g469189469221%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g469188469217%_ _%$%g469189469221%_)))))
                (let ((_%$%rule469204469280%_ (reverse _%$%rule469202469247%_))
                      (_%$%proc469205469282%_
                       (reverse _%$%proc469203469248%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%rule469204469280%_
                             _%$%proc469205469282%_))
                          (let ((__tmp474880
                                 (lambda (_%$%g469301469305%_
                                          _%$%g469302469308%_
                                          _%$%g469303469310%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-inline-rule!))
                                               (cons _%$%g469302469308%_
                                                     (cons _%$%g469301469305%_
                                                           '())))
                                         _%$%g469303469310%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp474880
                             '()
                             _%$%rule469204469280%_
                             _%$%proc469205469282%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop469198469240%_
                                             _%$%target469195469234%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469188469217%_
                                           _%$%g469189469221%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469188469217%_ _%$%g469189469221%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469188469217%_ _%$%g469189469221%_))))))
          (declare (not safe))
          (_%$%g469187469313%_ _%$stx469184%_))))
    (define |gxc[:0:]#declare-inline-rule!|
      (lambda (_%$stx469318%_)
        (let* ((_%$%g469322469340%_
                (lambda (_%$%g469323469336%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469323469336%_))))
               (_%$%g469321469395%_
                (lambda (_%$%g469323469344%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469323469344%_))
                      (let ((_%$%e469326469347%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469323469344%_))))
                        (let ((_%$%hd469327469351%_
                               (##car _%$%e469326469347%_))
                              (_%$%tl469328469354%_
                               (##cdr _%$%e469326469347%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469328469354%_))
                              (let ((_%$%e469329469357%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469328469354%_))))
                                (let ((_%$%hd469330469361%_
                                       (##car _%$%e469329469357%_))
                                      (_%$%tl469331469364%_
                                       (##cdr _%$%e469329469357%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl469331469364%_))
                                      (let ((_%$%e469332469367%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl469331469364%_))))
                                        (let ((_%$%hd469333469371%_
                                               (##car _%$%e469332469367%_))
                                              (_%$%tl469334469374%_
                                               (##cdr _%$%e469332469367%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl469334469374%_))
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
                                                (cons _%$%hd469330469361%_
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
                          (cons _%$%hd469333469371%_ '()))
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
                                (cons _%$%hd469330469361%_ '()))
                          (cons '"; ignoring inline rule" '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469322469340%_
                                                 _%$%g469323469344%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469322469340%_
                                         _%$%g469323469344%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469322469340%_ _%$%g469323469344%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469322469340%_ _%$%g469323469344%_))))))
          (declare (not safe))
          (_%$%g469321469395%_ _%$stx469318%_))))
    (define |gxc[:0:]#declare-primitive-predicates|
      (lambda (_%$stx469399%_)
        (let* ((_%__stx474128474130%_ _%$stx469399%_)
               (_%$%g469404469429%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474128474130%_)))))
          (let ((_%__kont474131474132%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont474133474134%_
                 (lambda (_%$%g469409469476%_
                          _%$%g469410469478%_
                          _%$%g469411469479%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-predicate))
                                     (cons _%$%g469411469479%_
                                           (cons _%$%g469410469478%_ '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-predicates))
                                           _%$%g469409469476%_)
                                     '()))))))
            (let ((_%__match474149474150%_
                   (lambda (_%$%e469412469436%_
                            _%$%hd469413469440%_
                            _%$%tl469414469443%_)
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-pair? _%$%tl469414469443%_))
                         (let ((_%$%e469415469446%_
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-e _%$%tl469414469443%_))))
                           (let ((_%$%tl469417469453%_
                                  (##cdr _%$%e469415469446%_))
                                 (_%$%hd469416469450%_
                                  (##car _%$%e469415469446%_)))
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%hd469416469450%_))
                                 (let ((_%$%e469418469456%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%hd469416469450%_))))
                                   (let ((_%$%tl469420469463%_
                                          (##cdr _%$%e469418469456%_))
                                         (_%$%hd469419469460%_
                                          (##car _%$%e469418469456%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl469420469463%_))
                                         (let ((_%$%e469421469466%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl469420469463%_))))
                                           (let ((_%$%tl469423469473%_
                                                  (##cdr _%$%e469421469466%_))
                                                 (_%$%hd469422469470%_
                                                  (##car _%$%e469421469466%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-null?
                                                    _%$%tl469423469473%_))
                                                 (_%__kont474133474134%_
                                                  _%$%tl469417469453%_
                                                  _%$%hd469422469470%_
                                                  _%$%hd469419469460%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g469404469429%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g469404469429%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g469404469429%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g469404469429%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474128474130%_))
                  (let ((_%$%e469406469505%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474128474130%_))))
                    (let ((_%$%tl469408469512%_ (##cdr _%$%e469406469505%_))
                          (_%$%hd469407469509%_ (##car _%$%e469406469505%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469408469512%_))
                          (_%__kont474131474132%_)
                          (_%__match474149474150%_
                           _%$%e469406469505%_
                           _%$%hd469407469509%_
                           _%$%tl469408469512%_))))
                  (let () (declare (not safe)) (_%$%g469404469429%_))))))))
    (define |gxc[:0:]#declare-primitive-procedures|
      (lambda (_%$stx469523%_)
        (let* ((_%__stx474172474174%_ _%$stx469523%_)
               (_%$%g469528469559%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474172474174%_)))))
          (let ((_%__kont474175474176%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont474177474178%_
                 (lambda (_%$%g469533469624%_
                          _%$%g469534469626%_
                          _%$%g469535469627%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-procedure))
                                     (cons _%$%g469535469627%_
                                           (let ((__tmp474881
                                                  (lambda (_%$%g469647469650%_
                                                           _%$%g469648469653%_)
                                                    (cons _%$%g469647469650%_
                                                          _%$%g469648469653%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp474881
                                              '()
                                              _%$%g469534469626%_))))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-procedures))
                                           _%$%g469533469624%_)
                                     '()))))))
            (let* ((_%__match474215474216%_
                    (lambda (_%$%e469536469566%_
                             _%$%hd469537469570%_
                             _%$%tl469538469573%_
                             _%$%e469539469576%_
                             _%$%hd469540469580%_
                             _%$%tl469541469583%_
                             _%$%e469542469586%_
                             _%$%hd469543469590%_
                             _%$%tl469544469593%_
                             _%__splice474179474180%_
                             _%$%target469545469596%_
                             _%$%tl469547469599%_)
                      (letrec ((_%$%loop469548469602%_
                                (lambda (_%$%hd469546469606%_
                                         _%$%sig469552469609%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469546469606%_))
                                      (let ((_%$%e469549469611%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469546469606%_))))
                                        (let ((_%$%lp-tl469551469618%_
                                               (##cdr _%$%e469549469611%_))
                                              (_%$%lp-hd469550469615%_
                                               (##car _%$%e469549469611%_)))
                                          (let ((__tmp474882
                                                 (cons _%$%lp-hd469550469615%_
                                                       _%$%sig469552469609%_)))
                                            (declare (not safe))
                                            (_%$%loop469548469602%_
                                             _%$%lp-tl469551469618%_
                                             __tmp474882))))
                                      (let ((_%$%sig469553469621%_
                                             (reverse _%$%sig469552469609%_)))
                                        (_%__kont474177474178%_
                                         _%$%tl469541469583%_
                                         _%$%sig469553469621%_
                                         _%$%hd469543469590%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469548469602%_
                           _%$%target469545469596%_
                           '())))))
                   (_%__match474195474196%_
                    (lambda (_%$%e469536469566%_
                             _%$%hd469537469570%_
                             _%$%tl469538469573%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469538469573%_))
                          (let ((_%$%e469539469576%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469538469573%_))))
                            (let ((_%$%tl469541469583%_
                                   (##cdr _%$%e469539469576%_))
                                  (_%$%hd469540469580%_
                                   (##car _%$%e469539469576%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%hd469540469580%_))
                                  (let ((_%$%e469542469586%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%hd469540469580%_))))
                                    (let ((_%$%tl469544469593%_
                                           (##cdr _%$%e469542469586%_))
                                          (_%$%hd469543469590%_
                                           (##car _%$%e469542469586%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair/null?
                                             _%$%tl469544469593%_))
                                          (let ((_%__splice474179474180%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl469544469593%_
                                                    '0))))
                                            (let ((_%$%tl469547469599%_
                                                   (##vector-ref
                                                    _%__splice474179474180%_
                                                    '1))
                                                  (_%$%target469545469596%_
                                                   (##vector-ref
                                                    _%__splice474179474180%_
                                                    '0)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl469547469599%_))
                                                  (_%__match474215474216%_
                                                   _%$%e469536469566%_
                                                   _%$%hd469537469570%_
                                                   _%$%tl469538469573%_
                                                   _%$%e469539469576%_
                                                   _%$%hd469540469580%_
                                                   _%$%tl469541469583%_
                                                   _%$%e469542469586%_
                                                   _%$%hd469543469590%_
                                                   _%$%tl469544469593%_
                                                   _%__splice474179474180%_
                                                   _%$%target469545469596%_
                                                   _%$%tl469547469599%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g469528469559%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469528469559%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469528469559%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469528469559%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474172474174%_))
                  (let ((_%$%e469530469663%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474172474174%_))))
                    (let ((_%$%tl469532469670%_ (##cdr _%$%e469530469663%_))
                          (_%$%hd469531469667%_ (##car _%$%e469530469663%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469532469670%_))
                          (_%__kont474175474176%_)
                          (_%__match474195474196%_
                           _%$%e469530469663%_
                           _%$%hd469531469667%_
                           _%$%tl469532469670%_))))
                  (let () (declare (not safe)) (_%$%g469528469559%_))))))))
    (define |gxc[:0:]#declare-primitive-procedure|
      (lambda (_%$stx469682%_)
        (let* ((_%__stx474218474220%_ _%$stx469682%_)
               (_%$%g469687469734%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474218474220%_)))))
          (let ((_%__kont474221474222%_
                 (lambda (_%$%g469689469892%_ _%$%g469690469894%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'declare-primitive-case-lambda))
                         (cons _%$%g469690469894%_
                               (let ((__tmp474883
                                      (lambda (_%$%g469914469917%_
                                               _%$%g469915469920%_)
                                        (cons _%$%g469914469917%_
                                              _%$%g469915469920%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp474883
                                  '()
                                  _%$%g469689469892%_))))))
                (_%__kont474225474226%_
                 (lambda (_%$%g469712469789%_ _%$%g469713469791%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'declare-primitive-lambda))
                         (cons _%$%g469713469791%_
                               (let ((__tmp474884
                                      (lambda (_%$%g469808469811%_
                                               _%$%g469809469814%_)
                                        (cons _%$%g469808469811%_
                                              _%$%g469809469814%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp474884
                                  '()
                                  _%$%g469712469789%_)))))))
            (let* ((_%__match474285474286%_
                    (lambda (_%$%e469714469741%_
                             _%$%hd469715469745%_
                             _%$%tl469716469748%_
                             _%$%e469717469751%_
                             _%$%hd469718469755%_
                             _%$%tl469719469758%_
                             _%__splice474227474228%_
                             _%$%target469720469761%_
                             _%$%tl469722469764%_)
                      (letrec ((_%$%loop469723469767%_
                                (lambda (_%$%hd469721469771%_
                                         _%$%sig469727469774%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469721469771%_))
                                      (let ((_%$%e469724469776%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469721469771%_))))
                                        (let ((_%$%lp-tl469726469783%_
                                               (##cdr _%$%e469724469776%_))
                                              (_%$%lp-hd469725469780%_
                                               (##car _%$%e469724469776%_)))
                                          (let ((__tmp474885
                                                 (cons _%$%lp-hd469725469780%_
                                                       _%$%sig469727469774%_)))
                                            (declare (not safe))
                                            (_%$%loop469723469767%_
                                             _%$%lp-tl469726469783%_
                                             __tmp474885))))
                                      (let ((_%$%sig469728469786%_
                                             (reverse _%$%sig469727469774%_)))
                                        (_%__kont474225474226%_
                                         _%$%sig469728469786%_
                                         _%$%hd469718469755%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469723469767%_
                           _%$%target469720469761%_
                           '())))))
                   (_%__match474277474278%_
                    (lambda (_%$%e469714469741%_
                             _%$%hd469715469745%_
                             _%$%tl469716469748%_
                             _%$%e469717469751%_
                             _%$%hd469718469755%_
                             _%$%tl469719469758%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair/null? _%$%tl469719469758%_))
                          (let ((_%__splice474227474228%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-split-splice->vector
                                    _%$%tl469719469758%_
                                    '0))))
                            (let ((_%$%tl469722469764%_
                                   (##vector-ref _%__splice474227474228%_ '1))
                                  (_%$%target469720469761%_
                                   (##vector-ref _%__splice474227474228%_ '0)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl469722469764%_))
                                  (_%__match474285474286%_
                                   _%$%e469714469741%_
                                   _%$%hd469715469745%_
                                   _%$%tl469716469748%_
                                   _%$%e469717469751%_
                                   _%$%hd469718469755%_
                                   _%$%tl469719469758%_
                                   _%__splice474227474228%_
                                   _%$%target469720469761%_
                                   _%$%tl469722469764%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469687469734%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469687469734%_)))))
                   (_%__match474265474266%_
                    (lambda (_%$%e469691469824%_
                             _%$%hd469692469828%_
                             _%$%tl469693469831%_
                             _%$%e469694469834%_
                             _%$%hd469695469838%_
                             _%$%tl469696469841%_
                             _%$%e469697469844%_
                             _%$%hd469698469848%_
                             _%$%tl469699469851%_
                             _%$%e469700469854%_
                             _%$%hd469701469858%_
                             _%$%tl469702469861%_
                             _%__splice474223474224%_
                             _%$%target469703469864%_
                             _%$%tl469705469867%_)
                      (letrec ((_%$%loop469706469870%_
                                (lambda (_%$%hd469704469874%_
                                         _%$%sig469710469877%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469704469874%_))
                                      (let ((_%$%e469707469879%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469704469874%_))))
                                        (let ((_%$%lp-tl469709469886%_
                                               (##cdr _%$%e469707469879%_))
                                              (_%$%lp-hd469708469883%_
                                               (##car _%$%e469707469879%_)))
                                          (let ((__tmp474886
                                                 (cons _%$%lp-hd469708469883%_
                                                       _%$%sig469710469877%_)))
                                            (declare (not safe))
                                            (_%$%loop469706469870%_
                                             _%$%lp-tl469709469886%_
                                             __tmp474886))))
                                      (let ((_%$%sig469711469889%_
                                             (reverse _%$%sig469710469877%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl469699469851%_))
                                            (_%__kont474221474222%_
                                             _%$%sig469711469889%_
                                             _%$%hd469695469838%_)
                                            (_%__match474277474278%_
                                             _%$%e469691469824%_
                                             _%$%hd469692469828%_
                                             _%$%tl469693469831%_
                                             _%$%e469694469834%_
                                             _%$%hd469695469838%_
                                             _%$%tl469696469841%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469706469870%_
                           _%$%target469703469864%_
                           '()))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474218474220%_))
                  (let ((_%$%e469691469824%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474218474220%_))))
                    (let ((_%$%tl469693469831%_ (##cdr _%$%e469691469824%_))
                          (_%$%hd469692469828%_ (##car _%$%e469691469824%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469693469831%_))
                          (let ((_%$%e469694469834%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469693469831%_))))
                            (let ((_%$%tl469696469841%_
                                   (##cdr _%$%e469694469834%_))
                                  (_%$%hd469695469838%_
                                   (##car _%$%e469694469834%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl469696469841%_))
                                  (let ((_%$%e469697469844%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl469696469841%_))))
                                    (let ((_%$%tl469699469851%_
                                           (##cdr _%$%e469697469844%_))
                                          (_%$%hd469698469848%_
                                           (##car _%$%e469697469844%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd469698469848%_))
                                          (let ((_%$%e469700469854%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd469698469848%_))))
                                            (let ((_%$%tl469702469861%_
                                                   (##cdr _%$%e469700469854%_))
                                                  (_%$%hd469701469858%_
                                                   (##car _%$%e469700469854%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd469701469858%_))
                                                  (if (let ((__tmp474887
                                                             |gxc[1]#_g474888_|))
                                                        (declare (not safe))
                                                        (gx#free-identifier=?
                                                         __tmp474887
                                                         _%$%hd469701469858%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair/null?
                                                             _%$%tl469702469861%_))
                                                          (let ((_%__splice474223474224%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-split-splice->vector
                            _%$%tl469702469861%_
                            '0))))
                    (let ((_%$%tl469705469867%_
                           (##vector-ref _%__splice474223474224%_ '1))
                          (_%$%target469703469864%_
                           (##vector-ref _%__splice474223474224%_ '0)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469705469867%_))
                          (_%__match474265474266%_
                           _%$%e469691469824%_
                           _%$%hd469692469828%_
                           _%$%tl469693469831%_
                           _%$%e469694469834%_
                           _%$%hd469695469838%_
                           _%$%tl469696469841%_
                           _%$%e469697469844%_
                           _%$%hd469698469848%_
                           _%$%tl469699469851%_
                           _%$%e469700469854%_
                           _%$%hd469701469858%_
                           _%$%tl469702469861%_
                           _%__splice474223474224%_
                           _%$%target469703469864%_
                           _%$%tl469705469867%_)
                          (_%__match474277474278%_
                           _%$%e469691469824%_
                           _%$%hd469692469828%_
                           _%$%tl469693469831%_
                           _%$%e469694469834%_
                           _%$%hd469695469838%_
                           _%$%tl469696469841%_))))
                  (_%__match474277474278%_
                   _%$%e469691469824%_
                   _%$%hd469692469828%_
                   _%$%tl469693469831%_
                   _%$%e469694469834%_
                   _%$%hd469695469838%_
                   _%$%tl469696469841%_))
              (_%__match474277474278%_
               _%$%e469691469824%_
               _%$%hd469692469828%_
               _%$%tl469693469831%_
               _%$%e469694469834%_
               _%$%hd469695469838%_
               _%$%tl469696469841%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match474277474278%_
                                                   _%$%e469691469824%_
                                                   _%$%hd469692469828%_
                                                   _%$%tl469693469831%_
                                                   _%$%e469694469834%_
                                                   _%$%hd469695469838%_
                                                   _%$%tl469696469841%_))))
                                          (_%__match474277474278%_
                                           _%$%e469691469824%_
                                           _%$%hd469692469828%_
                                           _%$%tl469693469831%_
                                           _%$%e469694469834%_
                                           _%$%hd469695469838%_
                                           _%$%tl469696469841%_))))
                                  (_%__match474277474278%_
                                   _%$%e469691469824%_
                                   _%$%hd469692469828%_
                                   _%$%tl469693469831%_
                                   _%$%e469694469834%_
                                   _%$%hd469695469838%_
                                   _%$%tl469696469841%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469687469734%_)))))
                  (let () (declare (not safe)) (_%$%g469687469734%_))))))))
    (define |gxc[1]#verify-procedure!|
      (lambda (_%ctx471370%_ _%id471372%_)
        (let ((_%proc471376%_
               (let ((__tmp474889
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id471372%_)))))
                 (declare (not safe))
                 (with-catch false __tmp474889))))
          (if (procedure? _%proc471376%_)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown procedure"
                 _%ctx471370%_
                 _%id471372%_))))))
    (define |gxc[1]#verify-class!|
      (lambda (_%ctx471361%_ _%id471363%_)
        (let ((_%klass471367%_
               (let ((__tmp474890
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id471363%_)))))
                 (declare (not safe))
                 (with-catch false __tmp474890))))
          (if (##structure-instance-of? _%klass471367%_ 'class)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown class"
                 _%ctx471361%_
                 _%id471363%_))))))
    (define |gxc[1]#primitive-type-term|
      (lambda (_%ctx471137%_ _%spec471139%_)
        (letrec ((_%project471141%_
                  (lambda (_%type471221%_)
                    (let* ((_%$%g471223471247%_
                            (let ((__method474849
                                   (let ()
                                     (declare (not safe))
                                     (method-ref _%type471221%_ ':type))))
                              (if __method474849
                                  (let ()
                                    (declare (not safe))
                                    (__method474849 _%type471221%_))
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (error '"Missing method"
                                             _%type471221%_
                                             ':type))
                                    '#!void))))
                           (_%$%else471227471259%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Unsupported primitive signature type"
                                 _%ctx471137%_
                                 _%spec471139%_)))))
                      (let ((_%$%K471239471330%_
                             (lambda (_%args471325%_
                                      _%base471327%_
                                      _%name471328%_)
                               (cons 'application
                                     (cons _%name471328%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (_%project471141%_
                                                    _%base471327%_))
                                                 (map _%project471141%_
                                                      _%args471325%_))))))
                            (_%$%K471232471300%_
                             (lambda (_%descriptor471297%_)
                               (##structure-ref
                                (let ()
                                  (declare (not safe))
                                  (gx#resolve-identifier__0
                                   _%descriptor471297%_))
                                '1
                                gx#binding::t
                                '#f)))
                            (_%$%K471229471269%_
                             (lambda (_%args471265%_ _%tag471267%_)
                               (cons _%tag471267%_
                                     (map _%project471141%_ _%args471265%_)))))
                        (let* ((_%__match474327474328%_
                                (lambda (_%$%hd471230471273%_
                                         _%$%tl471231471276%_)
                                  (if (##eq? _%$%hd471230471273%_ 'values)
                                      (let ((_%tag471279%_
                                             _%$%hd471230471273%_)
                                            (_%args471288%_
                                             _%$%tl471231471276%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K471229471269%_
                                           _%args471288%_
                                           _%tag471279%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else471227471259%_)))))
                               (_%__match474323474324%_
                                (lambda (_%$%hd471230471273%_
                                         _%$%tl471231471276%_)
                                  (if (##eq? _%$%hd471230471273%_ 'union)
                                      (let ((_%tag471279%_
                                             _%$%hd471230471273%_)
                                            (_%args471285%_
                                             _%$%tl471231471276%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K471229471269%_
                                           _%args471285%_
                                           _%tag471279%_)))
                                      (_%__match474327474328%_
                                       _%$%hd471230471273%_
                                       _%$%tl471231471276%_)))))
                          (if (pair? _%$%g471223471247%_)
                              (let ((_%$%tl471241471337%_
                                     (##cdr _%$%g471223471247%_))
                                    (_%$%hd471240471334%_
                                     (##car _%$%g471223471247%_)))
                                (if (##eq? _%$%hd471240471334%_ 'application)
                                    (if (pair? _%$%tl471241471337%_)
                                        (let ((_%$%tl471243471343%_
                                               (##cdr _%$%tl471241471337%_))
                                              (_%$%hd471242471340%_
                                               (##car _%$%tl471241471337%_)))
                                          (if (pair? _%$%tl471243471343%_)
                                              (let ((_%$%tl471245471352%_
                                                     (##cdr _%$%tl471243471343%_))
                                                    (_%$%hd471244471349%_
                                                     (##car _%$%tl471243471343%_)))
                                                (let ((_%name471346%_
                                                       _%$%hd471242471340%_)
                                                      (_%base471355%_
                                                       _%$%hd471244471349%_)
                                                      (_%args471358%_
                                                       _%$%tl471245471352%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K471239471330%_
                                                     _%args471358%_
                                                     _%base471355%_
                                                     _%name471346%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else471227471259%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else471227471259%_)))
                                    (if (##eq? _%$%hd471240471334%_ 'class)
                                        (if (pair? _%$%tl471241471337%_)
                                            (let ((_%$%tl471236471310%_
                                                   (##cdr _%$%tl471241471337%_)))
                                              (if (pair? _%$%tl471236471310%_)
                                                  (let* ((_%$%hd471237471314%_
                                                          (##car _%$%tl471236471310%_))
                                                         (_%descriptor471318%_
                                                          _%$%hd471237471314%_))
                                                    (declare (not safe))
                                                    (_%$%K471232471300%_
                                                     _%descriptor471318%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else471227471259%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else471227471259%_)))
                                        (if (##eq? _%$%hd471240471334%_
                                                   'nullable)
                                            (let ((_%tag471279%_
                                                   _%$%hd471240471334%_)
                                                  (_%args471282%_
                                                   _%$%tl471241471337%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K471229471269%_
                                                 _%args471282%_
                                                 _%tag471279%_)))
                                            (_%__match474323474324%_
                                             _%$%hd471240471334%_
                                             _%$%tl471241471337%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else471227471259%_)))))))))
          (let* ((_%__stx474332474334%_ _%spec471139%_)
                 (_%$%g471145471159%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx474332474334%_)))))
            (let ((_%__kont474335474336%_
                   (lambda (_%$%g471147471201%_)
                     (cons 'soft
                           (cons (|gxc[1]#primitive-type-term|
                                  _%ctx471137%_
                                  _%$%g471147471201%_)
                                 '()))))
                  (_%__kont474337474338%_
                   (lambda ()
                     (if (or (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%spec471139%_))
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeReference[1]#type-identifier?|
                                _%spec471139%_)))
                         (let ((__tmp474891
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                   _%ctx471137%_
                                   _%spec471139%_))))
                           (declare (not safe))
                           (_%project471141%_ __tmp474891))
                         (begin
                           (|gxc[1]#verify-class!|
                            _%ctx471137%_
                            _%spec471139%_)
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%spec471139%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474332474334%_))
                  (let ((_%$%e471148471181%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474332474334%_))))
                    (let ((_%$%tl471150471188%_ (##cdr _%$%e471148471181%_))
                          (_%$%hd471149471185%_ (##car _%$%e471148471181%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd471149471185%_))
                          (if (let ((__tmp474892 |gxc[1]#_g474893_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp474892
                                 _%$%hd471149471185%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl471150471188%_))
                                  (let ((_%$%e471151471191%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl471150471188%_))))
                                    (let ((_%$%tl471153471198%_
                                           (##cdr _%$%e471151471191%_))
                                          (_%$%hd471152471195%_
                                           (##car _%$%e471151471191%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl471153471198%_))
                                          (_%__kont474335474336%_
                                           _%$%hd471152471195%_)
                                          (_%__kont474337474338%_))))
                                  (_%__kont474337474338%_))
                              (_%__kont474337474338%_))
                          (_%__kont474337474338%_))))
                  (_%__kont474337474338%_)))))))
    (define |gxc[1]#parse-signature|
      (lambda (_%ctx470318%_ _%proc470320%_ _%sig470321%_)
        (letrec ((_%signature-arity470323%_
                  (lambda (_%args471069%_)
                    (let _%loop471072%_ ((_%rest471075%_ _%args471069%_)
                                         (_%count471077%_ '0))
                      (let* ((_%$%rest471078471089%_ _%rest471075%_)
                             (_%$%E471082471095%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%rest471078471089%_
                                         '([_ . rest])
                                         '([])
                                         '(_)))
                                '#!void)))
                        (let ((_%$%K471085471126%_
                               (lambda (_%rest471123%_)
                                 (let ((__tmp474894 (fx+ _%count471077%_ '1)))
                                   (declare (not safe))
                                   (_%loop471072%_
                                    _%rest471123%_
                                    __tmp474894))))
                              (_%$%K471084471115%_ (lambda () _%count471077%_))
                              (_%$%K471083471103%_
                               (lambda () (cons _%count471077%_ '()))))
                          (let ((_%$%try-match471080471119%_
                                 (lambda ()
                                   (if (null? _%$%rest471078471089%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471084471115%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471083471103%_))))))
                            (if (pair? _%$%rest471078471089%_)
                                (let* ((_%$%tl471087471130%_
                                        (##cdr _%$%rest471078471089%_))
                                       (_%rest471134%_ _%$%tl471087471130%_))
                                  (declare (not safe))
                                  (_%$%K471085471126%_ _%rest471134%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match471080471119%_)))))))))
                 (_%make-signature470325%_
                  (lambda (_%args470882%_
                           _%return470884%_
                           _%effect470885%_
                           _%unchecked470886%_)
                    (letrec* ((_%domain470888%_
                               (lambda (_%formals471060%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%formals471060%_))
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%ctx470318%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-car _%formals471060%_)))
                                           (let ((__tmp474895
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-cdr
                                                     _%formals471060%_))))
                                             (declare (not safe))
                                             (_%domain470888%_ __tmp474895)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-null? _%formals471060%_))
                                         '()
                                         (|gxc[1]#primitive-type-term|
                                          _%ctx470318%_
                                          _%formals471060%_)))))
                              (_g474896_
                               (let ((_g474897_
                                      (if _%unchecked470886%_
                                          (|gxc[1]#verify-procedure!|
                                           _%ctx470318%_
                                           _%unchecked470886%_)
                                          '#!void)))
                                 #!void
                                 _g474897_))
                              (_%soft-rest?470890%_
                               (let* ((_%__stx474368474370%_ _%args470882%_)
                                      (_%$%g471001471014%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx474368474370%_)))))
                                 (let ((_%__kont474371474372%_ (lambda () '#t))
                                       (_%__kont474373474374%_
                                        (lambda () '#f)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-pair? _%__stx474368474370%_))
                                       (let ((_%$%e471003471032%_
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-e
                                                 _%__stx474368474370%_))))
                                         (let ((_%$%tl471005471039%_
                                                (##cdr _%$%e471003471032%_))
                                               (_%$%hd471004471036%_
                                                (##car _%$%e471003471032%_)))
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#identifier?
                                                  _%$%hd471004471036%_))
                                               (if (let ((__tmp474899
                                                          |gxc[1]#_g474900_|))
                                                     (declare (not safe))
                                                     (gx#free-identifier=?
                                                      __tmp474899
                                                      _%$%hd471004471036%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl471005471039%_))
                                                       (let ((_%$%e471006471042%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl471005471039%_))))
                 (let ((_%$%tl471008471049%_ (##cdr _%$%e471006471042%_))
                       (_%$%hd471007471046%_ (##car _%$%e471006471042%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-null? _%$%tl471008471049%_))
                       (_%__kont474371474372%_)
                       (_%__kont474373474374%_))))
               (_%__kont474373474374%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont474373474374%_))
                                               (_%__kont474373474374%_))))
                                       (_%__kont474373474374%_))))))
                      (let ((_%arity470894%_
                             (if _%soft-rest?470890%_
                                 (cons '0 '())
                                 (let ((__tmp474901
                                        (let ()
                                          (declare (not safe))
                                          (gx#stx-map1
                                           gx#stx-e
                                           _%args470882%_))))
                                   (declare (not safe))
                                   (_%signature-arity470323%_ __tmp474901)))))
                        (if _%effect470885%_
                            (let ((_%effect470897%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax->datum _%effect470885%_))))
                              (if (and (list? _%effect470897%_)
                                       (let ()
                                         (declare (not safe))
                                         (andmap__0 symbol? _%effect470897%_)))
                                  '#!void
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"bad effect"
                                     _%ctx470318%_
                                     _%proc470320%_
                                     _%effect470897%_))))
                            '#!void)
                        (cons _%arity470894%_
                              (cons (let* ((_%$%g470900470923%_
                                            (lambda (_%$%g470901470919%_)
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g470901470919%_))))
                                           (_%$%g470899470996%_
                                            (lambda (_%$%g470901470927%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%g470901470927%_))
                                                  (let ((_%$%e470906470930%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%g470901470927%_))))
                                                    (let ((_%$%hd470907470934%_
                                                           (##car _%$%e470906470930%_))
                                                          (_%$%tl470908470937%_
                                                           (##cdr _%$%e470906470930%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl470908470937%_))
                                                          (let ((_%$%e470909470940%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl470908470937%_))))
                    (let ((_%$%hd470910470944%_ (##car _%$%e470909470940%_))
                          (_%$%tl470911470947%_ (##cdr _%$%e470909470940%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl470911470947%_))
                          (let ((_%$%e470912470950%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl470911470947%_))))
                            (let ((_%$%hd470913470954%_
                                   (##car _%$%e470912470950%_))
                                  (_%$%tl470914470957%_
                                   (##cdr _%$%e470912470950%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl470914470957%_))
                                  (let ((_%$%e470915470960%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl470914470957%_))))
                                    (let ((_%$%hd470916470964%_
                                           (##car _%$%e470915470960%_))
                                          (_%$%tl470917470967%_
                                           (##cdr _%$%e470915470960%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl470917470967%_))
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
                          (cons _%$%hd470907470934%_ '()))
                    (cons 'return:
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd470910470944%_ '()))
                                (cons 'effect:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'quote))
                                                  (cons _%$%hd470913470954%_
                                                        '()))
                                            (cons 'unchecked:
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd470916470964%_ '()))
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
                                            (_%$%g470900470923%_
                                             _%$%g470901470927%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470900470923%_
                                     _%$%g470901470927%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470900470923%_ _%$%g470901470927%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g470900470923%_ _%$%g470901470927%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g470900470923%_
                                                     _%$%g470901470927%_)))))
                                           (__tmp474902
                                            (list (if _%soft-rest?470890%_
                                                      (|gxc[1]#primitive-type-term|
                                                       _%ctx470318%_
                                                       _%args470882%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%domain470888%_
                                                         _%args470882%_)))
                                                  (|gxc[1]#primitive-type-term|
                                                   _%ctx470318%_
                                                   _%return470884%_)
                                                  _%effect470885%_
                                                  _%unchecked470886%_)))
                                      (declare (not safe))
                                      (_%$%g470899470996%_ __tmp474902))
                                    '())))))))
          (|gxc[1]#verify-procedure!| _%ctx470318%_ _%proc470320%_)
          (let* ((_%__stx474396474398%_ _%sig470321%_)
                 (_%$%g470332470435%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx474396474398%_)))))
            (let ((_%__kont474399474400%_
                   (lambda (_%$%g470334470863%_ _%$%g470335470865%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470335470865%_
                        _%$%g470334470863%_
                        '#f
                        '#f))))
                  (_%__kont474401474402%_
                   (lambda (_%$%g470342470814%_
                            _%$%g470343470816%_
                            _%$%g470344470817%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470344470817%_
                        _%$%g470343470816%_
                        _%$%g470342470814%_
                        '#f))))
                  (_%__kont474403474404%_
                   (lambda (_%$%g470358470738%_
                            _%$%g470359470740%_
                            _%$%g470360470741%_)
                     (let ((__tmp474903
                            (let ((__tmp474904
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc470320%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp474904))))
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470360470741%_
                        _%$%g470359470740%_
                        _%$%g470358470738%_
                        __tmp474903))))
                  (_%__kont474405474406%_
                   (lambda (_%$%g470378470644%_
                            _%$%g470379470646%_
                            _%$%g470380470647%_
                            _%$%g470381470648%_)
                     (let ((__tmp474905
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g470378470644%_))))
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470381470648%_
                        _%$%g470380470647%_
                        _%$%g470379470646%_
                        __tmp474905))))
                  (_%__kont474407474408%_
                   (lambda (_%$%g470402470551%_ _%$%g470403470553%_)
                     (let ((__tmp474906
                            (let ((__tmp474907
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc470320%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp474907))))
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470403470553%_
                        _%$%g470402470551%_
                        '#f
                        __tmp474906))))
                  (_%__kont474409474410%_
                   (lambda (_%$%g470414470486%_
                            _%$%g470415470488%_
                            _%$%g470416470489%_)
                     (let ((__tmp474908
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g470414470486%_))))
                       (declare (not safe))
                       (_%make-signature470325%_
                        _%$%g470416470489%_
                        _%$%g470415470488%_
                        '#f
                        __tmp474908)))))
              (let* ((_%__match474601474602%_
                      (lambda (_%$%e470417470442%_
                               _%$%hd470418470446%_
                               _%$%tl470419470449%_
                               _%$%e470420470452%_
                               _%$%hd470421470456%_
                               _%$%tl470422470459%_
                               _%$%e470423470462%_
                               _%$%hd470424470466%_
                               _%$%tl470425470469%_
                               _%$%e470426470472%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470425470469%_))
                            (let ((_%$%e470427470476%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470425470469%_))))
                              (let ((_%$%tl470429470483%_
                                     (##cdr _%$%e470427470476%_))
                                    (_%$%hd470428470480%_
                                     (##car _%$%e470427470476%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl470429470483%_))
                                    (_%__kont474409474410%_
                                     _%$%hd470428470480%_
                                     _%$%hd470421470456%_
                                     _%$%hd470418470446%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470332470435%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_)))))
                     (_%__match474573474574%_
                      (lambda (_%$%e470404470517%_
                               _%$%hd470405470521%_
                               _%$%tl470406470524%_
                               _%$%e470407470527%_
                               _%$%hd470408470531%_
                               _%$%tl470409470534%_
                               _%$%e470410470537%_
                               _%$%hd470411470541%_
                               _%$%tl470412470544%_
                               _%$%e470413470547%_)
                        (if (equal? _%$%e470413470547%_ 'unchecked:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl470412470544%_))
                                (_%__kont474407474408%_
                                 _%$%hd470408470531%_
                                 _%$%hd470405470521%_)
                                (_%__match474601474602%_
                                 _%$%e470404470517%_
                                 _%$%hd470405470521%_
                                 _%$%tl470406470524%_
                                 _%$%e470407470527%_
                                 _%$%hd470408470531%_
                                 _%$%tl470409470534%_
                                 _%$%e470410470537%_
                                 _%$%hd470411470541%_
                                 _%$%tl470412470544%_
                                 _%$%e470413470547%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_)))))
                     (_%__match474543474544%_
                      (lambda (_%$%e470382470576%_
                               _%$%hd470383470580%_
                               _%$%tl470384470583%_
                               _%$%e470385470586%_
                               _%$%hd470386470590%_
                               _%$%tl470387470593%_
                               _%$%e470388470596%_
                               _%$%hd470389470600%_
                               _%$%tl470390470603%_
                               _%$%e470391470606%_
                               _%$%e470392470610%_
                               _%$%hd470393470614%_
                               _%$%tl470394470617%_
                               _%$%e470395470620%_
                               _%$%hd470396470624%_
                               _%$%tl470397470627%_
                               _%$%e470398470630%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470397470627%_))
                            (let ((_%$%e470399470634%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470397470627%_))))
                              (let ((_%$%tl470401470641%_
                                     (##cdr _%$%e470399470634%_))
                                    (_%$%hd470400470638%_
                                     (##car _%$%e470399470634%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl470401470641%_))
                                    (_%__kont474405474406%_
                                     _%$%hd470400470638%_
                                     _%$%hd470393470614%_
                                     _%$%hd470386470590%_
                                     _%$%hd470383470580%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470332470435%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_)))))
                     (_%__match474487474488%_
                      (lambda (_%$%e470361470680%_
                               _%$%hd470362470684%_
                               _%$%tl470363470687%_
                               _%$%e470364470690%_
                               _%$%hd470365470694%_
                               _%$%tl470366470697%_
                               _%$%e470367470700%_
                               _%$%hd470368470704%_
                               _%$%tl470369470707%_
                               _%$%e470370470710%_
                               _%$%e470371470714%_
                               _%$%hd470372470718%_
                               _%$%tl470373470721%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470373470721%_))
                            (let ((_%$%e470374470724%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470373470721%_))))
                              (let ((_%$%tl470376470731%_
                                     (##cdr _%$%e470374470724%_))
                                    (_%$%hd470375470728%_
                                     (##car _%$%e470374470724%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd470375470728%_))
                                    (let ((_%$%e470377470734%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd470375470728%_))))
                                      (if (equal? _%$%e470377470734%_
                                                  'unchecked:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl470376470731%_))
                                              (_%__kont474403474404%_
                                               _%$%hd470372470718%_
                                               _%$%hd470365470694%_
                                               _%$%hd470362470684%_)
                                              (_%__match474543474544%_
                                               _%$%e470361470680%_
                                               _%$%hd470362470684%_
                                               _%$%tl470363470687%_
                                               _%$%e470364470690%_
                                               _%$%hd470365470694%_
                                               _%$%tl470366470697%_
                                               _%$%e470367470700%_
                                               _%$%hd470368470704%_
                                               _%$%tl470369470707%_
                                               _%$%e470370470710%_
                                               _%$%e470371470714%_
                                               _%$%hd470372470718%_
                                               _%$%tl470373470721%_
                                               _%$%e470374470724%_
                                               _%$%hd470375470728%_
                                               _%$%tl470376470731%_
                                               _%$%e470377470734%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g470332470435%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470332470435%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_)))))
                     (_%__match474437474438%_
                      (lambda (_%$%e470345470770%_
                               _%$%hd470346470774%_
                               _%$%tl470347470777%_
                               _%$%e470348470780%_
                               _%$%hd470349470784%_
                               _%$%tl470350470787%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470350470787%_))
                            (let ((_%$%e470351470790%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470350470787%_))))
                              (let ((_%$%tl470353470797%_
                                     (##cdr _%$%e470351470790%_))
                                    (_%$%hd470352470794%_
                                     (##car _%$%e470351470790%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd470352470794%_))
                                    (let ((_%$%e470354470800%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd470352470794%_))))
                                      (if (equal? _%$%e470354470800%_ 'effect:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl470353470797%_))
                                              (let ((_%$%e470355470804%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl470353470797%_))))
                                                (let ((_%$%tl470357470811%_
                                                       (##cdr _%$%e470355470804%_))
                                                      (_%$%hd470356470808%_
                                                       (##car _%$%e470355470804%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl470357470811%_))
                                                      (_%__kont474401474402%_
                                                       _%$%hd470356470808%_
                                                       _%$%hd470349470784%_
                                                       _%$%hd470346470774%_)
                                                      (_%__match474487474488%_
                                                       _%$%e470345470770%_
                                                       _%$%hd470346470774%_
                                                       _%$%tl470347470777%_
                                                       _%$%e470348470780%_
                                                       _%$%hd470349470784%_
                                                       _%$%tl470350470787%_
                                                       _%$%e470351470790%_
                                                       _%$%hd470352470794%_
                                                       _%$%tl470353470797%_
                                                       _%$%e470354470800%_
                                                       _%$%e470355470804%_
                                                       _%$%hd470356470808%_
                                                       _%$%tl470357470811%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g470332470435%_)))
                                          (_%__match474573474574%_
                                           _%$%e470345470770%_
                                           _%$%hd470346470774%_
                                           _%$%tl470347470777%_
                                           _%$%e470348470780%_
                                           _%$%hd470349470784%_
                                           _%$%tl470350470787%_
                                           _%$%e470351470790%_
                                           _%$%hd470352470794%_
                                           _%$%tl470353470797%_
                                           _%$%e470354470800%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470332470435%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_))))))
                (if (let ()
                      (declare (not safe))
                      (gx#stx-pair? _%__stx474396474398%_))
                    (let ((_%$%e470336470843%_
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%__stx474396474398%_))))
                      (let ((_%$%tl470338470850%_ (##cdr _%$%e470336470843%_))
                            (_%$%hd470337470847%_ (##car _%$%e470336470843%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470338470850%_))
                            (let ((_%$%e470339470853%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470338470850%_))))
                              (let ((_%$%tl470341470860%_
                                     (##cdr _%$%e470339470853%_))
                                    (_%$%hd470340470857%_
                                     (##car _%$%e470339470853%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl470341470860%_))
                                    (_%__kont474399474400%_
                                     _%$%hd470340470857%_
                                     _%$%hd470337470847%_)
                                    (_%__match474437474438%_
                                     _%$%e470336470843%_
                                     _%$%hd470337470847%_
                                     _%$%tl470338470850%_
                                     _%$%e470339470853%_
                                     _%$%hd470340470857%_
                                     _%$%tl470341470860%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g470332470435%_)))))
                    (let () (declare (not safe)) (_%$%g470332470435%_)))))))))
    (define |gxc[1]#signature->unchecked-signature|
      (lambda (_%sig469929%_)
        (let* ((_%$%g469932470012%_
                (lambda (_%$%g469933470008%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469933470008%_))))
               (_%$%g469931470314%_
                (lambda (_%$%g469933470016%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469933470016%_))
                      (let ((_%$%e469939470019%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469933470016%_))))
                        (let ((_%$%hd469940470023%_
                               (##car _%$%e469939470019%_))
                              (_%$%tl469941470026%_
                               (##cdr _%$%e469939470019%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469941470026%_))
                              (let ((_%$%e469942470029%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469941470026%_))))
                                (let ((_%$%hd469943470033%_
                                       (##car _%$%e469942470029%_))
                                      (_%$%tl469944470036%_
                                       (##cdr _%$%e469942470029%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-datum? _%$%hd469943470033%_))
                                      (let ((_%$%e469945470039%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#stx-e
                                                _%$%hd469943470033%_))))
                                        (if (equal? _%$%e469945470039%_
                                                    'arguments:)
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl469944470036%_))
                                                (let ((_%$%e469946470043%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl469944470036%_))))
                                                  (let ((_%$%hd469947470047%_
                                                         (##car _%$%e469946470043%_))
                                                        (_%$%tl469948470050%_
                                                         (##cdr _%$%e469946470043%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd469947470047%_))
                                                        (let ((_%$%e469949470053%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd469947470047%_))))
                  (let ((_%$%hd469950470057%_ (##car _%$%e469949470053%_))
                        (_%$%tl469951470060%_ (##cdr _%$%e469949470053%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#identifier? _%$%hd469950470057%_))
                        (if (let ((__tmp474909 |gxc[1]#_g474910_|))
                              (declare (not safe))
                              (gx#free-identifier=?
                               __tmp474909
                               _%$%hd469950470057%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl469951470060%_))
                                (let ((_%$%e469952470063%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl469951470060%_))))
                                  (let ((_%$%hd469953470067%_
                                         (##car _%$%e469952470063%_))
                                        (_%$%tl469954470070%_
                                         (##cdr _%$%e469952470063%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl469954470070%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl469948470050%_))
                                            (let ((_%$%e469955470073%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl469948470050%_))))
                                              (let ((_%$%hd469956470077%_
                                                     (##car _%$%e469955470073%_))
                                                    (_%$%tl469957470080%_
                                                     (##cdr _%$%e469955470073%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-datum?
                                                       _%$%hd469956470077%_))
                                                    (let ((_%$%e469958470083%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-e
                                                              _%$%hd469956470077%_))))
                                                      (if (equal? _%$%e469958470083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'return:)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl469957470080%_))
                      (let ((_%$%e469959470087%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl469957470080%_))))
                        (let ((_%$%hd469960470091%_
                               (##car _%$%e469959470087%_))
                              (_%$%tl469961470094%_
                               (##cdr _%$%e469959470087%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd469960470091%_))
                              (let ((_%$%e469962470097%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd469960470091%_))))
                                (let ((_%$%hd469963470101%_
                                       (##car _%$%e469962470097%_))
                                      (_%$%tl469964470104%_
                                       (##cdr _%$%e469962470097%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd469963470101%_))
                                      (if (let ((__tmp474911
                                                 |gxc[1]#_g474912_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp474911
                                             _%$%hd469963470101%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469964470104%_))
                                              (let ((_%$%e469965470107%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469964470104%_))))
                                                (let ((_%$%hd469966470111%_
                                                       (##car _%$%e469965470107%_))
                                                      (_%$%tl469967470114%_
                                                       (##cdr _%$%e469965470107%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl469967470114%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl469961470094%_))
                                                          (let ((_%$%e469968470117%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl469961470094%_))))
                    (let ((_%$%hd469969470121%_ (##car _%$%e469968470117%_))
                          (_%$%tl469970470124%_ (##cdr _%$%e469968470117%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd469969470121%_))
                          (let ((_%$%e469971470127%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd469969470121%_))))
                            (if (equal? _%$%e469971470127%_ 'effect:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl469970470124%_))
                                    (let ((_%$%e469972470131%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl469970470124%_))))
                                      (let ((_%$%hd469973470135%_
                                             (##car _%$%e469972470131%_))
                                            (_%$%tl469974470138%_
                                             (##cdr _%$%e469972470131%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%hd469973470135%_))
                                            (let ((_%$%e469975470141%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%hd469973470135%_))))
                                              (let ((_%$%hd469976470145%_
                                                     (##car _%$%e469975470141%_))
                                                    (_%$%tl469977470148%_
                                                     (##cdr _%$%e469975470141%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#identifier?
                                                       _%$%hd469976470145%_))
                                                    (if (let ((__tmp474913
                                                               |gxc[1]#_g474914_|))
                                                          (declare (not safe))
                                                          (gx#free-identifier=?
                                                           __tmp474913
                                                           _%$%hd469976470145%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-pair?
                                                               _%$%tl469977470148%_))
                                                            (let ((_%$%e469978470151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%$%tl469977470148%_))))
                      (let ((_%$%hd469979470155%_ (##car _%$%e469978470151%_))
                            (_%$%tl469980470158%_ (##cdr _%$%e469978470151%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-null? _%$%tl469980470158%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl469974470138%_))
                                (let ((_%$%e469981470161%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl469974470138%_))))
                                  (let ((_%$%hd469982470165%_
                                         (##car _%$%e469981470161%_))
                                        (_%$%tl469983470168%_
                                         (##cdr _%$%e469981470161%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-datum? _%$%hd469982470165%_))
                                        (let ((_%$%e469984470171%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#stx-e
                                                  _%$%hd469982470165%_))))
                                          (if (equal? _%$%e469984470171%_
                                                      'unchecked:)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl469983470168%_))
                                                  (let ((_%$%e469985470175%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl469983470168%_))))
                                                    (let ((_%$%hd469986470179%_
                                                           (##car _%$%e469985470175%_))
                                                          (_%$%tl469987470182%_
                                                           (##cdr _%$%e469985470175%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%hd469986470179%_))
                                                          (let ((_%$%e469988470185%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%hd469986470179%_))))
                    (let ((_%$%hd469989470189%_ (##car _%$%e469988470185%_))
                          (_%$%tl469990470192%_ (##cdr _%$%e469988470185%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd469989470189%_))
                          (if (let ((__tmp474915 |gxc[1]#_g474916_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp474915
                                 _%$%hd469989470189%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl469990470192%_))
                                  (let ((_%$%e469991470195%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl469990470192%_))))
                                    (let ((_%$%hd469992470199%_
                                           (##car _%$%e469991470195%_))
                                          (_%$%tl469993470202%_
                                           (##cdr _%$%e469991470195%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl469993470202%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469987470182%_))
                                              (let ((_%$%e469994470205%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469987470182%_))))
                                                (let ((_%$%hd469995470209%_
                                                       (##car _%$%e469994470205%_))
                                                      (_%$%tl469996470212%_
                                                       (##cdr _%$%e469994470205%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-datum?
                                                         _%$%hd469995470209%_))
                                                      (let ((_%$%e469997470215%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-e _%$%hd469995470209%_))))
                (if (equal? _%$%e469997470215%_ 'origin:)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl469996470212%_))
                        (let ((_%$%e469998470219%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl469996470212%_))))
                          (let ((_%$%hd469999470223%_
                                 (##car _%$%e469998470219%_))
                                (_%$%tl470000470226%_
                                 (##cdr _%$%e469998470219%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%hd469999470223%_))
                                (let ((_%$%e470001470229%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%hd469999470223%_))))
                                  (let ((_%$%hd470002470233%_
                                         (##car _%$%e470001470229%_))
                                        (_%$%tl470003470236%_
                                         (##cdr _%$%e470001470229%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#identifier?
                                           _%$%hd470002470233%_))
                                        (if (let ((__tmp474917
                                                   |gxc[1]#_g474918_|))
                                              (declare (not safe))
                                              (gx#free-identifier=?
                                               __tmp474917
                                               _%$%hd470002470233%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl470003470236%_))
                                                (let ((_%$%e470004470239%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl470003470236%_))))
                                                  (let ((_%$%hd470005470243%_
                                                         (##car _%$%e470004470239%_))
                                                        (_%$%tl470006470246%_
                                                         (##cdr _%$%e470004470239%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-null?
                                                           _%$%tl470006470246%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl470000470226%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#stx-e _%$%hd469992470199%_))
                        (cons _%$%hd469992470199%_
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
                                                            (cons _%$%hd469966470111%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons 'effect:
                    (cons (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd469979470155%_ '()))
                          (cons 'origin:
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd470005470243%_ '()))
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '#f)
                    (let ()
                      (declare (not safe))
                      (_%$%g469932470012%_ _%$%g469933470016%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g469932470012%_ _%$%g469933470016%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g469932470012%_
                                                   _%$%g469933470016%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469932470012%_
                                               _%$%g469933470016%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469932470012%_
                                           _%$%g469933470016%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469932470012%_ _%$%g469933470016%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g469932470012%_ _%$%g469933470016%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g469932470012%_ _%$%g469933470016%_))))
              (let ()
                (declare (not safe))
                (_%$%g469932470012%_ _%$%g469933470016%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469932470012%_
                                                 _%$%g469933470016%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469932470012%_
                                             _%$%g469933470016%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469932470012%_ _%$%g469933470016%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g469932470012%_ _%$%g469933470016%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g469932470012%_ _%$%g469933470016%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g469932470012%_ _%$%g469933470016%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g469932470012%_
                                                     _%$%g469933470016%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469932470012%_
                                                 _%$%g469933470016%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469932470012%_
                                           _%$%g469933470016%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469932470012%_ _%$%g469933470016%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g469932470012%_ _%$%g469933470016%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g469932470012%_ _%$%g469933470016%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g469932470012%_ _%$%g469933470016%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g469932470012%_
                                                       _%$%g469933470016%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469932470012%_
                                               _%$%g469933470016%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469932470012%_
                                       _%$%g469933470016%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469932470012%_ _%$%g469933470016%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469932470012%_ _%$%g469933470016%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g469932470012%_ _%$%g469933470016%_)))
              (let ()
                (declare (not safe))
                (_%$%g469932470012%_ _%$%g469933470016%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469932470012%_
                                                 _%$%g469933470016%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469932470012%_
                                             _%$%g469933470016%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469932470012%_
                                         _%$%g469933470016%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469932470012%_ _%$%g469933470016%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469932470012%_ _%$%g469933470016%_)))
                  (let ()
                    (declare (not safe))
                    (_%$%g469932470012%_ _%$%g469933470016%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g469932470012%_
                                                       _%$%g469933470016%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469932470012%_
                                               _%$%g469933470016%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469932470012%_
                                           _%$%g469933470016%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469932470012%_ _%$%g469933470016%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g469932470012%_ _%$%g469933470016%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g469932470012%_ _%$%g469933470016%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g469932470012%_ _%$%g469933470016%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g469932470012%_
                                                   _%$%g469933470016%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469932470012%_
                                               _%$%g469933470016%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469932470012%_
                                         _%$%g469933470016%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469932470012%_ _%$%g469933470016%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469932470012%_ _%$%g469933470016%_))))))
          (declare (not safe))
          (_%$%g469931470314%_ _%sig469929%_))))
    (define |gxc[:0:]#declare-primitive-predicate|
      (lambda (_%stx471380%_)
        (let* ((_%$%g471383471401%_
                (lambda (_%$%g471384471397%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g471384471397%_))))
               (_%$%g471382471456%_
                (lambda (_%$%g471384471405%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g471384471405%_))
                      (let ((_%$%e471387471408%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g471384471405%_))))
                        (let ((_%$%hd471388471412%_
                               (##car _%$%e471387471408%_))
                              (_%$%tl471389471415%_
                               (##cdr _%$%e471387471408%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl471389471415%_))
                              (let ((_%$%e471390471418%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl471389471415%_))))
                                (let ((_%$%hd471391471422%_
                                       (##car _%$%e471390471418%_))
                                      (_%$%tl471392471425%_
                                       (##cdr _%$%e471390471418%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl471392471425%_))
                                      (let ((_%$%e471393471428%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl471392471425%_))))
                                        (let ((_%$%hd471394471432%_
                                               (##car _%$%e471393471428%_))
                                              (_%$%tl471395471435%_
                                               (##cdr _%$%e471393471428%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl471395471435%_))
                                              (if (and (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd471391471422%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd471394471432%_)))
                                                  (begin
                                                    (|gxc[1]#verify-procedure!|
                                                     _%stx471380%_
                                                     _%$%hd471391471422%_)
                                                    (|gxc[1]#verify-class!|
                                                     _%stx471380%_
                                                     _%$%hd471394471432%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'declare-type))
                                                          (cons _%$%hd471391471422%_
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
                                                (cons _%$%hd471394471432%_
                                                      '()))
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g471383471401%_
                                                     _%$%g471384471405%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471383471401%_
                                                 _%$%g471384471405%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g471383471401%_
                                         _%$%g471384471405%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g471383471401%_ _%$%g471384471405%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g471383471401%_ _%$%g471384471405%_))))))
          (declare (not safe))
          (_%$%g471382471456%_ _%stx471380%_))))
    (define |gxc[:0:]#declare-primitive-lambda|
      (lambda (_%stx471460%_)
        (letrec ((_%predicate471463%_
                  (lambda (_%spec472539%_)
                    (let* ((_%__stx474612474614%_ _%spec472539%_)
                           (_%$%g472543472557%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474612474614%_)))))
                      (let ((_%__kont474615474616%_
                             (lambda (_%$%g472545472595%_)
                               _%$%g472545472595%_))
                            (_%__kont474617474618%_ (lambda () '#f)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx474612474614%_))
                            (let ((_%$%e472546472575%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx474612474614%_))))
                              (let ((_%$%tl472548472582%_
                                     (##cdr _%$%e472546472575%_))
                                    (_%$%hd472547472579%_
                                     (##car _%$%e472546472575%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd472547472579%_))
                                    (if (let ((__tmp474919 |gxc[1]#_g474920_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp474919
                                           _%$%hd472547472579%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl472548472582%_))
                                            (let ((_%$%e472549472585%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl472548472582%_))))
                                              (let ((_%$%tl472551472592%_
                                                     (##cdr _%$%e472549472585%_))
                                                    (_%$%hd472550472589%_
                                                     (##car _%$%e472549472585%_)))
                                                (_%__kont474615474616%_
                                                 _%$%hd472550472589%_)))
                                            (_%__kont474617474618%_))
                                        (_%__kont474617474618%_))
                                    (_%__kont474617474618%_))))
                            (_%__kont474617474618%_))))))
                 (_%nominal471465%_
                  (lambda (_%spec472383%_)
                    (let* ((_%__stx474638474640%_ _%spec472383%_)
                           (_%$%g472388472416%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474638474640%_)))))
                      (let ((_%__kont474641474642%_
                             (lambda (_%$%g472390472522%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 't::t))))
                            (_%__kont474643474644%_
                             (lambda (_%$%g472397472474%_ _%$%g472398472476%_)
                               _%$%g472397472474%_))
                            (_%__kont474645474646%_
                             (lambda () _%spec472383%_)))
                        (let ((_%__match474681474682%_
                               (lambda (_%$%e472399472434%_
                                        _%$%hd472400472438%_
                                        _%$%tl472401472441%_
                                        _%$%e472402472444%_
                                        _%$%hd472403472448%_
                                        _%$%tl472404472451%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%$%tl472404472451%_))
                                     (let ((_%$%e472405472454%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#syntax-e
                                               _%$%tl472404472451%_))))
                                       (let ((_%$%tl472407472461%_
                                              (##cdr _%$%e472405472454%_))
                                             (_%$%hd472406472458%_
                                              (##car _%$%e472405472454%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#identifier?
                                                _%$%hd472406472458%_))
                                             (if (let ((__tmp474921
                                                        |gxc[1]#_g474922_|))
                                                   (declare (not safe))
                                                   (gx#free-identifier=?
                                                    __tmp474921
                                                    _%$%hd472406472458%_))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%tl472407472461%_))
                                                     (let ((_%$%e472408472464%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%tl472407472461%_))))
                                                       (let ((_%$%tl472410472471%_
                                                              (##cdr _%$%e472408472464%_))
                                                             (_%$%hd472409472468%_
                                                              (##car _%$%e472408472464%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl472410472471%_))
                     (_%__kont474643474644%_
                      _%$%hd472409472468%_
                      _%$%hd472403472448%_)
                     (_%__kont474645474646%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont474645474646%_))
                                                 (_%__kont474645474646%_))
                                             (_%__kont474645474646%_))))
                                     (_%__kont474645474646%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%__stx474638474640%_))
                              (let ((_%$%e472391472502%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%__stx474638474640%_))))
                                (let ((_%$%tl472393472509%_
                                       (##cdr _%$%e472391472502%_))
                                      (_%$%hd472392472506%_
                                       (##car _%$%e472391472502%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd472392472506%_))
                                      (if (let ((__tmp474923
                                                 |gxc[1]#_g474924_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp474923
                                             _%$%hd472392472506%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl472393472509%_))
                                              (let ((_%$%e472394472512%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl472393472509%_))))
                                                (let ((_%$%tl472396472519%_
                                                       (##cdr _%$%e472394472512%_))
                                                      (_%$%hd472395472516%_
                                                       (##car _%$%e472394472512%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472396472519%_))
                                                      (_%__kont474641474642%_
                                                       _%$%hd472395472516%_)
                                                      (_%__match474681474682%_
                                                       _%$%e472391472502%_
                                                       _%$%hd472392472506%_
                                                       _%$%tl472393472509%_
                                                       _%$%e472394472512%_
                                                       _%$%hd472395472516%_
                                                       _%$%tl472396472519%_))))
                                              (_%__kont474645474646%_))
                                          (_%__kont474645474646%_))
                                      (_%__kont474645474646%_))))
                              (_%__kont474645474646%_)))))))
                 (_%project471466%_
                  (lambda (_%spec472308%_)
                    (let* ((_%__stx474702474704%_ _%spec472308%_)
                           (_%$%g472312472326%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474702474704%_)))))
                      (let ((_%__kont474705474706%_
                             (lambda (_%$%g472314472364%_)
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
                                                 (cons _%$%g472314472364%_
                                                       '()))
                                           '()))))
                            (_%__kont474707474708%_
                             (lambda ()
                               (cons 'quote
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%stx471460%_
                                            (let ()
                                              (declare (not safe))
                                              (_%nominal471465%_
                                               _%spec472308%_)))
                                           '())))))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx474702474704%_))
                            (let ((_%$%e472315472344%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx474702474704%_))))
                              (let ((_%$%tl472317472351%_
                                     (##cdr _%$%e472315472344%_))
                                    (_%$%hd472316472348%_
                                     (##car _%$%e472315472344%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd472316472348%_))
                                    (if (let ((__tmp474925 |gxc[1]#_g474926_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp474925
                                           _%$%hd472316472348%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl472317472351%_))
                                            (let ((_%$%e472318472354%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl472317472351%_))))
                                              (let ((_%$%tl472320472361%_
                                                     (##cdr _%$%e472318472354%_))
                                                    (_%$%hd472319472358%_
                                                     (##car _%$%e472318472354%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl472320472361%_))
                                                    (_%__kont474705474706%_
                                                     _%$%hd472319472358%_)
                                                    (_%__kont474707474708%_))))
                                            (_%__kont474707474708%_))
                                        (_%__kont474707474708%_))
                                    (_%__kont474707474708%_))))
                            (_%__kont474707474708%_)))))))
          (let* ((_%$%g471468471500%_
                  (lambda (_%$%g471469471496%_)
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%$%g471469471496%_))))
                 (_%$%g471467472304%_
                  (lambda (_%$%g471469471504%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%g471469471504%_))
                        (let ((_%$%e471474471507%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%g471469471504%_))))
                          (let ((_%$%hd471475471511%_
                                 (##car _%$%e471474471507%_))
                                (_%$%tl471476471514%_
                                 (##cdr _%$%e471474471507%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl471476471514%_))
                                (let ((_%$%e471477471517%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl471476471514%_))))
                                  (let ((_%$%hd471478471521%_
                                         (##car _%$%e471477471517%_))
                                        (_%$%tl471479471524%_
                                         (##cdr _%$%e471477471517%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl471479471524%_))
                                        (let ((_%$%e471480471527%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl471479471524%_))))
                                          (let ((_%$%hd471481471531%_
                                                 (##car _%$%e471480471527%_))
                                                (_%$%tl471482471534%_
                                                 (##cdr _%$%e471480471527%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl471482471534%_))
                                                (let ((_%$%e471483471537%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl471482471534%_))))
                                                  (let ((_%$%hd471484471541%_
                                                         (##car _%$%e471483471537%_))
                                                        (_%$%tl471485471544%_
                                                         (##cdr _%$%e471483471537%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair/null?
                                                           _%$%tl471485471544%_))
                                                        (let ((_g474927_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-split-splice _%$%tl471485471544%_ '0))))
                  (begin
                    #!void
                    (let ((_%$%target471486471547%_ (##values-ref _g474927_ 0))
                          (_%$%tl471488471550%_ (##values-ref _g474927_ 1)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl471488471550%_))
                          (letrec ((_%$%loop471489471553%_
                                    (lambda (_%$%hd471487471557%_
                                             _%$%option471493471560%_)
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd471487471557%_))
                                          (let ((_%$%e471490471562%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd471487471557%_))))
                                            (let ((_%$%lp-hd471491471566%_
                                                   (##car _%$%e471490471562%_))
                                                  (_%$%lp-tl471492471569%_
                                                   (##cdr _%$%e471490471562%_)))
                                              (let ((__tmp474928
                                                     (cons _%$%lp-hd471491471566%_
                                                           _%$%option471493471560%_)))
                                                (declare (not safe))
                                                (_%$%loop471489471553%_
                                                 _%$%lp-tl471492471569%_
                                                 __tmp474928))))
                                          (let* ((_%$%option471494471572%_
                                                  (reverse _%$%option471493471560%_))
                                                 (_%fixed?471604%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-list?
                                                     _%$%hd471481471531%_)))
                                                 (_%args471607%_
                                                  (if _%fixed?471604%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#stx-map1
                                                         identity
                                                         _%$%hd471481471531%_))
                                                      '#f))
                                                 (_%domains471610%_
                                                  (if _%fixed?471604%_
                                                      (map _%nominal471465%_
                                                           _%args471607%_)
                                                      _%$%hd471481471531%_))
                                                 (_%checks471624%_
                                                  (if _%fixed?471604%_
                                                      (let ((__tmp474930
                                                             (lambda (_%arg471613%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%pos471615%_)
                       (let ((_%$%pred471616471618%_
                              (let ()
                                (declare (not safe))
                                (_%predicate471463%_ _%arg471613%_))))
                         (if _%$%pred471616471618%_
                             (let ((_%pred471621%_ _%$%pred471616471618%_))
                               (cons _%pos471615%_ (cons _%pred471621%_ '())))
                             '#f))))
                    (__tmp474929 (##iota (length _%args471607%_))))
                (declare (not safe))
                (filter-map__1 __tmp474930 _%args471607%_ __tmp474929))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%$%g471629471644%_
                                                  (lambda (_%$%g471630471640%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g471630471640%_))))
                                                 (_%$%g471628472292%_
                                                  (lambda (_%$%g471630471648%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%g471630471648%_))
                                                        (let ((_%$%e471633471651%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%g471630471648%_))))
                  (let ((_%$%hd471634471655%_ (##car _%$%e471633471651%_))
                        (_%$%tl471635471658%_ (##cdr _%$%e471633471651%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl471635471658%_))
                        (let ((_%$%e471636471661%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl471635471658%_))))
                          (let ((_%$%hd471637471665%_
                                 (##car _%$%e471636471661%_))
                                (_%$%tl471638471668%_
                                 (##cdr _%$%e471636471661%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl471638471668%_))
                                (let* ((_%$%g471694471745%_
                                        (lambda (_%$%g471695471741%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g471695471741%_))))
                                       (_%$%g471693472288%_
                                        (lambda (_%$%g471695471749%_)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%g471695471749%_))
                                              (let ((_%$%e471702471752%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%g471695471749%_))))
                                                (let ((_%$%hd471703471756%_
                                                       (##car _%$%e471702471752%_))
                                                      (_%$%tl471704471759%_
                                                       (##cdr _%$%e471702471752%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl471704471759%_))
                                                      (let ((_%$%e471705471762%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl471704471759%_))))
                (let ((_%$%hd471706471766%_ (##car _%$%e471705471762%_))
                      (_%$%tl471707471769%_ (##cdr _%$%e471705471762%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-datum? _%$%hd471706471766%_))
                      (let ((_%$%e471708471772%_
                             (let ()
                               (declare (not safe))
                               (gx#stx-e _%$%hd471706471766%_))))
                        (if (equal? _%$%e471708471772%_ 'arguments:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl471707471769%_))
                                (let ((_%$%e471709471776%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl471707471769%_))))
                                  (let ((_%$%hd471710471780%_
                                         (##car _%$%e471709471776%_))
                                        (_%$%tl471711471783%_
                                         (##cdr _%$%e471709471776%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl471711471783%_))
                                        (let ((_%$%e471712471786%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl471711471783%_))))
                                          (let ((_%$%hd471713471790%_
                                                 (##car _%$%e471712471786%_))
                                                (_%$%tl471714471793%_
                                                 (##cdr _%$%e471712471786%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-datum?
                                                   _%$%hd471713471790%_))
                                                (let ((_%$%e471715471796%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#stx-e
                                                          _%$%hd471713471790%_))))
                                                  (if (equal? _%$%e471715471796%_
                                                              'return:)
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl471714471793%_))
                                                          (let ((_%$%e471716471800%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl471714471793%_))))
                    (let ((_%$%hd471717471804%_ (##car _%$%e471716471800%_))
                          (_%$%tl471718471807%_ (##cdr _%$%e471716471800%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl471718471807%_))
                          (let ((_%$%e471719471810%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl471718471807%_))))
                            (let ((_%$%hd471720471814%_
                                   (##car _%$%e471719471810%_))
                                  (_%$%tl471721471817%_
                                   (##cdr _%$%e471719471810%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd471720471814%_))
                                  (let ((_%$%e471722471820%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd471720471814%_))))
                                    (if (equal? _%$%e471722471820%_ 'effect:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl471721471817%_))
                                            (let ((_%$%e471723471824%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl471721471817%_))))
                                              (let ((_%$%hd471724471828%_
                                                     (##car _%$%e471723471824%_))
                                                    (_%$%tl471725471831%_
                                                     (##cdr _%$%e471723471824%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl471725471831%_))
                                                    (let ((_%$%e471726471834%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl471725471831%_))))
                                                      (let ((_%$%hd471727471838%_
                                                             (##car _%$%e471726471834%_))
                                                            (_%$%tl471728471841%_
                                                             (##cdr _%$%e471726471834%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-datum?
                                                               _%$%hd471727471838%_))
                                                            (let ((_%$%e471729471844%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%$%hd471727471838%_))))
                      (if (equal? _%$%e471729471844%_ 'unchecked:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl471728471841%_))
                              (let ((_%$%e471730471848%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl471728471841%_))))
                                (let ((_%$%hd471731471852%_
                                       (##car _%$%e471730471848%_))
                                      (_%$%tl471732471855%_
                                       (##cdr _%$%e471730471848%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl471732471855%_))
                                      (let ((_%$%e471733471858%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl471732471855%_))))
                                        (let ((_%$%hd471734471862%_
                                               (##car _%$%e471733471858%_))
                                              (_%$%tl471735471865%_
                                               (##cdr _%$%e471733471858%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-datum?
                                                 _%$%hd471734471862%_))
                                              (let ((_%$%e471736471868%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#stx-e
                                                        _%$%hd471734471862%_))))
                                                (if (equal? _%$%e471736471868%_
                                                            'origin:)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%tl471735471865%_))
                                                        (let ((_%$%e471737471872%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%tl471735471865%_))))
                  (let ((_%$%hd471738471876%_ (##car _%$%e471737471872%_))
                        (_%$%tl471739471879%_ (##cdr _%$%e471737471872%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-null? _%$%tl471739471879%_))
                        (let* ((_%$%g471932471940%_
                                (lambda (_%$%g471933471936%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g471933471936%_))))
                               (_%$%g471931472284%_
                                (lambda (_%$%g471933471944%_)
                                  (let* ((_%$%g471960471968%_
                                          (lambda (_%$%g471961471964%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g471961471964%_))))
                                         (_%$%g471959472280%_
                                          (lambda (_%$%g471961471972%_)
                                            (let* ((_%$%g471988471996%_
                                                    (lambda (_%$%g471989471992%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g471989471992%_))))
                                                   (_%$%g471987472276%_
                                                    (lambda (_%$%g471989472000%_)
                                                      (let* ((_%raw472016%_
                                                              (|gxc[1]#signature->unchecked-signature|
                                                               _%$%hd471637471665%_))
                                                             (_%$%g472019472027%_
                                                              (lambda (_%$%g472020472023%_)
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g472020472023%_))))
                     (_%$%g472018472241%_
                      (lambda (_%$%g472020472031%_)
                        (let* ((_%$%g472048472074%_
                                (lambda (_%$%g472049472070%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g472049472070%_))))
                               (_%$%g472047472237%_
                                (lambda (_%$%g472049472078%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%g472049472078%_))
                                      (let ((_g474931_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%g472049472078%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target472052472081%_
                                                 (##values-ref _g474931_ 0))
                                                (_%$%tl472054472084%_
                                                 (##values-ref _g474931_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472054472084%_))
                                                (letrec ((_%$%loop472055472087%_
                                                          (lambda (_%$%hd472053472091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%pred472059472094%_
                           _%$%pos472060472095%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd472053472091%_))
                        (let ((_%$%e472056472097%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd472053472091%_))))
                          (let ((_%$%lp-hd472057472101%_
                                 (##car _%$%e472056472097%_))
                                (_%$%lp-tl472058472104%_
                                 (##cdr _%$%e472056472097%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd472057472101%_))
                                (let ((_%$%e472063472107%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd472057472101%_))))
                                  (let ((_%$%hd472064472111%_
                                         (##car _%$%e472063472107%_))
                                        (_%$%tl472065472114%_
                                         (##cdr _%$%e472063472107%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl472065472114%_))
                                        (let ((_%$%e472066472117%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl472065472114%_))))
                                          (let ((_%$%hd472067472121%_
                                                 (##car _%$%e472066472117%_))
                                                (_%$%tl472068472124%_
                                                 (##cdr _%$%e472066472117%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472068472124%_))
                                                (let ((__tmp474933
                                                       (cons _%$%hd472067472121%_
                                                             _%$%pred472059472094%_))
                                                      (__tmp474932
                                                       (cons _%$%hd472064472111%_
                                                             _%$%pos472060472095%_)))
                                                  (declare (not safe))
                                                  (_%$%loop472055472087%_
                                                   _%$%lp-tl472058472104%_
                                                   __tmp474933
                                                   __tmp474932))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472048472074%_
                                                   _%$%g472049472078%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g472048472074%_
                                           _%$%g472049472078%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g472048472074%_ _%$%g472049472078%_)))))
                        (let ((_%$%pred472061472127%_
                               (reverse _%$%pred472059472094%_))
                              (_%$%pos472062472129%_
                               (reverse _%$%pos472060472095%_)))
                          (let* ((_%$%g472150472158%_
                                  (lambda (_%$%g472151472154%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g472151472154%_))))
                                 (_%$%g472149472191%_
                                  (lambda (_%$%g472151472162%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'begin))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'declare-type))
                                                      (cons _%$%hd471478471521%_
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0
                                   '#f
                                   'make-!primitive-lambda))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd471634471655%_ '()))
                                      (cons '#f
                                            (cons 'signature:
                                                  (cons (cons _%$%hd471703471756%_
                                                              (cons 'arguments:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g471933471944%_
                                  (cons 'return:
                                        (cons _%$%g471961471972%_
                                              (cons 'effect:
                                                    (cons _%$%hd471724471828%_
                                                          (cons 'unchecked:
                                                                (cons _%$%g471989472000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons 'origin:
                                    (cons _%$%hd471738471876%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons _%$%g472020472031%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#syntax-check-splice-targets
                                                           _%$%pred472061472127%_
                                                           _%$%pos472062472129%_))
                                                        (let ((__tmp474935
                                                               (lambda (_%$%g472179472183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g472180472186%_
                                _%$%g472181472188%_)
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-inference-rules))
                                     (cons (cons _%$%hd471478471521%_
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'argument-predicate))
                     (cons _%$%hd471478471521%_
                           (cons _%$%hd471634471655%_
                                 (cons _%$%g472180472186%_
                                       (cons _%$%g472179472183%_ '())))))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))
                               _%$%g472181472188%_)))
                      (__tmp474934 (cons _%$%g472151472162%_ '())))
                  (declare (not safe))
                  (foldr__1
                   __tmp474935
                   __tmp474934
                   _%$%pred472061472127%_
                   _%$%pos472062472129%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp474936
                                  (let ((_%$e472195%_
                                         (let ()
                                           (declare (not safe))
                                           (_%predicate471463%_
                                            _%$%hd471484471541%_))))
                                    (if _%$e472195%_
                                        (let* ((_%p472199%_ _%$e472195%_)
                                               (_%$%g472202472210%_
                                                (lambda (_%$%g472203472206%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g472203472206%_))))
                                               (_%$%g472201472231%_
                                                (lambda (_%$%g472203472214%_)
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'declare-inference-rules))
                                                        (cons (cons _%$%hd471478471521%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0
                                           '#f
                                           'result-predicate))
                                        (cons _%$%hd471478471521%_
                                              (cons _%$%hd471634471655%_
                                                    (cons _%$%g472203472214%_
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g472201472231%_ _%p472199%_))
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'begin))
                                              '())))))
                            (declare (not safe))
                            (_%$%g472149472191%_ __tmp474936)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop472055472087%_
                                                     _%$%target472052472081%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472048472074%_
                                                   _%$%g472049472078%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472048472074%_
                                         _%$%g472049472078%_))))))
                          (declare (not safe))
                          (_%$%g472047472237%_ _%checks471624%_))))
                     (__tmp474937
                      (if _%raw472016%_
                          (let* ((_%$%g472245472253%_
                                  (lambda (_%$%g472246472249%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g472246472249%_))))
                                 (_%$%g472244472272%_
                                  (lambda (_%$%g472246472257%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'declare-type))
                                          (cons _%$%g472246472257%_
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
                                (cons _%$%hd471634471655%_ '()))
                          (cons '#f
                                (cons 'signature:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'make-!signature))
                                                  (cons 'return:
                                                        (cons _%$%g471961471972%_
                                                              (cons 'effect:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd471724471828%_
                                  (cons 'origin:
                                        (cons _%$%hd471738471876%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp474938
                                  (let ()
                                    (declare (not safe))
                                    (gx#stx-car _%raw472016%_))))
                            (declare (not safe))
                            (_%$%g472244472272%_ __tmp474938))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                '()))))
                (declare (not safe))
                (_%$%g472018472241%_ __tmp474937))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp474939
                                                    (if (pair? _%checks471624%_)
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons '#f '()))
                _%$%hd471731471852%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g471987472276%_
                                               __tmp474939))))
                                         (__tmp474940
                                          (let ()
                                            (declare (not safe))
                                            (_%project471466%_
                                             _%$%hd471484471541%_))))
                                    (declare (not safe))
                                    (_%$%g471959472280%_ __tmp474940))))
                               (__tmp474941
                                (if (pair? _%checks471624%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'list))
                                          (map _%project471466%_
                                               _%args471607%_))
                                    _%$%hd471710471780%_)))
                          (declare (not safe))
                          (_%$%g471931472284%_ __tmp474941))
                        (let ()
                          (declare (not safe))
                          (_%$%g471694471745%_ _%$%g471695471749%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g471694471745%_ _%$%g471695471749%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g471694471745%_
                                                       _%$%g471695471749%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471694471745%_
                                                 _%$%g471695471749%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g471694471745%_
                                         _%$%g471695471749%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g471694471745%_ _%$%g471695471749%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g471694471745%_ _%$%g471695471749%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g471694471745%_ _%$%g471695471749%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g471694471745%_
                                                       _%$%g471695471749%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g471694471745%_
                                               _%$%g471695471749%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471694471745%_
                                           _%$%g471695471749%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g471694471745%_
                                     _%$%g471695471749%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g471694471745%_ _%$%g471695471749%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g471694471745%_ _%$%g471695471749%_)))
              (let ()
                (declare (not safe))
                (_%$%g471694471745%_ _%$%g471695471749%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471694471745%_
                                                   _%$%g471695471749%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471694471745%_
                                           _%$%g471695471749%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471694471745%_ _%$%g471695471749%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g471694471745%_ _%$%g471695471749%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g471694471745%_ _%$%g471695471749%_)))))
              (let ()
                (declare (not safe))
                (_%$%g471694471745%_ _%$%g471695471749%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471694471745%_
                                                 _%$%g471695471749%_))))))
                                  (declare (not safe))
                                  (_%$%g471693472288%_ _%$%hd471637471665%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471629471644%_ _%$%g471630471648%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g471629471644%_ _%$%g471630471648%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g471629471644%_ _%$%g471630471648%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp474942
                                                  (|gxc[1]#parse-signature|
                                                   _%stx471460%_
                                                   _%$%hd471478471521%_
                                                   (cons _%domains471610%_
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%nominal471465%_ _%$%hd471484471541%_))
                       (let ((__tmp474943
                              (lambda (_%$%g472295472298%_ _%$%g472296472301%_)
                                (cons _%$%g472295472298%_
                                      _%$%g472296472301%_))))
                         (declare (not safe))
                         (foldr__0
                          __tmp474943
                          '()
                          _%$%option471494471572%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g471628472292%_
                                             __tmp474942))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop471489471553%_
                               _%$%target471486471547%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g471468471500%_ _%$%g471469471504%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g471468471500%_ _%$%g471469471504%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471468471500%_
                                                   _%$%g471469471504%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471468471500%_
                                           _%$%g471469471504%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471468471500%_ _%$%g471469471504%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g471468471500%_ _%$%g471469471504%_))))))
            (declare (not safe))
            (_%$%g471467472304%_ _%stx471460%_)))))
    (define |gxc[:0:]#declare-primitive-case-lambda|
      (lambda (_%stx472616%_)
        (let* ((_%$%g472619472643%_
                (lambda (_%$%g472620472639%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g472620472639%_))))
               (_%$%g472618473518%_
                (lambda (_%$%g472620472647%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g472620472647%_))
                      (let ((_%$%e472623472650%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g472620472647%_))))
                        (let ((_%$%hd472624472654%_
                               (##car _%$%e472623472650%_))
                              (_%$%tl472625472657%_
                               (##cdr _%$%e472623472650%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl472625472657%_))
                              (let ((_%$%e472626472660%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl472625472657%_))))
                                (let ((_%$%hd472627472664%_
                                       (##car _%$%e472626472660%_))
                                      (_%$%tl472628472667%_
                                       (##cdr _%$%e472626472660%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl472628472667%_))
                                      (let ((_g474944_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl472628472667%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target472629472670%_
                                                 (##values-ref _g474944_ 0))
                                                (_%$%tl472631472673%_
                                                 (##values-ref _g474944_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472631472673%_))
                                                (letrec ((_%$%loop472632472676%_
                                                          (lambda (_%$%hd472630472680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%case-signature472636472683%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd472630472680%_))
                        (let ((_%$%e472633472685%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd472630472680%_))))
                          (let ((_%$%lp-hd472634472689%_
                                 (##car _%$%e472633472685%_))
                                (_%$%lp-tl472635472692%_
                                 (##cdr _%$%e472633472685%_)))
                            (let ((__tmp474945
                                   (cons _%$%lp-hd472634472689%_
                                         _%$%case-signature472636472683%_)))
                              (declare (not safe))
                              (_%$%loop472632472676%_
                               _%$%lp-tl472635472692%_
                               __tmp474945))))
                        (let ((_%$%case-signature472637472695%_
                               (reverse _%$%case-signature472636472683%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#identifier? _%$%hd472627472664%_))
                              (let* ((_%signatures472731%_
                                      (map (lambda (_%$%g472717472719%_)
                                             (|gxc[1]#parse-signature|
                                              _%stx472616%_
                                              _%$%hd472627472664%_
                                              _%$%g472717472719%_))
                                           (let ((__tmp474946
                                                  (lambda (_%$%g472722472725%_
                                                           _%$%g472723472728%_)
                                                    (cons _%$%g472722472725%_
                                                          _%$%g472723472728%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp474946
                                              '()
                                              _%$%case-signature472637472695%_))))
                                     (_%$%g472734472760%_
                                      (lambda (_%$%g472735472756%_)
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g472735472756%_))))
                                     (_%$%g472733473514%_
                                      (lambda (_%$%g472735472764%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair/null?
                                               _%$%g472735472764%_))
                                            (let ((_g474947_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-split-splice
                                                      _%$%g472735472764%_
                                                      '0))))
                                              (begin
                                                #!void
                                                (let ((_%$%target472738472767%_
                                                       (##values-ref
                                                        _g474947_
                                                        0))
                                                      (_%$%tl472740472770%_
                                                       (##values-ref
                                                        _g474947_
                                                        1)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472740472770%_))
                                                      (letrec ((_%$%loop472741472773%_
                                                                (lambda (_%$%hd472739472777%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%sig472745472780%_
                                 _%$%arity472746472781%_)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd472739472777%_))
                              (let ((_%$%e472742472783%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd472739472777%_))))
                                (let ((_%$%lp-hd472743472787%_
                                       (##car _%$%e472742472783%_))
                                      (_%$%lp-tl472744472790%_
                                       (##cdr _%$%e472742472783%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%lp-hd472743472787%_))
                                      (let ((_%$%e472749472793%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%lp-hd472743472787%_))))
                                        (let ((_%$%hd472750472797%_
                                               (##car _%$%e472749472793%_))
                                              (_%$%tl472751472800%_
                                               (##cdr _%$%e472749472793%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl472751472800%_))
                                              (let ((_%$%e472752472803%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl472751472800%_))))
                                                (let ((_%$%hd472753472807%_
                                                       (##car _%$%e472752472803%_))
                                                      (_%$%tl472754472810%_
                                                       (##cdr _%$%e472752472803%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472754472810%_))
                                                      (let ((__tmp474949
                                                             (cons _%$%hd472753472807%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%sig472745472780%_))
                    (__tmp474948
                     (cons _%$%hd472750472797%_ _%$%arity472746472781%_)))
                (declare (not safe))
                (_%$%loop472741472773%_
                 _%$%lp-tl472744472790%_
                 __tmp474949
                 __tmp474948))
              (let ()
                (declare (not safe))
                (_%$%g472734472760%_ _%$%g472735472764%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g472734472760%_
                                                 _%$%g472735472764%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472734472760%_
                                         _%$%g472735472764%_)))))
                              (let ((_%$%sig472747472813%_
                                     (reverse _%$%sig472745472780%_))
                                    (_%$%arity472748472815%_
                                     (reverse _%$%arity472746472781%_)))
                                (let* ((_%$%g472836472844%_
                                        (lambda (_%$%g472837472840%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g472837472840%_))))
                                       (_%$%g472835473499%_
                                        (lambda (_%$%g472837472848%_)
                                          (let* ((_%$%g472864472872%_
                                                  (lambda (_%$%g472865472868%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g472865472868%_))))
                                                 (_%$%g472863472894%_
                                                  (lambda (_%$%g472865472876%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'begin))
                                                          (cons _%$%g472837472848%_
                                                                (cons _%$%g472865472876%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp474950
                                                  (let ((_g474951_
                                                         (let _%loop472898%_ ((_%rest472901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%signatures472731%_)
                                      (_%unchecked-proc472903%_ '#f)
                                      (_%unchecked-clauses472904%_ '()))
                   (let* ((_%$%rest472905472913%_ _%rest472901%_)
                          (_%$%else472907472925%_
                           (lambda ()
                             (values _%unchecked-proc472903%_
                                     (reverse! _%unchecked-clauses472904%_))))
                          (_%$%K472909473366%_
                           (lambda (_%rest472929%_ _%hd472931%_)
                             (let* ((_%$%g472933473020%_
                                     (lambda (_%$%g472934473016%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g472934473016%_))))
                                    (_%$%g472932473362%_
                                     (lambda (_%$%g472934473024%_)
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%g472934473024%_))
                                           (let ((_%$%e472941473027%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%g472934473024%_))))
                                             (let ((_%$%hd472942473031%_
                                                    (##car _%$%e472941473027%_))
                                                   (_%$%tl472943473034%_
                                                    (##cdr _%$%e472941473027%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-pair?
                                                      _%$%tl472943473034%_))
                                                   (let ((_%$%e472944473037%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-e
                                                             _%$%tl472943473034%_))))
                                                     (let ((_%$%hd472945473041%_
                                                            (##car _%$%e472944473037%_))
                                                           (_%$%tl472946473044%_
                                                            (##cdr _%$%e472944473037%_)))
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%hd472945473041%_))
                                                           (let ((_%$%e472947473047%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%hd472945473041%_))))
                     (let ((_%$%hd472948473051%_ (##car _%$%e472947473047%_))
                           (_%$%tl472949473054%_ (##cdr _%$%e472947473047%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%tl472949473054%_))
                           (let ((_%$%e472950473057%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%tl472949473054%_))))
                             (let ((_%$%hd472951473061%_
                                    (##car _%$%e472950473057%_))
                                   (_%$%tl472952473064%_
                                    (##cdr _%$%e472950473057%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#stx-datum? _%$%hd472951473061%_))
                                   (let ((_%$%e472953473067%_
                                          (let ()
                                            (declare (not safe))
                                            (gx#stx-e _%$%hd472951473061%_))))
                                     (if (equal? _%$%e472953473067%_
                                                 'arguments:)
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl472952473064%_))
                                             (let ((_%$%e472954473071%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl472952473064%_))))
                                               (let ((_%$%hd472955473075%_
                                                      (##car _%$%e472954473071%_))
                                                     (_%$%tl472956473078%_
                                                      (##cdr _%$%e472954473071%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%hd472955473075%_))
                                                     (let ((_%$%e472957473081%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%hd472955473075%_))))
                                                       (let ((_%$%hd472958473085%_
                                                              (##car _%$%e472957473081%_))
                                                             (_%$%tl472959473088%_
                                                              (##cdr _%$%e472957473081%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#identifier? _%$%hd472958473085%_))
                     (if (let ((__tmp474952 |gxc[1]#_g474953_|))
                           (declare (not safe))
                           (gx#free-identifier=?
                            __tmp474952
                            _%$%hd472958473085%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl472959473088%_))
                             (let ((_%$%e472960473091%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl472959473088%_))))
                               (let ((_%$%hd472961473095%_
                                      (##car _%$%e472960473091%_))
                                     (_%$%tl472962473098%_
                                      (##cdr _%$%e472960473091%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-null? _%$%tl472962473098%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl472956473078%_))
                                         (let ((_%$%e472963473101%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl472956473078%_))))
                                           (let ((_%$%hd472964473105%_
                                                  (##car _%$%e472963473101%_))
                                                 (_%$%tl472965473108%_
                                                  (##cdr _%$%e472963473101%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-datum?
                                                    _%$%hd472964473105%_))
                                                 (let ((_%$%e472966473111%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#stx-e
                                                           _%$%hd472964473105%_))))
                                                   (if (equal? _%$%e472966473111%_
                                                               'return:)
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%tl472965473108%_))
                                                           (let ((_%$%e472967473115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%tl472965473108%_))))
                     (let ((_%$%hd472968473119%_ (##car _%$%e472967473115%_))
                           (_%$%tl472969473122%_ (##cdr _%$%e472967473115%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%hd472968473119%_))
                           (let ((_%$%e472970473125%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%hd472968473119%_))))
                             (let ((_%$%hd472971473129%_
                                    (##car _%$%e472970473125%_))
                                   (_%$%tl472972473132%_
                                    (##cdr _%$%e472970473125%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#identifier? _%$%hd472971473129%_))
                                   (if (let ((__tmp474954 |gxc[1]#_g474955_|))
                                         (declare (not safe))
                                         (gx#free-identifier=?
                                          __tmp474954
                                          _%$%hd472971473129%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl472972473132%_))
                                           (let ((_%$%e472973473135%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl472972473132%_))))
                                             (let ((_%$%hd472974473139%_
                                                    (##car _%$%e472973473135%_))
                                                   (_%$%tl472975473142%_
                                                    (##cdr _%$%e472973473135%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-null?
                                                      _%$%tl472975473142%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl472969473122%_))
                                                       (let ((_%$%e472976473145%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl472969473122%_))))
                 (let ((_%$%hd472977473149%_ (##car _%$%e472976473145%_))
                       (_%$%tl472978473152%_ (##cdr _%$%e472976473145%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-datum? _%$%hd472977473149%_))
                       (let ((_%$%e472979473155%_
                              (let ()
                                (declare (not safe))
                                (gx#stx-e _%$%hd472977473149%_))))
                         (if (equal? _%$%e472979473155%_ 'effect:)
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%tl472978473152%_))
                                 (let ((_%$%e472980473159%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%tl472978473152%_))))
                                   (let ((_%$%hd472981473163%_
                                          (##car _%$%e472980473159%_))
                                         (_%$%tl472982473166%_
                                          (##cdr _%$%e472980473159%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%hd472981473163%_))
                                         (let ((_%$%e472983473169%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%hd472981473163%_))))
                                           (let ((_%$%hd472984473173%_
                                                  (##car _%$%e472983473169%_))
                                                 (_%$%tl472985473176%_
                                                  (##cdr _%$%e472983473169%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#identifier?
                                                    _%$%hd472984473173%_))
                                                 (if (let ((__tmp474956
                                                            |gxc[1]#_g474957_|))
                                                       (declare (not safe))
                                                       (gx#free-identifier=?
                                                        __tmp474956
                                                        _%$%hd472984473173%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-pair?
                                                            _%$%tl472985473176%_))
                                                         (let ((_%$%e472986473179%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#syntax-e _%$%tl472985473176%_))))
                   (let ((_%$%hd472987473183%_ (##car _%$%e472986473179%_))
                         (_%$%tl472988473186%_ (##cdr _%$%e472986473179%_)))
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-null? _%$%tl472988473186%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl472982473166%_))
                             (let ((_%$%e472989473189%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl472982473166%_))))
                               (let ((_%$%hd472990473193%_
                                      (##car _%$%e472989473189%_))
                                     (_%$%tl472991473196%_
                                      (##cdr _%$%e472989473189%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-datum? _%$%hd472990473193%_))
                                     (let ((_%$%e472992473199%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-e
                                               _%$%hd472990473193%_))))
                                       (if (equal? _%$%e472992473199%_
                                                   'unchecked:)
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#stx-pair?
                                                  _%$%tl472991473196%_))
                                               (let ((_%$%e472993473203%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#syntax-e
                                                         _%$%tl472991473196%_))))
                                                 (let ((_%$%hd472994473207%_
                                                        (##car _%$%e472993473203%_))
                                                       (_%$%tl472995473210%_
                                                        (##cdr _%$%e472993473203%_)))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%hd472994473207%_))
                                                       (let ((_%$%e472996473213%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%hd472994473207%_))))
                 (let ((_%$%hd472997473217%_ (##car _%$%e472996473213%_))
                       (_%$%tl472998473220%_ (##cdr _%$%e472996473213%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#identifier? _%$%hd472997473217%_))
                       (if (let ((__tmp474958 |gxc[1]#_g474959_|))
                             (declare (not safe))
                             (gx#free-identifier=?
                              __tmp474958
                              _%$%hd472997473217%_))
                           (if (let ()
                                 (declare (not safe))
                                 (gx#stx-pair? _%$%tl472998473220%_))
                               (let ((_%$%e472999473223%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-e _%$%tl472998473220%_))))
                                 (let ((_%$%hd473000473227%_
                                        (##car _%$%e472999473223%_))
                                       (_%$%tl473001473230%_
                                        (##cdr _%$%e472999473223%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-null? _%$%tl473001473230%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl472995473210%_))
                                           (let ((_%$%e473002473233%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl472995473210%_))))
                                             (let ((_%$%hd473003473237%_
                                                    (##car _%$%e473002473233%_))
                                                   (_%$%tl473004473240%_
                                                    (##cdr _%$%e473002473233%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-datum?
                                                      _%$%hd473003473237%_))
                                                   (let ((_%$%e473005473243%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-e
                                                             _%$%hd473003473237%_))))
                                                     (if (equal? _%$%e473005473243%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'origin:)
                 (if (let ()
                       (declare (not safe))
                       (gx#stx-pair? _%$%tl473004473240%_))
                     (let ((_%$%e473006473247%_
                            (let ()
                              (declare (not safe))
                              (gx#syntax-e _%$%tl473004473240%_))))
                       (let ((_%$%hd473007473251%_ (##car _%$%e473006473247%_))
                             (_%$%tl473008473254%_
                              (##cdr _%$%e473006473247%_)))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%hd473007473251%_))
                             (let ((_%$%e473009473257%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%hd473007473251%_))))
                               (let ((_%$%hd473010473261%_
                                      (##car _%$%e473009473257%_))
                                     (_%$%tl473011473264%_
                                      (##cdr _%$%e473009473257%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#identifier? _%$%hd473010473261%_))
                                     (if (let ((__tmp474960
                                                |gxc[1]#_g474961_|))
                                           (declare (not safe))
                                           (gx#free-identifier=?
                                            __tmp474960
                                            _%$%hd473010473261%_))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl473011473264%_))
                                             (let ((_%$%e473012473267%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl473011473264%_))))
                                               (let ((_%$%hd473013473271%_
                                                      (##car _%$%e473012473267%_))
                                                     (_%$%tl473014473274%_
                                                      (##cdr _%$%e473012473267%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-null?
                                                        _%$%tl473014473274%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-null?
                                                            _%$%tl473008473254%_))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl472946473044%_))
                     (let ((_%clause473354%_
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
                                              (cons _%$%hd472942473031%_ '()))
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
                                          (cons _%$%hd472974473139%_ '()))
                                    (cons 'effect:
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'quote))
                                                      (cons _%$%hd472987473183%_
                                                            '()))
                                                (cons 'origin:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd473013473271%_ '()))
                    '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%unchecked473356%_
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%hd473000473227%_))))
                       (let ((__tmp474963
                              (let ((_%$e473358%_ _%unchecked473356%_))
                                (if _%$e473358%_
                                    _%$e473358%_
                                    _%unchecked-proc472903%_)))
                             (__tmp474962
                              (cons _%clause473354%_
                                    _%unchecked-clauses472904%_)))
                         (declare (not safe))
                         (_%loop472898%_
                          _%rest472929%_
                          __tmp474963
                          __tmp474962)))
                     (let ()
                       (declare (not safe))
                       (_%$%g472933473020%_ _%$%g472934473024%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g472933473020%_ _%$%g472934473024%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472933473020%_
                                                        _%$%g472934473024%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g472933473020%_
                                                _%$%g472934473024%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472933473020%_
                                            _%$%g472934473024%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472933473020%_
                                        _%$%g472934473024%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472933473020%_ _%$%g472934473024%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g472933473020%_ _%$%g472934473024%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g472933473020%_ _%$%g472934473024%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472933473020%_
                                                      _%$%g472934473024%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472933473020%_
                                              _%$%g472934473024%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g472933473020%_
                                          _%$%g472934473024%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g472933473020%_ _%$%g472934473024%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g472933473020%_ _%$%g472934473024%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g472933473020%_ _%$%g472934473024%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g472933473020%_ _%$%g472934473024%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g472933473020%_
                                                  _%$%g472934473024%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472933473020%_
                                              _%$%g472934473024%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472933473020%_
                                        _%$%g472934473024%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472933473020%_ _%$%g472934473024%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g472933473020%_ _%$%g472934473024%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g472933473020%_ _%$%g472934473024%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472933473020%_
                                                        _%$%g472934473024%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g472933473020%_
                                                    _%$%g472934473024%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472933473020%_
                                            _%$%g472934473024%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g472933473020%_ _%$%g472934473024%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g472933473020%_ _%$%g472934473024%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%g472933473020%_ _%$%g472934473024%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g472933473020%_ _%$%g472934473024%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472933473020%_
                                                      _%$%g472934473024%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472933473020%_
                                              _%$%g472934473024%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g472933473020%_
                                          _%$%g472934473024%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g472933473020%_
                                      _%$%g472934473024%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g472933473020%_ _%$%g472934473024%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g472933473020%_ _%$%g472934473024%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g472933473020%_ _%$%g472934473024%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g472933473020%_
                                                    _%$%g472934473024%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472933473020%_
                                            _%$%g472934473024%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472933473020%_
                                        _%$%g472934473024%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472933473020%_ _%$%g472934473024%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g472933473020%_ _%$%g472934473024%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g472933473020%_ _%$%g472934473024%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472933473020%_
                                                        _%$%g472934473024%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g472933473020%_
                                                _%$%g472934473024%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472933473020%_
                                            _%$%g472934473024%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g472933473020%_
                                      _%$%g472934473024%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g472933473020%_ _%$%g472934473024%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g472933473020%_ _%$%g472934473024%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472933473020%_
                                                      _%$%g472934473024%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472933473020%_
                                              _%$%g472934473024%_))))))
                               (declare (not safe))
                               (_%$%g472932473362%_ _%hd472931%_)))))
                     (if (pair? _%$%rest472905472913%_)
                         (let ((_%$%hd472910473370%_
                                (##car _%$%rest472905472913%_))
                               (_%$%tl472911473373%_
                                (##cdr _%$%rest472905472913%_)))
                           (let* ((_%hd473376%_ _%$%hd472910473370%_)
                                  (_%rest473379%_ _%$%tl472911473373%_))
                             (declare (not safe))
                             (_%$%K472909473366%_
                              _%rest473379%_
                              _%hd473376%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else472907472925%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%unchecked-proc473382%_
                                                             (##values-ref
                                                              _g474951_
                                                              0))
                                                            (_%unchecked-clauses473384%_
                                                             (##values-ref
                                                              _g474951_
                                                              1)))
                                                        (if _%unchecked-proc473382%_
                                                            (let* ((_%$%g473386473410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g473387473406%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g473387473406%_))))
                           (_%$%g473385473495%_
                            (lambda (_%$%g473387473414%_)
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%g473387473414%_))
                                  (let ((_%$%e473390473417%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e _%$%g473387473414%_))))
                                    (let ((_%$%hd473391473421%_
                                           (##car _%$%e473390473417%_))
                                          (_%$%tl473392473424%_
                                           (##cdr _%$%e473390473417%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl473392473424%_))
                                          (let ((_%$%e473393473427%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl473392473424%_))))
                                            (let ((_%$%hd473394473431%_
                                                   (##car _%$%e473393473427%_))
                                                  (_%$%tl473395473434%_
                                                   (##cdr _%$%e473393473427%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair/null?
                                                     _%$%hd473394473431%_))
                                                  (let ((_g474964_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-split-splice
                                                            _%$%hd473394473431%_
                                                            '0))))
                                                    (begin
                                                      #!void
                                                      (let ((_%$%target473396473437%_
                                                             (##values-ref
                                                              _g474964_
                                                              0))
                                                            (_%$%tl473398473440%_
                                                             (##values-ref
                                                              _g474964_
                                                              1)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl473398473440%_))
                                                            (letrec ((_%$%loop473399473443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd473397473447%_
                                       _%$%clause473403473450%_)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%hd473397473447%_))
                                    (let ((_%$%e473400473452%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%hd473397473447%_))))
                                      (let ((_%$%lp-hd473401473456%_
                                             (##car _%$%e473400473452%_))
                                            (_%$%lp-tl473402473459%_
                                             (##cdr _%$%e473400473452%_)))
                                        (let ((__tmp474965
                                               (cons _%$%lp-hd473401473456%_
                                                     _%$%clause473403473450%_)))
                                          (declare (not safe))
                                          (_%$%loop473399473443%_
                                           _%$%lp-tl473402473459%_
                                           __tmp474965))))
                                    (let ((_%$%clause473404473462%_
                                           (reverse _%$%clause473403473450%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl473395473434%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'declare-type))
                                                (cons _%$%hd473391473421%_
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0
                             '#f
                             'make-!primitive-case-lambda))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f '@list))
                                      (let ((__tmp474966
                                             (lambda (_%$%g473486473489%_
                                                      _%$%g473487473492%_)
                                               (cons _%$%g473486473489%_
                                                     _%$%g473487473492%_))))
                                        (declare (not safe))
                                        (foldr__0
                                         __tmp474966
                                         '()
                                         _%$%clause473404473462%_)))
                                '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g473386473410%_
                                             _%$%g473387473414%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop473399473443%_ _%$%target473396473437%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g473386473410%_ _%$%g473387473414%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g473386473410%_
                                                     _%$%g473387473414%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g473386473410%_
                                             _%$%g473387473414%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g473386473410%_
                                     _%$%g473387473414%_)))))
                           (__tmp474967
                            (list _%unchecked-proc473382%_
                                  _%unchecked-clauses473384%_)))
                      (declare (not safe))
                      (_%$%g473385473495%_ __tmp474967))
                    '(begin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g472863472894%_
                                             __tmp474950))))
                                       (__tmp474968
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'declare-type))
                                              (cons _%$%hd472627472664%_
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
                                         _%$%sig472747472813%_
                                         _%$%arity472748472815%_))
                                      (let ((__tmp474969
                                             (lambda (_%$%g473502473506%_
                                                      _%$%g473503473509%_
                                                      _%$%g473504473511%_)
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
                               (cons _%$%g473503473509%_ '()))
                         (cons '#f
                               (cons 'signature:
                                     (cons _%$%g473502473506%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g473504473511%_))))
                                        (declare (not safe))
                                        (foldr__1
                                         __tmp474969
                                         '()
                                         _%$%sig472747472813%_
                                         _%$%arity472748472815%_))))
                              '()))
                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g472835473499%_ __tmp474968)))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop472741472773%_ _%$%target472738472767%_ '() '())))
              (let ()
                (declare (not safe))
                (_%$%g472734472760%_ _%$%g472735472764%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g472734472760%_
                                               _%$%g472735472764%_))))))
                                (declare (not safe))
                                (_%$%g472733473514%_ _%signatures472731%_))
                              (let ()
                                (declare (not safe))
                                (_%$%g472619472643%_
                                 _%$%g472620472647%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop472632472676%_
                                                     _%$%target472629472670%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472619472643%_
                                                   _%$%g472620472647%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472619472643%_
                                         _%$%g472620472647%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g472619472643%_ _%$%g472620472647%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g472619472643%_ _%$%g472620472647%_))))))
          (declare (not safe))
          (_%$%g472618473518%_ _%stx472616%_))))
    (define |gxc[:0:]#declare-builtin-class|
      (lambda (_%$stx473526%_)
        (let* ((_%__stx474730474732%_ _%$stx473526%_)
               (_%$%g473532473592%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474730474732%_)))))
          (let ((_%__kont474733474734%_
                 (lambda (_%$%g473534473814%_ _%$%g473535473816%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473535473816%_ '()))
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
                                                       (cons _%$%g473535473816%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473534473814%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f '@list))
                           '())
                     (cons '#f
                           (cons '#f (cons '#f (cons '#t (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont474735474736%_
                 (lambda (_%$%g473549473739%_
                          _%$%g473550473741%_
                          _%$%g473551473742%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473551473742%_ '()))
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
                                                       (cons _%$%g473551473742%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473550473741%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g473549473739%_ '()))
                     (cons '#f
                           (cons '#f (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont474737474738%_
                 (lambda (_%$%g473568473653%_
                          _%$%g473569473655%_
                          _%$%g473570473656%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473570473656%_ '()))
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
                                                       (cons _%$%g473570473656%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473569473655%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g473568473653%_ '()))
                     (cons '#f
                           (cons '#t (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match474825474826%_
                    (lambda (_%$%e473571473599%_
                             _%$%hd473572473603%_
                             _%$%tl473573473606%_
                             _%$%e473574473609%_
                             _%$%hd473575473613%_
                             _%$%tl473576473616%_
                             _%$%e473577473619%_)
                      (if (equal? _%$%e473577473619%_ 'struct:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl473576473616%_))
                              (let ((_%$%e473578473623%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl473576473616%_))))
                                (let ((_%$%tl473580473630%_
                                       (##cdr _%$%e473578473623%_))
                                      (_%$%hd473579473627%_
                                       (##car _%$%e473578473623%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl473580473630%_))
                                      (let ((_%$%e473581473633%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl473580473630%_))))
                                        (let ((_%$%tl473583473640%_
                                               (##cdr _%$%e473581473633%_))
                                              (_%$%hd473582473637%_
                                               (##car _%$%e473581473633%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473583473640%_))
                                              (let ((_%$%e473584473643%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473583473640%_))))
                                                (let ((_%$%tl473586473650%_
                                                       (##cdr _%$%e473584473643%_))
                                                      (_%$%hd473585473647%_
                                                       (##car _%$%e473584473643%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473586473650%_))
                                                      (_%__kont474737474738%_
                                                       _%$%hd473585473647%_
                                                       _%$%hd473582473637%_
                                                       _%$%hd473579473627%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g473532473592%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g473532473592%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473532473592%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473532473592%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g473532473592%_)))))
                   (_%__match474787474788%_
                    (lambda (_%$%e473552473685%_
                             _%$%hd473553473689%_
                             _%$%tl473554473692%_
                             _%$%e473555473695%_
                             _%$%hd473556473699%_
                             _%$%tl473557473702%_
                             _%$%e473558473705%_)
                      (if (equal? _%$%e473558473705%_ 'class:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl473557473702%_))
                              (let ((_%$%e473559473709%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl473557473702%_))))
                                (let ((_%$%tl473561473716%_
                                       (##cdr _%$%e473559473709%_))
                                      (_%$%hd473560473713%_
                                       (##car _%$%e473559473709%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl473561473716%_))
                                      (let ((_%$%e473562473719%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl473561473716%_))))
                                        (let ((_%$%tl473564473726%_
                                               (##cdr _%$%e473562473719%_))
                                              (_%$%hd473563473723%_
                                               (##car _%$%e473562473719%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473564473726%_))
                                              (let ((_%$%e473565473729%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473564473726%_))))
                                                (let ((_%$%tl473567473736%_
                                                       (##cdr _%$%e473565473729%_))
                                                      (_%$%hd473566473733%_
                                                       (##car _%$%e473565473729%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473567473736%_))
                                                      (_%__kont474735474736%_
                                                       _%$%hd473566473733%_
                                                       _%$%hd473563473723%_
                                                       _%$%hd473560473713%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g473532473592%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g473532473592%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473532473592%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473532473592%_)))
                          (_%__match474825474826%_
                           _%$%e473552473685%_
                           _%$%hd473553473689%_
                           _%$%tl473554473692%_
                           _%$%e473555473695%_
                           _%$%hd473556473699%_
                           _%$%tl473557473702%_
                           _%$%e473558473705%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474730474732%_))
                  (let ((_%$%e473536473770%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474730474732%_))))
                    (let ((_%$%tl473538473777%_ (##cdr _%$%e473536473770%_))
                          (_%$%hd473537473774%_ (##car _%$%e473536473770%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl473538473777%_))
                          (let ((_%$%e473539473780%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl473538473777%_))))
                            (let ((_%$%tl473541473787%_
                                   (##cdr _%$%e473539473780%_))
                                  (_%$%hd473540473784%_
                                   (##car _%$%e473539473780%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd473540473784%_))
                                  (let ((_%$%e473542473790%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd473540473784%_))))
                                    (if (equal? _%$%e473542473790%_ 'system:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl473541473787%_))
                                            (let ((_%$%e473543473794%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl473541473787%_))))
                                              (let ((_%$%tl473545473801%_
                                                     (##cdr _%$%e473543473794%_))
                                                    (_%$%hd473544473798%_
                                                     (##car _%$%e473543473794%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl473545473801%_))
                                                    (let ((_%$%e473546473804%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl473545473801%_))))
                                                      (let ((_%$%tl473548473811%_
                                                             (##cdr _%$%e473546473804%_))
                                                            (_%$%hd473547473808%_
                                                             (##car _%$%e473546473804%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl473548473811%_))
                                                            (_%__kont474733474734%_
                                                             _%$%hd473547473808%_
                                                             _%$%hd473544473798%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g473532473592%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g473532473592%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g473532473592%_)))
                                        (_%__match474787474788%_
                                         _%$%e473536473770%_
                                         _%$%hd473537473774%_
                                         _%$%tl473538473777%_
                                         _%$%e473539473780%_
                                         _%$%hd473540473784%_
                                         _%$%tl473541473787%_
                                         _%$%e473542473790%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g473532473592%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g473532473592%_)))))
                  (let () (declare (not safe)) (_%$%g473532473592%_))))))))
    (define |gxc[:0:]#declare-builtin-classes|
      (lambda (_%$stx473838%_)
        (let* ((_%$%g473842473862%_
                (lambda (_%$%g473843473858%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g473843473858%_))))
               (_%$%g473841473931%_
                (lambda (_%$%g473843473866%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g473843473866%_))
                      (let ((_%$%e473845473869%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g473843473866%_))))
                        (let ((_%$%hd473846473873%_
                               (##car _%$%e473845473869%_))
                              (_%$%tl473847473876%_
                               (##cdr _%$%e473845473869%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl473847473876%_))
                              (let ((_g474970_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl473847473876%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target473848473879%_
                                         (##values-ref _g474970_ 0))
                                        (_%$%tl473850473882%_
                                         (##values-ref _g474970_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl473850473882%_))
                                        (letrec ((_%$%loop473851473885%_
                                                  (lambda (_%$%hd473849473889%_
                                                           _%$%decl473855473892%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd473849473889%_))
                                                        (let ((_%$%e473852473894%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd473849473889%_))))
                  (let ((_%$%lp-hd473853473898%_ (##car _%$%e473852473894%_))
                        (_%$%lp-tl473854473901%_ (##cdr _%$%e473852473894%_)))
                    (let ((__tmp474971
                           (cons _%$%lp-hd473853473898%_
                                 _%$%decl473855473892%_)))
                      (declare (not safe))
                      (_%$%loop473851473885%_
                       _%$%lp-tl473854473901%_
                       __tmp474971))))
                (let ((_%$%decl473856473904%_
                       (reverse _%$%decl473855473892%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (let ((__tmp474972
                               (lambda (_%$%g473922473925%_
                                        _%$%g473923473928%_)
                                 (cons (cons (let ()
                                               (declare (not safe))
                                               (gx#datum->syntax__0
                                                '#f
                                                'declare-builtin-class))
                                             _%$%g473922473925%_)
                                       _%$%g473923473928%_))))
                          (declare (not safe))
                          (foldr__0
                           __tmp474972
                           '()
                           _%$%decl473856473904%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop473851473885%_
                                             _%$%target473848473879%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g473842473862%_
                                           _%$%g473843473866%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473842473862%_ _%$%g473843473866%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g473842473862%_ _%$%g473843473866%_))))))
          (declare (not safe))
          (_%$%g473841473931%_ _%$stx473838%_))))))
