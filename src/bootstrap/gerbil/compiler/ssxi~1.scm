(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g474544_|
    (##structure
     gx#syntax-quote::t
     '@list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474549_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474556_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474566_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474568_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474570_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474572_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474574_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474576_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474578_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474580_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474582_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474609_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474611_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474613_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474615_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g474617_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#declare-inference-rules|
      (lambda (_%$stx466308%_)
        (let* ((_%$%g466312466353%_
                (lambda (_%$%g466313466349%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466313466349%_))))
               (_%$%g466311466492%_
                (lambda (_%$%g466313466357%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466313466357%_))
                      (let ((_%$%e466317466360%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466313466357%_))))
                        (let ((_%$%hd466318466364%_
                               (##car _%$%e466317466360%_))
                              (_%$%tl466319466367%_
                               (##cdr _%$%e466317466360%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl466319466367%_))
                              (let ((_g474506_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl466319466367%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target466320466370%_
                                         (##values-ref _g474506_ 0))
                                        (_%$%tl466322466373%_
                                         (##values-ref _g474506_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl466322466373%_))
                                        (letrec ((_%$%loop466323466376%_
                                                  (lambda (_%$%hd466321466380%_
                                                           _%$%premise466327466383%_
                                                           _%$%head466328466384%_
                                                           _%$%name466329466385%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd466321466380%_))
                                                        (let ((_%$%e466324466387%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd466321466380%_))))
                  (let ((_%$%lp-hd466325466391%_ (##car _%$%e466324466387%_))
                        (_%$%lp-tl466326466394%_ (##cdr _%$%e466324466387%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd466325466391%_))
                        (let ((_%$%e466333466397%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd466325466391%_))))
                          (let ((_%$%hd466334466401%_
                                 (##car _%$%e466333466397%_))
                                (_%$%tl466335466404%_
                                 (##cdr _%$%e466333466397%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl466335466404%_))
                                (let ((_%$%e466336466407%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl466335466404%_))))
                                  (let ((_%$%hd466337466411%_
                                         (##car _%$%e466336466407%_))
                                        (_%$%tl466338466414%_
                                         (##cdr _%$%e466336466407%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair/null?
                                           _%$%tl466338466414%_))
                                        (let ((_g474507_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-split-splice
                                                  _%$%tl466338466414%_
                                                  '0))))
                                          (begin
                                            #!void
                                            (let ((_%$%target466339466417%_
                                                   (##values-ref _g474507_ 0))
                                                  (_%$%tl466341466420%_
                                                   (##values-ref _g474507_ 1)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl466341466420%_))
                                                  (letrec ((_%$%loop466342466423%_
                                                            (lambda (_%$%hd466340466427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%premise466346466430%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%hd466340466427%_))
                          (let ((_%$%e466343466432%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%hd466340466427%_))))
                            (let ((_%$%lp-hd466344466436%_
                                   (##car _%$%e466343466432%_))
                                  (_%$%lp-tl466345466439%_
                                   (##cdr _%$%e466343466432%_)))
                              (let ((__tmp474508
                                     (cons _%$%lp-hd466344466436%_
                                           _%$%premise466346466430%_)))
                                (declare (not safe))
                                (_%$%loop466342466423%_
                                 _%$%lp-tl466345466439%_
                                 __tmp474508))))
                          (let ((_%$%premise466347466442%_
                                 (reverse _%$%premise466346466430%_)))
                            (let ((__tmp474511
                                   (cons _%$%premise466347466442%_
                                         _%$%premise466327466383%_))
                                  (__tmp474510
                                   (cons _%$%hd466337466411%_
                                         _%$%head466328466384%_))
                                  (__tmp474509
                                   (cons _%$%hd466334466401%_
                                         _%$%name466329466385%_)))
                              (declare (not safe))
                              (_%$%loop466323466376%_
                               _%$%lp-tl466326466394%_
                               __tmp474511
                               __tmp474510
                               __tmp474509)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop466342466423%_
                                                       _%$%target466339466417%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466312466353%_
                                                     _%$%g466313466357%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466312466353%_
                                           _%$%g466313466357%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g466312466353%_ _%$%g466313466357%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g466312466353%_ _%$%g466313466357%_)))))
                (let ((_%$%premise466330466445%_
                       (reverse _%$%premise466327466383%_))
                      (_%$%head466331466447%_ (reverse _%$%head466328466384%_))
                      (_%$%name466332466448%_
                       (reverse _%$%name466329466385%_)))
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
                                   _%$%premise466330466445%_
                                   _%$%head466331466447%_
                                   _%$%name466332466448%_))
                                (let ((__tmp474512
                                       (lambda (_%$%g466469466476%_
                                                _%$%g466470466479%_
                                                _%$%g466471466481%_
                                                _%$%g466472466483%_)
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
                               (cons _%$%g466471466481%_ '()))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g466470466479%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons (let ((__tmp474513
                                                        (lambda (_%$%g466473466486%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g466474466489%_)
                  (cons _%$%g466473466486%_ _%$%g466474466489%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp474513
                                                    '()
                                                    _%$%g466469466476%_))
                                                 '()))
                                     '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%$%g466472466483%_))))
                                  (declare (not safe))
                                  (foldr__2
                                   __tmp474512
                                   '()
                                   _%$%premise466330466445%_
                                   _%$%head466331466447%_
                                   _%$%name466332466448%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop466323466376%_
                                             _%$%target466320466370%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466312466353%_
                                           _%$%g466313466357%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466312466353%_ _%$%g466313466357%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466312466353%_ _%$%g466313466357%_))))))
          (declare (not safe))
          (_%$%g466311466492%_ _%$stx466308%_))))
    (define |gxc[:0:]#declare-type|
      (lambda (_%$stx466498%_)
        (let* ((_%$%g466502466520%_
                (lambda (_%$%g466503466516%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466503466516%_))))
               (_%$%g466501466575%_
                (lambda (_%$%g466503466524%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466503466524%_))
                      (let ((_%$%e466506466527%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466503466524%_))))
                        (let ((_%$%hd466507466531%_
                               (##car _%$%e466506466527%_))
                              (_%$%tl466508466534%_
                               (##cdr _%$%e466506466527%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl466508466534%_))
                              (let ((_%$%e466509466537%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl466508466534%_))))
                                (let ((_%$%hd466510466541%_
                                       (##car _%$%e466509466537%_))
                                      (_%$%tl466511466544%_
                                       (##cdr _%$%e466509466537%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl466511466544%_))
                                      (let ((_%$%e466512466547%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl466511466544%_))))
                                        (let ((_%$%hd466513466551%_
                                               (##car _%$%e466512466547%_))
                                              (_%$%tl466514466554%_
                                               (##cdr _%$%e466512466547%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl466514466554%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd466510466541%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-type!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd466510466541%_ '()))
                      (cons _%$%hd466513466551%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466502466520%_
                                                     _%$%g466503466524%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g466502466520%_
                                                 _%$%g466503466524%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g466502466520%_
                                         _%$%g466503466524%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466502466520%_ _%$%g466503466524%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466502466520%_ _%$%g466503466524%_))))))
          (declare (not safe))
          (_%$%g466501466575%_ _%$stx466498%_))))
    (define |gxc[:0:]#declare-class|
      (lambda (_%$stx466579%_)
        (let* ((_%$%g466583466601%_
                (lambda (_%$%g466584466597%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466584466597%_))))
               (_%$%g466582466656%_
                (lambda (_%$%g466584466605%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466584466605%_))
                      (let ((_%$%e466587466608%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466584466605%_))))
                        (let ((_%$%hd466588466612%_
                               (##car _%$%e466587466608%_))
                              (_%$%tl466589466615%_
                               (##cdr _%$%e466587466608%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl466589466615%_))
                              (let ((_%$%e466590466618%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl466589466615%_))))
                                (let ((_%$%hd466591466622%_
                                       (##car _%$%e466590466618%_))
                                      (_%$%tl466592466625%_
                                       (##cdr _%$%e466590466618%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl466592466625%_))
                                      (let ((_%$%e466593466628%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl466592466625%_))))
                                        (let ((_%$%hd466594466632%_
                                               (##car _%$%e466593466628%_))
                                              (_%$%tl466595466635%_
                                               (##cdr _%$%e466593466628%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl466595466635%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd466591466622%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-class!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd466591466622%_ '()))
                      (cons _%$%hd466594466632%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g466583466601%_
                                                     _%$%g466584466605%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g466583466601%_
                                                 _%$%g466584466605%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g466583466601%_
                                         _%$%g466584466605%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466583466601%_ _%$%g466584466605%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466583466601%_ _%$%g466584466605%_))))))
          (declare (not safe))
          (_%$%g466582466656%_ _%$stx466579%_))))
    (define |gxc[:0:]#declare-type*|
      (lambda (_%$stx466660%_)
        (let* ((_%$%g466664466693%_
                (lambda (_%$%g466665466689%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g466665466689%_))))
               (_%$%g466663466789%_
                (lambda (_%$%g466665466697%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g466665466697%_))
                      (let ((_%$%e466668466700%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g466665466697%_))))
                        (let ((_%$%hd466669466704%_
                               (##car _%$%e466668466700%_))
                              (_%$%tl466670466707%_
                               (##cdr _%$%e466668466700%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl466670466707%_))
                              (let ((_g474514_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl466670466707%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target466671466710%_
                                         (##values-ref _g474514_ 0))
                                        (_%$%tl466673466713%_
                                         (##values-ref _g474514_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl466673466713%_))
                                        (letrec ((_%$%loop466674466716%_
                                                  (lambda (_%$%hd466672466720%_
                                                           _%$%type466678466723%_
                                                           _%$%symbol466679466724%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd466672466720%_))
                                                        (let ((_%$%e466675466726%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd466672466720%_))))
                  (let ((_%$%lp-hd466676466730%_ (##car _%$%e466675466726%_))
                        (_%$%lp-tl466677466733%_ (##cdr _%$%e466675466726%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd466676466730%_))
                        (let ((_%$%e466682466736%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd466676466730%_))))
                          (let ((_%$%hd466683466740%_
                                 (##car _%$%e466682466736%_))
                                (_%$%tl466684466743%_
                                 (##cdr _%$%e466682466736%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl466684466743%_))
                                (let ((_%$%e466685466746%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl466684466743%_))))
                                  (let ((_%$%hd466686466750%_
                                         (##car _%$%e466685466746%_))
                                        (_%$%tl466687466753%_
                                         (##cdr _%$%e466685466746%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl466687466753%_))
                                        (let ((__tmp474516
                                               (cons _%$%hd466686466750%_
                                                     _%$%type466678466723%_))
                                              (__tmp474515
                                               (cons _%$%hd466683466740%_
                                                     _%$%symbol466679466724%_)))
                                          (declare (not safe))
                                          (_%$%loop466674466716%_
                                           _%$%lp-tl466677466733%_
                                           __tmp474516
                                           __tmp474515))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466664466693%_
                                           _%$%g466665466697%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g466664466693%_ _%$%g466665466697%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g466664466693%_ _%$%g466665466697%_)))))
                (let ((_%$%type466680466756%_ (reverse _%$%type466678466723%_))
                      (_%$%symbol466681466758%_
                       (reverse _%$%symbol466679466724%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%type466680466756%_
                             _%$%symbol466681466758%_))
                          (let ((__tmp474517
                                 (lambda (_%$%g466777466781%_
                                          _%$%g466778466784%_
                                          _%$%g466779466786%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-type))
                                               (cons _%$%g466778466784%_
                                                     (cons _%$%g466777466781%_
                                                           '())))
                                         _%$%g466779466786%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp474517
                             '()
                             _%$%type466680466756%_
                             _%$%symbol466681466758%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop466674466716%_
                                             _%$%target466671466710%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g466664466693%_
                                           _%$%g466665466697%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g466664466693%_ _%$%g466665466697%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g466664466693%_ _%$%g466665466697%_))))))
          (declare (not safe))
          (_%$%g466663466789%_ _%$stx466660%_))))
    (define |gxc[:0:]#declare-method|
      (lambda (_%$stx466794%_)
        (let* ((_%__stx473598473600%_ _%$stx466794%_)
               (_%$%g466799466841%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473598473600%_)))))
          (let ((_%__kont473601473602%_
                 (lambda (_%$%g466801466969%_
                          _%$%g466802466971%_
                          _%$%g466803466972%_
                          _%$%g466804466973%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-method!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g466804466973%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g466803466972%_ '()))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g466802466971%_
                                                       '()))
                                           (cons _%$%g466801466969%_ '())))))))
                (_%__kont473603473604%_
                 (lambda (_%$%g466820466888%_
                          _%$%g466821466890%_
                          _%$%g466822466891%_
                          _%$%g466823466892%_)
                   (cons _%$%g466823466892%_
                         (cons _%$%g466822466891%_
                               (cons _%$%g466821466890%_
                                     (cons _%$%g466820466888%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'rebind?))
                                                 '()))))))))
            (let* ((_%__match473661473662%_
                    (lambda (_%$%e466824466848%_
                             _%$%hd466825466852%_
                             _%$%tl466826466855%_
                             _%$%e466827466858%_
                             _%$%hd466828466862%_
                             _%$%tl466829466865%_
                             _%$%e466830466868%_
                             _%$%hd466831466872%_
                             _%$%tl466832466875%_
                             _%$%e466833466878%_
                             _%$%hd466834466882%_
                             _%$%tl466835466885%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl466835466885%_))
                          (_%__kont473603473604%_
                           _%$%hd466834466882%_
                           _%$%hd466831466872%_
                           _%$%hd466828466862%_
                           _%$%hd466825466852%_)
                          (let ()
                            (declare (not safe))
                            (_%$%g466799466841%_)))))
                   (_%__match473637473638%_
                    (lambda (_%$%e466805466919%_
                             _%$%hd466806466923%_
                             _%$%tl466807466926%_
                             _%$%e466808466929%_
                             _%$%hd466809466933%_
                             _%$%tl466810466936%_
                             _%$%e466811466939%_
                             _%$%hd466812466943%_
                             _%$%tl466813466946%_
                             _%$%e466814466949%_
                             _%$%hd466815466953%_
                             _%$%tl466816466956%_
                             _%$%e466817466959%_
                             _%$%hd466818466963%_
                             _%$%tl466819466966%_)
                      (let ((_%$%g466801466969%_ _%$%hd466818466963%_)
                            (_%$%g466802466971%_ _%$%hd466815466953%_)
                            (_%$%g466803466972%_ _%$%hd466812466943%_)
                            (_%$%g466804466973%_ _%$%hd466809466933%_))
                        (if (and (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g466804466973%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g466803466972%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g466802466971%_)))
                            (_%__kont473601473602%_
                             _%$%g466801466969%_
                             _%$%g466802466971%_
                             _%$%g466803466972%_
                             _%$%g466804466973%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g466799466841%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473598473600%_))
                  (let ((_%$%e466805466919%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473598473600%_))))
                    (let ((_%$%tl466807466926%_ (##cdr _%$%e466805466919%_))
                          (_%$%hd466806466923%_ (##car _%$%e466805466919%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl466807466926%_))
                          (let ((_%$%e466808466929%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl466807466926%_))))
                            (let ((_%$%tl466810466936%_
                                   (##cdr _%$%e466808466929%_))
                                  (_%$%hd466809466933%_
                                   (##car _%$%e466808466929%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl466810466936%_))
                                  (let ((_%$%e466811466939%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl466810466936%_))))
                                    (let ((_%$%tl466813466946%_
                                           (##cdr _%$%e466811466939%_))
                                          (_%$%hd466812466943%_
                                           (##car _%$%e466811466939%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl466813466946%_))
                                          (let ((_%$%e466814466949%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl466813466946%_))))
                                            (let ((_%$%tl466816466956%_
                                                   (##cdr _%$%e466814466949%_))
                                                  (_%$%hd466815466953%_
                                                   (##car _%$%e466814466949%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl466816466956%_))
                                                  (let ((_%$%e466817466959%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl466816466956%_))))
                                                    (let ((_%$%tl466819466966%_
                                                           (##cdr _%$%e466817466959%_))
                                                          (_%$%hd466818466963%_
                                                           (##car _%$%e466817466959%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-null?
                                                             _%$%tl466819466966%_))
                                                          (_%__match473637473638%_
                                                           _%$%e466805466919%_
                                                           _%$%hd466806466923%_
                                                           _%$%tl466807466926%_
                                                           _%$%e466808466929%_
                                                           _%$%hd466809466933%_
                                                           _%$%tl466810466936%_
                                                           _%$%e466811466939%_
                                                           _%$%hd466812466943%_
                                                           _%$%tl466813466946%_
                                                           _%$%e466814466949%_
                                                           _%$%hd466815466953%_
                                                           _%$%tl466816466956%_
                                                           _%$%e466817466959%_
                                                           _%$%hd466818466963%_
                                                           _%$%tl466819466966%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g466799466841%_)))))
                                                  (_%__match473661473662%_
                                                   _%$%e466805466919%_
                                                   _%$%hd466806466923%_
                                                   _%$%tl466807466926%_
                                                   _%$%e466808466929%_
                                                   _%$%hd466809466933%_
                                                   _%$%tl466810466936%_
                                                   _%$%e466811466939%_
                                                   _%$%hd466812466943%_
                                                   _%$%tl466813466946%_
                                                   _%$%e466814466949%_
                                                   _%$%hd466815466953%_
                                                   _%$%tl466816466956%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g466799466841%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g466799466841%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g466799466841%_)))))
                  (let () (declare (not safe)) (_%$%g466799466841%_))))))))
    (define |gxc[:0:]#declare-method*|
      (lambda (_%$stx466998%_)
        (let* ((_%$%g467002467037%_
                (lambda (_%$%g467003467033%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467003467033%_))))
               (_%$%g467001467150%_
                (lambda (_%$%g467003467041%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467003467041%_))
                      (let ((_%$%e467007467044%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467003467041%_))))
                        (let ((_%$%hd467008467048%_
                               (##car _%$%e467007467044%_))
                              (_%$%tl467009467051%_
                               (##cdr _%$%e467007467044%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl467009467051%_))
                              (let ((_g474518_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl467009467051%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target467010467054%_
                                         (##values-ref _g474518_ 0))
                                        (_%$%tl467012467057%_
                                         (##values-ref _g474518_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl467012467057%_))
                                        (letrec ((_%$%loop467013467060%_
                                                  (lambda (_%$%hd467011467064%_
                                                           _%$%symbol467017467067%_
                                                           _%$%method467018467068%_
                                                           _%$%type-t467019467069%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd467011467064%_))
                                                        (let ((_%$%e467014467071%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd467011467064%_))))
                  (let ((_%$%lp-hd467015467075%_ (##car _%$%e467014467071%_))
                        (_%$%lp-tl467016467078%_ (##cdr _%$%e467014467071%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd467015467075%_))
                        (let ((_%$%e467023467081%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd467015467075%_))))
                          (let ((_%$%hd467024467085%_
                                 (##car _%$%e467023467081%_))
                                (_%$%tl467025467088%_
                                 (##cdr _%$%e467023467081%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl467025467088%_))
                                (let ((_%$%e467026467091%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl467025467088%_))))
                                  (let ((_%$%hd467027467095%_
                                         (##car _%$%e467026467091%_))
                                        (_%$%tl467028467098%_
                                         (##cdr _%$%e467026467091%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl467028467098%_))
                                        (let ((_%$%e467029467101%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl467028467098%_))))
                                          (let ((_%$%hd467030467105%_
                                                 (##car _%$%e467029467101%_))
                                                (_%$%tl467031467108%_
                                                 (##cdr _%$%e467029467101%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467031467108%_))
                                                (let ((__tmp474521
                                                       (cons _%$%hd467030467105%_
                                                             _%$%symbol467017467067%_))
                                                      (__tmp474520
                                                       (cons _%$%hd467027467095%_
                                                             _%$%method467018467068%_))
                                                      (__tmp474519
                                                       (cons _%$%hd467024467085%_
                                                             _%$%type-t467019467069%_)))
                                                  (declare (not safe))
                                                  (_%$%loop467013467060%_
                                                   _%$%lp-tl467016467078%_
                                                   __tmp474521
                                                   __tmp474520
                                                   __tmp474519))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467002467037%_
                                                   _%$%g467003467041%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467002467037%_
                                           _%$%g467003467041%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467002467037%_ _%$%g467003467041%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g467002467037%_ _%$%g467003467041%_)))))
                (let ((_%$%symbol467020467111%_
                       (reverse _%$%symbol467017467067%_))
                      (_%$%method467021467113%_
                       (reverse _%$%method467018467068%_))
                      (_%$%type-t467022467114%_
                       (reverse _%$%type-t467019467069%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%symbol467020467111%_
                             _%$%method467021467113%_
                             _%$%type-t467022467114%_))
                          (let ((__tmp474522
                                 (lambda (_%$%g467135467140%_
                                          _%$%g467136467143%_
                                          _%$%g467137467145%_
                                          _%$%g467138467147%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-method))
                                               (cons _%$%g467137467145%_
                                                     (cons _%$%g467136467143%_
                                                           (cons _%$%g467135467140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g467138467147%_))))
                            (declare (not safe))
                            (foldr__2
                             __tmp474522
                             '()
                             _%$%symbol467020467111%_
                             _%$%method467021467113%_
                             _%$%type-t467022467114%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop467013467060%_
                                             _%$%target467010467054%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467002467037%_
                                           _%$%g467003467041%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467002467037%_ _%$%g467003467041%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467002467037%_ _%$%g467003467041%_))))))
          (declare (not safe))
          (_%$%g467001467150%_ _%$stx466998%_))))
    (define |gxc[:0:]#declare-methods|
      (lambda (_%$stx467155%_)
        (let* ((_%$%g467159467192%_
                (lambda (_%$%g467160467188%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467160467188%_))))
               (_%$%g467158467302%_
                (lambda (_%$%g467160467196%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467160467196%_))
                      (let ((_%$%e467164467199%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467160467196%_))))
                        (let ((_%$%hd467165467203%_
                               (##car _%$%e467164467199%_))
                              (_%$%tl467166467206%_
                               (##cdr _%$%e467164467199%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467166467206%_))
                              (let ((_%$%e467167467209%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467166467206%_))))
                                (let ((_%$%hd467168467213%_
                                       (##car _%$%e467167467209%_))
                                      (_%$%tl467169467216%_
                                       (##cdr _%$%e467167467209%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl467169467216%_))
                                      (let ((_g474523_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl467169467216%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target467170467219%_
                                                 (##values-ref _g474523_ 0))
                                                (_%$%tl467172467222%_
                                                 (##values-ref _g474523_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467172467222%_))
                                                (letrec ((_%$%loop467173467225%_
                                                          (lambda (_%$%hd467171467229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%symbol467177467232%_
                           _%$%method467178467233%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd467171467229%_))
                        (let ((_%$%e467174467235%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd467171467229%_))))
                          (let ((_%$%lp-hd467175467239%_
                                 (##car _%$%e467174467235%_))
                                (_%$%lp-tl467176467242%_
                                 (##cdr _%$%e467174467235%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd467175467239%_))
                                (let ((_%$%e467181467245%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd467175467239%_))))
                                  (let ((_%$%hd467182467249%_
                                         (##car _%$%e467181467245%_))
                                        (_%$%tl467183467252%_
                                         (##cdr _%$%e467181467245%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl467183467252%_))
                                        (let ((_%$%e467184467255%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl467183467252%_))))
                                          (let ((_%$%hd467185467259%_
                                                 (##car _%$%e467184467255%_))
                                                (_%$%tl467186467262%_
                                                 (##cdr _%$%e467184467255%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl467186467262%_))
                                                (let ((__tmp474525
                                                       (cons _%$%hd467185467259%_
                                                             _%$%symbol467177467232%_))
                                                      (__tmp474524
                                                       (cons _%$%hd467182467249%_
                                                             _%$%method467178467233%_)))
                                                  (declare (not safe))
                                                  (_%$%loop467173467225%_
                                                   _%$%lp-tl467176467242%_
                                                   __tmp474525
                                                   __tmp474524))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467159467192%_
                                                   _%$%g467160467196%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g467159467192%_
                                           _%$%g467160467196%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g467159467192%_ _%$%g467160467196%_)))))
                        (let ((_%$%symbol467179467265%_
                               (reverse _%$%symbol467177467232%_))
                              (_%$%method467180467267%_
                               (reverse _%$%method467178467233%_)))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-check-splice-targets
                                     _%$%symbol467179467265%_
                                     _%$%method467180467267%_))
                                  (let ((__tmp474526
                                         (lambda (_%$%g467290467294%_
                                                  _%$%g467291467297%_
                                                  _%$%g467292467299%_)
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'declare-method))
                                                       (cons _%$%hd467168467213%_
                                                             (cons _%$%g467291467297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g467290467294%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g467292467299%_))))
                                    (declare (not safe))
                                    (foldr__1
                                     __tmp474526
                                     '()
                                     _%$%symbol467179467265%_
                                     _%$%method467180467267%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop467173467225%_
                                                     _%$%target467170467219%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g467159467192%_
                                                   _%$%g467160467196%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467159467192%_
                                         _%$%g467160467196%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467159467192%_ _%$%g467160467196%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467159467192%_ _%$%g467160467196%_))))))
          (declare (not safe))
          (_%$%g467158467302%_ _%$stx467155%_))))
    (define |gxc[:0:]#@alias|
      (lambda (_%$stx467307%_)
        (let* ((_%$%g467311467325%_
                (lambda (_%$%g467312467321%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467312467321%_))))
               (_%$%g467310467366%_
                (lambda (_%$%g467312467329%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467312467329%_))
                      (let ((_%$%e467314467332%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467312467329%_))))
                        (let ((_%$%hd467315467336%_
                               (##car _%$%e467314467332%_))
                              (_%$%tl467316467339%_
                               (##cdr _%$%e467314467332%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467316467339%_))
                              (let ((_%$%e467317467342%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467316467339%_))))
                                (let ((_%$%hd467318467346%_
                                       (##car _%$%e467317467342%_))
                                      (_%$%tl467319467349%_
                                       (##cdr _%$%e467317467342%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467319467349%_))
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
                                                        (cons _%$%hd467318467346%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467311467325%_
                                         _%$%g467312467329%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467311467325%_ _%$%g467312467329%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467311467325%_ _%$%g467312467329%_))))))
          (declare (not safe))
          (_%$%g467310467366%_ _%$stx467307%_))))
    (define |gxc[:0:]#@class|
      (lambda (_%$stx467370%_)
        (let* ((_%$%g467374467428%_
                (lambda (_%$%g467375467424%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467375467424%_))))
               (_%$%g467373467609%_
                (lambda (_%$%g467375467432%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467375467432%_))
                      (let ((_%$%e467387467435%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467375467432%_))))
                        (let ((_%$%hd467388467439%_
                               (##car _%$%e467387467435%_))
                              (_%$%tl467389467442%_
                               (##cdr _%$%e467387467435%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467389467442%_))
                              (let ((_%$%e467390467445%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467389467442%_))))
                                (let ((_%$%hd467391467449%_
                                       (##car _%$%e467390467445%_))
                                      (_%$%tl467392467452%_
                                       (##cdr _%$%e467390467445%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467392467452%_))
                                      (let ((_%$%e467393467455%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467392467452%_))))
                                        (let ((_%$%hd467394467459%_
                                               (##car _%$%e467393467455%_))
                                              (_%$%tl467395467462%_
                                               (##cdr _%$%e467393467455%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467395467462%_))
                                              (let ((_%$%e467396467465%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467395467462%_))))
                                                (let ((_%$%hd467397467469%_
                                                       (##car _%$%e467396467465%_))
                                                      (_%$%tl467398467472%_
                                                       (##cdr _%$%e467396467465%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl467398467472%_))
                                                      (let ((_%$%e467399467475%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl467398467472%_))))
                (let ((_%$%hd467400467479%_ (##car _%$%e467399467475%_))
                      (_%$%tl467401467482%_ (##cdr _%$%e467399467475%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl467401467482%_))
                      (let ((_%$%e467402467485%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl467401467482%_))))
                        (let ((_%$%hd467403467489%_
                               (##car _%$%e467402467485%_))
                              (_%$%tl467404467492%_
                               (##cdr _%$%e467402467485%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467404467492%_))
                              (let ((_%$%e467405467495%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467404467492%_))))
                                (let ((_%$%hd467406467499%_
                                       (##car _%$%e467405467495%_))
                                      (_%$%tl467407467502%_
                                       (##cdr _%$%e467405467495%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467407467502%_))
                                      (let ((_%$%e467408467505%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467407467502%_))))
                                        (let ((_%$%hd467409467509%_
                                               (##car _%$%e467408467505%_))
                                              (_%$%tl467410467512%_
                                               (##cdr _%$%e467408467505%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467410467512%_))
                                              (let ((_%$%e467411467515%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467410467512%_))))
                                                (let ((_%$%hd467412467519%_
                                                       (##car _%$%e467411467515%_))
                                                      (_%$%tl467413467522%_
                                                       (##cdr _%$%e467411467515%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl467413467522%_))
                                                      (let ((_%$%e467414467525%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl467413467522%_))))
                (let ((_%$%hd467415467529%_ (##car _%$%e467414467525%_))
                      (_%$%tl467416467532%_ (##cdr _%$%e467414467525%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl467416467532%_))
                      (let ((_%$%e467417467535%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl467416467532%_))))
                        (let ((_%$%hd467418467539%_
                               (##car _%$%e467417467535%_))
                              (_%$%tl467419467542%_
                               (##cdr _%$%e467417467535%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467419467542%_))
                              (let ((_%$%e467420467545%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467419467542%_))))
                                (let ((_%$%hd467421467549%_
                                       (##car _%$%e467420467545%_))
                                      (_%$%tl467422467552%_
                                       (##cdr _%$%e467420467545%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467422467552%_))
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
                                                        (cons _%$%hd467391467449%_
                                                              '()))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd467394467459%_ '()))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd467397467469%_ '()))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons _%$%hd467400467479%_ '()))
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'quote))
                                        (cons _%$%hd467403467489%_ '()))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd467406467499%_ '()))
                                        (cons _%$%hd467409467509%_
                                              (cons _%$%hd467412467519%_
                                                    (cons _%$%hd467415467529%_
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd467418467539%_ '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'quote))
                                    (cons _%$%hd467421467549%_ '()))
                              '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467374467428%_
                                         _%$%g467375467432%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467374467428%_ _%$%g467375467432%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467374467428%_ _%$%g467375467432%_)))))
              (let ()
                (declare (not safe))
                (_%$%g467374467428%_ _%$%g467375467432%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467374467428%_
                                                 _%$%g467375467432%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467374467428%_
                                         _%$%g467375467432%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467374467428%_ _%$%g467375467432%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467374467428%_ _%$%g467375467432%_)))))
              (let ()
                (declare (not safe))
                (_%$%g467374467428%_ _%$%g467375467432%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467374467428%_
                                                 _%$%g467375467432%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467374467428%_
                                         _%$%g467375467432%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467374467428%_ _%$%g467375467432%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467374467428%_ _%$%g467375467432%_))))))
          (declare (not safe))
          (_%$%g467373467609%_ _%$stx467370%_))))
    (define |gxc[:0:]#@predicate|
      (lambda (_%$stx467613%_)
        (let* ((_%$%g467617467631%_
                (lambda (_%$%g467618467627%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467618467627%_))))
               (_%$%g467616467672%_
                (lambda (_%$%g467618467635%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467618467635%_))
                      (let ((_%$%e467620467638%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467618467635%_))))
                        (let ((_%$%hd467621467642%_
                               (##car _%$%e467620467638%_))
                              (_%$%tl467622467645%_
                               (##cdr _%$%e467620467638%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467622467645%_))
                              (let ((_%$%e467623467648%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467622467645%_))))
                                (let ((_%$%hd467624467652%_
                                       (##car _%$%e467623467648%_))
                                      (_%$%tl467625467655%_
                                       (##cdr _%$%e467623467648%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467625467655%_))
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
                                                        (cons _%$%hd467624467652%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467617467631%_
                                         _%$%g467618467635%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467617467631%_ _%$%g467618467635%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467617467631%_ _%$%g467618467635%_))))))
          (declare (not safe))
          (_%$%g467616467672%_ _%$stx467613%_))))
    (define |gxc[:0:]#@instance-predicate|
      (lambda (_%$stx467676%_)
        (let* ((_%$%g467680467694%_
                (lambda (_%$%g467681467690%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467681467690%_))))
               (_%$%g467679467735%_
                (lambda (_%$%g467681467698%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467681467698%_))
                      (let ((_%$%e467683467701%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467681467698%_))))
                        (let ((_%$%hd467684467705%_
                               (##car _%$%e467683467701%_))
                              (_%$%tl467685467708%_
                               (##cdr _%$%e467683467701%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467685467708%_))
                              (let ((_%$%e467686467711%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467685467708%_))))
                                (let ((_%$%hd467687467715%_
                                       (##car _%$%e467686467711%_))
                                      (_%$%tl467688467718%_
                                       (##cdr _%$%e467686467711%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467688467718%_))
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
                                                        (cons _%$%hd467687467715%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467680467694%_
                                         _%$%g467681467698%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467680467694%_ _%$%g467681467698%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467680467694%_ _%$%g467681467698%_))))))
          (declare (not safe))
          (_%$%g467679467735%_ _%$stx467676%_))))
    (define |gxc[:0:]#@interface-satisfiability-predicate|
      (lambda (_%$stx467739%_)
        (let* ((_%$%g467743467757%_
                (lambda (_%$%g467744467753%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467744467753%_))))
               (_%$%g467742467798%_
                (lambda (_%$%g467744467761%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467744467761%_))
                      (let ((_%$%e467746467764%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467744467761%_))))
                        (let ((_%$%hd467747467768%_
                               (##car _%$%e467746467764%_))
                              (_%$%tl467748467771%_
                               (##cdr _%$%e467746467764%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467748467771%_))
                              (let ((_%$%e467749467774%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467748467771%_))))
                                (let ((_%$%hd467750467778%_
                                       (##car _%$%e467749467774%_))
                                      (_%$%tl467751467781%_
                                       (##cdr _%$%e467749467774%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467751467781%_))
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
                                                        (cons _%$%hd467750467778%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467743467757%_
                                         _%$%g467744467761%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467743467757%_ _%$%g467744467761%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467743467757%_ _%$%g467744467761%_))))))
          (declare (not safe))
          (_%$%g467742467798%_ _%$stx467739%_))))
    (define |gxc[:0:]#@constructor|
      (lambda (_%$stx467802%_)
        (let* ((_%$%g467806467820%_
                (lambda (_%$%g467807467816%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467807467816%_))))
               (_%$%g467805467861%_
                (lambda (_%$%g467807467824%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467807467824%_))
                      (let ((_%$%e467809467827%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467807467824%_))))
                        (let ((_%$%hd467810467831%_
                               (##car _%$%e467809467827%_))
                              (_%$%tl467811467834%_
                               (##cdr _%$%e467809467827%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467811467834%_))
                              (let ((_%$%e467812467837%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467811467834%_))))
                                (let ((_%$%hd467813467841%_
                                       (##car _%$%e467812467837%_))
                                      (_%$%tl467814467844%_
                                       (##cdr _%$%e467812467837%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl467814467844%_))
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
                                                        (cons _%$%hd467813467841%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467806467820%_
                                         _%$%g467807467824%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467806467820%_ _%$%g467807467824%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467806467820%_ _%$%g467807467824%_))))))
          (declare (not safe))
          (_%$%g467805467861%_ _%$stx467802%_))))
    (define |gxc[:0:]#@accessor|
      (lambda (_%$stx467865%_)
        (let* ((_%$%g467869467891%_
                (lambda (_%$%g467870467887%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467870467887%_))))
               (_%$%g467868467960%_
                (lambda (_%$%g467870467895%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467870467895%_))
                      (let ((_%$%e467874467898%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467870467895%_))))
                        (let ((_%$%hd467875467902%_
                               (##car _%$%e467874467898%_))
                              (_%$%tl467876467905%_
                               (##cdr _%$%e467874467898%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467876467905%_))
                              (let ((_%$%e467877467908%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467876467905%_))))
                                (let ((_%$%hd467878467912%_
                                       (##car _%$%e467877467908%_))
                                      (_%$%tl467879467915%_
                                       (##cdr _%$%e467877467908%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467879467915%_))
                                      (let ((_%$%e467880467918%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467879467915%_))))
                                        (let ((_%$%hd467881467922%_
                                               (##car _%$%e467880467918%_))
                                              (_%$%tl467882467925%_
                                               (##cdr _%$%e467880467918%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467882467925%_))
                                              (let ((_%$%e467883467928%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467882467925%_))))
                                                (let ((_%$%hd467884467932%_
                                                       (##car _%$%e467883467928%_))
                                                      (_%$%tl467885467935%_
                                                       (##cdr _%$%e467883467928%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl467885467935%_))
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
                                (cons _%$%hd467878467912%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd467881467922%_ '()))
                                (cons _%$%hd467884467932%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g467869467891%_ _%$%g467870467895%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467869467891%_
                                                 _%$%g467870467895%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467869467891%_
                                         _%$%g467870467895%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467869467891%_ _%$%g467870467895%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467869467891%_ _%$%g467870467895%_))))))
          (declare (not safe))
          (_%$%g467868467960%_ _%$stx467865%_))))
    (define |gxc[:0:]#@mutator|
      (lambda (_%$stx467964%_)
        (let* ((_%$%g467968467990%_
                (lambda (_%$%g467969467986%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g467969467986%_))))
               (_%$%g467967468059%_
                (lambda (_%$%g467969467994%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g467969467994%_))
                      (let ((_%$%e467973467997%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g467969467994%_))))
                        (let ((_%$%hd467974468001%_
                               (##car _%$%e467973467997%_))
                              (_%$%tl467975468004%_
                               (##cdr _%$%e467973467997%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl467975468004%_))
                              (let ((_%$%e467976468007%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl467975468004%_))))
                                (let ((_%$%hd467977468011%_
                                       (##car _%$%e467976468007%_))
                                      (_%$%tl467978468014%_
                                       (##cdr _%$%e467976468007%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl467978468014%_))
                                      (let ((_%$%e467979468017%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl467978468014%_))))
                                        (let ((_%$%hd467980468021%_
                                               (##car _%$%e467979468017%_))
                                              (_%$%tl467981468024%_
                                               (##cdr _%$%e467979468017%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl467981468024%_))
                                              (let ((_%$%e467982468027%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl467981468024%_))))
                                                (let ((_%$%hd467983468031%_
                                                       (##car _%$%e467982468027%_))
                                                      (_%$%tl467984468034%_
                                                       (##cdr _%$%e467982468027%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl467984468034%_))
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
                                (cons _%$%hd467977468011%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd467980468021%_ '()))
                                (cons _%$%hd467983468031%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g467968467990%_ _%$%g467969467994%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g467968467990%_
                                                 _%$%g467969467994%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g467968467990%_
                                         _%$%g467969467994%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g467968467990%_ _%$%g467969467994%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g467968467990%_ _%$%g467969467994%_))))))
          (declare (not safe))
          (_%$%g467967468059%_ _%$stx467964%_))))
    (define |gxc[:0:]#@primitive-predicate|
      (lambda (_%$stx468063%_)
        (let* ((_%$%g468067468081%_
                (lambda (_%$%g468068468077%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468068468077%_))))
               (_%$%g468066468122%_
                (lambda (_%$%g468068468085%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468068468085%_))
                      (let ((_%$%e468070468088%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468068468085%_))))
                        (let ((_%$%hd468071468092%_
                               (##car _%$%e468070468088%_))
                              (_%$%tl468072468095%_
                               (##cdr _%$%e468070468088%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468072468095%_))
                              (let ((_%$%e468073468098%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468072468095%_))))
                                (let ((_%$%hd468074468102%_
                                       (##car _%$%e468073468098%_))
                                      (_%$%tl468075468105%_
                                       (##cdr _%$%e468073468098%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl468075468105%_))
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
                                                        (cons _%$%hd468074468102%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468067468081%_
                                         _%$%g468068468085%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468067468081%_ _%$%g468068468085%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468067468081%_ _%$%g468068468085%_))))))
          (declare (not safe))
          (_%$%g468066468122%_ _%$stx468063%_))))
    (define |gxc[:0:]#@interface|
      (lambda (_%$stx468126%_)
        (let* ((_%$%g468130468148%_
                (lambda (_%$%g468131468144%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468131468144%_))))
               (_%$%g468129468203%_
                (lambda (_%$%g468131468152%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468131468152%_))
                      (let ((_%$%e468134468155%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468131468152%_))))
                        (let ((_%$%hd468135468159%_
                               (##car _%$%e468134468155%_))
                              (_%$%tl468136468162%_
                               (##cdr _%$%e468134468155%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468136468162%_))
                              (let ((_%$%e468137468165%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468136468162%_))))
                                (let ((_%$%hd468138468169%_
                                       (##car _%$%e468137468165%_))
                                      (_%$%tl468139468172%_
                                       (##cdr _%$%e468137468165%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468139468172%_))
                                      (let ((_%$%e468140468175%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468139468172%_))))
                                        (let ((_%$%hd468141468179%_
                                               (##car _%$%e468140468175%_))
                                              (_%$%tl468142468182%_
                                               (##cdr _%$%e468140468175%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl468142468182%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!interface))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd468138468169%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd468141468179%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468130468148%_
                                                 _%$%g468131468152%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468130468148%_
                                         _%$%g468131468152%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468130468148%_ _%$%g468131468152%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468130468148%_ _%$%g468131468152%_))))))
          (declare (not safe))
          (_%$%g468129468203%_ _%$stx468126%_))))
    (define |gxc[:0:]#@lambda|
      (lambda (_%$stx468207%_)
        (let* ((_%__stx473666473668%_ _%$stx468207%_)
               (_%$%g468214468275%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473666473668%_)))))
          (let ((_%__kont473669473670%_
                 (lambda (_%$%g468216468513%_ _%$%g468217468515%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g468217468515%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g468216468513%_ '()))
                                     '())))))
                (_%__kont473671473672%_
                 (lambda (_%$%g468227468452%_
                          _%$%g468228468454%_
                          _%$%g468229468455%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g468229468455%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g468228468454%_ '()))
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
                                 (cons _%$%g468227468452%_ '()))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))))))
                (_%__kont473673473674%_
                 (lambda (_%$%g468246468376%_ _%$%g468247468378%_)
                   (cons _%$%g468247468378%_
                         (cons _%$%g468246468376%_ (cons '#f '())))))
                (_%__kont473675473676%_
                 (lambda (_%$%g468254468326%_
                          _%$%g468255468328%_
                          _%$%g468256468329%_)
                   (cons _%$%g468256468329%_
                         (cons _%$%g468255468328%_
                               (cons '#f
                                     (cons 'signature:
                                           (cons _%$%g468254468326%_
                                                 '()))))))))
            (let* ((_%__match473767473768%_
                    (lambda (_%$%e468257468282%_
                             _%$%hd468258468286%_
                             _%$%tl468259468289%_
                             _%$%e468260468292%_
                             _%$%hd468261468296%_
                             _%$%tl468262468299%_
                             _%$%e468263468302%_
                             _%$%hd468264468306%_
                             _%$%tl468265468309%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd468264468306%_))
                          (let ((_%$%e468266468312%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd468264468306%_))))
                            (if (equal? _%$%e468266468312%_ 'signature:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl468265468309%_))
                                    (let ((_%$%e468267468316%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl468265468309%_))))
                                      (let ((_%$%tl468269468323%_
                                             (##cdr _%$%e468267468316%_))
                                            (_%$%hd468268468320%_
                                             (##car _%$%e468267468316%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl468269468323%_))
                                            (_%__kont473675473676%_
                                             _%$%hd468268468320%_
                                             _%$%hd468261468296%_
                                             _%$%hd468258468286%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g468214468275%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g468214468275%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g468214468275%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468214468275%_)))))
                   (_%__match473761473762%_
                    (lambda (_%$%e468257468282%_
                             _%$%hd468258468286%_
                             _%$%tl468259468289%_
                             _%$%e468260468292%_
                             _%$%hd468261468296%_
                             _%$%tl468262468299%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468262468299%_))
                          (let ((_%$%e468263468302%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468262468299%_))))
                            (let ((_%$%tl468265468309%_
                                   (##cdr _%$%e468263468302%_))
                                  (_%$%hd468264468306%_
                                   (##car _%$%e468263468302%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd468264468306%_))
                                  (let ((_%$%e468266468312%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd468264468306%_))))
                                    (if (equal? _%$%e468266468312%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl468265468309%_))
                                            (let ((_%$%e468267468316%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl468265468309%_))))
                                              (let ((_%$%tl468269468323%_
                                                     (##cdr _%$%e468267468316%_))
                                                    (_%$%hd468268468320%_
                                                     (##car _%$%e468267468316%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl468269468323%_))
                                                    (_%__kont473675473676%_
                                                     _%$%hd468268468320%_
                                                     _%$%hd468261468296%_
                                                     _%$%hd468258468286%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g468214468275%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g468214468275%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468214468275%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g468214468275%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468214468275%_)))))
                   (_%__match473747473748%_
                    (lambda (_%$%e468248468356%_
                             _%$%hd468249468360%_
                             _%$%tl468250468363%_
                             _%$%e468251468366%_
                             _%$%hd468252468370%_
                             _%$%tl468253468373%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl468253468373%_))
                          (_%__kont473673473674%_
                           _%$%hd468252468370%_
                           _%$%hd468249468360%_)
                          (_%__match473761473762%_
                           _%$%e468248468356%_
                           _%$%hd468249468360%_
                           _%$%tl468250468363%_
                           _%$%e468251468366%_
                           _%$%hd468252468370%_
                           _%$%tl468253468373%_))))
                   (_%__match473715473716%_
                    (lambda (_%$%e468230468398%_
                             _%$%hd468231468402%_
                             _%$%tl468232468405%_
                             _%$%e468233468408%_
                             _%$%hd468234468412%_
                             _%$%tl468235468415%_
                             _%$%e468236468418%_
                             _%$%hd468237468422%_
                             _%$%tl468238468425%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468238468425%_))
                          (let ((_%$%e468239468428%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468238468425%_))))
                            (let ((_%$%tl468241468435%_
                                   (##cdr _%$%e468239468428%_))
                                  (_%$%hd468240468432%_
                                   (##car _%$%e468239468428%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd468240468432%_))
                                  (let ((_%$%e468242468438%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd468240468432%_))))
                                    (if (equal? _%$%e468242468438%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl468241468435%_))
                                            (let ((_%$%e468243468442%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl468241468435%_))))
                                              (let ((_%$%tl468245468449%_
                                                     (##cdr _%$%e468243468442%_))
                                                    (_%$%hd468244468446%_
                                                     (##car _%$%e468243468442%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl468245468449%_))
                                                    (_%__kont473671473672%_
                                                     _%$%hd468244468446%_
                                                     _%$%hd468237468422%_
                                                     _%$%hd468234468412%_)
                                                    (_%__match473767473768%_
                                                     _%$%e468230468398%_
                                                     _%$%hd468231468402%_
                                                     _%$%tl468232468405%_
                                                     _%$%e468233468408%_
                                                     _%$%hd468234468412%_
                                                     _%$%tl468235468415%_
                                                     _%$%e468236468418%_
                                                     _%$%hd468237468422%_
                                                     _%$%tl468238468425%_))))
                                            (_%__match473767473768%_
                                             _%$%e468230468398%_
                                             _%$%hd468231468402%_
                                             _%$%tl468232468405%_
                                             _%$%e468233468408%_
                                             _%$%hd468234468412%_
                                             _%$%tl468235468415%_
                                             _%$%e468236468418%_
                                             _%$%hd468237468422%_
                                             _%$%tl468238468425%_))
                                        (_%__match473767473768%_
                                         _%$%e468230468398%_
                                         _%$%hd468231468402%_
                                         _%$%tl468232468405%_
                                         _%$%e468233468408%_
                                         _%$%hd468234468412%_
                                         _%$%tl468235468415%_
                                         _%$%e468236468418%_
                                         _%$%hd468237468422%_
                                         _%$%tl468238468425%_)))
                                  (_%__match473767473768%_
                                   _%$%e468230468398%_
                                   _%$%hd468231468402%_
                                   _%$%tl468232468405%_
                                   _%$%e468233468408%_
                                   _%$%hd468234468412%_
                                   _%$%tl468235468415%_
                                   _%$%e468236468418%_
                                   _%$%hd468237468422%_
                                   _%$%tl468238468425%_))))
                          (_%__match473767473768%_
                           _%$%e468230468398%_
                           _%$%hd468231468402%_
                           _%$%tl468232468405%_
                           _%$%e468233468408%_
                           _%$%hd468234468412%_
                           _%$%tl468235468415%_
                           _%$%e468236468418%_
                           _%$%hd468237468422%_
                           _%$%tl468238468425%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473666473668%_))
                  (let ((_%$%e468218468483%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473666473668%_))))
                    (let ((_%$%tl468220468490%_ (##cdr _%$%e468218468483%_))
                          (_%$%hd468219468487%_ (##car _%$%e468218468483%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl468220468490%_))
                          (let ((_%$%e468221468493%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl468220468490%_))))
                            (let ((_%$%tl468223468500%_
                                   (##cdr _%$%e468221468493%_))
                                  (_%$%hd468222468497%_
                                   (##car _%$%e468221468493%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl468223468500%_))
                                  (let ((_%$%e468224468503%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl468223468500%_))))
                                    (let ((_%$%tl468226468510%_
                                           (##cdr _%$%e468224468503%_))
                                          (_%$%hd468225468507%_
                                           (##car _%$%e468224468503%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl468226468510%_))
                                          (_%__kont473669473670%_
                                           _%$%hd468225468507%_
                                           _%$%hd468222468497%_)
                                          (_%__match473715473716%_
                                           _%$%e468218468483%_
                                           _%$%hd468219468487%_
                                           _%$%tl468220468490%_
                                           _%$%e468221468493%_
                                           _%$%hd468222468497%_
                                           _%$%tl468223468500%_
                                           _%$%e468224468503%_
                                           _%$%hd468225468507%_
                                           _%$%tl468226468510%_))))
                                  (_%__match473747473748%_
                                   _%$%e468218468483%_
                                   _%$%hd468219468487%_
                                   _%$%tl468220468490%_
                                   _%$%e468221468493%_
                                   _%$%hd468222468497%_
                                   _%$%tl468223468500%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g468214468275%_)))))
                  (let () (declare (not safe)) (_%$%g468214468275%_))))))))
    (define |gxc[:0:]#@case-lambda|
      (lambda (_%$stx468534%_)
        (let* ((_%$%g468538468567%_
                (lambda (_%$%g468539468563%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468539468563%_))))
               (_%$%g468537468672%_
                (lambda (_%$%g468539468571%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468539468571%_))
                      (let ((_%$%e468541468574%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468539468571%_))))
                        (let ((_%$%hd468542468578%_
                               (##car _%$%e468541468574%_))
                              (_%$%tl468543468581%_
                               (##cdr _%$%e468541468574%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl468543468581%_))
                              (let ((_g474527_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl468543468581%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target468544468584%_
                                         (##values-ref _g474527_ 0))
                                        (_%$%tl468546468587%_
                                         (##values-ref _g474527_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl468546468587%_))
                                        (letrec ((_%$%loop468547468590%_
                                                  (lambda (_%$%hd468545468594%_
                                                           _%$%clause468551468597%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd468545468594%_))
                                                        (let ((_%$%e468548468599%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd468545468594%_))))
                  (let ((_%$%lp-hd468549468603%_ (##car _%$%e468548468599%_))
                        (_%$%lp-tl468550468606%_ (##cdr _%$%e468548468599%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair/null? _%$%lp-hd468549468603%_))
                        (let ((_g474528_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-split-splice
                                  _%$%lp-hd468549468603%_
                                  '0))))
                          (begin
                            #!void
                            (let ((_%$%target468553468609%_
                                   (##values-ref _g474528_ 0))
                                  (_%$%tl468555468612%_
                                   (##values-ref _g474528_ 1)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl468555468612%_))
                                  (letrec ((_%$%loop468556468615%_
                                            (lambda (_%$%hd468554468619%_
                                                     _%$%clause468560468622%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%hd468554468619%_))
                                                  (let ((_%$%e468557468624%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%hd468554468619%_))))
                                                    (let ((_%$%lp-hd468558468628%_
                                                           (##car _%$%e468557468624%_))
                                                          (_%$%lp-tl468559468631%_
                                                           (##cdr _%$%e468557468624%_)))
                                                      (let ((__tmp474529
                                                             (cons _%$%lp-hd468558468628%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause468560468622%_)))
                (declare (not safe))
                (_%$%loop468556468615%_ _%$%lp-tl468559468631%_ __tmp474529))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%clause468561468634%_
                                                          (reverse _%$%clause468560468622%_))
                                                         (__tmp474530
                                                          (cons _%$%clause468561468634%_
                                                                _%$%clause468551468597%_)))
                                                    (declare (not safe))
                                                    (_%$%loop468547468590%_
                                                     _%$%lp-tl468550468606%_
                                                     __tmp474530))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop468556468615%_
                                       _%$%target468553468609%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g468538468567%_
                                     _%$%g468539468571%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g468538468567%_ _%$%g468539468571%_)))))
                (let ((_%$%clause468552468637%_
                       (reverse _%$%clause468551468597%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (let ((__tmp474531
                                           (lambda (_%$%g468655468660%_
                                                    _%$%g468656468663%_)
                                             (cons (cons (let ()
                                                           (declare (not safe))
                                                           (gx#datum->syntax__0
                                                            '#f
                                                            '@lambda))
                                                         (let ((__tmp474532
                                                                (lambda (_%$%g468657468666%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g468658468669%_)
                          (cons _%$%g468657468666%_ _%$%g468658468669%_))))
                   (declare (not safe))
                   (foldr__0 __tmp474532 '() _%$%g468655468660%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g468656468663%_))))
                                      (declare (not safe))
                                      (foldr__0
                                       __tmp474531
                                       '()
                                       _%$%clause468552468637%_)))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop468547468590%_
                                             _%$%target468544468584%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468538468567%_
                                           _%$%g468539468571%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468538468567%_ _%$%g468539468571%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468538468567%_ _%$%g468539468571%_))))))
          (declare (not safe))
          (_%$%g468537468672%_ _%$stx468534%_))))
    (define |gxc[:0:]#@kw-lambda|
      (lambda (_%$stx468678%_)
        (let* ((_%$%g468682468700%_
                (lambda (_%$%g468683468696%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468683468696%_))))
               (_%$%g468681468755%_
                (lambda (_%$%g468683468704%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468683468704%_))
                      (let ((_%$%e468686468707%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468683468704%_))))
                        (let ((_%$%hd468687468711%_
                               (##car _%$%e468686468707%_))
                              (_%$%tl468688468714%_
                               (##cdr _%$%e468686468707%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468688468714%_))
                              (let ((_%$%e468689468717%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468688468714%_))))
                                (let ((_%$%hd468690468721%_
                                       (##car _%$%e468689468717%_))
                                      (_%$%tl468691468724%_
                                       (##cdr _%$%e468689468717%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468691468724%_))
                                      (let ((_%$%e468692468727%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468691468724%_))))
                                        (let ((_%$%hd468693468731%_
                                               (##car _%$%e468692468727%_))
                                              (_%$%tl468694468734%_
                                               (##cdr _%$%e468692468727%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl468694468734%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd468690468721%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd468693468731%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468682468700%_
                                                 _%$%g468683468704%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468682468700%_
                                         _%$%g468683468704%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468682468700%_ _%$%g468683468704%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468682468700%_ _%$%g468683468704%_))))))
          (declare (not safe))
          (_%$%g468681468755%_ _%$stx468678%_))))
    (define |gxc[:0:]#@kw-lambda-dispatch|
      (lambda (_%$stx468759%_)
        (let* ((_%$%g468763468781%_
                (lambda (_%$%g468764468777%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468764468777%_))))
               (_%$%g468762468836%_
                (lambda (_%$%g468764468785%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468764468785%_))
                      (let ((_%$%e468767468788%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468764468785%_))))
                        (let ((_%$%hd468768468792%_
                               (##car _%$%e468767468788%_))
                              (_%$%tl468769468795%_
                               (##cdr _%$%e468767468788%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468769468795%_))
                              (let ((_%$%e468770468798%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468769468795%_))))
                                (let ((_%$%hd468771468802%_
                                       (##car _%$%e468770468798%_))
                                      (_%$%tl468772468805%_
                                       (##cdr _%$%e468770468798%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468772468805%_))
                                      (let ((_%$%e468773468808%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468772468805%_))))
                                        (let ((_%$%hd468774468812%_
                                               (##car _%$%e468773468808%_))
                                              (_%$%tl468775468815%_
                                               (##cdr _%$%e468773468808%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl468775468815%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda-primary))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd468771468802%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd468774468812%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468763468781%_
                                                 _%$%g468764468785%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468763468781%_
                                         _%$%g468764468785%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468763468781%_ _%$%g468764468785%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468763468781%_ _%$%g468764468785%_))))))
          (declare (not safe))
          (_%$%g468762468836%_ _%$stx468759%_))))
    (define |gxc[:0:]#declare-inline-rules!|
      (lambda (_%$stx468840%_)
        (let* ((_%$%g468844468873%_
                (lambda (_%$%g468845468869%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468845468869%_))))
               (_%$%g468843468969%_
                (lambda (_%$%g468845468877%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468845468877%_))
                      (let ((_%$%e468848468880%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468845468877%_))))
                        (let ((_%$%hd468849468884%_
                               (##car _%$%e468848468880%_))
                              (_%$%tl468850468887%_
                               (##cdr _%$%e468848468880%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl468850468887%_))
                              (let ((_g474533_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl468850468887%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target468851468890%_
                                         (##values-ref _g474533_ 0))
                                        (_%$%tl468853468893%_
                                         (##values-ref _g474533_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl468853468893%_))
                                        (letrec ((_%$%loop468854468896%_
                                                  (lambda (_%$%hd468852468900%_
                                                           _%$%rule468858468903%_
                                                           _%$%proc468859468904%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd468852468900%_))
                                                        (let ((_%$%e468855468906%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd468852468900%_))))
                  (let ((_%$%lp-hd468856468910%_ (##car _%$%e468855468906%_))
                        (_%$%lp-tl468857468913%_ (##cdr _%$%e468855468906%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd468856468910%_))
                        (let ((_%$%e468862468916%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd468856468910%_))))
                          (let ((_%$%hd468863468920%_
                                 (##car _%$%e468862468916%_))
                                (_%$%tl468864468923%_
                                 (##cdr _%$%e468862468916%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl468864468923%_))
                                (let ((_%$%e468865468926%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl468864468923%_))))
                                  (let ((_%$%hd468866468930%_
                                         (##car _%$%e468865468926%_))
                                        (_%$%tl468867468933%_
                                         (##cdr _%$%e468865468926%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl468867468933%_))
                                        (let ((__tmp474535
                                               (cons _%$%hd468866468930%_
                                                     _%$%rule468858468903%_))
                                              (__tmp474534
                                               (cons _%$%hd468863468920%_
                                                     _%$%proc468859468904%_)))
                                          (declare (not safe))
                                          (_%$%loop468854468896%_
                                           _%$%lp-tl468857468913%_
                                           __tmp474535
                                           __tmp474534))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468844468873%_
                                           _%$%g468845468877%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g468844468873%_ _%$%g468845468877%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g468844468873%_ _%$%g468845468877%_)))))
                (let ((_%$%rule468860468936%_ (reverse _%$%rule468858468903%_))
                      (_%$%proc468861468938%_
                       (reverse _%$%proc468859468904%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%rule468860468936%_
                             _%$%proc468861468938%_))
                          (let ((__tmp474536
                                 (lambda (_%$%g468957468961%_
                                          _%$%g468958468964%_
                                          _%$%g468959468966%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-inline-rule!))
                                               (cons _%$%g468958468964%_
                                                     (cons _%$%g468957468961%_
                                                           '())))
                                         _%$%g468959468966%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp474536
                             '()
                             _%$%rule468860468936%_
                             _%$%proc468861468938%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop468854468896%_
                                             _%$%target468851468890%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g468844468873%_
                                           _%$%g468845468877%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468844468873%_ _%$%g468845468877%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468844468873%_ _%$%g468845468877%_))))))
          (declare (not safe))
          (_%$%g468843468969%_ _%$stx468840%_))))
    (define |gxc[:0:]#declare-inline-rule!|
      (lambda (_%$stx468974%_)
        (let* ((_%$%g468978468996%_
                (lambda (_%$%g468979468992%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g468979468992%_))))
               (_%$%g468977469051%_
                (lambda (_%$%g468979469000%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g468979469000%_))
                      (let ((_%$%e468982469003%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g468979469000%_))))
                        (let ((_%$%hd468983469007%_
                               (##car _%$%e468982469003%_))
                              (_%$%tl468984469010%_
                               (##cdr _%$%e468982469003%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl468984469010%_))
                              (let ((_%$%e468985469013%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl468984469010%_))))
                                (let ((_%$%hd468986469017%_
                                       (##car _%$%e468985469013%_))
                                      (_%$%tl468987469020%_
                                       (##cdr _%$%e468985469013%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl468987469020%_))
                                      (let ((_%$%e468988469023%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl468987469020%_))))
                                        (let ((_%$%hd468989469027%_
                                               (##car _%$%e468988469023%_))
                                              (_%$%tl468990469030%_
                                               (##cdr _%$%e468988469023%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl468990469030%_))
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
                                                (cons _%$%hd468986469017%_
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
                          (cons _%$%hd468989469027%_ '()))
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
                                (cons _%$%hd468986469017%_ '()))
                          (cons '"; ignoring inline rule" '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g468978468996%_
                                                 _%$%g468979469000%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g468978468996%_
                                         _%$%g468979469000%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g468978468996%_ _%$%g468979469000%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g468978468996%_ _%$%g468979469000%_))))))
          (declare (not safe))
          (_%$%g468977469051%_ _%$stx468974%_))))
    (define |gxc[:0:]#declare-primitive-predicates|
      (lambda (_%$stx469055%_)
        (let* ((_%__stx473784473786%_ _%$stx469055%_)
               (_%$%g469060469085%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473784473786%_)))))
          (let ((_%__kont473787473788%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont473789473790%_
                 (lambda (_%$%g469065469132%_
                          _%$%g469066469134%_
                          _%$%g469067469135%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-predicate))
                                     (cons _%$%g469067469135%_
                                           (cons _%$%g469066469134%_ '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-predicates))
                                           _%$%g469065469132%_)
                                     '()))))))
            (let ((_%__match473805473806%_
                   (lambda (_%$%e469068469092%_
                            _%$%hd469069469096%_
                            _%$%tl469070469099%_)
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-pair? _%$%tl469070469099%_))
                         (let ((_%$%e469071469102%_
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-e _%$%tl469070469099%_))))
                           (let ((_%$%tl469073469109%_
                                  (##cdr _%$%e469071469102%_))
                                 (_%$%hd469072469106%_
                                  (##car _%$%e469071469102%_)))
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%hd469072469106%_))
                                 (let ((_%$%e469074469112%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%hd469072469106%_))))
                                   (let ((_%$%tl469076469119%_
                                          (##cdr _%$%e469074469112%_))
                                         (_%$%hd469075469116%_
                                          (##car _%$%e469074469112%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl469076469119%_))
                                         (let ((_%$%e469077469122%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl469076469119%_))))
                                           (let ((_%$%tl469079469129%_
                                                  (##cdr _%$%e469077469122%_))
                                                 (_%$%hd469078469126%_
                                                  (##car _%$%e469077469122%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-null?
                                                    _%$%tl469079469129%_))
                                                 (_%__kont473789473790%_
                                                  _%$%tl469073469109%_
                                                  _%$%hd469078469126%_
                                                  _%$%hd469075469116%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g469060469085%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g469060469085%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g469060469085%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g469060469085%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473784473786%_))
                  (let ((_%$%e469062469161%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473784473786%_))))
                    (let ((_%$%tl469064469168%_ (##cdr _%$%e469062469161%_))
                          (_%$%hd469063469165%_ (##car _%$%e469062469161%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469064469168%_))
                          (_%__kont473787473788%_)
                          (_%__match473805473806%_
                           _%$%e469062469161%_
                           _%$%hd469063469165%_
                           _%$%tl469064469168%_))))
                  (let () (declare (not safe)) (_%$%g469060469085%_))))))))
    (define |gxc[:0:]#declare-primitive-procedures|
      (lambda (_%$stx469179%_)
        (let* ((_%__stx473828473830%_ _%$stx469179%_)
               (_%$%g469184469215%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473828473830%_)))))
          (let ((_%__kont473831473832%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont473833473834%_
                 (lambda (_%$%g469189469280%_
                          _%$%g469190469282%_
                          _%$%g469191469283%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-procedure))
                                     (cons _%$%g469191469283%_
                                           (let ((__tmp474537
                                                  (lambda (_%$%g469303469306%_
                                                           _%$%g469304469309%_)
                                                    (cons _%$%g469303469306%_
                                                          _%$%g469304469309%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp474537
                                              '()
                                              _%$%g469190469282%_))))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-procedures))
                                           _%$%g469189469280%_)
                                     '()))))))
            (let* ((_%__match473871473872%_
                    (lambda (_%$%e469192469222%_
                             _%$%hd469193469226%_
                             _%$%tl469194469229%_
                             _%$%e469195469232%_
                             _%$%hd469196469236%_
                             _%$%tl469197469239%_
                             _%$%e469198469242%_
                             _%$%hd469199469246%_
                             _%$%tl469200469249%_
                             _%__splice473835473836%_
                             _%$%target469201469252%_
                             _%$%tl469203469255%_)
                      (letrec ((_%$%loop469204469258%_
                                (lambda (_%$%hd469202469262%_
                                         _%$%sig469208469265%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469202469262%_))
                                      (let ((_%$%e469205469267%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469202469262%_))))
                                        (let ((_%$%lp-tl469207469274%_
                                               (##cdr _%$%e469205469267%_))
                                              (_%$%lp-hd469206469271%_
                                               (##car _%$%e469205469267%_)))
                                          (let ((__tmp474538
                                                 (cons _%$%lp-hd469206469271%_
                                                       _%$%sig469208469265%_)))
                                            (declare (not safe))
                                            (_%$%loop469204469258%_
                                             _%$%lp-tl469207469274%_
                                             __tmp474538))))
                                      (let ((_%$%sig469209469277%_
                                             (reverse _%$%sig469208469265%_)))
                                        (_%__kont473833473834%_
                                         _%$%tl469197469239%_
                                         _%$%sig469209469277%_
                                         _%$%hd469199469246%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469204469258%_
                           _%$%target469201469252%_
                           '())))))
                   (_%__match473851473852%_
                    (lambda (_%$%e469192469222%_
                             _%$%hd469193469226%_
                             _%$%tl469194469229%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469194469229%_))
                          (let ((_%$%e469195469232%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469194469229%_))))
                            (let ((_%$%tl469197469239%_
                                   (##cdr _%$%e469195469232%_))
                                  (_%$%hd469196469236%_
                                   (##car _%$%e469195469232%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%hd469196469236%_))
                                  (let ((_%$%e469198469242%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%hd469196469236%_))))
                                    (let ((_%$%tl469200469249%_
                                           (##cdr _%$%e469198469242%_))
                                          (_%$%hd469199469246%_
                                           (##car _%$%e469198469242%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair/null?
                                             _%$%tl469200469249%_))
                                          (let ((_%__splice473835473836%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl469200469249%_
                                                    '0))))
                                            (let ((_%$%tl469203469255%_
                                                   (##vector-ref
                                                    _%__splice473835473836%_
                                                    '1))
                                                  (_%$%target469201469252%_
                                                   (##vector-ref
                                                    _%__splice473835473836%_
                                                    '0)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl469203469255%_))
                                                  (_%__match473871473872%_
                                                   _%$%e469192469222%_
                                                   _%$%hd469193469226%_
                                                   _%$%tl469194469229%_
                                                   _%$%e469195469232%_
                                                   _%$%hd469196469236%_
                                                   _%$%tl469197469239%_
                                                   _%$%e469198469242%_
                                                   _%$%hd469199469246%_
                                                   _%$%tl469200469249%_
                                                   _%__splice473835473836%_
                                                   _%$%target469201469252%_
                                                   _%$%tl469203469255%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g469184469215%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469184469215%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469184469215%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469184469215%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473828473830%_))
                  (let ((_%$%e469186469319%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473828473830%_))))
                    (let ((_%$%tl469188469326%_ (##cdr _%$%e469186469319%_))
                          (_%$%hd469187469323%_ (##car _%$%e469186469319%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469188469326%_))
                          (_%__kont473831473832%_)
                          (_%__match473851473852%_
                           _%$%e469186469319%_
                           _%$%hd469187469323%_
                           _%$%tl469188469326%_))))
                  (let () (declare (not safe)) (_%$%g469184469215%_))))))))
    (define |gxc[:0:]#declare-primitive-procedure|
      (lambda (_%$stx469338%_)
        (let* ((_%__stx473874473876%_ _%$stx469338%_)
               (_%$%g469343469390%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx473874473876%_)))))
          (let ((_%__kont473877473878%_
                 (lambda (_%$%g469345469548%_ _%$%g469346469550%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'declare-primitive-case-lambda))
                         (cons _%$%g469346469550%_
                               (let ((__tmp474539
                                      (lambda (_%$%g469570469573%_
                                               _%$%g469571469576%_)
                                        (cons _%$%g469570469573%_
                                              _%$%g469571469576%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp474539
                                  '()
                                  _%$%g469345469548%_))))))
                (_%__kont473881473882%_
                 (lambda (_%$%g469368469445%_ _%$%g469369469447%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'declare-primitive-lambda))
                         (cons _%$%g469369469447%_
                               (let ((__tmp474540
                                      (lambda (_%$%g469464469467%_
                                               _%$%g469465469470%_)
                                        (cons _%$%g469464469467%_
                                              _%$%g469465469470%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp474540
                                  '()
                                  _%$%g469368469445%_)))))))
            (let* ((_%__match473941473942%_
                    (lambda (_%$%e469370469397%_
                             _%$%hd469371469401%_
                             _%$%tl469372469404%_
                             _%$%e469373469407%_
                             _%$%hd469374469411%_
                             _%$%tl469375469414%_
                             _%__splice473883473884%_
                             _%$%target469376469417%_
                             _%$%tl469378469420%_)
                      (letrec ((_%$%loop469379469423%_
                                (lambda (_%$%hd469377469427%_
                                         _%$%sig469383469430%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469377469427%_))
                                      (let ((_%$%e469380469432%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469377469427%_))))
                                        (let ((_%$%lp-tl469382469439%_
                                               (##cdr _%$%e469380469432%_))
                                              (_%$%lp-hd469381469436%_
                                               (##car _%$%e469380469432%_)))
                                          (let ((__tmp474541
                                                 (cons _%$%lp-hd469381469436%_
                                                       _%$%sig469383469430%_)))
                                            (declare (not safe))
                                            (_%$%loop469379469423%_
                                             _%$%lp-tl469382469439%_
                                             __tmp474541))))
                                      (let ((_%$%sig469384469442%_
                                             (reverse _%$%sig469383469430%_)))
                                        (_%__kont473881473882%_
                                         _%$%sig469384469442%_
                                         _%$%hd469374469411%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469379469423%_
                           _%$%target469376469417%_
                           '())))))
                   (_%__match473933473934%_
                    (lambda (_%$%e469370469397%_
                             _%$%hd469371469401%_
                             _%$%tl469372469404%_
                             _%$%e469373469407%_
                             _%$%hd469374469411%_
                             _%$%tl469375469414%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair/null? _%$%tl469375469414%_))
                          (let ((_%__splice473883473884%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-split-splice->vector
                                    _%$%tl469375469414%_
                                    '0))))
                            (let ((_%$%tl469378469420%_
                                   (##vector-ref _%__splice473883473884%_ '1))
                                  (_%$%target469376469417%_
                                   (##vector-ref _%__splice473883473884%_ '0)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl469378469420%_))
                                  (_%__match473941473942%_
                                   _%$%e469370469397%_
                                   _%$%hd469371469401%_
                                   _%$%tl469372469404%_
                                   _%$%e469373469407%_
                                   _%$%hd469374469411%_
                                   _%$%tl469375469414%_
                                   _%__splice473883473884%_
                                   _%$%target469376469417%_
                                   _%$%tl469378469420%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469343469390%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469343469390%_)))))
                   (_%__match473921473922%_
                    (lambda (_%$%e469347469480%_
                             _%$%hd469348469484%_
                             _%$%tl469349469487%_
                             _%$%e469350469490%_
                             _%$%hd469351469494%_
                             _%$%tl469352469497%_
                             _%$%e469353469500%_
                             _%$%hd469354469504%_
                             _%$%tl469355469507%_
                             _%$%e469356469510%_
                             _%$%hd469357469514%_
                             _%$%tl469358469517%_
                             _%__splice473879473880%_
                             _%$%target469359469520%_
                             _%$%tl469361469523%_)
                      (letrec ((_%$%loop469362469526%_
                                (lambda (_%$%hd469360469530%_
                                         _%$%sig469366469533%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd469360469530%_))
                                      (let ((_%$%e469363469535%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd469360469530%_))))
                                        (let ((_%$%lp-tl469365469542%_
                                               (##cdr _%$%e469363469535%_))
                                              (_%$%lp-hd469364469539%_
                                               (##car _%$%e469363469535%_)))
                                          (let ((__tmp474542
                                                 (cons _%$%lp-hd469364469539%_
                                                       _%$%sig469366469533%_)))
                                            (declare (not safe))
                                            (_%$%loop469362469526%_
                                             _%$%lp-tl469365469542%_
                                             __tmp474542))))
                                      (let ((_%$%sig469367469545%_
                                             (reverse _%$%sig469366469533%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl469355469507%_))
                                            (_%__kont473877473878%_
                                             _%$%sig469367469545%_
                                             _%$%hd469351469494%_)
                                            (_%__match473933473934%_
                                             _%$%e469347469480%_
                                             _%$%hd469348469484%_
                                             _%$%tl469349469487%_
                                             _%$%e469350469490%_
                                             _%$%hd469351469494%_
                                             _%$%tl469352469497%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop469362469526%_
                           _%$%target469359469520%_
                           '()))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473874473876%_))
                  (let ((_%$%e469347469480%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473874473876%_))))
                    (let ((_%$%tl469349469487%_ (##cdr _%$%e469347469480%_))
                          (_%$%hd469348469484%_ (##car _%$%e469347469480%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl469349469487%_))
                          (let ((_%$%e469350469490%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl469349469487%_))))
                            (let ((_%$%tl469352469497%_
                                   (##cdr _%$%e469350469490%_))
                                  (_%$%hd469351469494%_
                                   (##car _%$%e469350469490%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl469352469497%_))
                                  (let ((_%$%e469353469500%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl469352469497%_))))
                                    (let ((_%$%tl469355469507%_
                                           (##cdr _%$%e469353469500%_))
                                          (_%$%hd469354469504%_
                                           (##car _%$%e469353469500%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd469354469504%_))
                                          (let ((_%$%e469356469510%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd469354469504%_))))
                                            (let ((_%$%tl469358469517%_
                                                   (##cdr _%$%e469356469510%_))
                                                  (_%$%hd469357469514%_
                                                   (##car _%$%e469356469510%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd469357469514%_))
                                                  (if (let ((__tmp474543
                                                             |gxc[1]#_g474544_|))
                                                        (declare (not safe))
                                                        (gx#free-identifier=?
                                                         __tmp474543
                                                         _%$%hd469357469514%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair/null?
                                                             _%$%tl469358469517%_))
                                                          (let ((_%__splice473879473880%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-split-splice->vector
                            _%$%tl469358469517%_
                            '0))))
                    (let ((_%$%tl469361469523%_
                           (##vector-ref _%__splice473879473880%_ '1))
                          (_%$%target469359469520%_
                           (##vector-ref _%__splice473879473880%_ '0)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl469361469523%_))
                          (_%__match473921473922%_
                           _%$%e469347469480%_
                           _%$%hd469348469484%_
                           _%$%tl469349469487%_
                           _%$%e469350469490%_
                           _%$%hd469351469494%_
                           _%$%tl469352469497%_
                           _%$%e469353469500%_
                           _%$%hd469354469504%_
                           _%$%tl469355469507%_
                           _%$%e469356469510%_
                           _%$%hd469357469514%_
                           _%$%tl469358469517%_
                           _%__splice473879473880%_
                           _%$%target469359469520%_
                           _%$%tl469361469523%_)
                          (_%__match473933473934%_
                           _%$%e469347469480%_
                           _%$%hd469348469484%_
                           _%$%tl469349469487%_
                           _%$%e469350469490%_
                           _%$%hd469351469494%_
                           _%$%tl469352469497%_))))
                  (_%__match473933473934%_
                   _%$%e469347469480%_
                   _%$%hd469348469484%_
                   _%$%tl469349469487%_
                   _%$%e469350469490%_
                   _%$%hd469351469494%_
                   _%$%tl469352469497%_))
              (_%__match473933473934%_
               _%$%e469347469480%_
               _%$%hd469348469484%_
               _%$%tl469349469487%_
               _%$%e469350469490%_
               _%$%hd469351469494%_
               _%$%tl469352469497%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match473933473934%_
                                                   _%$%e469347469480%_
                                                   _%$%hd469348469484%_
                                                   _%$%tl469349469487%_
                                                   _%$%e469350469490%_
                                                   _%$%hd469351469494%_
                                                   _%$%tl469352469497%_))))
                                          (_%__match473933473934%_
                                           _%$%e469347469480%_
                                           _%$%hd469348469484%_
                                           _%$%tl469349469487%_
                                           _%$%e469350469490%_
                                           _%$%hd469351469494%_
                                           _%$%tl469352469497%_))))
                                  (_%__match473933473934%_
                                   _%$%e469347469480%_
                                   _%$%hd469348469484%_
                                   _%$%tl469349469487%_
                                   _%$%e469350469490%_
                                   _%$%hd469351469494%_
                                   _%$%tl469352469497%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469343469390%_)))))
                  (let () (declare (not safe)) (_%$%g469343469390%_))))))))
    (define |gxc[1]#verify-procedure!|
      (lambda (_%ctx471026%_ _%id471028%_)
        (let ((_%proc471032%_
               (let ((__tmp474545
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id471028%_)))))
                 (declare (not safe))
                 (with-catch false __tmp474545))))
          (if (procedure? _%proc471032%_)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown procedure"
                 _%ctx471026%_
                 _%id471028%_))))))
    (define |gxc[1]#verify-class!|
      (lambda (_%ctx471017%_ _%id471019%_)
        (let ((_%klass471023%_
               (let ((__tmp474546
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id471019%_)))))
                 (declare (not safe))
                 (with-catch false __tmp474546))))
          (if (##structure-instance-of? _%klass471023%_ 'class)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown class"
                 _%ctx471017%_
                 _%id471019%_))))))
    (define |gxc[1]#primitive-type-term|
      (lambda (_%ctx470793%_ _%spec470795%_)
        (letrec ((_%project470797%_
                  (lambda (_%type470877%_)
                    (let* ((_%$%g470879470903%_
                            (let ((__method474505
                                   (let ()
                                     (declare (not safe))
                                     (method-ref _%type470877%_ ':type))))
                              (if __method474505
                                  (let ()
                                    (declare (not safe))
                                    (__method474505 _%type470877%_))
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (error '"Missing method"
                                             _%type470877%_
                                             ':type))
                                    '#!void))))
                           (_%$%else470883470915%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Unsupported primitive signature type"
                                 _%ctx470793%_
                                 _%spec470795%_)))))
                      (let ((_%$%K470895470986%_
                             (lambda (_%args470981%_
                                      _%base470983%_
                                      _%name470984%_)
                               (cons 'application
                                     (cons _%name470984%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (_%project470797%_
                                                    _%base470983%_))
                                                 (map _%project470797%_
                                                      _%args470981%_))))))
                            (_%$%K470888470956%_
                             (lambda (_%descriptor470953%_)
                               (##structure-ref
                                (let ()
                                  (declare (not safe))
                                  (gx#resolve-identifier__0
                                   _%descriptor470953%_))
                                '1
                                gx#binding::t
                                '#f)))
                            (_%$%K470885470925%_
                             (lambda (_%args470921%_ _%tag470923%_)
                               (cons _%tag470923%_
                                     (map _%project470797%_ _%args470921%_)))))
                        (let* ((_%__match473983473984%_
                                (lambda (_%$%hd470886470929%_
                                         _%$%tl470887470932%_)
                                  (if (##eq? _%$%hd470886470929%_ 'values)
                                      (let ((_%tag470935%_
                                             _%$%hd470886470929%_)
                                            (_%args470944%_
                                             _%$%tl470887470932%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K470885470925%_
                                           _%args470944%_
                                           _%tag470935%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else470883470915%_)))))
                               (_%__match473979473980%_
                                (lambda (_%$%hd470886470929%_
                                         _%$%tl470887470932%_)
                                  (if (##eq? _%$%hd470886470929%_ 'union)
                                      (let ((_%tag470935%_
                                             _%$%hd470886470929%_)
                                            (_%args470941%_
                                             _%$%tl470887470932%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K470885470925%_
                                           _%args470941%_
                                           _%tag470935%_)))
                                      (_%__match473983473984%_
                                       _%$%hd470886470929%_
                                       _%$%tl470887470932%_)))))
                          (if (pair? _%$%g470879470903%_)
                              (let ((_%$%tl470897470993%_
                                     (##cdr _%$%g470879470903%_))
                                    (_%$%hd470896470990%_
                                     (##car _%$%g470879470903%_)))
                                (if (##eq? _%$%hd470896470990%_ 'application)
                                    (if (pair? _%$%tl470897470993%_)
                                        (let ((_%$%tl470899470999%_
                                               (##cdr _%$%tl470897470993%_))
                                              (_%$%hd470898470996%_
                                               (##car _%$%tl470897470993%_)))
                                          (if (pair? _%$%tl470899470999%_)
                                              (let ((_%$%tl470901471008%_
                                                     (##cdr _%$%tl470899470999%_))
                                                    (_%$%hd470900471005%_
                                                     (##car _%$%tl470899470999%_)))
                                                (let ((_%name471002%_
                                                       _%$%hd470898470996%_)
                                                      (_%base471011%_
                                                       _%$%hd470900471005%_)
                                                      (_%args471014%_
                                                       _%$%tl470901471008%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K470895470986%_
                                                     _%args471014%_
                                                     _%base471011%_
                                                     _%name471002%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else470883470915%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else470883470915%_)))
                                    (if (##eq? _%$%hd470896470990%_ 'class)
                                        (if (pair? _%$%tl470897470993%_)
                                            (let ((_%$%tl470892470966%_
                                                   (##cdr _%$%tl470897470993%_)))
                                              (if (pair? _%$%tl470892470966%_)
                                                  (let* ((_%$%hd470893470970%_
                                                          (##car _%$%tl470892470966%_))
                                                         (_%descriptor470974%_
                                                          _%$%hd470893470970%_))
                                                    (declare (not safe))
                                                    (_%$%K470888470956%_
                                                     _%descriptor470974%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else470883470915%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else470883470915%_)))
                                        (if (##eq? _%$%hd470896470990%_
                                                   'nullable)
                                            (let ((_%tag470935%_
                                                   _%$%hd470896470990%_)
                                                  (_%args470938%_
                                                   _%$%tl470897470993%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K470885470925%_
                                                 _%args470938%_
                                                 _%tag470935%_)))
                                            (_%__match473979473980%_
                                             _%$%hd470896470990%_
                                             _%$%tl470897470993%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else470883470915%_)))))))))
          (let* ((_%__stx473988473990%_ _%spec470795%_)
                 (_%$%g470801470815%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx473988473990%_)))))
            (let ((_%__kont473991473992%_
                   (lambda (_%$%g470803470857%_)
                     (cons 'soft
                           (cons (|gxc[1]#primitive-type-term|
                                  _%ctx470793%_
                                  _%$%g470803470857%_)
                                 '()))))
                  (_%__kont473993473994%_
                   (lambda ()
                     (if (or (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%spec470795%_))
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeReference[1]#type-identifier?|
                                _%spec470795%_)))
                         (let ((__tmp474547
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                   _%ctx470793%_
                                   _%spec470795%_))))
                           (declare (not safe))
                           (_%project470797%_ __tmp474547))
                         (begin
                           (|gxc[1]#verify-class!|
                            _%ctx470793%_
                            _%spec470795%_)
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%spec470795%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx473988473990%_))
                  (let ((_%$%e470804470837%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx473988473990%_))))
                    (let ((_%$%tl470806470844%_ (##cdr _%$%e470804470837%_))
                          (_%$%hd470805470841%_ (##car _%$%e470804470837%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd470805470841%_))
                          (if (let ((__tmp474548 |gxc[1]#_g474549_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp474548
                                 _%$%hd470805470841%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl470806470844%_))
                                  (let ((_%$%e470807470847%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl470806470844%_))))
                                    (let ((_%$%tl470809470854%_
                                           (##cdr _%$%e470807470847%_))
                                          (_%$%hd470808470851%_
                                           (##car _%$%e470807470847%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl470809470854%_))
                                          (_%__kont473991473992%_
                                           _%$%hd470808470851%_)
                                          (_%__kont473993473994%_))))
                                  (_%__kont473993473994%_))
                              (_%__kont473993473994%_))
                          (_%__kont473993473994%_))))
                  (_%__kont473993473994%_)))))))
    (define |gxc[1]#parse-signature|
      (lambda (_%ctx469974%_ _%proc469976%_ _%sig469977%_)
        (letrec ((_%signature-arity469979%_
                  (lambda (_%args470725%_)
                    (let _%loop470728%_ ((_%rest470731%_ _%args470725%_)
                                         (_%count470733%_ '0))
                      (let* ((_%$%rest470734470745%_ _%rest470731%_)
                             (_%$%E470738470751%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%rest470734470745%_
                                         '([_ . rest])
                                         '([])
                                         '(_)))
                                '#!void)))
                        (let ((_%$%K470741470782%_
                               (lambda (_%rest470779%_)
                                 (let ((__tmp474550 (fx+ _%count470733%_ '1)))
                                   (declare (not safe))
                                   (_%loop470728%_
                                    _%rest470779%_
                                    __tmp474550))))
                              (_%$%K470740470771%_ (lambda () _%count470733%_))
                              (_%$%K470739470759%_
                               (lambda () (cons _%count470733%_ '()))))
                          (let ((_%$%try-match470736470775%_
                                 (lambda ()
                                   (if (null? _%$%rest470734470745%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K470740470771%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K470739470759%_))))))
                            (if (pair? _%$%rest470734470745%_)
                                (let* ((_%$%tl470743470786%_
                                        (##cdr _%$%rest470734470745%_))
                                       (_%rest470790%_ _%$%tl470743470786%_))
                                  (declare (not safe))
                                  (_%$%K470741470782%_ _%rest470790%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match470736470775%_)))))))))
                 (_%make-signature469981%_
                  (lambda (_%args470538%_
                           _%return470540%_
                           _%effect470541%_
                           _%unchecked470542%_)
                    (letrec* ((_%domain470544%_
                               (lambda (_%formals470716%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%formals470716%_))
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%ctx469974%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-car _%formals470716%_)))
                                           (let ((__tmp474551
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-cdr
                                                     _%formals470716%_))))
                                             (declare (not safe))
                                             (_%domain470544%_ __tmp474551)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-null? _%formals470716%_))
                                         '()
                                         (|gxc[1]#primitive-type-term|
                                          _%ctx469974%_
                                          _%formals470716%_)))))
                              (_g474552_
                               (let ((_g474553_
                                      (if _%unchecked470542%_
                                          (|gxc[1]#verify-procedure!|
                                           _%ctx469974%_
                                           _%unchecked470542%_)
                                          '#!void)))
                                 #!void
                                 _g474553_))
                              (_%soft-rest?470546%_
                               (let* ((_%__stx474024474026%_ _%args470538%_)
                                      (_%$%g470657470670%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx474024474026%_)))))
                                 (let ((_%__kont474027474028%_ (lambda () '#t))
                                       (_%__kont474029474030%_
                                        (lambda () '#f)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-pair? _%__stx474024474026%_))
                                       (let ((_%$%e470659470688%_
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-e
                                                 _%__stx474024474026%_))))
                                         (let ((_%$%tl470661470695%_
                                                (##cdr _%$%e470659470688%_))
                                               (_%$%hd470660470692%_
                                                (##car _%$%e470659470688%_)))
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#identifier?
                                                  _%$%hd470660470692%_))
                                               (if (let ((__tmp474555
                                                          |gxc[1]#_g474556_|))
                                                     (declare (not safe))
                                                     (gx#free-identifier=?
                                                      __tmp474555
                                                      _%$%hd470660470692%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl470661470695%_))
                                                       (let ((_%$%e470662470698%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl470661470695%_))))
                 (let ((_%$%tl470664470705%_ (##cdr _%$%e470662470698%_))
                       (_%$%hd470663470702%_ (##car _%$%e470662470698%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-null? _%$%tl470664470705%_))
                       (_%__kont474027474028%_)
                       (_%__kont474029474030%_))))
               (_%__kont474029474030%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont474029474030%_))
                                               (_%__kont474029474030%_))))
                                       (_%__kont474029474030%_))))))
                      (let ((_%arity470550%_
                             (if _%soft-rest?470546%_
                                 (cons '0 '())
                                 (let ((__tmp474557
                                        (let ()
                                          (declare (not safe))
                                          (gx#stx-map1
                                           gx#stx-e
                                           _%args470538%_))))
                                   (declare (not safe))
                                   (_%signature-arity469979%_ __tmp474557)))))
                        (if _%effect470541%_
                            (let ((_%effect470553%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax->datum _%effect470541%_))))
                              (if (and (list? _%effect470553%_)
                                       (let ()
                                         (declare (not safe))
                                         (andmap__0 symbol? _%effect470553%_)))
                                  '#!void
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"bad effect"
                                     _%ctx469974%_
                                     _%proc469976%_
                                     _%effect470553%_))))
                            '#!void)
                        (cons _%arity470550%_
                              (cons (let* ((_%$%g470556470579%_
                                            (lambda (_%$%g470557470575%_)
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g470557470575%_))))
                                           (_%$%g470555470652%_
                                            (lambda (_%$%g470557470583%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%g470557470583%_))
                                                  (let ((_%$%e470562470586%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%g470557470583%_))))
                                                    (let ((_%$%hd470563470590%_
                                                           (##car _%$%e470562470586%_))
                                                          (_%$%tl470564470593%_
                                                           (##cdr _%$%e470562470586%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl470564470593%_))
                                                          (let ((_%$%e470565470596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl470564470593%_))))
                    (let ((_%$%hd470566470600%_ (##car _%$%e470565470596%_))
                          (_%$%tl470567470603%_ (##cdr _%$%e470565470596%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl470567470603%_))
                          (let ((_%$%e470568470606%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl470567470603%_))))
                            (let ((_%$%hd470569470610%_
                                   (##car _%$%e470568470606%_))
                                  (_%$%tl470570470613%_
                                   (##cdr _%$%e470568470606%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl470570470613%_))
                                  (let ((_%$%e470571470616%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl470570470613%_))))
                                    (let ((_%$%hd470572470620%_
                                           (##car _%$%e470571470616%_))
                                          (_%$%tl470573470623%_
                                           (##cdr _%$%e470571470616%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl470573470623%_))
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
                          (cons _%$%hd470563470590%_ '()))
                    (cons 'return:
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd470566470600%_ '()))
                                (cons 'effect:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'quote))
                                                  (cons _%$%hd470569470610%_
                                                        '()))
                                            (cons 'unchecked:
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd470572470620%_ '()))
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
                                            (_%$%g470556470579%_
                                             _%$%g470557470583%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470556470579%_
                                     _%$%g470557470583%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470556470579%_ _%$%g470557470583%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g470556470579%_ _%$%g470557470583%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g470556470579%_
                                                     _%$%g470557470583%_)))))
                                           (__tmp474558
                                            (list (if _%soft-rest?470546%_
                                                      (|gxc[1]#primitive-type-term|
                                                       _%ctx469974%_
                                                       _%args470538%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%domain470544%_
                                                         _%args470538%_)))
                                                  (|gxc[1]#primitive-type-term|
                                                   _%ctx469974%_
                                                   _%return470540%_)
                                                  _%effect470541%_
                                                  _%unchecked470542%_)))
                                      (declare (not safe))
                                      (_%$%g470555470652%_ __tmp474558))
                                    '())))))))
          (|gxc[1]#verify-procedure!| _%ctx469974%_ _%proc469976%_)
          (let* ((_%__stx474052474054%_ _%sig469977%_)
                 (_%$%g469988470091%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx474052474054%_)))))
            (let ((_%__kont474055474056%_
                   (lambda (_%$%g469990470519%_ _%$%g469991470521%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g469991470521%_
                        _%$%g469990470519%_
                        '#f
                        '#f))))
                  (_%__kont474057474058%_
                   (lambda (_%$%g469998470470%_
                            _%$%g469999470472%_
                            _%$%g470000470473%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g470000470473%_
                        _%$%g469999470472%_
                        _%$%g469998470470%_
                        '#f))))
                  (_%__kont474059474060%_
                   (lambda (_%$%g470014470394%_
                            _%$%g470015470396%_
                            _%$%g470016470397%_)
                     (let ((__tmp474559
                            (let ((__tmp474560
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc469976%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp474560))))
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g470016470397%_
                        _%$%g470015470396%_
                        _%$%g470014470394%_
                        __tmp474559))))
                  (_%__kont474061474062%_
                   (lambda (_%$%g470034470300%_
                            _%$%g470035470302%_
                            _%$%g470036470303%_
                            _%$%g470037470304%_)
                     (let ((__tmp474561
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g470034470300%_))))
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g470037470304%_
                        _%$%g470036470303%_
                        _%$%g470035470302%_
                        __tmp474561))))
                  (_%__kont474063474064%_
                   (lambda (_%$%g470058470207%_ _%$%g470059470209%_)
                     (let ((__tmp474562
                            (let ((__tmp474563
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc469976%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp474563))))
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g470059470209%_
                        _%$%g470058470207%_
                        '#f
                        __tmp474562))))
                  (_%__kont474065474066%_
                   (lambda (_%$%g470070470142%_
                            _%$%g470071470144%_
                            _%$%g470072470145%_)
                     (let ((__tmp474564
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g470070470142%_))))
                       (declare (not safe))
                       (_%make-signature469981%_
                        _%$%g470072470145%_
                        _%$%g470071470144%_
                        '#f
                        __tmp474564)))))
              (let* ((_%__match474257474258%_
                      (lambda (_%$%e470073470098%_
                               _%$%hd470074470102%_
                               _%$%tl470075470105%_
                               _%$%e470076470108%_
                               _%$%hd470077470112%_
                               _%$%tl470078470115%_
                               _%$%e470079470118%_
                               _%$%hd470080470122%_
                               _%$%tl470081470125%_
                               _%$%e470082470128%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470081470125%_))
                            (let ((_%$%e470083470132%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470081470125%_))))
                              (let ((_%$%tl470085470139%_
                                     (##cdr _%$%e470083470132%_))
                                    (_%$%hd470084470136%_
                                     (##car _%$%e470083470132%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl470085470139%_))
                                    (_%__kont474065474066%_
                                     _%$%hd470084470136%_
                                     _%$%hd470077470112%_
                                     _%$%hd470074470102%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469988470091%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_)))))
                     (_%__match474229474230%_
                      (lambda (_%$%e470060470173%_
                               _%$%hd470061470177%_
                               _%$%tl470062470180%_
                               _%$%e470063470183%_
                               _%$%hd470064470187%_
                               _%$%tl470065470190%_
                               _%$%e470066470193%_
                               _%$%hd470067470197%_
                               _%$%tl470068470200%_
                               _%$%e470069470203%_)
                        (if (equal? _%$%e470069470203%_ 'unchecked:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl470068470200%_))
                                (_%__kont474063474064%_
                                 _%$%hd470064470187%_
                                 _%$%hd470061470177%_)
                                (_%__match474257474258%_
                                 _%$%e470060470173%_
                                 _%$%hd470061470177%_
                                 _%$%tl470062470180%_
                                 _%$%e470063470183%_
                                 _%$%hd470064470187%_
                                 _%$%tl470065470190%_
                                 _%$%e470066470193%_
                                 _%$%hd470067470197%_
                                 _%$%tl470068470200%_
                                 _%$%e470069470203%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_)))))
                     (_%__match474199474200%_
                      (lambda (_%$%e470038470232%_
                               _%$%hd470039470236%_
                               _%$%tl470040470239%_
                               _%$%e470041470242%_
                               _%$%hd470042470246%_
                               _%$%tl470043470249%_
                               _%$%e470044470252%_
                               _%$%hd470045470256%_
                               _%$%tl470046470259%_
                               _%$%e470047470262%_
                               _%$%e470048470266%_
                               _%$%hd470049470270%_
                               _%$%tl470050470273%_
                               _%$%e470051470276%_
                               _%$%hd470052470280%_
                               _%$%tl470053470283%_
                               _%$%e470054470286%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470053470283%_))
                            (let ((_%$%e470055470290%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470053470283%_))))
                              (let ((_%$%tl470057470297%_
                                     (##cdr _%$%e470055470290%_))
                                    (_%$%hd470056470294%_
                                     (##car _%$%e470055470290%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl470057470297%_))
                                    (_%__kont474061474062%_
                                     _%$%hd470056470294%_
                                     _%$%hd470049470270%_
                                     _%$%hd470042470246%_
                                     _%$%hd470039470236%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469988470091%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_)))))
                     (_%__match474143474144%_
                      (lambda (_%$%e470017470336%_
                               _%$%hd470018470340%_
                               _%$%tl470019470343%_
                               _%$%e470020470346%_
                               _%$%hd470021470350%_
                               _%$%tl470022470353%_
                               _%$%e470023470356%_
                               _%$%hd470024470360%_
                               _%$%tl470025470363%_
                               _%$%e470026470366%_
                               _%$%e470027470370%_
                               _%$%hd470028470374%_
                               _%$%tl470029470377%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470029470377%_))
                            (let ((_%$%e470030470380%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470029470377%_))))
                              (let ((_%$%tl470032470387%_
                                     (##cdr _%$%e470030470380%_))
                                    (_%$%hd470031470384%_
                                     (##car _%$%e470030470380%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd470031470384%_))
                                    (let ((_%$%e470033470390%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd470031470384%_))))
                                      (if (equal? _%$%e470033470390%_
                                                  'unchecked:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl470032470387%_))
                                              (_%__kont474059474060%_
                                               _%$%hd470028470374%_
                                               _%$%hd470021470350%_
                                               _%$%hd470018470340%_)
                                              (_%__match474199474200%_
                                               _%$%e470017470336%_
                                               _%$%hd470018470340%_
                                               _%$%tl470019470343%_
                                               _%$%e470020470346%_
                                               _%$%hd470021470350%_
                                               _%$%tl470022470353%_
                                               _%$%e470023470356%_
                                               _%$%hd470024470360%_
                                               _%$%tl470025470363%_
                                               _%$%e470026470366%_
                                               _%$%e470027470370%_
                                               _%$%hd470028470374%_
                                               _%$%tl470029470377%_
                                               _%$%e470030470380%_
                                               _%$%hd470031470384%_
                                               _%$%tl470032470387%_
                                               _%$%e470033470390%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469988470091%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469988470091%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_)))))
                     (_%__match474093474094%_
                      (lambda (_%$%e470001470426%_
                               _%$%hd470002470430%_
                               _%$%tl470003470433%_
                               _%$%e470004470436%_
                               _%$%hd470005470440%_
                               _%$%tl470006470443%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl470006470443%_))
                            (let ((_%$%e470007470446%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl470006470443%_))))
                              (let ((_%$%tl470009470453%_
                                     (##cdr _%$%e470007470446%_))
                                    (_%$%hd470008470450%_
                                     (##car _%$%e470007470446%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd470008470450%_))
                                    (let ((_%$%e470010470456%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd470008470450%_))))
                                      (if (equal? _%$%e470010470456%_ 'effect:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl470009470453%_))
                                              (let ((_%$%e470011470460%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl470009470453%_))))
                                                (let ((_%$%tl470013470467%_
                                                       (##cdr _%$%e470011470460%_))
                                                      (_%$%hd470012470464%_
                                                       (##car _%$%e470011470460%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl470013470467%_))
                                                      (_%__kont474057474058%_
                                                       _%$%hd470012470464%_
                                                       _%$%hd470005470440%_
                                                       _%$%hd470002470430%_)
                                                      (_%__match474143474144%_
                                                       _%$%e470001470426%_
                                                       _%$%hd470002470430%_
                                                       _%$%tl470003470433%_
                                                       _%$%e470004470436%_
                                                       _%$%hd470005470440%_
                                                       _%$%tl470006470443%_
                                                       _%$%e470007470446%_
                                                       _%$%hd470008470450%_
                                                       _%$%tl470009470453%_
                                                       _%$%e470010470456%_
                                                       _%$%e470011470460%_
                                                       _%$%hd470012470464%_
                                                       _%$%tl470013470467%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469988470091%_)))
                                          (_%__match474229474230%_
                                           _%$%e470001470426%_
                                           _%$%hd470002470430%_
                                           _%$%tl470003470433%_
                                           _%$%e470004470436%_
                                           _%$%hd470005470440%_
                                           _%$%tl470006470443%_
                                           _%$%e470007470446%_
                                           _%$%hd470008470450%_
                                           _%$%tl470009470453%_
                                           _%$%e470010470456%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469988470091%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_))))))
                (if (let ()
                      (declare (not safe))
                      (gx#stx-pair? _%__stx474052474054%_))
                    (let ((_%$%e469992470499%_
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%__stx474052474054%_))))
                      (let ((_%$%tl469994470506%_ (##cdr _%$%e469992470499%_))
                            (_%$%hd469993470503%_ (##car _%$%e469992470499%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl469994470506%_))
                            (let ((_%$%e469995470509%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl469994470506%_))))
                              (let ((_%$%tl469997470516%_
                                     (##cdr _%$%e469995470509%_))
                                    (_%$%hd469996470513%_
                                     (##car _%$%e469995470509%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl469997470516%_))
                                    (_%__kont474055474056%_
                                     _%$%hd469996470513%_
                                     _%$%hd469993470503%_)
                                    (_%__match474093474094%_
                                     _%$%e469992470499%_
                                     _%$%hd469993470503%_
                                     _%$%tl469994470506%_
                                     _%$%e469995470509%_
                                     _%$%hd469996470513%_
                                     _%$%tl469997470516%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g469988470091%_)))))
                    (let () (declare (not safe)) (_%$%g469988470091%_)))))))))
    (define |gxc[1]#signature->unchecked-signature|
      (lambda (_%sig469585%_)
        (let* ((_%$%g469588469668%_
                (lambda (_%$%g469589469664%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g469589469664%_))))
               (_%$%g469587469970%_
                (lambda (_%$%g469589469672%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g469589469672%_))
                      (let ((_%$%e469595469675%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g469589469672%_))))
                        (let ((_%$%hd469596469679%_
                               (##car _%$%e469595469675%_))
                              (_%$%tl469597469682%_
                               (##cdr _%$%e469595469675%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl469597469682%_))
                              (let ((_%$%e469598469685%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl469597469682%_))))
                                (let ((_%$%hd469599469689%_
                                       (##car _%$%e469598469685%_))
                                      (_%$%tl469600469692%_
                                       (##cdr _%$%e469598469685%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-datum? _%$%hd469599469689%_))
                                      (let ((_%$%e469601469695%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#stx-e
                                                _%$%hd469599469689%_))))
                                        (if (equal? _%$%e469601469695%_
                                                    'arguments:)
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl469600469692%_))
                                                (let ((_%$%e469602469699%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl469600469692%_))))
                                                  (let ((_%$%hd469603469703%_
                                                         (##car _%$%e469602469699%_))
                                                        (_%$%tl469604469706%_
                                                         (##cdr _%$%e469602469699%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd469603469703%_))
                                                        (let ((_%$%e469605469709%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd469603469703%_))))
                  (let ((_%$%hd469606469713%_ (##car _%$%e469605469709%_))
                        (_%$%tl469607469716%_ (##cdr _%$%e469605469709%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#identifier? _%$%hd469606469713%_))
                        (if (let ((__tmp474565 |gxc[1]#_g474566_|))
                              (declare (not safe))
                              (gx#free-identifier=?
                               __tmp474565
                               _%$%hd469606469713%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl469607469716%_))
                                (let ((_%$%e469608469719%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl469607469716%_))))
                                  (let ((_%$%hd469609469723%_
                                         (##car _%$%e469608469719%_))
                                        (_%$%tl469610469726%_
                                         (##cdr _%$%e469608469719%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl469610469726%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl469604469706%_))
                                            (let ((_%$%e469611469729%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl469604469706%_))))
                                              (let ((_%$%hd469612469733%_
                                                     (##car _%$%e469611469729%_))
                                                    (_%$%tl469613469736%_
                                                     (##cdr _%$%e469611469729%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-datum?
                                                       _%$%hd469612469733%_))
                                                    (let ((_%$%e469614469739%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-e
                                                              _%$%hd469612469733%_))))
                                                      (if (equal? _%$%e469614469739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'return:)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl469613469736%_))
                      (let ((_%$%e469615469743%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl469613469736%_))))
                        (let ((_%$%hd469616469747%_
                               (##car _%$%e469615469743%_))
                              (_%$%tl469617469750%_
                               (##cdr _%$%e469615469743%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd469616469747%_))
                              (let ((_%$%e469618469753%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd469616469747%_))))
                                (let ((_%$%hd469619469757%_
                                       (##car _%$%e469618469753%_))
                                      (_%$%tl469620469760%_
                                       (##cdr _%$%e469618469753%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd469619469757%_))
                                      (if (let ((__tmp474567
                                                 |gxc[1]#_g474568_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp474567
                                             _%$%hd469619469757%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469620469760%_))
                                              (let ((_%$%e469621469763%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469620469760%_))))
                                                (let ((_%$%hd469622469767%_
                                                       (##car _%$%e469621469763%_))
                                                      (_%$%tl469623469770%_
                                                       (##cdr _%$%e469621469763%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl469623469770%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl469617469750%_))
                                                          (let ((_%$%e469624469773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl469617469750%_))))
                    (let ((_%$%hd469625469777%_ (##car _%$%e469624469773%_))
                          (_%$%tl469626469780%_ (##cdr _%$%e469624469773%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd469625469777%_))
                          (let ((_%$%e469627469783%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd469625469777%_))))
                            (if (equal? _%$%e469627469783%_ 'effect:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl469626469780%_))
                                    (let ((_%$%e469628469787%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl469626469780%_))))
                                      (let ((_%$%hd469629469791%_
                                             (##car _%$%e469628469787%_))
                                            (_%$%tl469630469794%_
                                             (##cdr _%$%e469628469787%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%hd469629469791%_))
                                            (let ((_%$%e469631469797%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%hd469629469791%_))))
                                              (let ((_%$%hd469632469801%_
                                                     (##car _%$%e469631469797%_))
                                                    (_%$%tl469633469804%_
                                                     (##cdr _%$%e469631469797%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#identifier?
                                                       _%$%hd469632469801%_))
                                                    (if (let ((__tmp474569
                                                               |gxc[1]#_g474570_|))
                                                          (declare (not safe))
                                                          (gx#free-identifier=?
                                                           __tmp474569
                                                           _%$%hd469632469801%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-pair?
                                                               _%$%tl469633469804%_))
                                                            (let ((_%$%e469634469807%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%$%tl469633469804%_))))
                      (let ((_%$%hd469635469811%_ (##car _%$%e469634469807%_))
                            (_%$%tl469636469814%_ (##cdr _%$%e469634469807%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-null? _%$%tl469636469814%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl469630469794%_))
                                (let ((_%$%e469637469817%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl469630469794%_))))
                                  (let ((_%$%hd469638469821%_
                                         (##car _%$%e469637469817%_))
                                        (_%$%tl469639469824%_
                                         (##cdr _%$%e469637469817%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-datum? _%$%hd469638469821%_))
                                        (let ((_%$%e469640469827%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#stx-e
                                                  _%$%hd469638469821%_))))
                                          (if (equal? _%$%e469640469827%_
                                                      'unchecked:)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl469639469824%_))
                                                  (let ((_%$%e469641469831%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl469639469824%_))))
                                                    (let ((_%$%hd469642469835%_
                                                           (##car _%$%e469641469831%_))
                                                          (_%$%tl469643469838%_
                                                           (##cdr _%$%e469641469831%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%hd469642469835%_))
                                                          (let ((_%$%e469644469841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%hd469642469835%_))))
                    (let ((_%$%hd469645469845%_ (##car _%$%e469644469841%_))
                          (_%$%tl469646469848%_ (##cdr _%$%e469644469841%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd469645469845%_))
                          (if (let ((__tmp474571 |gxc[1]#_g474572_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp474571
                                 _%$%hd469645469845%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl469646469848%_))
                                  (let ((_%$%e469647469851%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl469646469848%_))))
                                    (let ((_%$%hd469648469855%_
                                           (##car _%$%e469647469851%_))
                                          (_%$%tl469649469858%_
                                           (##cdr _%$%e469647469851%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl469649469858%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl469643469838%_))
                                              (let ((_%$%e469650469861%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl469643469838%_))))
                                                (let ((_%$%hd469651469865%_
                                                       (##car _%$%e469650469861%_))
                                                      (_%$%tl469652469868%_
                                                       (##cdr _%$%e469650469861%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-datum?
                                                         _%$%hd469651469865%_))
                                                      (let ((_%$%e469653469871%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-e _%$%hd469651469865%_))))
                (if (equal? _%$%e469653469871%_ 'origin:)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl469652469868%_))
                        (let ((_%$%e469654469875%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl469652469868%_))))
                          (let ((_%$%hd469655469879%_
                                 (##car _%$%e469654469875%_))
                                (_%$%tl469656469882%_
                                 (##cdr _%$%e469654469875%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%hd469655469879%_))
                                (let ((_%$%e469657469885%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%hd469655469879%_))))
                                  (let ((_%$%hd469658469889%_
                                         (##car _%$%e469657469885%_))
                                        (_%$%tl469659469892%_
                                         (##cdr _%$%e469657469885%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#identifier?
                                           _%$%hd469658469889%_))
                                        (if (let ((__tmp474573
                                                   |gxc[1]#_g474574_|))
                                              (declare (not safe))
                                              (gx#free-identifier=?
                                               __tmp474573
                                               _%$%hd469658469889%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl469659469892%_))
                                                (let ((_%$%e469660469895%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl469659469892%_))))
                                                  (let ((_%$%hd469661469899%_
                                                         (##car _%$%e469660469895%_))
                                                        (_%$%tl469662469902%_
                                                         (##cdr _%$%e469660469895%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-null?
                                                           _%$%tl469662469902%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl469656469882%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#stx-e _%$%hd469648469855%_))
                        (cons _%$%hd469648469855%_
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
                                                            (cons _%$%hd469622469767%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons 'effect:
                    (cons (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd469635469811%_ '()))
                          (cons 'origin:
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd469661469899%_ '()))
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '#f)
                    (let ()
                      (declare (not safe))
                      (_%$%g469588469668%_ _%$%g469589469672%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g469588469668%_ _%$%g469589469672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g469588469668%_
                                                   _%$%g469589469672%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469588469668%_
                                               _%$%g469589469672%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469588469668%_
                                           _%$%g469589469672%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469588469668%_ _%$%g469589469672%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g469588469668%_ _%$%g469589469672%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g469588469668%_ _%$%g469589469672%_))))
              (let ()
                (declare (not safe))
                (_%$%g469588469668%_ _%$%g469589469672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469588469668%_
                                                 _%$%g469589469672%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469588469668%_
                                             _%$%g469589469672%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g469588469668%_ _%$%g469589469672%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g469588469668%_ _%$%g469589469672%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g469588469668%_ _%$%g469589469672%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g469588469668%_ _%$%g469589469672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g469588469668%_
                                                     _%$%g469589469672%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469588469668%_
                                                 _%$%g469589469672%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469588469668%_
                                           _%$%g469589469672%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469588469668%_ _%$%g469589469672%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g469588469668%_ _%$%g469589469672%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g469588469668%_ _%$%g469589469672%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g469588469668%_ _%$%g469589469672%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g469588469668%_
                                                       _%$%g469589469672%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469588469668%_
                                               _%$%g469589469672%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g469588469668%_
                                       _%$%g469589469672%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469588469668%_ _%$%g469589469672%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g469588469668%_ _%$%g469589469672%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g469588469668%_ _%$%g469589469672%_)))
              (let ()
                (declare (not safe))
                (_%$%g469588469668%_ _%$%g469589469672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g469588469668%_
                                                 _%$%g469589469672%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g469588469668%_
                                             _%$%g469589469672%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469588469668%_
                                         _%$%g469589469672%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469588469668%_ _%$%g469589469672%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469588469668%_ _%$%g469589469672%_)))
                  (let ()
                    (declare (not safe))
                    (_%$%g469588469668%_ _%$%g469589469672%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g469588469668%_
                                                       _%$%g469589469672%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469588469668%_
                                               _%$%g469589469672%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g469588469668%_
                                           _%$%g469589469672%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g469588469668%_ _%$%g469589469672%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g469588469668%_ _%$%g469589469672%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g469588469668%_ _%$%g469589469672%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g469588469668%_ _%$%g469589469672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g469588469668%_
                                                   _%$%g469589469672%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g469588469668%_
                                               _%$%g469589469672%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g469588469668%_
                                         _%$%g469589469672%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g469588469668%_ _%$%g469589469672%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g469588469668%_ _%$%g469589469672%_))))))
          (declare (not safe))
          (_%$%g469587469970%_ _%sig469585%_))))
    (define |gxc[:0:]#declare-primitive-predicate|
      (lambda (_%stx471036%_)
        (let* ((_%$%g471039471057%_
                (lambda (_%$%g471040471053%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g471040471053%_))))
               (_%$%g471038471112%_
                (lambda (_%$%g471040471061%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g471040471061%_))
                      (let ((_%$%e471043471064%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g471040471061%_))))
                        (let ((_%$%hd471044471068%_
                               (##car _%$%e471043471064%_))
                              (_%$%tl471045471071%_
                               (##cdr _%$%e471043471064%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl471045471071%_))
                              (let ((_%$%e471046471074%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl471045471071%_))))
                                (let ((_%$%hd471047471078%_
                                       (##car _%$%e471046471074%_))
                                      (_%$%tl471048471081%_
                                       (##cdr _%$%e471046471074%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl471048471081%_))
                                      (let ((_%$%e471049471084%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl471048471081%_))))
                                        (let ((_%$%hd471050471088%_
                                               (##car _%$%e471049471084%_))
                                              (_%$%tl471051471091%_
                                               (##cdr _%$%e471049471084%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl471051471091%_))
                                              (if (and (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd471047471078%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd471050471088%_)))
                                                  (begin
                                                    (|gxc[1]#verify-procedure!|
                                                     _%stx471036%_
                                                     _%$%hd471047471078%_)
                                                    (|gxc[1]#verify-class!|
                                                     _%stx471036%_
                                                     _%$%hd471050471088%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'declare-type))
                                                          (cons _%$%hd471047471078%_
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
                                                (cons _%$%hd471050471088%_
                                                      '()))
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g471039471057%_
                                                     _%$%g471040471061%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471039471057%_
                                                 _%$%g471040471061%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g471039471057%_
                                         _%$%g471040471061%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g471039471057%_ _%$%g471040471061%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g471039471057%_ _%$%g471040471061%_))))))
          (declare (not safe))
          (_%$%g471038471112%_ _%stx471036%_))))
    (define |gxc[:0:]#declare-primitive-lambda|
      (lambda (_%stx471116%_)
        (letrec ((_%predicate471119%_
                  (lambda (_%spec472195%_)
                    (let* ((_%__stx474268474270%_ _%spec472195%_)
                           (_%$%g472199472213%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474268474270%_)))))
                      (let ((_%__kont474271474272%_
                             (lambda (_%$%g472201472251%_)
                               _%$%g472201472251%_))
                            (_%__kont474273474274%_ (lambda () '#f)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx474268474270%_))
                            (let ((_%$%e472202472231%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx474268474270%_))))
                              (let ((_%$%tl472204472238%_
                                     (##cdr _%$%e472202472231%_))
                                    (_%$%hd472203472235%_
                                     (##car _%$%e472202472231%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd472203472235%_))
                                    (if (let ((__tmp474575 |gxc[1]#_g474576_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp474575
                                           _%$%hd472203472235%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl472204472238%_))
                                            (let ((_%$%e472205472241%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl472204472238%_))))
                                              (let ((_%$%tl472207472248%_
                                                     (##cdr _%$%e472205472241%_))
                                                    (_%$%hd472206472245%_
                                                     (##car _%$%e472205472241%_)))
                                                (_%__kont474271474272%_
                                                 _%$%hd472206472245%_)))
                                            (_%__kont474273474274%_))
                                        (_%__kont474273474274%_))
                                    (_%__kont474273474274%_))))
                            (_%__kont474273474274%_))))))
                 (_%nominal471121%_
                  (lambda (_%spec472039%_)
                    (let* ((_%__stx474294474296%_ _%spec472039%_)
                           (_%$%g472044472072%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474294474296%_)))))
                      (let ((_%__kont474297474298%_
                             (lambda (_%$%g472046472178%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 't::t))))
                            (_%__kont474299474300%_
                             (lambda (_%$%g472053472130%_ _%$%g472054472132%_)
                               _%$%g472053472130%_))
                            (_%__kont474301474302%_
                             (lambda () _%spec472039%_)))
                        (let ((_%__match474337474338%_
                               (lambda (_%$%e472055472090%_
                                        _%$%hd472056472094%_
                                        _%$%tl472057472097%_
                                        _%$%e472058472100%_
                                        _%$%hd472059472104%_
                                        _%$%tl472060472107%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%$%tl472060472107%_))
                                     (let ((_%$%e472061472110%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#syntax-e
                                               _%$%tl472060472107%_))))
                                       (let ((_%$%tl472063472117%_
                                              (##cdr _%$%e472061472110%_))
                                             (_%$%hd472062472114%_
                                              (##car _%$%e472061472110%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#identifier?
                                                _%$%hd472062472114%_))
                                             (if (let ((__tmp474577
                                                        |gxc[1]#_g474578_|))
                                                   (declare (not safe))
                                                   (gx#free-identifier=?
                                                    __tmp474577
                                                    _%$%hd472062472114%_))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%tl472063472117%_))
                                                     (let ((_%$%e472064472120%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%tl472063472117%_))))
                                                       (let ((_%$%tl472066472127%_
                                                              (##cdr _%$%e472064472120%_))
                                                             (_%$%hd472065472124%_
                                                              (##car _%$%e472064472120%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl472066472127%_))
                     (_%__kont474299474300%_
                      _%$%hd472065472124%_
                      _%$%hd472059472104%_)
                     (_%__kont474301474302%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont474301474302%_))
                                                 (_%__kont474301474302%_))
                                             (_%__kont474301474302%_))))
                                     (_%__kont474301474302%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%__stx474294474296%_))
                              (let ((_%$%e472047472158%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%__stx474294474296%_))))
                                (let ((_%$%tl472049472165%_
                                       (##cdr _%$%e472047472158%_))
                                      (_%$%hd472048472162%_
                                       (##car _%$%e472047472158%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd472048472162%_))
                                      (if (let ((__tmp474579
                                                 |gxc[1]#_g474580_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp474579
                                             _%$%hd472048472162%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl472049472165%_))
                                              (let ((_%$%e472050472168%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl472049472165%_))))
                                                (let ((_%$%tl472052472175%_
                                                       (##cdr _%$%e472050472168%_))
                                                      (_%$%hd472051472172%_
                                                       (##car _%$%e472050472168%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472052472175%_))
                                                      (_%__kont474297474298%_
                                                       _%$%hd472051472172%_)
                                                      (_%__match474337474338%_
                                                       _%$%e472047472158%_
                                                       _%$%hd472048472162%_
                                                       _%$%tl472049472165%_
                                                       _%$%e472050472168%_
                                                       _%$%hd472051472172%_
                                                       _%$%tl472052472175%_))))
                                              (_%__kont474301474302%_))
                                          (_%__kont474301474302%_))
                                      (_%__kont474301474302%_))))
                              (_%__kont474301474302%_)))))))
                 (_%project471122%_
                  (lambda (_%spec471964%_)
                    (let* ((_%__stx474358474360%_ _%spec471964%_)
                           (_%$%g471968471982%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx474358474360%_)))))
                      (let ((_%__kont474361474362%_
                             (lambda (_%$%g471970472020%_)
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
                                                 (cons _%$%g471970472020%_
                                                       '()))
                                           '()))))
                            (_%__kont474363474364%_
                             (lambda ()
                               (cons 'quote
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%stx471116%_
                                            (let ()
                                              (declare (not safe))
                                              (_%nominal471121%_
                                               _%spec471964%_)))
                                           '())))))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx474358474360%_))
                            (let ((_%$%e471971472000%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx474358474360%_))))
                              (let ((_%$%tl471973472007%_
                                     (##cdr _%$%e471971472000%_))
                                    (_%$%hd471972472004%_
                                     (##car _%$%e471971472000%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd471972472004%_))
                                    (if (let ((__tmp474581 |gxc[1]#_g474582_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp474581
                                           _%$%hd471972472004%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl471973472007%_))
                                            (let ((_%$%e471974472010%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl471973472007%_))))
                                              (let ((_%$%tl471976472017%_
                                                     (##cdr _%$%e471974472010%_))
                                                    (_%$%hd471975472014%_
                                                     (##car _%$%e471974472010%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl471976472017%_))
                                                    (_%__kont474361474362%_
                                                     _%$%hd471975472014%_)
                                                    (_%__kont474363474364%_))))
                                            (_%__kont474363474364%_))
                                        (_%__kont474363474364%_))
                                    (_%__kont474363474364%_))))
                            (_%__kont474363474364%_)))))))
          (let* ((_%$%g471124471156%_
                  (lambda (_%$%g471125471152%_)
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%$%g471125471152%_))))
                 (_%$%g471123471960%_
                  (lambda (_%$%g471125471160%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%g471125471160%_))
                        (let ((_%$%e471130471163%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%g471125471160%_))))
                          (let ((_%$%hd471131471167%_
                                 (##car _%$%e471130471163%_))
                                (_%$%tl471132471170%_
                                 (##cdr _%$%e471130471163%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl471132471170%_))
                                (let ((_%$%e471133471173%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl471132471170%_))))
                                  (let ((_%$%hd471134471177%_
                                         (##car _%$%e471133471173%_))
                                        (_%$%tl471135471180%_
                                         (##cdr _%$%e471133471173%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl471135471180%_))
                                        (let ((_%$%e471136471183%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl471135471180%_))))
                                          (let ((_%$%hd471137471187%_
                                                 (##car _%$%e471136471183%_))
                                                (_%$%tl471138471190%_
                                                 (##cdr _%$%e471136471183%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl471138471190%_))
                                                (let ((_%$%e471139471193%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl471138471190%_))))
                                                  (let ((_%$%hd471140471197%_
                                                         (##car _%$%e471139471193%_))
                                                        (_%$%tl471141471200%_
                                                         (##cdr _%$%e471139471193%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair/null?
                                                           _%$%tl471141471200%_))
                                                        (let ((_g474583_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-split-splice _%$%tl471141471200%_ '0))))
                  (begin
                    #!void
                    (let ((_%$%target471142471203%_ (##values-ref _g474583_ 0))
                          (_%$%tl471144471206%_ (##values-ref _g474583_ 1)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl471144471206%_))
                          (letrec ((_%$%loop471145471209%_
                                    (lambda (_%$%hd471143471213%_
                                             _%$%option471149471216%_)
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd471143471213%_))
                                          (let ((_%$%e471146471218%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd471143471213%_))))
                                            (let ((_%$%lp-hd471147471222%_
                                                   (##car _%$%e471146471218%_))
                                                  (_%$%lp-tl471148471225%_
                                                   (##cdr _%$%e471146471218%_)))
                                              (let ((__tmp474584
                                                     (cons _%$%lp-hd471147471222%_
                                                           _%$%option471149471216%_)))
                                                (declare (not safe))
                                                (_%$%loop471145471209%_
                                                 _%$%lp-tl471148471225%_
                                                 __tmp474584))))
                                          (let* ((_%$%option471150471228%_
                                                  (reverse _%$%option471149471216%_))
                                                 (_%fixed?471260%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-list?
                                                     _%$%hd471137471187%_)))
                                                 (_%args471263%_
                                                  (if _%fixed?471260%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#stx-map1
                                                         identity
                                                         _%$%hd471137471187%_))
                                                      '#f))
                                                 (_%domains471266%_
                                                  (if _%fixed?471260%_
                                                      (map _%nominal471121%_
                                                           _%args471263%_)
                                                      _%$%hd471137471187%_))
                                                 (_%checks471280%_
                                                  (if _%fixed?471260%_
                                                      (let ((__tmp474586
                                                             (lambda (_%arg471269%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%pos471271%_)
                       (let ((_%$%pred471272471274%_
                              (let ()
                                (declare (not safe))
                                (_%predicate471119%_ _%arg471269%_))))
                         (if _%$%pred471272471274%_
                             (let ((_%pred471277%_ _%$%pred471272471274%_))
                               (cons _%pos471271%_ (cons _%pred471277%_ '())))
                             '#f))))
                    (__tmp474585 (##iota (length _%args471263%_))))
                (declare (not safe))
                (filter-map__1 __tmp474586 _%args471263%_ __tmp474585))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%$%g471285471300%_
                                                  (lambda (_%$%g471286471296%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g471286471296%_))))
                                                 (_%$%g471284471948%_
                                                  (lambda (_%$%g471286471304%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%g471286471304%_))
                                                        (let ((_%$%e471289471307%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%g471286471304%_))))
                  (let ((_%$%hd471290471311%_ (##car _%$%e471289471307%_))
                        (_%$%tl471291471314%_ (##cdr _%$%e471289471307%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl471291471314%_))
                        (let ((_%$%e471292471317%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl471291471314%_))))
                          (let ((_%$%hd471293471321%_
                                 (##car _%$%e471292471317%_))
                                (_%$%tl471294471324%_
                                 (##cdr _%$%e471292471317%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl471294471324%_))
                                (let* ((_%$%g471350471401%_
                                        (lambda (_%$%g471351471397%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g471351471397%_))))
                                       (_%$%g471349471944%_
                                        (lambda (_%$%g471351471405%_)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%g471351471405%_))
                                              (let ((_%$%e471358471408%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%g471351471405%_))))
                                                (let ((_%$%hd471359471412%_
                                                       (##car _%$%e471358471408%_))
                                                      (_%$%tl471360471415%_
                                                       (##cdr _%$%e471358471408%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl471360471415%_))
                                                      (let ((_%$%e471361471418%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl471360471415%_))))
                (let ((_%$%hd471362471422%_ (##car _%$%e471361471418%_))
                      (_%$%tl471363471425%_ (##cdr _%$%e471361471418%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-datum? _%$%hd471362471422%_))
                      (let ((_%$%e471364471428%_
                             (let ()
                               (declare (not safe))
                               (gx#stx-e _%$%hd471362471422%_))))
                        (if (equal? _%$%e471364471428%_ 'arguments:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl471363471425%_))
                                (let ((_%$%e471365471432%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl471363471425%_))))
                                  (let ((_%$%hd471366471436%_
                                         (##car _%$%e471365471432%_))
                                        (_%$%tl471367471439%_
                                         (##cdr _%$%e471365471432%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl471367471439%_))
                                        (let ((_%$%e471368471442%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl471367471439%_))))
                                          (let ((_%$%hd471369471446%_
                                                 (##car _%$%e471368471442%_))
                                                (_%$%tl471370471449%_
                                                 (##cdr _%$%e471368471442%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-datum?
                                                   _%$%hd471369471446%_))
                                                (let ((_%$%e471371471452%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#stx-e
                                                          _%$%hd471369471446%_))))
                                                  (if (equal? _%$%e471371471452%_
                                                              'return:)
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl471370471449%_))
                                                          (let ((_%$%e471372471456%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl471370471449%_))))
                    (let ((_%$%hd471373471460%_ (##car _%$%e471372471456%_))
                          (_%$%tl471374471463%_ (##cdr _%$%e471372471456%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl471374471463%_))
                          (let ((_%$%e471375471466%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl471374471463%_))))
                            (let ((_%$%hd471376471470%_
                                   (##car _%$%e471375471466%_))
                                  (_%$%tl471377471473%_
                                   (##cdr _%$%e471375471466%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd471376471470%_))
                                  (let ((_%$%e471378471476%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd471376471470%_))))
                                    (if (equal? _%$%e471378471476%_ 'effect:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl471377471473%_))
                                            (let ((_%$%e471379471480%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl471377471473%_))))
                                              (let ((_%$%hd471380471484%_
                                                     (##car _%$%e471379471480%_))
                                                    (_%$%tl471381471487%_
                                                     (##cdr _%$%e471379471480%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl471381471487%_))
                                                    (let ((_%$%e471382471490%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl471381471487%_))))
                                                      (let ((_%$%hd471383471494%_
                                                             (##car _%$%e471382471490%_))
                                                            (_%$%tl471384471497%_
                                                             (##cdr _%$%e471382471490%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-datum?
                                                               _%$%hd471383471494%_))
                                                            (let ((_%$%e471385471500%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%$%hd471383471494%_))))
                      (if (equal? _%$%e471385471500%_ 'unchecked:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl471384471497%_))
                              (let ((_%$%e471386471504%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl471384471497%_))))
                                (let ((_%$%hd471387471508%_
                                       (##car _%$%e471386471504%_))
                                      (_%$%tl471388471511%_
                                       (##cdr _%$%e471386471504%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl471388471511%_))
                                      (let ((_%$%e471389471514%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl471388471511%_))))
                                        (let ((_%$%hd471390471518%_
                                               (##car _%$%e471389471514%_))
                                              (_%$%tl471391471521%_
                                               (##cdr _%$%e471389471514%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-datum?
                                                 _%$%hd471390471518%_))
                                              (let ((_%$%e471392471524%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#stx-e
                                                        _%$%hd471390471518%_))))
                                                (if (equal? _%$%e471392471524%_
                                                            'origin:)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%tl471391471521%_))
                                                        (let ((_%$%e471393471528%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%tl471391471521%_))))
                  (let ((_%$%hd471394471532%_ (##car _%$%e471393471528%_))
                        (_%$%tl471395471535%_ (##cdr _%$%e471393471528%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-null? _%$%tl471395471535%_))
                        (let* ((_%$%g471588471596%_
                                (lambda (_%$%g471589471592%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g471589471592%_))))
                               (_%$%g471587471940%_
                                (lambda (_%$%g471589471600%_)
                                  (let* ((_%$%g471616471624%_
                                          (lambda (_%$%g471617471620%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g471617471620%_))))
                                         (_%$%g471615471936%_
                                          (lambda (_%$%g471617471628%_)
                                            (let* ((_%$%g471644471652%_
                                                    (lambda (_%$%g471645471648%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g471645471648%_))))
                                                   (_%$%g471643471932%_
                                                    (lambda (_%$%g471645471656%_)
                                                      (let* ((_%raw471672%_
                                                              (|gxc[1]#signature->unchecked-signature|
                                                               _%$%hd471293471321%_))
                                                             (_%$%g471675471683%_
                                                              (lambda (_%$%g471676471679%_)
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g471676471679%_))))
                     (_%$%g471674471897%_
                      (lambda (_%$%g471676471687%_)
                        (let* ((_%$%g471704471730%_
                                (lambda (_%$%g471705471726%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g471705471726%_))))
                               (_%$%g471703471893%_
                                (lambda (_%$%g471705471734%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%g471705471734%_))
                                      (let ((_g474587_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%g471705471734%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target471708471737%_
                                                 (##values-ref _g474587_ 0))
                                                (_%$%tl471710471740%_
                                                 (##values-ref _g474587_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl471710471740%_))
                                                (letrec ((_%$%loop471711471743%_
                                                          (lambda (_%$%hd471709471747%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%pred471715471750%_
                           _%$%pos471716471751%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd471709471747%_))
                        (let ((_%$%e471712471753%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd471709471747%_))))
                          (let ((_%$%lp-hd471713471757%_
                                 (##car _%$%e471712471753%_))
                                (_%$%lp-tl471714471760%_
                                 (##cdr _%$%e471712471753%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd471713471757%_))
                                (let ((_%$%e471719471763%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd471713471757%_))))
                                  (let ((_%$%hd471720471767%_
                                         (##car _%$%e471719471763%_))
                                        (_%$%tl471721471770%_
                                         (##cdr _%$%e471719471763%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl471721471770%_))
                                        (let ((_%$%e471722471773%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl471721471770%_))))
                                          (let ((_%$%hd471723471777%_
                                                 (##car _%$%e471722471773%_))
                                                (_%$%tl471724471780%_
                                                 (##cdr _%$%e471722471773%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl471724471780%_))
                                                (let ((__tmp474589
                                                       (cons _%$%hd471723471777%_
                                                             _%$%pred471715471750%_))
                                                      (__tmp474588
                                                       (cons _%$%hd471720471767%_
                                                             _%$%pos471716471751%_)))
                                                  (declare (not safe))
                                                  (_%$%loop471711471743%_
                                                   _%$%lp-tl471714471760%_
                                                   __tmp474589
                                                   __tmp474588))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471704471730%_
                                                   _%$%g471705471734%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471704471730%_
                                           _%$%g471705471734%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471704471730%_ _%$%g471705471734%_)))))
                        (let ((_%$%pred471717471783%_
                               (reverse _%$%pred471715471750%_))
                              (_%$%pos471718471785%_
                               (reverse _%$%pos471716471751%_)))
                          (let* ((_%$%g471806471814%_
                                  (lambda (_%$%g471807471810%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g471807471810%_))))
                                 (_%$%g471805471847%_
                                  (lambda (_%$%g471807471818%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'begin))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'declare-type))
                                                      (cons _%$%hd471134471177%_
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0
                                   '#f
                                   'make-!primitive-lambda))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd471290471311%_ '()))
                                      (cons '#f
                                            (cons 'signature:
                                                  (cons (cons _%$%hd471359471412%_
                                                              (cons 'arguments:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g471589471600%_
                                  (cons 'return:
                                        (cons _%$%g471617471628%_
                                              (cons 'effect:
                                                    (cons _%$%hd471380471484%_
                                                          (cons 'unchecked:
                                                                (cons _%$%g471645471656%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons 'origin:
                                    (cons _%$%hd471394471532%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons _%$%g471676471687%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#syntax-check-splice-targets
                                                           _%$%pred471717471783%_
                                                           _%$%pos471718471785%_))
                                                        (let ((__tmp474591
                                                               (lambda (_%$%g471835471839%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g471836471842%_
                                _%$%g471837471844%_)
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-inference-rules))
                                     (cons (cons _%$%hd471134471177%_
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'argument-predicate))
                     (cons _%$%hd471134471177%_
                           (cons _%$%hd471290471311%_
                                 (cons _%$%g471836471842%_
                                       (cons _%$%g471835471839%_ '())))))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))
                               _%$%g471837471844%_)))
                      (__tmp474590 (cons _%$%g471807471818%_ '())))
                  (declare (not safe))
                  (foldr__1
                   __tmp474591
                   __tmp474590
                   _%$%pred471717471783%_
                   _%$%pos471718471785%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp474592
                                  (let ((_%$e471851%_
                                         (let ()
                                           (declare (not safe))
                                           (_%predicate471119%_
                                            _%$%hd471140471197%_))))
                                    (if _%$e471851%_
                                        (let* ((_%p471855%_ _%$e471851%_)
                                               (_%$%g471858471866%_
                                                (lambda (_%$%g471859471862%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g471859471862%_))))
                                               (_%$%g471857471887%_
                                                (lambda (_%$%g471859471870%_)
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'declare-inference-rules))
                                                        (cons (cons _%$%hd471134471177%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0
                                           '#f
                                           'result-predicate))
                                        (cons _%$%hd471134471177%_
                                              (cons _%$%hd471290471311%_
                                                    (cons _%$%g471859471870%_
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g471857471887%_ _%p471855%_))
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'begin))
                                              '())))))
                            (declare (not safe))
                            (_%$%g471805471847%_ __tmp474592)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop471711471743%_
                                                     _%$%target471708471737%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471704471730%_
                                                   _%$%g471705471734%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g471704471730%_
                                         _%$%g471705471734%_))))))
                          (declare (not safe))
                          (_%$%g471703471893%_ _%checks471280%_))))
                     (__tmp474593
                      (if _%raw471672%_
                          (let* ((_%$%g471901471909%_
                                  (lambda (_%$%g471902471905%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g471902471905%_))))
                                 (_%$%g471900471928%_
                                  (lambda (_%$%g471902471913%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'declare-type))
                                          (cons _%$%g471902471913%_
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
                                (cons _%$%hd471290471311%_ '()))
                          (cons '#f
                                (cons 'signature:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'make-!signature))
                                                  (cons 'return:
                                                        (cons _%$%g471617471628%_
                                                              (cons 'effect:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd471380471484%_
                                  (cons 'origin:
                                        (cons _%$%hd471394471532%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp474594
                                  (let ()
                                    (declare (not safe))
                                    (gx#stx-car _%raw471672%_))))
                            (declare (not safe))
                            (_%$%g471900471928%_ __tmp474594))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                '()))))
                (declare (not safe))
                (_%$%g471674471897%_ __tmp474593))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp474595
                                                    (if (pair? _%checks471280%_)
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons '#f '()))
                _%$%hd471387471508%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g471643471932%_
                                               __tmp474595))))
                                         (__tmp474596
                                          (let ()
                                            (declare (not safe))
                                            (_%project471122%_
                                             _%$%hd471140471197%_))))
                                    (declare (not safe))
                                    (_%$%g471615471936%_ __tmp474596))))
                               (__tmp474597
                                (if (pair? _%checks471280%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'list))
                                          (map _%project471122%_
                                               _%args471263%_))
                                    _%$%hd471366471436%_)))
                          (declare (not safe))
                          (_%$%g471587471940%_ __tmp474597))
                        (let ()
                          (declare (not safe))
                          (_%$%g471350471401%_ _%$%g471351471405%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g471350471401%_ _%$%g471351471405%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g471350471401%_
                                                       _%$%g471351471405%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471350471401%_
                                                 _%$%g471351471405%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g471350471401%_
                                         _%$%g471351471405%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g471350471401%_ _%$%g471351471405%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g471350471401%_ _%$%g471351471405%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g471350471401%_ _%$%g471351471405%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g471350471401%_
                                                       _%$%g471351471405%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g471350471401%_
                                               _%$%g471351471405%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471350471401%_
                                           _%$%g471351471405%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g471350471401%_
                                     _%$%g471351471405%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g471350471401%_ _%$%g471351471405%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g471350471401%_ _%$%g471351471405%_)))
              (let ()
                (declare (not safe))
                (_%$%g471350471401%_ _%$%g471351471405%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471350471401%_
                                                   _%$%g471351471405%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471350471401%_
                                           _%$%g471351471405%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471350471401%_ _%$%g471351471405%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g471350471401%_ _%$%g471351471405%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g471350471401%_ _%$%g471351471405%_)))))
              (let ()
                (declare (not safe))
                (_%$%g471350471401%_ _%$%g471351471405%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g471350471401%_
                                                 _%$%g471351471405%_))))))
                                  (declare (not safe))
                                  (_%$%g471349471944%_ _%$%hd471293471321%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471285471300%_ _%$%g471286471304%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g471285471300%_ _%$%g471286471304%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g471285471300%_ _%$%g471286471304%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp474598
                                                  (|gxc[1]#parse-signature|
                                                   _%stx471116%_
                                                   _%$%hd471134471177%_
                                                   (cons _%domains471266%_
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%nominal471121%_ _%$%hd471140471197%_))
                       (let ((__tmp474599
                              (lambda (_%$%g471951471954%_ _%$%g471952471957%_)
                                (cons _%$%g471951471954%_
                                      _%$%g471952471957%_))))
                         (declare (not safe))
                         (foldr__0
                          __tmp474599
                          '()
                          _%$%option471150471228%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g471284471948%_
                                             __tmp474598))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop471145471209%_
                               _%$%target471142471203%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g471124471156%_ _%$%g471125471160%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g471124471156%_ _%$%g471125471160%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g471124471156%_
                                                   _%$%g471125471160%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g471124471156%_
                                           _%$%g471125471160%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g471124471156%_ _%$%g471125471160%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g471124471156%_ _%$%g471125471160%_))))))
            (declare (not safe))
            (_%$%g471123471960%_ _%stx471116%_)))))
    (define |gxc[:0:]#declare-primitive-case-lambda|
      (lambda (_%stx472272%_)
        (let* ((_%$%g472275472299%_
                (lambda (_%$%g472276472295%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g472276472295%_))))
               (_%$%g472274473174%_
                (lambda (_%$%g472276472303%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g472276472303%_))
                      (let ((_%$%e472279472306%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g472276472303%_))))
                        (let ((_%$%hd472280472310%_
                               (##car _%$%e472279472306%_))
                              (_%$%tl472281472313%_
                               (##cdr _%$%e472279472306%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl472281472313%_))
                              (let ((_%$%e472282472316%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl472281472313%_))))
                                (let ((_%$%hd472283472320%_
                                       (##car _%$%e472282472316%_))
                                      (_%$%tl472284472323%_
                                       (##cdr _%$%e472282472316%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl472284472323%_))
                                      (let ((_g474600_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl472284472323%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target472285472326%_
                                                 (##values-ref _g474600_ 0))
                                                (_%$%tl472287472329%_
                                                 (##values-ref _g474600_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl472287472329%_))
                                                (letrec ((_%$%loop472288472332%_
                                                          (lambda (_%$%hd472286472336%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%case-signature472292472339%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd472286472336%_))
                        (let ((_%$%e472289472341%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd472286472336%_))))
                          (let ((_%$%lp-hd472290472345%_
                                 (##car _%$%e472289472341%_))
                                (_%$%lp-tl472291472348%_
                                 (##cdr _%$%e472289472341%_)))
                            (let ((__tmp474601
                                   (cons _%$%lp-hd472290472345%_
                                         _%$%case-signature472292472339%_)))
                              (declare (not safe))
                              (_%$%loop472288472332%_
                               _%$%lp-tl472291472348%_
                               __tmp474601))))
                        (let ((_%$%case-signature472293472351%_
                               (reverse _%$%case-signature472292472339%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#identifier? _%$%hd472283472320%_))
                              (let* ((_%signatures472387%_
                                      (map (lambda (_%$%g472373472375%_)
                                             (|gxc[1]#parse-signature|
                                              _%stx472272%_
                                              _%$%hd472283472320%_
                                              _%$%g472373472375%_))
                                           (let ((__tmp474602
                                                  (lambda (_%$%g472378472381%_
                                                           _%$%g472379472384%_)
                                                    (cons _%$%g472378472381%_
                                                          _%$%g472379472384%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp474602
                                              '()
                                              _%$%case-signature472293472351%_))))
                                     (_%$%g472390472416%_
                                      (lambda (_%$%g472391472412%_)
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g472391472412%_))))
                                     (_%$%g472389473170%_
                                      (lambda (_%$%g472391472420%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair/null?
                                               _%$%g472391472420%_))
                                            (let ((_g474603_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-split-splice
                                                      _%$%g472391472420%_
                                                      '0))))
                                              (begin
                                                #!void
                                                (let ((_%$%target472394472423%_
                                                       (##values-ref
                                                        _g474603_
                                                        0))
                                                      (_%$%tl472396472426%_
                                                       (##values-ref
                                                        _g474603_
                                                        1)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472396472426%_))
                                                      (letrec ((_%$%loop472397472429%_
                                                                (lambda (_%$%hd472395472433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%sig472401472436%_
                                 _%$%arity472402472437%_)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd472395472433%_))
                              (let ((_%$%e472398472439%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd472395472433%_))))
                                (let ((_%$%lp-hd472399472443%_
                                       (##car _%$%e472398472439%_))
                                      (_%$%lp-tl472400472446%_
                                       (##cdr _%$%e472398472439%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%lp-hd472399472443%_))
                                      (let ((_%$%e472405472449%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%lp-hd472399472443%_))))
                                        (let ((_%$%hd472406472453%_
                                               (##car _%$%e472405472449%_))
                                              (_%$%tl472407472456%_
                                               (##cdr _%$%e472405472449%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl472407472456%_))
                                              (let ((_%$%e472408472459%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl472407472456%_))))
                                                (let ((_%$%hd472409472463%_
                                                       (##car _%$%e472408472459%_))
                                                      (_%$%tl472410472466%_
                                                       (##cdr _%$%e472408472459%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl472410472466%_))
                                                      (let ((__tmp474605
                                                             (cons _%$%hd472409472463%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%sig472401472436%_))
                    (__tmp474604
                     (cons _%$%hd472406472453%_ _%$%arity472402472437%_)))
                (declare (not safe))
                (_%$%loop472397472429%_
                 _%$%lp-tl472400472446%_
                 __tmp474605
                 __tmp474604))
              (let ()
                (declare (not safe))
                (_%$%g472390472416%_ _%$%g472391472420%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g472390472416%_
                                                 _%$%g472391472420%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472390472416%_
                                         _%$%g472391472420%_)))))
                              (let ((_%$%sig472403472469%_
                                     (reverse _%$%sig472401472436%_))
                                    (_%$%arity472404472471%_
                                     (reverse _%$%arity472402472437%_)))
                                (let* ((_%$%g472492472500%_
                                        (lambda (_%$%g472493472496%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g472493472496%_))))
                                       (_%$%g472491473155%_
                                        (lambda (_%$%g472493472504%_)
                                          (let* ((_%$%g472520472528%_
                                                  (lambda (_%$%g472521472524%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g472521472524%_))))
                                                 (_%$%g472519472550%_
                                                  (lambda (_%$%g472521472532%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'begin))
                                                          (cons _%$%g472493472504%_
                                                                (cons _%$%g472521472532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp474606
                                                  (let ((_g474607_
                                                         (let _%loop472554%_ ((_%rest472557%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%signatures472387%_)
                                      (_%unchecked-proc472559%_ '#f)
                                      (_%unchecked-clauses472560%_ '()))
                   (let* ((_%$%rest472561472569%_ _%rest472557%_)
                          (_%$%else472563472581%_
                           (lambda ()
                             (values _%unchecked-proc472559%_
                                     (reverse! _%unchecked-clauses472560%_))))
                          (_%$%K472565473022%_
                           (lambda (_%rest472585%_ _%hd472587%_)
                             (let* ((_%$%g472589472676%_
                                     (lambda (_%$%g472590472672%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g472590472672%_))))
                                    (_%$%g472588473018%_
                                     (lambda (_%$%g472590472680%_)
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%g472590472680%_))
                                           (let ((_%$%e472597472683%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%g472590472680%_))))
                                             (let ((_%$%hd472598472687%_
                                                    (##car _%$%e472597472683%_))
                                                   (_%$%tl472599472690%_
                                                    (##cdr _%$%e472597472683%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-pair?
                                                      _%$%tl472599472690%_))
                                                   (let ((_%$%e472600472693%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-e
                                                             _%$%tl472599472690%_))))
                                                     (let ((_%$%hd472601472697%_
                                                            (##car _%$%e472600472693%_))
                                                           (_%$%tl472602472700%_
                                                            (##cdr _%$%e472600472693%_)))
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%hd472601472697%_))
                                                           (let ((_%$%e472603472703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%hd472601472697%_))))
                     (let ((_%$%hd472604472707%_ (##car _%$%e472603472703%_))
                           (_%$%tl472605472710%_ (##cdr _%$%e472603472703%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%tl472605472710%_))
                           (let ((_%$%e472606472713%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%tl472605472710%_))))
                             (let ((_%$%hd472607472717%_
                                    (##car _%$%e472606472713%_))
                                   (_%$%tl472608472720%_
                                    (##cdr _%$%e472606472713%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#stx-datum? _%$%hd472607472717%_))
                                   (let ((_%$%e472609472723%_
                                          (let ()
                                            (declare (not safe))
                                            (gx#stx-e _%$%hd472607472717%_))))
                                     (if (equal? _%$%e472609472723%_
                                                 'arguments:)
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl472608472720%_))
                                             (let ((_%$%e472610472727%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl472608472720%_))))
                                               (let ((_%$%hd472611472731%_
                                                      (##car _%$%e472610472727%_))
                                                     (_%$%tl472612472734%_
                                                      (##cdr _%$%e472610472727%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%hd472611472731%_))
                                                     (let ((_%$%e472613472737%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%hd472611472731%_))))
                                                       (let ((_%$%hd472614472741%_
                                                              (##car _%$%e472613472737%_))
                                                             (_%$%tl472615472744%_
                                                              (##cdr _%$%e472613472737%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#identifier? _%$%hd472614472741%_))
                     (if (let ((__tmp474608 |gxc[1]#_g474609_|))
                           (declare (not safe))
                           (gx#free-identifier=?
                            __tmp474608
                            _%$%hd472614472741%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl472615472744%_))
                             (let ((_%$%e472616472747%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl472615472744%_))))
                               (let ((_%$%hd472617472751%_
                                      (##car _%$%e472616472747%_))
                                     (_%$%tl472618472754%_
                                      (##cdr _%$%e472616472747%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-null? _%$%tl472618472754%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl472612472734%_))
                                         (let ((_%$%e472619472757%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl472612472734%_))))
                                           (let ((_%$%hd472620472761%_
                                                  (##car _%$%e472619472757%_))
                                                 (_%$%tl472621472764%_
                                                  (##cdr _%$%e472619472757%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-datum?
                                                    _%$%hd472620472761%_))
                                                 (let ((_%$%e472622472767%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#stx-e
                                                           _%$%hd472620472761%_))))
                                                   (if (equal? _%$%e472622472767%_
                                                               'return:)
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%tl472621472764%_))
                                                           (let ((_%$%e472623472771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%tl472621472764%_))))
                     (let ((_%$%hd472624472775%_ (##car _%$%e472623472771%_))
                           (_%$%tl472625472778%_ (##cdr _%$%e472623472771%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%hd472624472775%_))
                           (let ((_%$%e472626472781%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%hd472624472775%_))))
                             (let ((_%$%hd472627472785%_
                                    (##car _%$%e472626472781%_))
                                   (_%$%tl472628472788%_
                                    (##cdr _%$%e472626472781%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#identifier? _%$%hd472627472785%_))
                                   (if (let ((__tmp474610 |gxc[1]#_g474611_|))
                                         (declare (not safe))
                                         (gx#free-identifier=?
                                          __tmp474610
                                          _%$%hd472627472785%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl472628472788%_))
                                           (let ((_%$%e472629472791%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl472628472788%_))))
                                             (let ((_%$%hd472630472795%_
                                                    (##car _%$%e472629472791%_))
                                                   (_%$%tl472631472798%_
                                                    (##cdr _%$%e472629472791%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-null?
                                                      _%$%tl472631472798%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl472625472778%_))
                                                       (let ((_%$%e472632472801%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl472625472778%_))))
                 (let ((_%$%hd472633472805%_ (##car _%$%e472632472801%_))
                       (_%$%tl472634472808%_ (##cdr _%$%e472632472801%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-datum? _%$%hd472633472805%_))
                       (let ((_%$%e472635472811%_
                              (let ()
                                (declare (not safe))
                                (gx#stx-e _%$%hd472633472805%_))))
                         (if (equal? _%$%e472635472811%_ 'effect:)
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%tl472634472808%_))
                                 (let ((_%$%e472636472815%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%tl472634472808%_))))
                                   (let ((_%$%hd472637472819%_
                                          (##car _%$%e472636472815%_))
                                         (_%$%tl472638472822%_
                                          (##cdr _%$%e472636472815%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%hd472637472819%_))
                                         (let ((_%$%e472639472825%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%hd472637472819%_))))
                                           (let ((_%$%hd472640472829%_
                                                  (##car _%$%e472639472825%_))
                                                 (_%$%tl472641472832%_
                                                  (##cdr _%$%e472639472825%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#identifier?
                                                    _%$%hd472640472829%_))
                                                 (if (let ((__tmp474612
                                                            |gxc[1]#_g474613_|))
                                                       (declare (not safe))
                                                       (gx#free-identifier=?
                                                        __tmp474612
                                                        _%$%hd472640472829%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-pair?
                                                            _%$%tl472641472832%_))
                                                         (let ((_%$%e472642472835%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#syntax-e _%$%tl472641472832%_))))
                   (let ((_%$%hd472643472839%_ (##car _%$%e472642472835%_))
                         (_%$%tl472644472842%_ (##cdr _%$%e472642472835%_)))
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-null? _%$%tl472644472842%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl472638472822%_))
                             (let ((_%$%e472645472845%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl472638472822%_))))
                               (let ((_%$%hd472646472849%_
                                      (##car _%$%e472645472845%_))
                                     (_%$%tl472647472852%_
                                      (##cdr _%$%e472645472845%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-datum? _%$%hd472646472849%_))
                                     (let ((_%$%e472648472855%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-e
                                               _%$%hd472646472849%_))))
                                       (if (equal? _%$%e472648472855%_
                                                   'unchecked:)
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#stx-pair?
                                                  _%$%tl472647472852%_))
                                               (let ((_%$%e472649472859%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#syntax-e
                                                         _%$%tl472647472852%_))))
                                                 (let ((_%$%hd472650472863%_
                                                        (##car _%$%e472649472859%_))
                                                       (_%$%tl472651472866%_
                                                        (##cdr _%$%e472649472859%_)))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%hd472650472863%_))
                                                       (let ((_%$%e472652472869%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%hd472650472863%_))))
                 (let ((_%$%hd472653472873%_ (##car _%$%e472652472869%_))
                       (_%$%tl472654472876%_ (##cdr _%$%e472652472869%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#identifier? _%$%hd472653472873%_))
                       (if (let ((__tmp474614 |gxc[1]#_g474615_|))
                             (declare (not safe))
                             (gx#free-identifier=?
                              __tmp474614
                              _%$%hd472653472873%_))
                           (if (let ()
                                 (declare (not safe))
                                 (gx#stx-pair? _%$%tl472654472876%_))
                               (let ((_%$%e472655472879%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-e _%$%tl472654472876%_))))
                                 (let ((_%$%hd472656472883%_
                                        (##car _%$%e472655472879%_))
                                       (_%$%tl472657472886%_
                                        (##cdr _%$%e472655472879%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-null? _%$%tl472657472886%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl472651472866%_))
                                           (let ((_%$%e472658472889%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl472651472866%_))))
                                             (let ((_%$%hd472659472893%_
                                                    (##car _%$%e472658472889%_))
                                                   (_%$%tl472660472896%_
                                                    (##cdr _%$%e472658472889%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-datum?
                                                      _%$%hd472659472893%_))
                                                   (let ((_%$%e472661472899%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-e
                                                             _%$%hd472659472893%_))))
                                                     (if (equal? _%$%e472661472899%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'origin:)
                 (if (let ()
                       (declare (not safe))
                       (gx#stx-pair? _%$%tl472660472896%_))
                     (let ((_%$%e472662472903%_
                            (let ()
                              (declare (not safe))
                              (gx#syntax-e _%$%tl472660472896%_))))
                       (let ((_%$%hd472663472907%_ (##car _%$%e472662472903%_))
                             (_%$%tl472664472910%_
                              (##cdr _%$%e472662472903%_)))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%hd472663472907%_))
                             (let ((_%$%e472665472913%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%hd472663472907%_))))
                               (let ((_%$%hd472666472917%_
                                      (##car _%$%e472665472913%_))
                                     (_%$%tl472667472920%_
                                      (##cdr _%$%e472665472913%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#identifier? _%$%hd472666472917%_))
                                     (if (let ((__tmp474616
                                                |gxc[1]#_g474617_|))
                                           (declare (not safe))
                                           (gx#free-identifier=?
                                            __tmp474616
                                            _%$%hd472666472917%_))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl472667472920%_))
                                             (let ((_%$%e472668472923%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl472667472920%_))))
                                               (let ((_%$%hd472669472927%_
                                                      (##car _%$%e472668472923%_))
                                                     (_%$%tl472670472930%_
                                                      (##cdr _%$%e472668472923%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-null?
                                                        _%$%tl472670472930%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-null?
                                                            _%$%tl472664472910%_))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl472602472700%_))
                     (let ((_%clause473010%_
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
                                              (cons _%$%hd472598472687%_ '()))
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
                                          (cons _%$%hd472630472795%_ '()))
                                    (cons 'effect:
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'quote))
                                                      (cons _%$%hd472643472839%_
                                                            '()))
                                                (cons 'origin:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd472669472927%_ '()))
                    '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%unchecked473012%_
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%hd472656472883%_))))
                       (let ((__tmp474619
                              (let ((_%$e473014%_ _%unchecked473012%_))
                                (if _%$e473014%_
                                    _%$e473014%_
                                    _%unchecked-proc472559%_)))
                             (__tmp474618
                              (cons _%clause473010%_
                                    _%unchecked-clauses472560%_)))
                         (declare (not safe))
                         (_%loop472554%_
                          _%rest472585%_
                          __tmp474619
                          __tmp474618)))
                     (let ()
                       (declare (not safe))
                       (_%$%g472589472676%_ _%$%g472590472680%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g472589472676%_ _%$%g472590472680%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472589472676%_
                                                        _%$%g472590472680%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g472589472676%_
                                                _%$%g472590472680%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472589472676%_
                                            _%$%g472590472680%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472589472676%_
                                        _%$%g472590472680%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472589472676%_ _%$%g472590472680%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g472589472676%_ _%$%g472590472680%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g472589472676%_ _%$%g472590472680%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472589472676%_
                                                      _%$%g472590472680%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472589472676%_
                                              _%$%g472590472680%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g472589472676%_
                                          _%$%g472590472680%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g472589472676%_ _%$%g472590472680%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g472589472676%_ _%$%g472590472680%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g472589472676%_ _%$%g472590472680%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g472589472676%_ _%$%g472590472680%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g472589472676%_
                                                  _%$%g472590472680%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472589472676%_
                                              _%$%g472590472680%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472589472676%_
                                        _%$%g472590472680%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472589472676%_ _%$%g472590472680%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g472589472676%_ _%$%g472590472680%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g472589472676%_ _%$%g472590472680%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472589472676%_
                                                        _%$%g472590472680%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g472589472676%_
                                                    _%$%g472590472680%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472589472676%_
                                            _%$%g472590472680%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g472589472676%_ _%$%g472590472680%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g472589472676%_ _%$%g472590472680%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%g472589472676%_ _%$%g472590472680%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g472589472676%_ _%$%g472590472680%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472589472676%_
                                                      _%$%g472590472680%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472589472676%_
                                              _%$%g472590472680%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g472589472676%_
                                          _%$%g472590472680%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g472589472676%_
                                      _%$%g472590472680%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g472589472676%_ _%$%g472590472680%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g472589472676%_ _%$%g472590472680%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g472589472676%_ _%$%g472590472680%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g472589472676%_
                                                    _%$%g472590472680%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472589472676%_
                                            _%$%g472590472680%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g472589472676%_
                                        _%$%g472590472680%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g472589472676%_ _%$%g472590472680%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g472589472676%_ _%$%g472590472680%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g472589472676%_ _%$%g472590472680%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g472589472676%_
                                                        _%$%g472590472680%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g472589472676%_
                                                _%$%g472590472680%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g472589472676%_
                                            _%$%g472590472680%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g472589472676%_
                                      _%$%g472590472680%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g472589472676%_ _%$%g472590472680%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g472589472676%_ _%$%g472590472680%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g472589472676%_
                                                      _%$%g472590472680%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g472589472676%_
                                              _%$%g472590472680%_))))))
                               (declare (not safe))
                               (_%$%g472588473018%_ _%hd472587%_)))))
                     (if (pair? _%$%rest472561472569%_)
                         (let ((_%$%hd472566473026%_
                                (##car _%$%rest472561472569%_))
                               (_%$%tl472567473029%_
                                (##cdr _%$%rest472561472569%_)))
                           (let* ((_%hd473032%_ _%$%hd472566473026%_)
                                  (_%rest473035%_ _%$%tl472567473029%_))
                             (declare (not safe))
                             (_%$%K472565473022%_
                              _%rest473035%_
                              _%hd473032%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else472563472581%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%unchecked-proc473038%_
                                                             (##values-ref
                                                              _g474607_
                                                              0))
                                                            (_%unchecked-clauses473040%_
                                                             (##values-ref
                                                              _g474607_
                                                              1)))
                                                        (if _%unchecked-proc473038%_
                                                            (let* ((_%$%g473042473066%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g473043473062%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g473043473062%_))))
                           (_%$%g473041473151%_
                            (lambda (_%$%g473043473070%_)
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%g473043473070%_))
                                  (let ((_%$%e473046473073%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e _%$%g473043473070%_))))
                                    (let ((_%$%hd473047473077%_
                                           (##car _%$%e473046473073%_))
                                          (_%$%tl473048473080%_
                                           (##cdr _%$%e473046473073%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl473048473080%_))
                                          (let ((_%$%e473049473083%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl473048473080%_))))
                                            (let ((_%$%hd473050473087%_
                                                   (##car _%$%e473049473083%_))
                                                  (_%$%tl473051473090%_
                                                   (##cdr _%$%e473049473083%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair/null?
                                                     _%$%hd473050473087%_))
                                                  (let ((_g474620_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-split-splice
                                                            _%$%hd473050473087%_
                                                            '0))))
                                                    (begin
                                                      #!void
                                                      (let ((_%$%target473052473093%_
                                                             (##values-ref
                                                              _g474620_
                                                              0))
                                                            (_%$%tl473054473096%_
                                                             (##values-ref
                                                              _g474620_
                                                              1)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl473054473096%_))
                                                            (letrec ((_%$%loop473055473099%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd473053473103%_
                                       _%$%clause473059473106%_)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%hd473053473103%_))
                                    (let ((_%$%e473056473108%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%hd473053473103%_))))
                                      (let ((_%$%lp-hd473057473112%_
                                             (##car _%$%e473056473108%_))
                                            (_%$%lp-tl473058473115%_
                                             (##cdr _%$%e473056473108%_)))
                                        (let ((__tmp474621
                                               (cons _%$%lp-hd473057473112%_
                                                     _%$%clause473059473106%_)))
                                          (declare (not safe))
                                          (_%$%loop473055473099%_
                                           _%$%lp-tl473058473115%_
                                           __tmp474621))))
                                    (let ((_%$%clause473060473118%_
                                           (reverse _%$%clause473059473106%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl473051473090%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'declare-type))
                                                (cons _%$%hd473047473077%_
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0
                             '#f
                             'make-!primitive-case-lambda))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f '@list))
                                      (let ((__tmp474622
                                             (lambda (_%$%g473142473145%_
                                                      _%$%g473143473148%_)
                                               (cons _%$%g473142473145%_
                                                     _%$%g473143473148%_))))
                                        (declare (not safe))
                                        (foldr__0
                                         __tmp474622
                                         '()
                                         _%$%clause473060473118%_)))
                                '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g473042473066%_
                                             _%$%g473043473070%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop473055473099%_ _%$%target473052473093%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g473042473066%_ _%$%g473043473070%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g473042473066%_
                                                     _%$%g473043473070%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g473042473066%_
                                             _%$%g473043473070%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g473042473066%_
                                     _%$%g473043473070%_)))))
                           (__tmp474623
                            (list _%unchecked-proc473038%_
                                  _%unchecked-clauses473040%_)))
                      (declare (not safe))
                      (_%$%g473041473151%_ __tmp474623))
                    '(begin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g472519472550%_
                                             __tmp474606))))
                                       (__tmp474624
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'declare-type))
                                              (cons _%$%hd472283472320%_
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
                                         _%$%sig472403472469%_
                                         _%$%arity472404472471%_))
                                      (let ((__tmp474625
                                             (lambda (_%$%g473158473162%_
                                                      _%$%g473159473165%_
                                                      _%$%g473160473167%_)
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
                               (cons _%$%g473159473165%_ '()))
                         (cons '#f
                               (cons 'signature:
                                     (cons _%$%g473158473162%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g473160473167%_))))
                                        (declare (not safe))
                                        (foldr__1
                                         __tmp474625
                                         '()
                                         _%$%sig472403472469%_
                                         _%$%arity472404472471%_))))
                              '()))
                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g472491473155%_ __tmp474624)))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop472397472429%_ _%$%target472394472423%_ '() '())))
              (let ()
                (declare (not safe))
                (_%$%g472390472416%_ _%$%g472391472420%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g472390472416%_
                                               _%$%g472391472420%_))))))
                                (declare (not safe))
                                (_%$%g472389473170%_ _%signatures472387%_))
                              (let ()
                                (declare (not safe))
                                (_%$%g472275472299%_
                                 _%$%g472276472303%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop472288472332%_
                                                     _%$%target472285472326%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g472275472299%_
                                                   _%$%g472276472303%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g472275472299%_
                                         _%$%g472276472303%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g472275472299%_ _%$%g472276472303%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g472275472299%_ _%$%g472276472303%_))))))
          (declare (not safe))
          (_%$%g472274473174%_ _%stx472272%_))))
    (define |gxc[:0:]#declare-builtin-class|
      (lambda (_%$stx473182%_)
        (let* ((_%__stx474386474388%_ _%$stx473182%_)
               (_%$%g473188473248%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474386474388%_)))))
          (let ((_%__kont474389474390%_
                 (lambda (_%$%g473190473470%_ _%$%g473191473472%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473191473472%_ '()))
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
                                                       (cons _%$%g473191473472%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473190473470%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f '@list))
                           '())
                     (cons '#f
                           (cons '#f (cons '#f (cons '#t (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont474391474392%_
                 (lambda (_%$%g473205473395%_
                          _%$%g473206473397%_
                          _%$%g473207473398%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473207473398%_ '()))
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
                                                       (cons _%$%g473207473398%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473206473397%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g473205473395%_ '()))
                     (cons '#f
                           (cons '#f (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont474393474394%_
                 (lambda (_%$%g473224473309%_
                          _%$%g473225473311%_
                          _%$%g473226473312%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g473226473312%_ '()))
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
                                                       (cons _%$%g473226473312%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g473225473311%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g473224473309%_ '()))
                     (cons '#f
                           (cons '#t (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match474481474482%_
                    (lambda (_%$%e473227473255%_
                             _%$%hd473228473259%_
                             _%$%tl473229473262%_
                             _%$%e473230473265%_
                             _%$%hd473231473269%_
                             _%$%tl473232473272%_
                             _%$%e473233473275%_)
                      (if (equal? _%$%e473233473275%_ 'struct:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl473232473272%_))
                              (let ((_%$%e473234473279%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl473232473272%_))))
                                (let ((_%$%tl473236473286%_
                                       (##cdr _%$%e473234473279%_))
                                      (_%$%hd473235473283%_
                                       (##car _%$%e473234473279%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl473236473286%_))
                                      (let ((_%$%e473237473289%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl473236473286%_))))
                                        (let ((_%$%tl473239473296%_
                                               (##cdr _%$%e473237473289%_))
                                              (_%$%hd473238473293%_
                                               (##car _%$%e473237473289%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473239473296%_))
                                              (let ((_%$%e473240473299%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473239473296%_))))
                                                (let ((_%$%tl473242473306%_
                                                       (##cdr _%$%e473240473299%_))
                                                      (_%$%hd473241473303%_
                                                       (##car _%$%e473240473299%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473242473306%_))
                                                      (_%__kont474393474394%_
                                                       _%$%hd473241473303%_
                                                       _%$%hd473238473293%_
                                                       _%$%hd473235473283%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g473188473248%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g473188473248%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473188473248%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473188473248%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g473188473248%_)))))
                   (_%__match474443474444%_
                    (lambda (_%$%e473208473341%_
                             _%$%hd473209473345%_
                             _%$%tl473210473348%_
                             _%$%e473211473351%_
                             _%$%hd473212473355%_
                             _%$%tl473213473358%_
                             _%$%e473214473361%_)
                      (if (equal? _%$%e473214473361%_ 'class:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl473213473358%_))
                              (let ((_%$%e473215473365%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl473213473358%_))))
                                (let ((_%$%tl473217473372%_
                                       (##cdr _%$%e473215473365%_))
                                      (_%$%hd473216473369%_
                                       (##car _%$%e473215473365%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl473217473372%_))
                                      (let ((_%$%e473218473375%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl473217473372%_))))
                                        (let ((_%$%tl473220473382%_
                                               (##cdr _%$%e473218473375%_))
                                              (_%$%hd473219473379%_
                                               (##car _%$%e473218473375%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl473220473382%_))
                                              (let ((_%$%e473221473385%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl473220473382%_))))
                                                (let ((_%$%tl473223473392%_
                                                       (##cdr _%$%e473221473385%_))
                                                      (_%$%hd473222473389%_
                                                       (##car _%$%e473221473385%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl473223473392%_))
                                                      (_%__kont474391474392%_
                                                       _%$%hd473222473389%_
                                                       _%$%hd473219473379%_
                                                       _%$%hd473216473369%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g473188473248%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g473188473248%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g473188473248%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473188473248%_)))
                          (_%__match474481474482%_
                           _%$%e473208473341%_
                           _%$%hd473209473345%_
                           _%$%tl473210473348%_
                           _%$%e473211473351%_
                           _%$%hd473212473355%_
                           _%$%tl473213473358%_
                           _%$%e473214473361%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx474386474388%_))
                  (let ((_%$%e473192473426%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx474386474388%_))))
                    (let ((_%$%tl473194473433%_ (##cdr _%$%e473192473426%_))
                          (_%$%hd473193473430%_ (##car _%$%e473192473426%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl473194473433%_))
                          (let ((_%$%e473195473436%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl473194473433%_))))
                            (let ((_%$%tl473197473443%_
                                   (##cdr _%$%e473195473436%_))
                                  (_%$%hd473196473440%_
                                   (##car _%$%e473195473436%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd473196473440%_))
                                  (let ((_%$%e473198473446%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd473196473440%_))))
                                    (if (equal? _%$%e473198473446%_ 'system:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl473197473443%_))
                                            (let ((_%$%e473199473450%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl473197473443%_))))
                                              (let ((_%$%tl473201473457%_
                                                     (##cdr _%$%e473199473450%_))
                                                    (_%$%hd473200473454%_
                                                     (##car _%$%e473199473450%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl473201473457%_))
                                                    (let ((_%$%e473202473460%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl473201473457%_))))
                                                      (let ((_%$%tl473204473467%_
                                                             (##cdr _%$%e473202473460%_))
                                                            (_%$%hd473203473464%_
                                                             (##car _%$%e473202473460%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl473204473467%_))
                                                            (_%__kont474389474390%_
                                                             _%$%hd473203473464%_
                                                             _%$%hd473200473454%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g473188473248%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g473188473248%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g473188473248%_)))
                                        (_%__match474443474444%_
                                         _%$%e473192473426%_
                                         _%$%hd473193473430%_
                                         _%$%tl473194473433%_
                                         _%$%e473195473436%_
                                         _%$%hd473196473440%_
                                         _%$%tl473197473443%_
                                         _%$%e473198473446%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g473188473248%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g473188473248%_)))))
                  (let () (declare (not safe)) (_%$%g473188473248%_))))))))
    (define |gxc[:0:]#declare-builtin-classes|
      (lambda (_%$stx473494%_)
        (let* ((_%$%g473498473518%_
                (lambda (_%$%g473499473514%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g473499473514%_))))
               (_%$%g473497473587%_
                (lambda (_%$%g473499473522%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g473499473522%_))
                      (let ((_%$%e473501473525%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g473499473522%_))))
                        (let ((_%$%hd473502473529%_
                               (##car _%$%e473501473525%_))
                              (_%$%tl473503473532%_
                               (##cdr _%$%e473501473525%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl473503473532%_))
                              (let ((_g474626_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl473503473532%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target473504473535%_
                                         (##values-ref _g474626_ 0))
                                        (_%$%tl473506473538%_
                                         (##values-ref _g474626_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl473506473538%_))
                                        (letrec ((_%$%loop473507473541%_
                                                  (lambda (_%$%hd473505473545%_
                                                           _%$%decl473511473548%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd473505473545%_))
                                                        (let ((_%$%e473508473550%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd473505473545%_))))
                  (let ((_%$%lp-hd473509473554%_ (##car _%$%e473508473550%_))
                        (_%$%lp-tl473510473557%_ (##cdr _%$%e473508473550%_)))
                    (let ((__tmp474627
                           (cons _%$%lp-hd473509473554%_
                                 _%$%decl473511473548%_)))
                      (declare (not safe))
                      (_%$%loop473507473541%_
                       _%$%lp-tl473510473557%_
                       __tmp474627))))
                (let ((_%$%decl473512473560%_
                       (reverse _%$%decl473511473548%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (let ((__tmp474628
                               (lambda (_%$%g473578473581%_
                                        _%$%g473579473584%_)
                                 (cons (cons (let ()
                                               (declare (not safe))
                                               (gx#datum->syntax__0
                                                '#f
                                                'declare-builtin-class))
                                             _%$%g473578473581%_)
                                       _%$%g473579473584%_))))
                          (declare (not safe))
                          (foldr__0
                           __tmp474628
                           '()
                           _%$%decl473512473560%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop473507473541%_
                                             _%$%target473504473535%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g473498473518%_
                                           _%$%g473499473522%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g473498473518%_ _%$%g473499473522%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g473498473518%_ _%$%g473499473522%_))))))
          (declare (not safe))
          (_%$%g473497473587%_ _%$stx473494%_))))))
