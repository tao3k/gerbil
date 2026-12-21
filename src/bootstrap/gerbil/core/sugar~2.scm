(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~Sugar-2[1]#_g23950_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23952_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23953_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24023_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24024_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24039_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24040_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24046_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24047_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24051_|
    (##structure
     gx#syntax-quote::t
     '<...>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24052_|
    (##structure
     gx#syntax-quote::t
     '<>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/sugar~Sugar-2[:0:]#lambda|
      (lambda (_%stx6004%_)
        (letrec ((_%simple-lambda?6007%_
                  (lambda (_%hd9504%_)
                    (gx#stx-andmap gx#identifier? _%hd9504%_)))
                 (_%opt-lambda?6009%_
                  (lambda (_%hd9356%_)
                    (let _%lp9359%_ ((_%rest9362%_ _%hd9356%_)
                                     (_%opt?9364%_ '#f))
                      (let* ((_%__stx2147421476%_ _%rest9362%_)
                             (_%$%g93679379%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2147421476%_))))
                        (let ((_%__kont2147721478%_
                               (lambda (_%$%g93699411%_ _%$%g93709413%_)
                                 (let* ((_%__stx2145021452%_ _%$%g93709413%_)
                                        (_%$%g94299443%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2145021452%_))))
                                   (let ((_%__kont2145321454%_
                                          (lambda (_%$%g94319481%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%lp9359%_
                                               _%$%g93699411%_
                                               '#t))))
                                         (_%__kont2145521456%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g93709413%_)
                                                (if _%opt?9364%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp9359%_
                                                       _%$%g93699411%_
                                                       '#f)))
                                                '#f))))
                                     (let ((_%__match2147121472%_
                                            (lambda (_%$%e94329461%_
                                                     _%$%hd94339465%_
                                                     _%$%tl94349468%_
                                                     _%$%e94359471%_
                                                     _%$%hd94369475%_
                                                     _%$%tl94379478%_)
                                              (let ((_%$%g94319481%_
                                                     _%$%hd94339465%_))
                                                (if (gx#identifier?
                                                     _%$%g94319481%_)
                                                    (_%__kont2145321454%_
                                                     _%$%g94319481%_)
                                                    (_%__kont2145521456%_))))))
                                       (if (gx#stx-pair? _%__stx2145021452%_)
                                           (let ((_%$%e94329461%_
                                                  (gx#syntax-e
                                                   _%__stx2145021452%_)))
                                             (let ((_%$%tl94349468%_
                                                    (##cdr _%$%e94329461%_))
                                                   (_%$%hd94339465%_
                                                    (##car _%$%e94329461%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl94349468%_)
                                                   (let ((_%$%e94359471%_
                                                          (gx#syntax-e
                                                           _%$%tl94349468%_)))
                                                     (let ((_%$%tl94379478%_
                                                            (##cdr _%$%e94359471%_))
                                                           (_%$%hd94369475%_
                                                            (##car _%$%e94359471%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl94379478%_)
                                                           (_%__match2147121472%_
                                                            _%$%e94329461%_
                                                            _%$%hd94339465%_
                                                            _%$%tl94349468%_
                                                            _%$%e94359471%_
                                                            _%$%hd94369475%_
                                                            _%$%tl94379478%_)
                                                           (_%__kont2145521456%_))))
                                                   (_%__kont2145521456%_))))
                                           (_%__kont2145521456%_)))))))
                              (_%__kont2147921480%_
                               (lambda ()
                                 (if _%opt?9364%_
                                     (let ((_%$e9390%_
                                            (gx#stx-null? _%rest9362%_)))
                                       (if _%$e9390%_
                                           _%$e9390%_
                                           (gx#identifier? _%rest9362%_)))
                                     '#f))))
                          (if (gx#stx-pair? _%__stx2147421476%_)
                              (let ((_%$%e93719401%_
                                     (gx#syntax-e _%__stx2147421476%_)))
                                (let ((_%$%tl93739408%_
                                       (##cdr _%$%e93719401%_))
                                      (_%$%hd93729405%_
                                       (##car _%$%e93719401%_)))
                                  (_%__kont2147721478%_
                                   _%$%tl93739408%_
                                   _%$%hd93729405%_)))
                              (_%__kont2147921480%_)))))))
                 (_%opt-lambda-split6010%_
                  (lambda (_%hd9208%_)
                    (let _%lp9211%_ ((_%rest9214%_ _%hd9208%_)
                                     (_%pre9216%_ '())
                                     (_%opt9217%_ '()))
                      (let* ((_%__stx2151421516%_ _%rest9214%_)
                             (_%$%g92209232%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2151421516%_))))
                        (let ((_%__kont2151721518%_
                               (lambda (_%$%g92229260%_ _%$%g92239262%_)
                                 (let* ((_%__stx2149021492%_ _%$%g92239262%_)
                                        (_%$%g92789293%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2149021492%_))))
                                   (let ((_%__kont2149321494%_
                                          (lambda (_%$%g92809331%_
                                                   _%$%g92819333%_)
                                            (let ((__tmp23848
                                                   (cons (cons _%$%g92819333%_
                                                               _%$%g92809331%_)
                                                         _%opt9217%_)))
                                              (declare (not safe))
                                              (_%lp9211%_
                                               _%$%g92229260%_
                                               _%pre9216%_
                                               __tmp23848))))
                                         (_%__kont2149521496%_
                                          (lambda ()
                                            (let ((__tmp23849
                                                   (cons _%$%g92239262%_
                                                         _%pre9216%_)))
                                              (declare (not safe))
                                              (_%lp9211%_
                                               _%$%g92229260%_
                                               __tmp23849
                                               _%opt9217%_)))))
                                     (if (gx#stx-pair? _%__stx2149021492%_)
                                         (let ((_%$%e92829311%_
                                                (gx#syntax-e
                                                 _%__stx2149021492%_)))
                                           (let ((_%$%tl92849318%_
                                                  (##cdr _%$%e92829311%_))
                                                 (_%$%hd92839315%_
                                                  (##car _%$%e92829311%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl92849318%_)
                                                 (let ((_%$%e92859321%_
                                                        (gx#syntax-e
                                                         _%$%tl92849318%_)))
                                                   (let ((_%$%tl92879328%_
                                                          (##cdr _%$%e92859321%_))
                                                         (_%$%hd92869325%_
                                                          (##car _%$%e92859321%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl92879328%_)
                                                         (_%__kont2149321494%_
                                                          _%$%hd92869325%_
                                                          _%$%hd92839315%_)
                                                         (_%__kont2149521496%_))))
                                                 (_%__kont2149521496%_))))
                                         (_%__kont2149521496%_))))))
                              (_%__kont2151921520%_
                               (lambda ()
                                 (values (reverse _%pre9216%_)
                                         (reverse _%opt9217%_)
                                         _%rest9214%_))))
                          (if (gx#stx-pair? _%__stx2151421516%_)
                              (let ((_%$%e92249250%_
                                     (gx#syntax-e _%__stx2151421516%_)))
                                (let ((_%$%tl92269257%_
                                       (##cdr _%$%e92249250%_))
                                      (_%$%hd92259254%_
                                       (##car _%$%e92249250%_)))
                                  (_%__kont2151721518%_
                                   _%$%tl92269257%_
                                   _%$%hd92259254%_)))
                              (_%__kont2151921520%_)))))))
                 (_%kw-lambda?6011%_
                  (lambda (_%hd8876%_)
                    (let _%lp8879%_ ((_%rest8882%_ _%hd8876%_)
                                     (_%opt?8884%_ '#f)
                                     (_%key?8885%_ '#f))
                      (let* ((_%__stx2157821580%_ _%rest8882%_)
                             (_%$%g88908920%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2157821580%_))))
                        (let ((_%__kont2158121582%_
                               (lambda (_%$%g88929115%_
                                        _%$%g88939117%_
                                        _%$%g88949118%_)
                                 (let* ((_%__stx2155421556%_ _%$%g88939117%_)
                                        (_%$%g91339147%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2155421556%_))))
                                   (let ((_%__kont2155721558%_
                                          (lambda (_%$%g91359185%_)
                                            (if (gx#identifier?
                                                 _%$%g91359185%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8879%_
                                                   _%$%g88929115%_
                                                   _%opt?8884%_
                                                   '#t))
                                                '#f)))
                                         (_%__kont2155921560%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g88939117%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8879%_
                                                   _%$%g88929115%_
                                                   _%opt?8884%_
                                                   '#t))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2155421556%_)
                                         (let ((_%$%e91369165%_
                                                (gx#syntax-e
                                                 _%__stx2155421556%_)))
                                           (let ((_%$%tl91389172%_
                                                  (##cdr _%$%e91369165%_))
                                                 (_%$%hd91379169%_
                                                  (##car _%$%e91369165%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl91389172%_)
                                                 (let ((_%$%e91399175%_
                                                        (gx#syntax-e
                                                         _%$%tl91389172%_)))
                                                   (let ((_%$%tl91419182%_
                                                          (##cdr _%$%e91399175%_))
                                                         (_%$%hd91409179%_
                                                          (##car _%$%e91399175%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl91419182%_)
                                                         (_%__kont2155721558%_
                                                          _%$%hd91379169%_)
                                                         (_%__kont2155921560%_))))
                                                 (_%__kont2155921560%_))))
                                         (_%__kont2155921560%_))))))
                              (_%__kont2158321584%_
                               (lambda (_%$%g89019072%_ _%$%g89029074%_)
                                 (if (gx#identifier? _%$%g89029074%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8879%_
                                        _%$%g89019072%_
                                        _%opt?8884%_
                                        '#t))
                                     '#f)))
                              (_%__kont2158521586%_
                               (lambda (_%$%g89108952%_ _%$%g89118954%_)
                                 (let* ((_%__stx2153021532%_ _%$%g89118954%_)
                                        (_%$%g89708984%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2153021532%_))))
                                   (let ((_%__kont2153321534%_
                                          (lambda (_%$%g89729022%_)
                                            (if (gx#identifier?
                                                 _%$%g89729022%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8879%_
                                                   _%$%g89108952%_
                                                   '#t
                                                   _%key?8885%_))
                                                '#f)))
                                         (_%__kont2153521536%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g89118954%_)
                                                (if _%opt?8884%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp8879%_
                                                       _%$%g89108952%_
                                                       '#f
                                                       _%key?8885%_)))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2153021532%_)
                                         (let ((_%$%e89739002%_
                                                (gx#syntax-e
                                                 _%__stx2153021532%_)))
                                           (let ((_%$%tl89759009%_
                                                  (##cdr _%$%e89739002%_))
                                                 (_%$%hd89749006%_
                                                  (##car _%$%e89739002%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl89759009%_)
                                                 (let ((_%$%e89769012%_
                                                        (gx#syntax-e
                                                         _%$%tl89759009%_)))
                                                   (let ((_%$%tl89789019%_
                                                          (##cdr _%$%e89769012%_))
                                                         (_%$%hd89779016%_
                                                          (##car _%$%e89769012%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl89789019%_)
                                                         (_%__kont2153321534%_
                                                          _%$%hd89749006%_)
                                                         (_%__kont2153521536%_))))
                                                 (_%__kont2153521536%_))))
                                         (_%__kont2153521536%_))))))
                              (_%__kont2158721588%_
                               (lambda ()
                                 (if _%key?8885%_
                                     (let ((_%$e8931%_
                                            (gx#stx-null? _%rest8882%_)))
                                       (if _%$e8931%_
                                           _%$e8931%_
                                           (gx#identifier? _%rest8882%_)))
                                     '#f))))
                          (let* ((_%__match2160721608%_
                                  (lambda (_%$%e89039048%_
                                           _%$%hd89049052%_
                                           _%$%tl89059055%_)
                                    (if (gx#stx-datum? _%$%hd89049052%_)
                                        (let ((_%$%e89069058%_
                                               (gx#stx-e _%$%hd89049052%_)))
                                          (if (equal? _%$%e89069058%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl89059055%_)
                                                  (let ((_%$%e89079062%_
                                                         (gx#syntax-e
                                                          _%$%tl89059055%_)))
                                                    (let ((_%$%tl89099069%_
                                                           (##cdr _%$%e89079062%_))
                                                          (_%$%hd89089066%_
                                                           (##car _%$%e89079062%_)))
                                                      (_%__kont2158321584%_
                                                       _%$%tl89099069%_
                                                       _%$%hd89089066%_)))
                                                  (_%__kont2158521586%_
                                                   _%$%tl89059055%_
                                                   _%$%hd89049052%_))
                                              (_%__kont2158521586%_
                                               _%$%tl89059055%_
                                               _%$%hd89049052%_)))
                                        (_%__kont2158521586%_
                                         _%$%tl89059055%_
                                         _%$%hd89049052%_))))
                                 (_%__match2160121602%_
                                  (lambda (_%$%e88959095%_
                                           _%$%hd88969099%_
                                           _%$%tl88979102%_
                                           _%$%e88989105%_
                                           _%$%hd88999109%_
                                           _%$%tl89009112%_)
                                    (let ((_%$%g88929115%_ _%$%tl89009112%_)
                                          (_%$%g88939117%_ _%$%hd88999109%_)
                                          (_%$%g88949118%_ _%$%hd88969099%_))
                                      (if (gx#stx-keyword? _%$%g88949118%_)
                                          (_%__kont2158121582%_
                                           _%$%g88929115%_
                                           _%$%g88939117%_
                                           _%$%g88949118%_)
                                          (_%__match2160721608%_
                                           _%$%e88959095%_
                                           _%$%hd88969099%_
                                           _%$%tl88979102%_))))))
                            (if (gx#stx-pair? _%__stx2157821580%_)
                                (let ((_%$%e88959095%_
                                       (gx#syntax-e _%__stx2157821580%_)))
                                  (let ((_%$%tl88979102%_
                                         (##cdr _%$%e88959095%_))
                                        (_%$%hd88969099%_
                                         (##car _%$%e88959095%_)))
                                    (if (gx#stx-pair? _%$%tl88979102%_)
                                        (let ((_%$%e88989105%_
                                               (gx#syntax-e _%$%tl88979102%_)))
                                          (let ((_%$%tl89009112%_
                                                 (##cdr _%$%e88989105%_))
                                                (_%$%hd88999109%_
                                                 (##car _%$%e88989105%_)))
                                            (_%__match2160121602%_
                                             _%$%e88959095%_
                                             _%$%hd88969099%_
                                             _%$%tl88979102%_
                                             _%$%e88989105%_
                                             _%$%hd88999109%_
                                             _%$%tl89009112%_)))
                                        (_%__match2160721608%_
                                         _%$%e88959095%_
                                         _%$%hd88969099%_
                                         _%$%tl88979102%_))))
                                (_%__kont2158721588%_))))))))
                 (_%kw-lambda-split6012%_
                  (lambda (_%hd8609%_)
                    (let _%lp8612%_ ((_%rest8615%_ _%hd8609%_)
                                     (_%kwvar8617%_ '#f)
                                     (_%kwargs8618%_ '())
                                     (_%args8619%_ '()))
                      (let* ((_%__stx2165221654%_ _%rest8615%_)
                             (_%$%g86248654%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2165221654%_))))
                        (let ((_%__kont2165521656%_
                               (lambda (_%$%g86268773%_
                                        _%$%g86278775%_
                                        _%$%g86288776%_)
                                 (let ((_%key8790%_
                                        (gx#stx-e _%$%g86288776%_)))
                                   (if (find (lambda (_%kwarg8793%_)
                                               (eq? _%key8790%_
                                                    (car _%kwarg8793%_)))
                                             _%kwargs8618%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"bad syntax; duplicate keyword argument"
                                        _%stx6004%_
                                        _%hd8609%_
                                        _%key8790%_)
                                       (let* ((_%__stx2162821630%_
                                               _%$%g86278775%_)
                                              (_%$%g87978812%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx2162821630%_))))
                                         (let ((_%__kont2163121632%_
                                                (lambda (_%$%g87998850%_
                                                         _%$%g88008852%_)
                                                  (let ((__tmp23850
                                                         (cons (list _%key8790%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g88008852%_
                             _%$%g87998850%_)
                       _%kwargs8618%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8612%_
                                                     _%$%g86268773%_
                                                     _%kwvar8617%_
                                                     __tmp23850
                                                     _%args8619%_))))
                                               (_%__kont2163321634%_
                                                (lambda ()
                                                  (let ((__tmp23851
                                                         (cons (list _%key8790%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g86278775%_
                             (cons (gx#datum->syntax '#f 'error)
                                   (cons '"Missing required keyword argument"
                                         (cons _%$%g86288776%_ '()))))
                       _%kwargs8618%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8612%_
                                                     _%$%g86268773%_
                                                     _%kwvar8617%_
                                                     __tmp23851
                                                     _%args8619%_)))))
                                           (if (gx#stx-pair?
                                                _%__stx2162821630%_)
                                               (let ((_%$%e88018830%_
                                                      (gx#syntax-e
                                                       _%__stx2162821630%_)))
                                                 (let ((_%$%tl88038837%_
                                                        (##cdr _%$%e88018830%_))
                                                       (_%$%hd88028834%_
                                                        (##car _%$%e88018830%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl88038837%_)
                                                       (let ((_%$%e88048840%_
                                                              (gx#syntax-e
                                                               _%$%tl88038837%_)))
                                                         (let ((_%$%tl88068847%_
                                                                (##cdr _%$%e88048840%_))
                                                               (_%$%hd88058844%_
                                                                (##car _%$%e88048840%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl88068847%_)
                                                               (_%__kont2163121632%_
                                                                _%$%hd88058844%_
                                                                _%$%hd88028834%_)
                                                               (_%__kont2163321634%_))))
                                                       (_%__kont2163321634%_))))
                                               (_%__kont2163321634%_))))))))
                              (_%__kont2165721658%_
                               (lambda (_%$%g86358730%_ _%$%g86368732%_)
                                 (if _%kwvar8617%_
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad syntax; duplicate #!key argument"
                                      _%stx6004%_
                                      _%hd8609%_
                                      _%$%g86368732%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8612%_
                                        _%$%g86358730%_
                                        _%$%g86368732%_
                                        _%kwargs8618%_
                                        _%args8619%_)))))
                              (_%__kont2165921660%_
                               (lambda (_%$%g86448682%_ _%$%g86458684%_)
                                 (let ((__tmp23852
                                        (cons _%$%g86458684%_ _%args8619%_)))
                                   (declare (not safe))
                                   (_%lp8612%_
                                    _%$%g86448682%_
                                    _%kwvar8617%_
                                    _%kwargs8618%_
                                    __tmp23852))))
                              (_%__kont2166121662%_
                               (lambda ()
                                 (values _%kwvar8617%_
                                         (reverse _%kwargs8618%_)
                                         (foldl cons
                                                _%rest8615%_
                                                _%args8619%_)))))
                          (let* ((_%__match2168121682%_
                                  (lambda (_%$%e86378706%_
                                           _%$%hd86388710%_
                                           _%$%tl86398713%_)
                                    (if (gx#stx-datum? _%$%hd86388710%_)
                                        (let ((_%$%e86408716%_
                                               (gx#stx-e _%$%hd86388710%_)))
                                          (if (equal? _%$%e86408716%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl86398713%_)
                                                  (let ((_%$%e86418720%_
                                                         (gx#syntax-e
                                                          _%$%tl86398713%_)))
                                                    (let ((_%$%tl86438727%_
                                                           (##cdr _%$%e86418720%_))
                                                          (_%$%hd86428724%_
                                                           (##car _%$%e86418720%_)))
                                                      (_%__kont2165721658%_
                                                       _%$%tl86438727%_
                                                       _%$%hd86428724%_)))
                                                  (_%__kont2165921660%_
                                                   _%$%tl86398713%_
                                                   _%$%hd86388710%_))
                                              (_%__kont2165921660%_
                                               _%$%tl86398713%_
                                               _%$%hd86388710%_)))
                                        (_%__kont2165921660%_
                                         _%$%tl86398713%_
                                         _%$%hd86388710%_))))
                                 (_%__match2167521676%_
                                  (lambda (_%$%e86298753%_
                                           _%$%hd86308757%_
                                           _%$%tl86318760%_
                                           _%$%e86328763%_
                                           _%$%hd86338767%_
                                           _%$%tl86348770%_)
                                    (let ((_%$%g86268773%_ _%$%tl86348770%_)
                                          (_%$%g86278775%_ _%$%hd86338767%_)
                                          (_%$%g86288776%_ _%$%hd86308757%_))
                                      (if (gx#stx-keyword? _%$%g86288776%_)
                                          (_%__kont2165521656%_
                                           _%$%g86268773%_
                                           _%$%g86278775%_
                                           _%$%g86288776%_)
                                          (_%__match2168121682%_
                                           _%$%e86298753%_
                                           _%$%hd86308757%_
                                           _%$%tl86318760%_))))))
                            (if (gx#stx-pair? _%__stx2165221654%_)
                                (let ((_%$%e86298753%_
                                       (gx#syntax-e _%__stx2165221654%_)))
                                  (let ((_%$%tl86318760%_
                                         (##cdr _%$%e86298753%_))
                                        (_%$%hd86308757%_
                                         (##car _%$%e86298753%_)))
                                    (if (gx#stx-pair? _%$%tl86318760%_)
                                        (let ((_%$%e86328763%_
                                               (gx#syntax-e _%$%tl86318760%_)))
                                          (let ((_%$%tl86348770%_
                                                 (##cdr _%$%e86328763%_))
                                                (_%$%hd86338767%_
                                                 (##car _%$%e86328763%_)))
                                            (_%__match2167521676%_
                                             _%$%e86298753%_
                                             _%$%hd86308757%_
                                             _%$%tl86318760%_
                                             _%$%e86328763%_
                                             _%$%hd86338767%_
                                             _%$%tl86348770%_)))
                                        (_%__match2168121682%_
                                         _%$%e86298753%_
                                         _%$%hd86308757%_
                                         _%$%tl86318760%_))))
                                (_%__kont2166121662%_))))))))
                 (_%check-duplicate-bindings6013%_
                  (lambda (_%hd8301%_)
                    (let _%lp8304%_ ((_%rest8307%_ _%hd8301%_)
                                     (_%ids8309%_ '()))
                      (let* ((_%__stx2172621728%_ _%rest8307%_)
                             (_%$%g83128324%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2172621728%_))))
                        (let ((_%__kont2172921730%_
                               (lambda (_%$%g83148352%_ _%$%g83158354%_)
                                 (if (gx#identifier? _%$%g83158354%_)
                                     (let ((__tmp23853
                                            (cons _%$%g83158354%_
                                                  _%ids8309%_)))
                                       (declare (not safe))
                                       (_%lp8304%_ _%$%g83148352%_ __tmp23853))
                                     (if (gx#stx-pair? _%$%g83158354%_)
                                         (let* ((_%$%g83738387%_
                                                 (lambda (_%$%g83748383%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g83748383%_)))
                                                (_%$%g83728429%_
                                                 (lambda (_%$%g83748391%_)
                                                   (if (gx#stx-pair?
                                                        _%$%g83748391%_)
                                                       (let ((_%$%e83768394%_
                                                              (gx#syntax-e
                                                               _%$%g83748391%_)))
                                                         (let ((_%$%hd83778398%_
                                                                (##car _%$%e83768394%_))
                                                               (_%$%tl83788401%_
                                                                (##cdr _%$%e83768394%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl83788401%_)
                                                               (let ((_%$%e83798404%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl83788401%_)))
                         (let ((_%$%hd83808408%_ (##car _%$%e83798404%_))
                               (_%$%tl83818411%_ (##cdr _%$%e83798404%_)))
                           (if (gx#stx-null? _%$%tl83818411%_)
                               (let ((__tmp23854
                                      (cons _%$%hd83778398%_ _%ids8309%_)))
                                 (declare (not safe))
                                 (_%lp8304%_ _%$%g83148352%_ __tmp23854))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g83738387%_ _%$%g83748391%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g83738387%_ _%$%g83748391%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g83738387%_ _%$%g83748391%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%$%g83728429%_ _%$%g83158354%_))
                                         (if (gx#stx-keyword? _%$%g83158354%_)
                                             (let* ((_%$%g84358447%_
                                                     (lambda (_%$%g84368443%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g84368443%_)))
                                                    (_%$%g84348550%_
                                                     (lambda (_%$%g84368451%_)
                                                       (if (gx#stx-pair?
                                                            _%$%g84368451%_)
                                                           (let ((_%$%e84398454%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%g84368451%_)))
                     (let ((_%$%hd84408458%_ (##car _%$%e84398454%_))
                           (_%$%tl84418461%_ (##cdr _%$%e84398454%_)))
                       (let* ((_%__stx2170221704%_ _%$%hd84408458%_)
                              (_%$%g84798493%_
                               (lambda ()
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx2170221704%_))))
                         (let ((_%__kont2170521706%_
                                (lambda (_%$%g84818531%_)
                                  (let ((__tmp23855
                                         (cons _%$%g84818531%_ _%ids8309%_)))
                                    (declare (not safe))
                                    (_%lp8304%_ _%$%tl84418461%_ __tmp23855))))
                               (_%__kont2170721708%_
                                (lambda ()
                                  (let ((__tmp23856
                                         (cons _%$%hd84408458%_ _%ids8309%_)))
                                    (declare (not safe))
                                    (_%lp8304%_
                                     _%$%tl84418461%_
                                     __tmp23856)))))
                           (if (gx#stx-pair? _%__stx2170221704%_)
                               (let ((_%$%e84828511%_
                                      (gx#syntax-e _%__stx2170221704%_)))
                                 (let ((_%$%tl84848518%_
                                        (##cdr _%$%e84828511%_))
                                       (_%$%hd84838515%_
                                        (##car _%$%e84828511%_)))
                                   (if (gx#stx-pair? _%$%tl84848518%_)
                                       (let ((_%$%e84858521%_
                                              (gx#syntax-e _%$%tl84848518%_)))
                                         (let ((_%$%tl84878528%_
                                                (##cdr _%$%e84858521%_))
                                               (_%$%hd84868525%_
                                                (##car _%$%e84858521%_)))
                                           (if (gx#stx-null? _%$%tl84878528%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2170521706%_
                                                  _%$%hd84838515%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2170721708%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont2170721708%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%__kont2170721708%_)))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g84358447%_ _%$%g84368451%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g84348550%_
                                                _%$%g83148352%_))
                                             (if (eq? (gx#stx-e
                                                       _%$%g83158354%_)
                                                      '#!key)
                                                 (let* ((_%$%g85568568%_
                                                         (lambda (_%$%g85578564%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g85578564%_)))
                                                        (_%$%g85558599%_
                                                         (lambda (_%$%g85578572%_)
                                                           (if (gx#stx-pair?
                                                                _%$%g85578572%_)
                                                               (let ((_%$%e85608575%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%g85578572%_)))
                         (let ((_%$%hd85618579%_ (##car _%$%e85608575%_))
                               (_%$%tl85628582%_ (##cdr _%$%e85608575%_)))
                           (let ((__tmp23857
                                  (cons _%$%hd85618579%_ _%ids8309%_)))
                             (declare (not safe))
                             (_%lp8304%_ _%$%tl85628582%_ __tmp23857))))
                       (let ()
                         (declare (not safe))
                         (_%$%g85568568%_ _%$%g85578572%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g85558599%_
                                                    _%$%g83148352%_))
                                                 (error '"BUG: check-duplicate-bindings"
                                                        _%stx6004%_
                                                        _%rest8307%_)))))))
                              (_%__kont2173121732%_
                               (lambda ()
                                 (gx#check-duplicate-identifiers
                                  (if (gx#stx-null? _%rest8307%_)
                                      _%ids8309%_
                                      (cons _%rest8307%_ _%ids8309%_))
                                  _%stx6004%_))))
                          (if (gx#stx-pair? _%__stx2172621728%_)
                              (let ((_%$%e83168342%_
                                     (gx#syntax-e _%__stx2172621728%_)))
                                (let ((_%$%tl83188349%_
                                       (##cdr _%$%e83168342%_))
                                      (_%$%hd83178346%_
                                       (##car _%$%e83168342%_)))
                                  (_%__kont2172921730%_
                                   _%$%tl83188349%_
                                   _%$%hd83178346%_)))
                              (_%__kont2173121732%_)))))))
                 (_%generate-opt-primary6014%_
                  (lambda (_%pre8097%_ _%opt8099%_ _%tail8100%_ _%body8101%_)
                    (let* ((_%$%g81038144%_
                            (lambda (_%$%g81048140%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g81048140%_)))
                           (_%$%g81028297%_
                            (lambda (_%$%g81048148%_)
                              (if (gx#stx-pair? _%$%g81048148%_)
                                  (let ((_%$%e81098151%_
                                         (gx#syntax-e _%$%g81048148%_)))
                                    (let ((_%$%hd81108155%_
                                           (##car _%$%e81098151%_))
                                          (_%$%tl81118158%_
                                           (##cdr _%$%e81098151%_)))
                                      (if (gx#stx-pair/null? _%$%hd81108155%_)
                                          (let ((_g23858_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81108155%_
                                                  '0)))
                                            (begin
                                              (let ((_g23859_
                                                     (if (##values? _g23858_)
                                                         (##values-length
                                                          _g23858_)
                                                         1)))
                                                (if (not (##fx= _g23859_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23859_)))
                                              (let ((_%$%target81128161%_
                                                     (##values-ref _g23858_ 0))
                                                    (_%$%tl81148164%_
                                                     (##values-ref
                                                      _g23858_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81148164%_)
                                                    (letrec ((_%$%loop81158167%_
                                                              (lambda (_%$%hd81138171%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%pre81198174%_)
                        (if (gx#stx-pair? _%$%hd81138171%_)
                            (let ((_%$%e81168176%_
                                   (gx#syntax-e _%$%hd81138171%_)))
                              (let ((_%$%lp-hd81178180%_
                                     (##car _%$%e81168176%_))
                                    (_%$%lp-tl81188183%_
                                     (##cdr _%$%e81168176%_)))
                                (let ((__tmp23860
                                       (cons _%$%lp-hd81178180%_
                                             _%$%pre81198174%_)))
                                  (declare (not safe))
                                  (_%$%loop81158167%_
                                   _%$%lp-tl81188183%_
                                   __tmp23860))))
                            (let ((_%$%pre81208186%_
                                   (reverse _%$%pre81198174%_)))
                              (if (gx#stx-pair? _%$%tl81118158%_)
                                  (let ((_%$%e81218189%_
                                         (gx#syntax-e _%$%tl81118158%_)))
                                    (let ((_%$%hd81228193%_
                                           (##car _%$%e81218189%_))
                                          (_%$%tl81238196%_
                                           (##cdr _%$%e81218189%_)))
                                      (if (gx#stx-pair/null? _%$%hd81228193%_)
                                          (let ((_g23861_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81228193%_
                                                  '0)))
                                            (begin
                                              (let ((_g23862_
                                                     (if (##values? _g23861_)
                                                         (##values-length
                                                          _g23861_)
                                                         1)))
                                                (if (not (##fx= _g23862_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23862_)))
                                              (let ((_%$%target81248199%_
                                                     (##values-ref _g23861_ 0))
                                                    (_%$%tl81268202%_
                                                     (##values-ref
                                                      _g23861_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81268202%_)
                                                    (letrec ((_%$%loop81278205%_
                                                              (lambda (_%$%hd81258209%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%opt81318212%_)
                        (if (gx#stx-pair? _%$%hd81258209%_)
                            (let ((_%$%e81288214%_
                                   (gx#syntax-e _%$%hd81258209%_)))
                              (let ((_%$%lp-hd81298218%_
                                     (##car _%$%e81288214%_))
                                    (_%$%lp-tl81308221%_
                                     (##cdr _%$%e81288214%_)))
                                (let ((__tmp23863
                                       (cons _%$%lp-hd81298218%_
                                             _%$%opt81318212%_)))
                                  (declare (not safe))
                                  (_%$%loop81278205%_
                                   _%$%lp-tl81308221%_
                                   __tmp23863))))
                            (let ((_%$%opt81328224%_
                                   (reverse _%$%opt81318212%_)))
                              (if (gx#stx-pair? _%$%tl81238196%_)
                                  (let ((_%$%e81338227%_
                                         (gx#syntax-e _%$%tl81238196%_)))
                                    (let ((_%$%hd81348231%_
                                           (##car _%$%e81338227%_))
                                          (_%$%tl81358234%_
                                           (##cdr _%$%e81338227%_)))
                                      (if (gx#stx-pair? _%$%tl81358234%_)
                                          (let ((_%$%e81368237%_
                                                 (gx#syntax-e
                                                  _%$%tl81358234%_)))
                                            (let ((_%$%hd81378241%_
                                                   (##car _%$%e81368237%_))
                                                  (_%$%tl81388244%_
                                                   (##cdr _%$%e81368237%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl81388244%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda%)
                                                        (cons (foldr (lambda (_%$%g82808285%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g82818288%_)
                               (cons _%$%g82808285%_ _%$%g82818288%_))
                             (foldr (lambda (_%$%g82828291%_ _%$%g82838294%_)
                                      (cons _%$%g82828291%_ _%$%g82838294%_))
                                    _%$%hd81348231%_
                                    _%$%opt81328224%_)
                             _%$%pre81208186%_)
                      _%$%hd81378241%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g81038144%_
                                                     _%$%g81048148%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81038144%_
                                             _%$%g81048148%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81038144%_ _%$%g81048148%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81278205%_ _%$%target81248199%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81038144%_
                                                       _%$%g81048148%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81038144%_
                                             _%$%g81048148%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81038144%_ _%$%g81048148%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81158167%_ _%$%target81128161%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81038144%_
                                                       _%$%g81048148%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81038144%_
                                             _%$%g81048148%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81038144%_ _%$%g81048148%_)))))
                           (__tmp23864
                            (list _%pre8097%_
                                  (map car _%opt8099%_)
                                  _%tail8100%_
                                  _%body8101%_)))
                      (declare (not safe))
                      (_%$%g81028297%_ __tmp23864))))
                 (_%generate-opt-dispatch6015%_
                  (lambda (_%primary8091%_
                           _%pre8093%_
                           _%opt8094%_
                           _%tail8095%_)
                    (cons (list _%pre8093%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-opt-clause6017%_
                                   _%primary8091%_
                                   _%pre8093%_
                                   _%opt8094%_)))
                          (let ()
                            (declare (not safe))
                            (_%generate-opt-dispatch*6016%_
                             _%primary8091%_
                             _%pre8093%_
                             _%opt8094%_
                             _%tail8095%_)))))
                 (_%generate-opt-dispatch*6016%_
                  (lambda (_%primary7648%_
                           _%pre7650%_
                           _%opt7651%_
                           _%tail7652%_)
                    (let _%recur7654%_ ((_%opt-rest7657%_ _%opt7651%_)
                                        (_%right7659%_ '()))
                      (if (pair? _%opt-rest7657%_)
                          (let* ((_%hd7663%_ (caar _%opt-rest7657%_))
                                 (_%rest7666%_ (##cdr _%opt-rest7657%_))
                                 (_%right*7669%_
                                  (cons _%hd7663%_ _%right7659%_))
                                 (_%$%g76727689%_
                                  (lambda (_%$%g76737685%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g76737685%_)))
                                 (_%$%g76717869%_
                                  (lambda (_%$%g76737693%_)
                                    (if (gx#stx-pair/null? _%$%g76737693%_)
                                        (let ((_g23865_
                                               (gx#syntax-split-splice
                                                _%$%g76737693%_
                                                '0)))
                                          (begin
                                            (let ((_g23866_
                                                   (if (##values? _g23865_)
                                                       (##values-length
                                                        _g23865_)
                                                       1)))
                                              (if (not (##fx= _g23866_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23866_)))
                                            (let ((_%$%target76757696%_
                                                   (##values-ref _g23865_ 0))
                                                  (_%$%tl76777699%_
                                                   (##values-ref _g23865_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl76777699%_)
                                                  (letrec ((_%$%loop76787702%_
                                                            (lambda (_%$%hd76767706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%pre-bind76827709%_)
                      (if (gx#stx-pair? _%$%hd76767706%_)
                          (let ((_%$%e76797711%_
                                 (gx#syntax-e _%$%hd76767706%_)))
                            (let ((_%$%lp-hd76807715%_ (##car _%$%e76797711%_))
                                  (_%$%lp-tl76817718%_
                                   (##cdr _%$%e76797711%_)))
                              (let ((__tmp23867
                                     (cons _%$%lp-hd76807715%_
                                           _%$%pre-bind76827709%_)))
                                (declare (not safe))
                                (_%$%loop76787702%_
                                 _%$%lp-tl76817718%_
                                 __tmp23867))))
                          (let* ((_%$%pre-bind76837721%_
                                  (reverse _%$%pre-bind76827709%_))
                                 (_%$%g77467763%_
                                  (lambda (_%$%g77477759%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g77477759%_)))
                                 (_%$%g77457865%_
                                  (lambda (_%$%g77477767%_)
                                    (if (gx#stx-pair/null? _%$%g77477767%_)
                                        (let ((_g23868_
                                               (gx#syntax-split-splice
                                                _%$%g77477767%_
                                                '0)))
                                          (begin
                                            (let ((_g23869_
                                                   (if (##values? _g23868_)
                                                       (##values-length
                                                        _g23868_)
                                                       1)))
                                              (if (not (##fx= _g23869_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23869_)))
                                            (let ((_%$%target77497770%_
                                                   (##values-ref _g23868_ 0))
                                                  (_%$%tl77517773%_
                                                   (##values-ref _g23868_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl77517773%_)
                                                  (letrec ((_%$%loop77527776%_
                                                            (lambda (_%$%hd77507780%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%opt-bind77567783%_)
                      (if (gx#stx-pair? _%$%hd77507780%_)
                          (let ((_%$%e77537785%_
                                 (gx#syntax-e _%$%hd77507780%_)))
                            (let ((_%$%lp-hd77547789%_ (##car _%$%e77537785%_))
                                  (_%$%lp-tl77557792%_
                                   (##cdr _%$%e77537785%_)))
                              (let ((__tmp23870
                                     (cons _%$%lp-hd77547789%_
                                           _%$%opt-bind77567783%_)))
                                (declare (not safe))
                                (_%$%loop77527776%_
                                 _%$%lp-tl77557792%_
                                 __tmp23870))))
                          (let* ((_%$%opt-bind77577795%_
                                  (reverse _%$%opt-bind77567783%_))
                                 (_%$%g78157823%_
                                  (lambda (_%$%g78167819%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g78167819%_)))
                                 (_%$%g78147861%_
                                  (lambda (_%$%g78167827%_)
                                    (cons (list (foldr (lambda (_%$%g78447849%_
                                                                _%$%g78457852%_)
                                                         (cons _%$%g78447849%_
                                                               _%$%g78457852%_))
                                                       (foldr (lambda (_%$%g78467855%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g78477858%_)
                        (cons _%$%g78467855%_ _%$%g78477858%_))
                      (cons _%$%g78167827%_ '())
                      _%$%opt-bind77577795%_)
               _%$%pre-bind76837721%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((__tmp23871
                                                       (append _%pre7650%_
                                                               (reverse _%right*7669%_))))
                                                  (declare (not safe))
                                                  (_%generate-opt-clause6017%_
                                                   _%primary7648%_
                                                   __tmp23871
                                                   _%rest7666%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%recur7654%_
                                             _%rest7666%_
                                             _%right*7669%_))))))
                            (declare (not safe))
                            (_%$%g78147861%_ _%hd7663%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop77527776%_
                                                       _%$%target77497770%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g77467763%_
                                                     _%$%g77477767%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g77467763%_ _%$%g77477767%_)))))
                                 (__tmp23872 (reverse _%right7659%_)))
                            (declare (not safe))
                            (_%$%g77457865%_ __tmp23872))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop76787702%_
                                                       _%$%target76757696%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g76727689%_
                                                     _%$%g76737693%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g76727689%_
                                           _%$%g76737693%_))))))
                            (declare (not safe))
                            (_%$%g76717869%_ _%pre7650%_))
                          (if (gx#stx-null? _%tail7652%_)
                              '()
                              (let* ((_%$%g78777918%_
                                      (lambda (_%$%g78787914%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g78787914%_)))
                                     (_%$%g78768087%_
                                      (lambda (_%$%g78787922%_)
                                        (if (gx#stx-pair? _%$%g78787922%_)
                                            (let ((_%$%e78837925%_
                                                   (gx#syntax-e
                                                    _%$%g78787922%_)))
                                              (let ((_%$%hd78847929%_
                                                     (##car _%$%e78837925%_))
                                                    (_%$%tl78857932%_
                                                     (##cdr _%$%e78837925%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd78847929%_)
                                                    (let ((_g23873_
                                                           (gx#syntax-split-splice
                                                            _%$%hd78847929%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23874_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23873_)
                           (##values-length _g23873_)
                           1)))
                  (if (not (##fx= _g23874_ 2))
                      (error "Context expects 2 values" _g23874_)))
                (let ((_%$%target78867935%_ (##values-ref _g23873_ 0))
                      (_%$%tl78887938%_ (##values-ref _g23873_ 1)))
                  (if (gx#stx-null? _%$%tl78887938%_)
                      (letrec ((_%$%loop78897941%_
                                (lambda (_%$%hd78877945%_ _%$%pre78937948%_)
                                  (if (gx#stx-pair? _%$%hd78877945%_)
                                      (let ((_%$%e78907950%_
                                             (gx#syntax-e _%$%hd78877945%_)))
                                        (let ((_%$%lp-hd78917954%_
                                               (##car _%$%e78907950%_))
                                              (_%$%lp-tl78927957%_
                                               (##cdr _%$%e78907950%_)))
                                          (let ((__tmp23875
                                                 (cons _%$%lp-hd78917954%_
                                                       _%$%pre78937948%_)))
                                            (declare (not safe))
                                            (_%$%loop78897941%_
                                             _%$%lp-tl78927957%_
                                             __tmp23875))))
                                      (let ((_%$%pre78947960%_
                                             (reverse _%$%pre78937948%_)))
                                        (if (gx#stx-pair? _%$%tl78857932%_)
                                            (let ((_%$%e78957963%_
                                                   (gx#syntax-e
                                                    _%$%tl78857932%_)))
                                              (let ((_%$%hd78967967%_
                                                     (##car _%$%e78957963%_))
                                                    (_%$%tl78977970%_
                                                     (##cdr _%$%e78957963%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd78967967%_)
                                                    (let ((_g23876_
                                                           (gx#syntax-split-splice
                                                            _%$%hd78967967%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23877_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23876_)
                           (##values-length _g23876_)
                           1)))
                  (if (not (##fx= _g23877_ 2))
                      (error "Context expects 2 values" _g23877_)))
                (let ((_%$%target78987973%_ (##values-ref _g23876_ 0))
                      (_%$%tl79007976%_ (##values-ref _g23876_ 1)))
                  (if (gx#stx-null? _%$%tl79007976%_)
                      (letrec ((_%$%loop79017979%_
                                (lambda (_%$%hd78997983%_ _%$%opt79057986%_)
                                  (if (gx#stx-pair? _%$%hd78997983%_)
                                      (let ((_%$%e79027988%_
                                             (gx#syntax-e _%$%hd78997983%_)))
                                        (let ((_%$%lp-hd79037992%_
                                               (##car _%$%e79027988%_))
                                              (_%$%lp-tl79047995%_
                                               (##cdr _%$%e79027988%_)))
                                          (let ((__tmp23878
                                                 (cons _%$%lp-hd79037992%_
                                                       _%$%opt79057986%_)))
                                            (declare (not safe))
                                            (_%$%loop79017979%_
                                             _%$%lp-tl79047995%_
                                             __tmp23878))))
                                      (let ((_%$%opt79067998%_
                                             (reverse _%$%opt79057986%_)))
                                        (if (gx#stx-pair? _%$%tl78977970%_)
                                            (let ((_%$%e79078001%_
                                                   (gx#syntax-e
                                                    _%$%tl78977970%_)))
                                              (let ((_%$%hd79088005%_
                                                     (##car _%$%e79078001%_))
                                                    (_%$%tl79098008%_
                                                     (##cdr _%$%e79078001%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl79098008%_)
                                                    (let ((_%$%e79108011%_
                                                           (gx#syntax-e
                                                            _%$%tl79098008%_)))
                                                      (let ((_%$%hd79118015%_
                                                             (##car _%$%e79108011%_))
                                                            (_%$%tl79128018%_
                                                             (##cdr _%$%e79108011%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl79128018%_)
                                                            (list (list (foldr (lambda (_%$%g80548059%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                _%$%g80558062%_)
                                         (cons _%$%g80548059%_
                                               _%$%g80558062%_))
                                       (foldr (lambda (_%$%g80568065%_
                                                       _%$%g80578068%_)
                                                (cons _%$%g80568065%_
                                                      _%$%g80578068%_))
                                              _%$%hd79088005%_
                                              _%$%opt79067998%_)
                                       _%$%pre78947960%_)
                                (gx#stx-wrap-source
                                 (cons (gx#datum->syntax '#f 'apply)
                                       (cons _%$%hd79118015%_
                                             (foldr (lambda (_%$%g80708075%_
                                                             _%$%g80718078%_)
                                                      (cons _%$%g80708075%_
                                                            _%$%g80718078%_))
                                                    (foldr (lambda (_%$%g80728081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g80738084%_)
                     (cons _%$%g80728081%_ _%$%g80738084%_))
                   (cons _%$%hd79088005%_ '())
                   _%$%opt79067998%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%pre78947960%_)))
                                 (gx#stx-source _%stx6004%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g78777918%_ _%$%g78787922%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78777918%_
                                                       _%$%g78787922%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78777918%_
                                               _%$%g78787922%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop79017979%_ _%$%target78987973%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g78777918%_ _%$%g78787922%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78777918%_
                                                       _%$%g78787922%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78777918%_
                                               _%$%g78787922%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop78897941%_ _%$%target78867935%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g78777918%_ _%$%g78787922%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78777918%_
                                                       _%$%g78787922%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78777918%_
                                               _%$%g78787922%_)))))
                                     (__tmp23879
                                      (list _%pre7650%_
                                            (reverse _%right7659%_)
                                            _%tail7652%_
                                            _%primary7648%_)))
                                (declare (not safe))
                                (_%$%g78768087%_ __tmp23879)))))))
                 (_%generate-opt-clause6017%_
                  (lambda (_%primary7350%_ _%pre7352%_ _%opt7353%_)
                    (let _%recur7355%_ ((_%opt-rest7358%_ _%opt7353%_)
                                        (_%right7360%_ '()))
                      (if (pair? _%opt-rest7358%_)
                          (let* ((_%hd7362%_ (##car _%opt-rest7358%_))
                                 (_%rest7365%_ (##cdr _%opt-rest7358%_))
                                 (_%$%g73687376%_
                                  (lambda (_%$%g73697372%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g73697372%_)))
                                 (_%$%g73677465%_
                                  (lambda (_%$%g73697380%_)
                                    (let* ((_%$%g73997407%_
                                            (lambda (_%$%g74007403%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g74007403%_)))
                                           (_%$%g73987461%_
                                            (lambda (_%$%g74007411%_)
                                              (let* ((_%$%g74277435%_
                                                      (lambda (_%$%g74287431%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g74287431%_)))
                                                     (_%$%g74267457%_
                                                      (lambda (_%$%g74287439%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let-values)
                                                              (cons (cons (cons (cons _%$%g73697380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%g74007411%_ '()))
                                  '())
                            (cons _%$%g74287439%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp23880
                                                      (let ((__tmp23881
                                                             (cons _%$%g73697380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%right7360%_)))
                (declare (not safe))
                (_%recur7355%_ _%rest7365%_ __tmp23881))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g74267457%_ __tmp23880))))
                                           (__tmp23882 (cdr _%hd7362%_)))
                                      (declare (not safe))
                                      (_%$%g73987461%_ __tmp23882))))
                                 (__tmp23883 (car _%hd7362%_)))
                            (declare (not safe))
                            (_%$%g73677465%_ __tmp23883))
                          (let* ((_%$%g74697506%_
                                  (lambda (_%$%g74707502%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g74707502%_)))
                                 (_%$%g74687644%_
                                  (lambda (_%$%g74707510%_)
                                    (if (gx#stx-pair? _%$%g74707510%_)
                                        (let ((_%$%e74747513%_
                                               (gx#syntax-e _%$%g74707510%_)))
                                          (let ((_%$%hd74757517%_
                                                 (##car _%$%e74747513%_))
                                                (_%$%tl74767520%_
                                                 (##cdr _%$%e74747513%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd74757517%_)
                                                (let ((_g23884_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74757517%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23885_
                                                           (if (##values?
                                                                _g23884_)
                                                               (##values-length
                                                                _g23884_)
                                                               1)))
                                                      (if (not (##fx= _g23885_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23885_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target74777523%_
                                                           (##values-ref
                                                            _g23884_
                                                            0))
                                                          (_%$%tl74797526%_
                                                           (##values-ref
                                                            _g23884_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl74797526%_)
                                                          (letrec ((_%$%loop74807529%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd74787533%_ _%$%pre74847536%_)
                              (if (gx#stx-pair? _%$%hd74787533%_)
                                  (let ((_%$%e74817538%_
                                         (gx#syntax-e _%$%hd74787533%_)))
                                    (let ((_%$%lp-hd74827542%_
                                           (##car _%$%e74817538%_))
                                          (_%$%lp-tl74837545%_
                                           (##cdr _%$%e74817538%_)))
                                      (let ((__tmp23886
                                             (cons _%$%lp-hd74827542%_
                                                   _%$%pre74847536%_)))
                                        (declare (not safe))
                                        (_%$%loop74807529%_
                                         _%$%lp-tl74837545%_
                                         __tmp23886))))
                                  (let ((_%$%pre74857548%_
                                         (reverse _%$%pre74847536%_)))
                                    (if (gx#stx-pair? _%$%tl74767520%_)
                                        (let ((_%$%e74867551%_
                                               (gx#syntax-e _%$%tl74767520%_)))
                                          (let ((_%$%hd74877555%_
                                                 (##car _%$%e74867551%_))
                                                (_%$%tl74887558%_
                                                 (##cdr _%$%e74867551%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd74877555%_)
                                                (let ((_g23887_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74877555%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23888_
                                                           (if (##values?
                                                                _g23887_)
                                                               (##values-length
                                                                _g23887_)
                                                               1)))
                                                      (if (not (##fx= _g23888_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23888_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target74897561%_
                                                           (##values-ref
                                                            _g23887_
                                                            0))
                                                          (_%$%tl74917564%_
                                                           (##values-ref
                                                            _g23887_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl74917564%_)
                                                          (letrec ((_%$%loop74927567%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd74907571%_ _%$%opt74967574%_)
                              (if (gx#stx-pair? _%$%hd74907571%_)
                                  (let ((_%$%e74937576%_
                                         (gx#syntax-e _%$%hd74907571%_)))
                                    (let ((_%$%lp-hd74947580%_
                                           (##car _%$%e74937576%_))
                                          (_%$%lp-tl74957583%_
                                           (##cdr _%$%e74937576%_)))
                                      (let ((__tmp23889
                                             (cons _%$%lp-hd74947580%_
                                                   _%$%opt74967574%_)))
                                        (declare (not safe))
                                        (_%$%loop74927567%_
                                         _%$%lp-tl74957583%_
                                         __tmp23889))))
                                  (let ((_%$%opt74977586%_
                                         (reverse _%$%opt74967574%_)))
                                    (if (gx#stx-pair? _%$%tl74887558%_)
                                        (let ((_%$%e74987589%_
                                               (gx#syntax-e _%$%tl74887558%_)))
                                          (let ((_%$%hd74997593%_
                                                 (##car _%$%e74987589%_))
                                                (_%$%tl75007596%_
                                                 (##cdr _%$%e74987589%_)))
                                            (if (gx#stx-null? _%$%tl75007596%_)
                                                (gx#stx-wrap-source
                                                 (cons _%$%hd74997593%_
                                                       (foldr (lambda (_%$%g76277632%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g76287635%_)
                        (cons _%$%g76277632%_ _%$%g76287635%_))
                      (foldr (lambda (_%$%g76297638%_ _%$%g76307641%_)
                               (cons _%$%g76297638%_ _%$%g76307641%_))
                             '()
                             _%$%opt74977586%_)
                      _%$%pre74857548%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#stx-source _%stx6004%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74697506%_
                                                   _%$%g74707510%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74697506%_
                                           _%$%g74707510%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop74927567%_ _%$%target74897561%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74697506%_ _%$%g74707510%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74697506%_
                                                   _%$%g74707510%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74697506%_
                                           _%$%g74707510%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop74807529%_ _%$%target74777523%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74697506%_ _%$%g74707510%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74697506%_
                                                   _%$%g74707510%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74697506%_ _%$%g74707510%_)))))
                                 (__tmp23890
                                  (list _%pre7352%_
                                        (reverse _%right7360%_)
                                        _%primary7350%_)))
                            (declare (not safe))
                            (_%$%g74687644%_ __tmp23890))))))
                 (_%generate-kw-primary6018%_
                  (lambda (_%key6617%_
                           _%kwargs6619%_
                           _%args6620%_
                           _%body6621%_)
                    (letrec ((_%make-body6623%_
                              (lambda (_%kwargs7219%_ _%kwvals7221%_)
                                (if (pair? _%kwargs7219%_)
                                    (let* ((_%kwarg7223%_
                                            (##car _%kwargs7219%_))
                                           (_%var7226%_ (cadr _%kwarg7223%_))
                                           (_%default7229%_
                                            (caddr _%kwarg7223%_))
                                           (_%kwval7232%_ (car _%kwvals7221%_))
                                           (_%rest-kwargs7235%_
                                            (##cdr _%kwargs7219%_))
                                           (_%rest-kwvals7238%_
                                            (cdr _%kwvals7221%_))
                                           (_%$%g72437266%_
                                            (lambda (_%$%g72447262%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g72447262%_)))
                                           (_%$%g72427346%_
                                            (lambda (_%$%g72447270%_)
                                              (if (gx#stx-pair?
                                                   _%$%g72447270%_)
                                                  (let ((_%$%e72497273%_
                                                         (gx#syntax-e
                                                          _%$%g72447270%_)))
                                                    (let ((_%$%hd72507277%_
                                                           (##car _%$%e72497273%_))
                                                          (_%$%tl72517280%_
                                                           (##cdr _%$%e72497273%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl72517280%_)
                                                          (let ((_%$%e72527283%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl72517280%_)))
                    (let ((_%$%hd72537287%_ (##car _%$%e72527283%_))
                          (_%$%tl72547290%_ (##cdr _%$%e72527283%_)))
                      (if (gx#stx-pair? _%$%tl72547290%_)
                          (let ((_%$%e72557293%_
                                 (gx#syntax-e _%$%tl72547290%_)))
                            (let ((_%$%hd72567297%_ (##car _%$%e72557293%_))
                                  (_%$%tl72577300%_ (##cdr _%$%e72557293%_)))
                              (if (gx#stx-pair? _%$%tl72577300%_)
                                  (let ((_%$%e72587303%_
                                         (gx#syntax-e _%$%tl72577300%_)))
                                    (let ((_%$%hd72597307%_
                                           (##car _%$%e72587303%_))
                                          (_%$%tl72607310%_
                                           (##cdr _%$%e72587303%_)))
                                      (if (gx#stx-null? _%$%tl72607310%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'let-values)
                                                (cons (cons (cons (cons _%$%hd72507277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'eq?)
                                                  (cons _%$%hd72537287%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'absent-value)
                                                              '())))
                                            (cons _%$%hd72567297%_
                                                  (cons _%$%hd72537287%_
                                                        '()))))
                                '()))
                    '())
              (cons _%$%hd72597307%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g72437266%_
                                             _%$%g72447270%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g72437266%_ _%$%g72447270%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g72437266%_ _%$%g72447270%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g72437266%_ _%$%g72447270%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g72437266%_
                                                     _%$%g72447270%_)))))
                                           (__tmp23891
                                            (list _%var7226%_
                                                  _%kwval7232%_
                                                  _%default7229%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-body6623%_
                                                     _%rest-kwargs7235%_
                                                     _%rest-kwvals7238%_)))))
                                      (declare (not safe))
                                      (_%$%g72427346%_ __tmp23891))
                                    (cons 'begin _%body6621%_))))
                             (_%make-main6625%_
                              (lambda ()
                                (let* ((_%$%g70297037%_
                                        (lambda (_%$%g70307033%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g70307033%_)))
                                       (_%$%g70287211%_
                                        (lambda (_%$%g70307041%_)
                                          (let* ((_%$%g70567073%_
                                                  (lambda (_%$%g70577069%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g70577069%_)))
                                                 (_%$%g70557207%_
                                                  (lambda (_%$%g70577077%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g70577077%_)
                                                        (let ((_g23892_
                                                               (gx#syntax-split-splice
                                                                _%$%g70577077%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23893_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23892_)
                               (##values-length _g23892_)
                               1)))
                      (if (not (##fx= _g23893_ 2))
                          (error "Context expects 2 values" _g23893_)))
                    (let ((_%$%target70597080%_ (##values-ref _g23892_ 0))
                          (_%$%tl70617083%_ (##values-ref _g23892_ 1)))
                      (if (gx#stx-null? _%$%tl70617083%_)
                          (letrec ((_%$%loop70627086%_
                                    (lambda (_%$%hd70607090%_
                                             _%$%kwval70667093%_)
                                      (if (gx#stx-pair? _%$%hd70607090%_)
                                          (let ((_%$%e70637095%_
                                                 (gx#syntax-e
                                                  _%$%hd70607090%_)))
                                            (let ((_%$%lp-hd70647099%_
                                                   (##car _%$%e70637095%_))
                                                  (_%$%lp-tl70657102%_
                                                   (##cdr _%$%e70637095%_)))
                                              (let ((__tmp23894
                                                     (cons _%$%lp-hd70647099%_
                                                           _%$%kwval70667093%_)))
                                                (declare (not safe))
                                                (_%$%loop70627086%_
                                                 _%$%lp-tl70657102%_
                                                 __tmp23894))))
                                          (let* ((_%$%kwval70677105%_
                                                  (reverse _%$%kwval70667093%_))
                                                 (_%$%g71257133%_
                                                  (lambda (_%$%g71267129%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g71267129%_)))
                                                 (_%$%g71247203%_
                                                  (lambda (_%$%g71267137%_)
                                                    (let* ((_%$%g71537161%_
                                                            (lambda (_%$%g71547157%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g71547157%_)))
                                                           (_%$%g71527191%_
                                                            (lambda (_%$%g71547165%_)
                                                              (gx#stx-wrap-source
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'lambda)
                             (cons (cons _%$%g70307041%_
                                         (foldr (lambda (_%$%g71827185%_
                                                         _%$%g71837188%_)
                                                  (cons _%$%g71827185%_
                                                        _%$%g71837188%_))
                                                _%$%g71267137%_
                                                _%$%kwval70677105%_))
                                   (cons _%$%g71547165%_ '())))
                       (gx#stx-source _%stx6004%_))))
                   (__tmp23895
                    (let ((__tmp23896
                           (foldr (lambda (_%$%g71947197%_ _%$%g71957200%_)
                                    (cons _%$%g71947197%_ _%$%g71957200%_))
                                  '()
                                  _%$%kwval70677105%_)))
                      (declare (not safe))
                      (_%make-body6623%_ _%kwargs6619%_ __tmp23896))))
              (declare (not safe))
              (_%$%g71527191%_ __tmp23895)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g71247203%_ _%args6620%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop70627086%_ _%$%target70597080%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g70567073%_ _%$%g70577077%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g70567073%_ _%$%g70577077%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23897
                                                  (gx#gentemps
                                                   (map cadr _%kwargs6619%_))))
                                            (declare (not safe))
                                            (_%$%g70557207%_ __tmp23897))))
                                       (__tmp23898
                                        (let ((_%$e7215%_ _%key6617%_))
                                          (if _%$e7215%_
                                              _%$e7215%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g70287211%_ __tmp23898))))
                             (_%make-dispatch6626%_
                              (lambda (_%main6726%_)
                                (let* ((_%$%g67296737%_
                                        (lambda (_%$%g67306733%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g67306733%_)))
                                       (_%$%g67287019%_
                                        (lambda (_%$%g67306741%_)
                                          (let* ((_%$%g67566773%_
                                                  (lambda (_%$%g67576769%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g67576769%_)))
                                                 (_%$%g67557015%_
                                                  (lambda (_%$%g67576777%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g67576777%_)
                                                        (let ((_g23899_
                                                               (gx#syntax-split-splice
                                                                _%$%g67576777%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23900_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23899_)
                               (##values-length _g23899_)
                               1)))
                      (if (not (##fx= _g23900_ 2))
                          (error "Context expects 2 values" _g23900_)))
                    (let ((_%$%target67596780%_ (##values-ref _g23899_ 0))
                          (_%$%tl67616783%_ (##values-ref _g23899_ 1)))
                      (if (gx#stx-null? _%$%tl67616783%_)
                          (letrec ((_%$%loop67626786%_
                                    (lambda (_%$%hd67606790%_ _%$%kw67666793%_)
                                      (if (gx#stx-pair? _%$%hd67606790%_)
                                          (let ((_%$%e67636795%_
                                                 (gx#syntax-e
                                                  _%$%hd67606790%_)))
                                            (let ((_%$%lp-hd67646799%_
                                                   (##car _%$%e67636795%_))
                                                  (_%$%lp-tl67656802%_
                                                   (##cdr _%$%e67636795%_)))
                                              (let ((__tmp23901
                                                     (cons _%$%lp-hd67646799%_
                                                           _%$%kw67666793%_)))
                                                (declare (not safe))
                                                (_%$%loop67626786%_
                                                 _%$%lp-tl67656802%_
                                                 __tmp23901))))
                                          (let* ((_%$%kw67676805%_
                                                  (reverse _%$%kw67666793%_))
                                                 (_%$%g68256842%_
                                                  (lambda (_%$%g68266838%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g68266838%_)))
                                                 (_%$%g68246976%_
                                                  (lambda (_%$%g68266846%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g68266846%_)
                                                        (let ((_g23902_
                                                               (gx#syntax-split-splice
                                                                _%$%g68266846%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23903_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23902_)
                               (##values-length _g23902_)
                               1)))
                      (if (not (##fx= _g23903_ 2))
                          (error "Context expects 2 values" _g23903_)))
                    (let ((_%$%target68286849%_ (##values-ref _g23902_ 0))
                          (_%$%tl68306852%_ (##values-ref _g23902_ 1)))
                      (if (gx#stx-null? _%$%tl68306852%_)
                          (letrec ((_%$%loop68316855%_
                                    (lambda (_%$%hd68296859%_
                                             _%$%get-kw68356862%_)
                                      (if (gx#stx-pair? _%$%hd68296859%_)
                                          (let ((_%$%e68326864%_
                                                 (gx#syntax-e
                                                  _%$%hd68296859%_)))
                                            (let ((_%$%lp-hd68336868%_
                                                   (##car _%$%e68326864%_))
                                                  (_%$%lp-tl68346871%_
                                                   (##cdr _%$%e68326864%_)))
                                              (let ((__tmp23904
                                                     (cons _%$%lp-hd68336868%_
                                                           _%$%get-kw68356862%_)))
                                                (declare (not safe))
                                                (_%$%loop68316855%_
                                                 _%$%lp-tl68346871%_
                                                 __tmp23904))))
                                          (let* ((_%$%get-kw68366874%_
                                                  (reverse _%$%get-kw68356862%_))
                                                 (_%$%g68946902%_
                                                  (lambda (_%$%g68956898%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g68956898%_)))
                                                 (_%$%g68936972%_
                                                  (lambda (_%$%g68956906%_)
                                                    (let* ((_%$%g69226930%_
                                                            (lambda (_%$%g69236926%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g69236926%_)))
                                                           (_%$%g69216960%_
                                                            (lambda (_%$%g69236934%_)
                                                              (if _%key6617%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g69236934%_
                          (cons (gx#datum->syntax '#f 'begin-annotation)
                                (cons (cons (gx#datum->syntax '#f '@kw-entry)
                                            (foldr (lambda (_%$%g69516954%_
                                                            _%$%g69526957%_)
                                                     (cons _%$%g69516954%_
                                                           _%$%g69526957%_))
                                                   '()
                                                   _%$%kw67676805%_))
                                      (cons _%$%g69236934%_ '()))))))
                   (__tmp23905
                    (gx#stx-wrap-source
                     (cons (gx#datum->syntax '#f 'lambda)
                           (cons (cons _%$%g67306741%_
                                       (gx#datum->syntax '#f 'args))
                                 (cons (cons (gx#datum->syntax '#f 'apply)
                                             (cons _%$%g68956906%_
                                                   (cons _%$%g67306741%_
                                                         (foldr (lambda (_%$%g69636966%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g69646969%_)
                          (cons _%$%g69636966%_ _%$%g69646969%_))
                        (cons (gx#datum->syntax '#f 'args) '())
                        _%$%get-kw68366874%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))
                     (gx#stx-source _%stx6004%_))))
              (declare (not safe))
              (_%$%g69216960%_ __tmp23905)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g68936972%_ _%main6726%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop68316855%_ _%$%target68286849%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g68256842%_ _%$%g68266846%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g68256842%_ _%$%g68266846%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23906
                                                  (map (lambda (_%kwarg6980%_)
                                                         (let* ((_%$%g69836991%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g69846987%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g69846987%_)))
                        (_%$%g69827011%_
                         (lambda (_%$%g69846995%_)
                           (cons (gx#datum->syntax '#f 'symbolic-table-ref)
                                 (cons _%$%g67306741%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g69846995%_ '()))
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'absent-value)
                                                   '()))))))
                        (__tmp23907 (car _%kwarg6980%_)))
                   (declare (not safe))
                   (_%$%g69827011%_ __tmp23907)))
               _%kwargs6619%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g68246976%_ __tmp23906))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop67626786%_ _%$%target67596780%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g67566773%_ _%$%g67576777%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g67566773%_ _%$%g67576777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23908
                                                  (map car _%kwargs6619%_)))
                                            (declare (not safe))
                                            (_%$%g67557015%_ __tmp23908))))
                                       (__tmp23909
                                        (let ((_%$e7023%_ _%key6617%_))
                                          (if _%$e7023%_
                                              _%$e7023%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g67287019%_ __tmp23909)))))
                      (let* ((_%$%g66286636%_
                              (lambda (_%$%g66296632%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g66296632%_)))
                             (_%$%g66276722%_
                              (lambda (_%$%g66296640%_)
                                (let* ((_%$%g66566664%_
                                        (lambda (_%$%g66576660%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g66576660%_)))
                                       (_%$%g66556718%_
                                        (lambda (_%$%g66576668%_)
                                          (let* ((_%$%g66846692%_
                                                  (lambda (_%$%g66856688%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g66856688%_)))
                                                 (_%$%g66836714%_
                                                  (lambda (_%$%g66856696%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let-values)
                                                          (cons (cons (cons (cons _%$%g66296640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                          '())
                                    (cons _%$%g66856696%_ '()))
                              '())
                        (cons _%$%g66576668%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23910
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-main6625%_))))
                                            (declare (not safe))
                                            (_%$%g66836714%_ __tmp23910))))
                                       (__tmp23911
                                        (let ()
                                          (declare (not safe))
                                          (_%make-dispatch6626%_
                                           _%$%g66296640%_))))
                                  (declare (not safe))
                                  (_%$%g66556718%_ __tmp23911))))
                             (__tmp23912 (gx#genident 'kw-lambda-main)))
                        (declare (not safe))
                        (_%$%g66276722%_ __tmp23912)))))
                 (_%generate-kw-dispatch6019%_
                  (lambda (_%primary6530%_ _%kwargs6532%_ _%strict?6533%_)
                    (let* ((_%$%g65356554%_
                            (lambda (_%$%g65366550%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g65366550%_)))
                           (_%$%g65346613%_
                            (lambda (_%$%g65366558%_)
                              (if (gx#stx-pair? _%$%g65366558%_)
                                  (let ((_%$%e65406561%_
                                         (gx#syntax-e _%$%g65366558%_)))
                                    (let ((_%$%hd65416565%_
                                           (##car _%$%e65406561%_))
                                          (_%$%tl65426568%_
                                           (##cdr _%$%e65406561%_)))
                                      (if (gx#stx-pair? _%$%tl65426568%_)
                                          (let ((_%$%e65436571%_
                                                 (gx#syntax-e
                                                  _%$%tl65426568%_)))
                                            (let ((_%$%hd65446575%_
                                                   (##car _%$%e65436571%_))
                                                  (_%$%tl65456578%_
                                                   (##cdr _%$%e65436571%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl65456578%_)
                                                  (let ((_%$%e65466581%_
                                                         (gx#syntax-e
                                                          _%$%tl65456578%_)))
                                                    (let ((_%$%hd65476585%_
                                                           (##car _%$%e65466581%_))
                                                          (_%$%tl65486588%_
                                                           (##cdr _%$%e65466581%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl65486588%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'lambda%)
                        (cons _%$%hd65476585%_
                              (cons (cons (gx#datum->syntax '#f 'apply)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'keyword-dispatch)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd65416565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd65446575%_ (cons _%$%hd65476585%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g65356554%_ _%$%g65366558%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g65356554%_
                                                     _%$%g65366558%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g65356554%_
                                             _%$%g65366558%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g65356554%_ _%$%g65366558%_)))))
                           (__tmp23913
                            (list (if _%strict?6533%_
                                      (let ((__tmp23914
                                             (map car _%kwargs6532%_)))
                                        (declare (not safe))
                                        (_%generate-kw-table6020%_ __tmp23914))
                                      '#f)
                                  _%primary6530%_
                                  (gx#genident 'args))))
                      (declare (not safe))
                      (_%$%g65346613%_ __tmp23913))))
                 (_%generate-kw-table6020%_
                  (lambda (_%kws6504%_)
                    (let _%rehash6507%_ ((_%pht6510%_
                                          (##make-vector
                                           (length _%kws6504%_)
                                           '#f)))
                      (let _%lp6513%_ ((_%rest6516%_ _%kws6504%_))
                        (if (pair? _%rest6516%_)
                            (let* ((_%key6519%_ (##car _%rest6516%_))
                                   (_%rest6522%_ (##cdr _%rest6516%_))
                                   (_%pos6525%_
                                    (fxmodulo
                                     (keyword-hash _%key6519%_)
                                     (vector-length _%pht6510%_))))
                              (if (vector-ref _%pht6510%_ _%pos6525%_)
                                  (if (##fx< (vector-length _%pht6510%_) '8192)
                                      (let ((__tmp23915
                                             (make-vector
                                              (quotient
                                               (let ((_g20731_ '3)
                                                     (_g20732_
                                                      (vector-length
                                                       _%pht6510%_)))
                                                 (let ((_g20733_
                                                        (##fx*? _g20731_
                                                                _g20732_)))
                                                   (if _g20733_
                                                       _g20733_
                                                       (fx* _g20731_
                                                            _g20732_))))
                                               '2)
                                              '#f)))
                                        (declare (not safe))
                                        (_%rehash6507%_ __tmp23915))
                                      (error '"Unresolvable keyword collision"
                                             _%kws6504%_))
                                  (begin
                                    (vector-set!
                                     _%pht6510%_
                                     _%pos6525%_
                                     _%key6519%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%lp6513%_ _%rest6522%_)))))
                            _%pht6510%_))))))
          (let* ((_%__stx2174221744%_ _%stx6004%_)
                 (_%$%g60246055%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2174221744%_))))
            (let ((_%__kont2174521746%_
                   (lambda (_%$%g60266485%_ _%$%g60276487%_)
                     (cons (gx#datum->syntax '#f 'lambda%)
                           (cons _%$%g60276487%_ _%$%g60266485%_))))
                  (_%__kont2174721748%_
                   (lambda (_%$%g60346259%_ _%$%g60356261%_)
                     (let ((_g23916_
                            (let ()
                              (declare (not safe))
                              (_%opt-lambda-split6010%_ _%$%g60356261%_))))
                       (begin
                         (let ((_g23917_
                                (if (##values? _g23916_)
                                    (##values-length _g23916_)
                                    1)))
                           (if (not (##fx= _g23917_ 3))
                               (error "Context expects 3 values" _g23917_)))
                         (let ((_%pre6274%_ (##values-ref _g23916_ 0))
                               (_%opt6276%_ (##values-ref _g23916_ 1))
                               (_%tail6277%_ (##values-ref _g23916_ 2)))
                           (let* ((_%$%g62796287%_
                                   (lambda (_%$%g62806283%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g62806283%_)))
                                  (_%$%g62786454%_
                                   (lambda (_%$%g62806291%_)
                                     (let* ((_%$%g63076315%_
                                             (lambda (_%$%g63086311%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g63086311%_)))
                                            (_%$%g63066450%_
                                             (lambda (_%$%g63086319%_)
                                               (let* ((_%$%g63356352%_
                                                       (lambda (_%$%g63366348%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g63366348%_)))
                                                      (_%$%g63346446%_
                                                       (lambda (_%$%g63366356%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g63366356%_)
                                                             (let ((_g23918_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g63366356%_ '0)))
                       (begin
                         (let ((_g23919_
                                (if (##values? _g23918_)
                                    (##values-length _g23918_)
                                    1)))
                           (if (not (##fx= _g23919_ 2))
                               (error "Context expects 2 values" _g23919_)))
                         (let ((_%$%target63386359%_ (##values-ref _g23918_ 0))
                               (_%$%tl63406362%_ (##values-ref _g23918_ 1)))
                           (if (gx#stx-null? _%$%tl63406362%_)
                               (letrec ((_%$%loop63416365%_
                                         (lambda (_%$%hd63396369%_
                                                  _%$%clause63456372%_)
                                           (if (gx#stx-pair? _%$%hd63396369%_)
                                               (let ((_%$%e63426374%_
                                                      (gx#syntax-e
                                                       _%$%hd63396369%_)))
                                                 (let ((_%$%lp-hd63436378%_
                                                        (##car _%$%e63426374%_))
                                                       (_%$%lp-tl63446381%_
                                                        (##cdr _%$%e63426374%_)))
                                                   (let ((__tmp23920
                                                          (cons _%$%lp-hd63436378%_
                                                                _%$%clause63456372%_)))
                                                     (declare (not safe))
                                                     (_%$%loop63416365%_
                                                      _%$%lp-tl63446381%_
                                                      __tmp23920))))
                                               (let* ((_%$%clause63466384%_
                                                       (reverse _%$%clause63456372%_))
                                                      (_%$%g64046412%_
                                                       (lambda (_%$%g64056408%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g64056408%_)))
                                                      (_%$%g64036434%_
                                                       (lambda (_%$%g64056416%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              '@rich-lambda)
                             (cons (cons (gx#datum->syntax '#f 'let-values)
                                         (cons (cons (cons (cons _%$%g62806291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g63086319%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())
                                               (cons _%$%g64056416%_ '())))
                                   '())))))
              (__tmp23921
               (gx#stx-wrap-source
                (cons (gx#datum->syntax '#f 'case-lambda)
                      (foldr (lambda (_%$%g64376440%_ _%$%g64386443%_)
                               (cons _%$%g64376440%_ _%$%g64386443%_))
                             '()
                             _%$%clause63466384%_))
                (gx#stx-source _%stx6004%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g64036434%_
                                                  __tmp23921))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop63416365%_
                                    _%$%target63386359%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g63356352%_ _%$%g63366356%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g63356352%_ _%$%g63366356%_)))))
              (__tmp23922
               (let ()
                 (declare (not safe))
                 (_%generate-opt-dispatch6015%_
                  _%$%g62806291%_
                  _%pre6274%_
                  _%opt6276%_
                  _%tail6277%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g63346446%_
                                                  __tmp23922))))
                                            (__tmp23923
                                             (gx#stx-wrap-source
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-opt-primary6014%_
                                                 _%pre6274%_
                                                 _%opt6276%_
                                                 _%tail6277%_
                                                 _%$%g60346259%_))
                                              (gx#stx-source _%stx6004%_))))
                                       (declare (not safe))
                                       (_%$%g63066450%_ __tmp23923))))
                                  (__tmp23924 (gx#genident 'opt-lambda)))
                             (declare (not safe))
                             (_%$%g62786454%_ __tmp23924)))))))
                  (_%__kont2174921750%_
                   (lambda (_%$%g60426082%_ _%$%g60436084%_)
                     (let* ((_%$%g61006107%_
                             (lambda (_%$%g61016103%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g61016103%_)))
                            (_%$%g60996228%_
                             (lambda (_%$%g61016111%_)
                               (let ((_g23925_
                                      (let ()
                                        (declare (not safe))
                                        (_%kw-lambda-split6012%_
                                         _%$%g60436084%_))))
                                 (begin
                                   (let ((_g23926_
                                          (if (##values? _g23925_)
                                              (##values-length _g23925_)
                                              1)))
                                     (if (not (##fx= _g23926_ 3))
                                         (error "Context expects 3 values"
                                                _g23926_)))
                                   (let ((_%key6120%_
                                          (##values-ref _g23925_ 0))
                                         (_%kwargs6122%_
                                          (##values-ref _g23925_ 1))
                                         (_%args6123%_
                                          (##values-ref _g23925_ 2)))
                                     (let* ((_%$%g61256133%_
                                             (lambda (_%$%g61266129%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g61266129%_)))
                                            (_%$%g61246224%_
                                             (lambda (_%$%g61266137%_)
                                               (let* ((_%$%g61586166%_
                                                       (lambda (_%$%g61596162%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g61596162%_)))
                                                      (_%$%g61576220%_
                                                       (lambda (_%$%g61596170%_)
                                                         (let* ((_%$%g61866194%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g61876190%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g61876190%_)))
                        (_%$%g61856216%_
                         (lambda (_%$%g61876198%_)
                           (cons (gx#datum->syntax '#f 'begin-annotation)
                                 (cons (gx#datum->syntax '#f '@rich-lambda)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'let-values)
                                                   (cons (cons (cons (cons _%$%g61266137%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons _%$%g61596170%_ '()))
                       '())
                 (cons _%$%g61876198%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))))
                        (__tmp23927
                         (gx#stx-wrap-source
                          (let ((__tmp23928 (not _%key6120%_)))
                            (declare (not safe))
                            (_%generate-kw-dispatch6019%_
                             _%$%g61266137%_
                             _%kwargs6122%_
                             __tmp23928))
                          (gx#stx-source _%stx6004%_))))
                   (declare (not safe))
                   (_%$%g61856216%_ __tmp23927))))
              (__tmp23929
               (gx#stx-wrap-source
                (let ()
                  (declare (not safe))
                  (_%generate-kw-primary6018%_
                   _%key6120%_
                   _%kwargs6122%_
                   _%args6123%_
                   _%$%g60426082%_))
                (gx#stx-source _%stx6004%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g61576220%_
                                                  __tmp23929))))
                                            (__tmp23930
                                             (gx#genident 'kw-lambda)))
                                       (declare (not safe))
                                       (_%$%g61246224%_ __tmp23930)))))))
                            (__tmp23931
                             (let ()
                               (declare (not safe))
                               (_%check-duplicate-bindings6013%_
                                _%$%g60436084%_))))
                       (declare (not safe))
                       (_%$%g60996228%_ __tmp23931)))))
              (let* ((_%__match2178721788%_
                      (lambda (_%$%e60446062%_
                               _%$%hd60456066%_
                               _%$%tl60466069%_
                               _%$%e60476072%_
                               _%$%hd60486076%_
                               _%$%tl60496079%_)
                        (let ((_%$%g60426082%_ _%$%tl60496079%_)
                              (_%$%g60436084%_ _%$%hd60486076%_))
                          (if (let ()
                                (declare (not safe))
                                (_%kw-lambda?6011%_ _%$%g60436084%_))
                              (_%__kont2174921750%_
                               _%$%g60426082%_
                               _%$%g60436084%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g60246055%_))))))
                     (_%__match2177521776%_
                      (lambda (_%$%e60366239%_
                               _%$%hd60376243%_
                               _%$%tl60386246%_
                               _%$%e60396249%_
                               _%$%hd60406253%_
                               _%$%tl60416256%_)
                        (let ((_%$%g60346259%_ _%$%tl60416256%_)
                              (_%$%g60356261%_ _%$%hd60406253%_))
                          (if (let ()
                                (declare (not safe))
                                (_%opt-lambda?6009%_ _%$%g60356261%_))
                              (_%__kont2174721748%_
                               _%$%g60346259%_
                               _%$%g60356261%_)
                              (_%__match2178721788%_
                               _%$%e60366239%_
                               _%$%hd60376243%_
                               _%$%tl60386246%_
                               _%$%e60396249%_
                               _%$%hd60406253%_
                               _%$%tl60416256%_)))))
                     (_%__match2176321764%_
                      (lambda (_%$%e60286465%_
                               _%$%hd60296469%_
                               _%$%tl60306472%_
                               _%$%e60316475%_
                               _%$%hd60326479%_
                               _%$%tl60336482%_)
                        (let ((_%$%g60266485%_ _%$%tl60336482%_)
                              (_%$%g60276487%_ _%$%hd60326479%_))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-lambda?6007%_ _%$%g60276487%_))
                              (_%__kont2174521746%_
                               _%$%g60266485%_
                               _%$%g60276487%_)
                              (_%__match2177521776%_
                               _%$%e60286465%_
                               _%$%hd60296469%_
                               _%$%tl60306472%_
                               _%$%e60316475%_
                               _%$%hd60326479%_
                               _%$%tl60336482%_))))))
                (if (gx#stx-pair? _%__stx2174221744%_)
                    (let ((_%$%e60286465%_ (gx#syntax-e _%__stx2174221744%_)))
                      (let ((_%$%tl60306472%_ (##cdr _%$%e60286465%_))
                            (_%$%hd60296469%_ (##car _%$%e60286465%_)))
                        (if (gx#stx-pair? _%$%tl60306472%_)
                            (let ((_%$%e60316475%_
                                   (gx#syntax-e _%$%tl60306472%_)))
                              (let ((_%$%tl60336482%_ (##cdr _%$%e60316475%_))
                                    (_%$%hd60326479%_ (##car _%$%e60316475%_)))
                                (_%__match2176321764%_
                                 _%$%e60286465%_
                                 _%$%hd60296469%_
                                 _%$%tl60306472%_
                                 _%$%e60316475%_
                                 _%$%hd60326479%_
                                 _%$%tl60336482%_)))
                            (let () (declare (not safe)) (_%$%g60246055%_)))))
                    (let () (declare (not safe)) (_%$%g60246055%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def|
      (lambda (_%$stx9521%_)
        (let* ((_%__stx2179021792%_ _%$stx9521%_)
               (_%$%g95299641%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2179021792%_))))
          (let ((_%__kont2179321794%_
                 (lambda (_%$%g953110079%_
                          _%$%g953210081%_
                          _%$%g953310082%_
                          _%$%g953410083%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons (cons _%$%g953410083%_ _%$%g953310082%_)
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g953210081%_
                                                 (foldr (lambda (_%$%g1010510108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1010610111%_)
                  (cons _%$%g1010510108%_ _%$%g1010610111%_))
                '()
                _%$%g953110079%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2179721798%_
                 (lambda (_%$%g95569966%_
                          _%$%g95579968%_
                          _%$%g95589969%_
                          _%$%g95599970%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g95599970%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g95589969%_
                                                 (foldr (lambda (_%$%g99959998%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g999610001%_)
                  (cons _%$%g99959998%_ _%$%g999610001%_))
                '()
                _%$%g95569966%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons 'macro:
                                           (cons _%$%g95579968%_ '())))))))
                (_%__kont2180121802%_
                 (lambda (_%$%g95859846%_ _%$%g95869848%_ _%$%g95879849%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g95879849%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g95869848%_
                                                 (foldr (lambda (_%$%g98689871%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g98699874%_)
                  (cons _%$%g98689871%_ _%$%g98699874%_))
                '()
                _%$%g95859846%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2180521806%_
                 (lambda (_%$%g96069764%_ _%$%g96079766%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96079766%_ '())
                               (cons _%$%g96069764%_ '())))))
                (_%__kont2180721808%_
                 (lambda (_%$%g96179702%_ _%$%g96189704%_ _%$%g96199705%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96199705%_ '())
                               (cons _%$%g96189704%_
                                     (cons 'macro:
                                           (cons _%$%g96179702%_ '()))))))))
            (let* ((_%__match2196921970%_
                    (lambda (_%$%e96209648%_
                             _%$%hd96219652%_
                             _%$%tl96229655%_
                             _%$%e96239658%_
                             _%$%hd96249662%_
                             _%$%tl96259665%_
                             _%$%e96269668%_
                             _%$%hd96279672%_
                             _%$%tl96289675%_
                             _%$%e96299678%_
                             _%$%hd96309682%_
                             _%$%tl96319685%_
                             _%$%e96329688%_
                             _%$%e96339692%_
                             _%$%hd96349696%_
                             _%$%tl96359699%_)
                      (let ((_%$%g96179702%_ _%$%hd96349696%_)
                            (_%$%g96189704%_ _%$%hd96279672%_)
                            (_%$%g96199705%_ _%$%hd96249662%_))
                        (if (and (gx#identifier? _%$%g96199705%_)
                                 (gx#identifier? _%$%g96179702%_))
                            (_%__kont2180721808%_
                             _%$%g96179702%_
                             _%$%g96189704%_
                             _%$%g96199705%_)
                            (let () (declare (not safe)) (_%$%g95299641%_))))))
                   (_%__match2194921950%_
                    (lambda (_%$%e96209648%_
                             _%$%hd96219652%_
                             _%$%tl96229655%_
                             _%$%e96239658%_
                             _%$%hd96249662%_
                             _%$%tl96259665%_
                             _%$%e96269668%_
                             _%$%hd96279672%_
                             _%$%tl96289675%_)
                      (if (gx#stx-pair? _%$%tl96289675%_)
                          (let ((_%$%e96299678%_
                                 (gx#syntax-e _%$%tl96289675%_)))
                            (let ((_%$%tl96319685%_ (##cdr _%$%e96299678%_))
                                  (_%$%hd96309682%_ (##car _%$%e96299678%_)))
                              (if (gx#stx-datum? _%$%hd96309682%_)
                                  (let ((_%$%e96329688%_
                                         (gx#stx-e _%$%hd96309682%_)))
                                    (if (equal? _%$%e96329688%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl96319685%_)
                                            (let ((_%$%e96339692%_
                                                   (gx#syntax-e
                                                    _%$%tl96319685%_)))
                                              (let ((_%$%tl96359699%_
                                                     (##cdr _%$%e96339692%_))
                                                    (_%$%hd96349696%_
                                                     (##car _%$%e96339692%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl96359699%_)
                                                    (_%__match2196921970%_
                                                     _%$%e96209648%_
                                                     _%$%hd96219652%_
                                                     _%$%tl96229655%_
                                                     _%$%e96239658%_
                                                     _%$%hd96249662%_
                                                     _%$%tl96259665%_
                                                     _%$%e96269668%_
                                                     _%$%hd96279672%_
                                                     _%$%tl96289675%_
                                                     _%$%e96299678%_
                                                     _%$%hd96309682%_
                                                     _%$%tl96319685%_
                                                     _%$%e96329688%_
                                                     _%$%e96339692%_
                                                     _%$%hd96349696%_
                                                     _%$%tl96359699%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g95299641%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g95299641%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g95299641%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g95299641%_)))))
                          (let () (declare (not safe)) (_%$%g95299641%_)))))
                   (_%__match2193121932%_
                    (lambda (_%$%e96089734%_
                             _%$%hd96099738%_
                             _%$%tl96109741%_
                             _%$%e96119744%_
                             _%$%hd96129748%_
                             _%$%tl96139751%_
                             _%$%e96149754%_
                             _%$%hd96159758%_
                             _%$%tl96169761%_)
                      (let ((_%$%g96069764%_ _%$%hd96159758%_)
                            (_%$%g96079766%_ _%$%hd96129748%_))
                        (if (gx#identifier? _%$%g96079766%_)
                            (_%__kont2180521806%_
                             _%$%g96069764%_
                             _%$%g96079766%_)
                            (let () (declare (not safe)) (_%$%g95299641%_))))))
                   (_%__match2192321924%_
                    (lambda (_%$%e96089734%_
                             _%$%hd96099738%_
                             _%$%tl96109741%_
                             _%$%e96119744%_
                             _%$%hd96129748%_
                             _%$%tl96139751%_)
                      (if (gx#stx-pair? _%$%tl96139751%_)
                          (let ((_%$%e96149754%_
                                 (gx#syntax-e _%$%tl96139751%_)))
                            (let ((_%$%tl96169761%_ (##cdr _%$%e96149754%_))
                                  (_%$%hd96159758%_ (##car _%$%e96149754%_)))
                              (if (gx#stx-null? _%$%tl96169761%_)
                                  (_%__match2193121932%_
                                   _%$%e96089734%_
                                   _%$%hd96099738%_
                                   _%$%tl96109741%_
                                   _%$%e96119744%_
                                   _%$%hd96129748%_
                                   _%$%tl96139751%_
                                   _%$%e96149754%_
                                   _%$%hd96159758%_
                                   _%$%tl96169761%_)
                                  (_%__match2194921950%_
                                   _%$%e96089734%_
                                   _%$%hd96099738%_
                                   _%$%tl96109741%_
                                   _%$%e96119744%_
                                   _%$%hd96129748%_
                                   _%$%tl96139751%_
                                   _%$%e96149754%_
                                   _%$%hd96159758%_
                                   _%$%tl96169761%_))))
                          (let () (declare (not safe)) (_%$%g95299641%_)))))
                   (_%__match2191121912%_
                    (lambda (_%$%e95889788%_
                             _%$%hd95899792%_
                             _%$%tl95909795%_
                             _%$%e95919798%_
                             _%$%hd95929802%_
                             _%$%tl95939805%_
                             _%$%e95949808%_
                             _%$%hd95959812%_
                             _%$%tl95969815%_
                             _%__splice2180321804%_
                             _%$%target95979818%_
                             _%$%tl95999821%_)
                      (letrec ((_%$%loop96009824%_
                                (lambda (_%$%hd95989828%_ _%$%body96049831%_)
                                  (if (gx#stx-pair? _%$%hd95989828%_)
                                      (let ((_%$%e96019833%_
                                             (gx#syntax-e _%$%hd95989828%_)))
                                        (let ((_%$%lp-tl96039840%_
                                               (##cdr _%$%e96019833%_))
                                              (_%$%lp-hd96029837%_
                                               (##car _%$%e96019833%_)))
                                          (let ((__tmp23932
                                                 (cons _%$%lp-hd96029837%_
                                                       _%$%body96049831%_)))
                                            (declare (not safe))
                                            (_%$%loop96009824%_
                                             _%$%lp-tl96039840%_
                                             __tmp23932))))
                                      (let ((_%$%body96059843%_
                                             (reverse _%$%body96049831%_)))
                                        (let ((_%$%g95859846%_
                                               _%$%body96059843%_)
                                              (_%$%g95869848%_
                                               _%$%tl95969815%_)
                                              (_%$%g95879849%_
                                               _%$%hd95959812%_))
                                          (if (gx#identifier? _%$%g95879849%_)
                                              (_%__kont2180121802%_
                                               _%$%g95859846%_
                                               _%$%g95869848%_
                                               _%$%g95879849%_)
                                              (_%__match2192321924%_
                                               _%$%e95889788%_
                                               _%$%hd95899792%_
                                               _%$%tl95909795%_
                                               _%$%e95919798%_
                                               _%$%hd95929802%_
                                               _%$%tl95939805%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96009824%_ _%$%target95979818%_ '())))))
                   (_%__match2190321904%_
                    (lambda (_%$%e95889788%_
                             _%$%hd95899792%_
                             _%$%tl95909795%_
                             _%$%e95919798%_
                             _%$%hd95929802%_
                             _%$%tl95939805%_
                             _%$%e95949808%_
                             _%$%hd95959812%_
                             _%$%tl95969815%_)
                      (if (gx#stx-pair/null? _%$%tl95939805%_)
                          (let ((_%__splice2180321804%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl95939805%_
                                  '0)))
                            (let ((_%$%tl95999821%_
                                   (##vector-ref _%__splice2180321804%_ '1))
                                  (_%$%target95979818%_
                                   (##vector-ref _%__splice2180321804%_ '0)))
                              (if (gx#stx-null? _%$%tl95999821%_)
                                  (_%__match2191121912%_
                                   _%$%e95889788%_
                                   _%$%hd95899792%_
                                   _%$%tl95909795%_
                                   _%$%e95919798%_
                                   _%$%hd95929802%_
                                   _%$%tl95939805%_
                                   _%$%e95949808%_
                                   _%$%hd95959812%_
                                   _%$%tl95969815%_
                                   _%__splice2180321804%_
                                   _%$%target95979818%_
                                   _%$%tl95999821%_)
                                  (_%__match2192321924%_
                                   _%$%e95889788%_
                                   _%$%hd95899792%_
                                   _%$%tl95909795%_
                                   _%$%e95919798%_
                                   _%$%hd95929802%_
                                   _%$%tl95939805%_))))
                          (_%__match2192321924%_
                           _%$%e95889788%_
                           _%$%hd95899792%_
                           _%$%tl95909795%_
                           _%$%e95919798%_
                           _%$%hd95929802%_
                           _%$%tl95939805%_))))
                   (_%__match2188521886%_
                    (lambda (_%$%e95609884%_
                             _%$%hd95619888%_
                             _%$%tl95629891%_
                             _%$%e95639894%_
                             _%$%hd95649898%_
                             _%$%tl95659901%_
                             _%$%e95669904%_
                             _%$%hd95679908%_
                             _%$%tl95689911%_
                             _%$%e95699914%_
                             _%$%hd95709918%_
                             _%$%tl95719921%_
                             _%$%e95729924%_
                             _%$%e95739928%_
                             _%$%hd95749932%_
                             _%$%tl95759935%_
                             _%__splice2179921800%_
                             _%$%target95769938%_
                             _%$%tl95789941%_)
                      (letrec ((_%$%loop95799944%_
                                (lambda (_%$%hd95779948%_ _%$%body95839951%_)
                                  (if (gx#stx-pair? _%$%hd95779948%_)
                                      (let ((_%$%e95809953%_
                                             (gx#syntax-e _%$%hd95779948%_)))
                                        (let ((_%$%lp-tl95829960%_
                                               (##cdr _%$%e95809953%_))
                                              (_%$%lp-hd95819957%_
                                               (##car _%$%e95809953%_)))
                                          (let ((__tmp23933
                                                 (cons _%$%lp-hd95819957%_
                                                       _%$%body95839951%_)))
                                            (declare (not safe))
                                            (_%$%loop95799944%_
                                             _%$%lp-tl95829960%_
                                             __tmp23933))))
                                      (let ((_%$%body95849963%_
                                             (reverse _%$%body95839951%_)))
                                        (let ((_%$%g95569966%_
                                               _%$%body95849963%_)
                                              (_%$%g95579968%_
                                               _%$%hd95749932%_)
                                              (_%$%g95589969%_
                                               _%$%tl95689911%_)
                                              (_%$%g95599970%_
                                               _%$%hd95679908%_))
                                          (if (and (gx#identifier?
                                                    _%$%g95599970%_)
                                                   (gx#identifier?
                                                    _%$%g95579968%_))
                                              (_%__kont2179721798%_
                                               _%$%g95569966%_
                                               _%$%g95579968%_
                                               _%$%g95589969%_
                                               _%$%g95599970%_)
                                              (_%__match2190321904%_
                                               _%$%e95609884%_
                                               _%$%hd95619888%_
                                               _%$%tl95629891%_
                                               _%$%e95639894%_
                                               _%$%hd95649898%_
                                               _%$%tl95659901%_
                                               _%$%e95669904%_
                                               _%$%hd95679908%_
                                               _%$%tl95689911%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop95799944%_ _%$%target95769938%_ '())))))
                   (_%__match2185921860%_
                    (lambda (_%$%e95609884%_
                             _%$%hd95619888%_
                             _%$%tl95629891%_
                             _%$%e95639894%_
                             _%$%hd95649898%_
                             _%$%tl95659901%_
                             _%$%e95669904%_
                             _%$%hd95679908%_
                             _%$%tl95689911%_)
                      (if (gx#stx-pair? _%$%tl95659901%_)
                          (let ((_%$%e95699914%_
                                 (gx#syntax-e _%$%tl95659901%_)))
                            (let ((_%$%tl95719921%_ (##cdr _%$%e95699914%_))
                                  (_%$%hd95709918%_ (##car _%$%e95699914%_)))
                              (if (gx#stx-datum? _%$%hd95709918%_)
                                  (let ((_%$%e95729924%_
                                         (gx#stx-e _%$%hd95709918%_)))
                                    (if (equal? _%$%e95729924%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl95719921%_)
                                            (let ((_%$%e95739928%_
                                                   (gx#syntax-e
                                                    _%$%tl95719921%_)))
                                              (let ((_%$%tl95759935%_
                                                     (##cdr _%$%e95739928%_))
                                                    (_%$%hd95749932%_
                                                     (##car _%$%e95739928%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl95759935%_)
                                                    (let ((_%__splice2179921800%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl95759935%_
                                                            '0)))
                                                      (let ((_%$%tl95789941%_
                                                             (##vector-ref
                                                              _%__splice2179921800%_
                                                              '1))
                                                            (_%$%target95769938%_
                                                             (##vector-ref
                                                              _%__splice2179921800%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl95789941%_)
                                                            (_%__match2188521886%_
                                                             _%$%e95609884%_
                                                             _%$%hd95619888%_
                                                             _%$%tl95629891%_
                                                             _%$%e95639894%_
                                                             _%$%hd95649898%_
                                                             _%$%tl95659901%_
                                                             _%$%e95669904%_
                                                             _%$%hd95679908%_
                                                             _%$%tl95689911%_
                                                             _%$%e95699914%_
                                                             _%$%hd95709918%_
                                                             _%$%tl95719921%_
                                                             _%$%e95729924%_
                                                             _%$%e95739928%_
                                                             _%$%hd95749932%_
                                                             _%$%tl95759935%_
                                                             _%__splice2179921800%_
                                                             _%$%target95769938%_
                                                             _%$%tl95789941%_)
                                                            (_%__match2190321904%_
                                                             _%$%e95609884%_
                                                             _%$%hd95619888%_
                                                             _%$%tl95629891%_
                                                             _%$%e95639894%_
                                                             _%$%hd95649898%_
                                                             _%$%tl95659901%_
                                                             _%$%e95669904%_
                                                             _%$%hd95679908%_
                                                             _%$%tl95689911%_))))
                                                    (_%__match2190321904%_
                                                     _%$%e95609884%_
                                                     _%$%hd95619888%_
                                                     _%$%tl95629891%_
                                                     _%$%e95639894%_
                                                     _%$%hd95649898%_
                                                     _%$%tl95659901%_
                                                     _%$%e95669904%_
                                                     _%$%hd95679908%_
                                                     _%$%tl95689911%_))))
                                            (_%__match2190321904%_
                                             _%$%e95609884%_
                                             _%$%hd95619888%_
                                             _%$%tl95629891%_
                                             _%$%e95639894%_
                                             _%$%hd95649898%_
                                             _%$%tl95659901%_
                                             _%$%e95669904%_
                                             _%$%hd95679908%_
                                             _%$%tl95689911%_))
                                        (_%__match2190321904%_
                                         _%$%e95609884%_
                                         _%$%hd95619888%_
                                         _%$%tl95629891%_
                                         _%$%e95639894%_
                                         _%$%hd95649898%_
                                         _%$%tl95659901%_
                                         _%$%e95669904%_
                                         _%$%hd95679908%_
                                         _%$%tl95689911%_)))
                                  (_%__match2190321904%_
                                   _%$%e95609884%_
                                   _%$%hd95619888%_
                                   _%$%tl95629891%_
                                   _%$%e95639894%_
                                   _%$%hd95649898%_
                                   _%$%tl95659901%_
                                   _%$%e95669904%_
                                   _%$%hd95679908%_
                                   _%$%tl95689911%_))))
                          (_%__match2190321904%_
                           _%$%e95609884%_
                           _%$%hd95619888%_
                           _%$%tl95629891%_
                           _%$%e95639894%_
                           _%$%hd95649898%_
                           _%$%tl95659901%_
                           _%$%e95669904%_
                           _%$%hd95679908%_
                           _%$%tl95689911%_))))
                   (_%__match2184121842%_
                    (lambda (_%$%e953510011%_
                             _%$%hd953610015%_
                             _%$%tl953710018%_
                             _%$%e953810021%_
                             _%$%hd953910025%_
                             _%$%tl954010028%_
                             _%$%e954110031%_
                             _%$%hd954210035%_
                             _%$%tl954310038%_
                             _%$%e954410041%_
                             _%$%hd954510045%_
                             _%$%tl954610048%_
                             _%__splice2179521796%_
                             _%$%target954710051%_
                             _%$%tl954910054%_)
                      (letrec ((_%$%loop955010057%_
                                (lambda (_%$%hd954810061%_ _%$%body955410064%_)
                                  (if (gx#stx-pair? _%$%hd954810061%_)
                                      (let ((_%$%e955110066%_
                                             (gx#syntax-e _%$%hd954810061%_)))
                                        (let ((_%$%lp-tl955310073%_
                                               (##cdr _%$%e955110066%_))
                                              (_%$%lp-hd955210070%_
                                               (##car _%$%e955110066%_)))
                                          (let ((__tmp23934
                                                 (cons _%$%lp-hd955210070%_
                                                       _%$%body955410064%_)))
                                            (declare (not safe))
                                            (_%$%loop955010057%_
                                             _%$%lp-tl955310073%_
                                             __tmp23934))))
                                      (let ((_%$%body955510076%_
                                             (reverse _%$%body955410064%_)))
                                        (_%__kont2179321794%_
                                         _%$%body955510076%_
                                         _%$%tl954310038%_
                                         _%$%tl954610048%_
                                         _%$%hd954510045%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop955010057%_ _%$%target954710051%_ '()))))))
              (if (gx#stx-pair? _%__stx2179021792%_)
                  (let ((_%$%e953510011%_ (gx#syntax-e _%__stx2179021792%_)))
                    (let ((_%$%tl953710018%_ (##cdr _%$%e953510011%_))
                          (_%$%hd953610015%_ (##car _%$%e953510011%_)))
                      (if (gx#stx-pair? _%$%tl953710018%_)
                          (let ((_%$%e953810021%_
                                 (gx#syntax-e _%$%tl953710018%_)))
                            (let ((_%$%tl954010028%_ (##cdr _%$%e953810021%_))
                                  (_%$%hd953910025%_ (##car _%$%e953810021%_)))
                              (if (gx#stx-pair? _%$%hd953910025%_)
                                  (let ((_%$%e954110031%_
                                         (gx#syntax-e _%$%hd953910025%_)))
                                    (let ((_%$%tl954310038%_
                                           (##cdr _%$%e954110031%_))
                                          (_%$%hd954210035%_
                                           (##car _%$%e954110031%_)))
                                      (if (gx#stx-pair? _%$%hd954210035%_)
                                          (let ((_%$%e954410041%_
                                                 (gx#syntax-e
                                                  _%$%hd954210035%_)))
                                            (let ((_%$%tl954610048%_
                                                   (##cdr _%$%e954410041%_))
                                                  (_%$%hd954510045%_
                                                   (##car _%$%e954410041%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl954010028%_)
                                                  (let ((_%__splice2179521796%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl954010028%_
                                                          '0)))
                                                    (let ((_%$%tl954910054%_
                                                           (##vector-ref
                                                            _%__splice2179521796%_
                                                            '1))
                                                          (_%$%target954710051%_
                                                           (##vector-ref
                                                            _%__splice2179521796%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl954910054%_)
                                                          (_%__match2184121842%_
                                                           _%$%e953510011%_
                                                           _%$%hd953610015%_
                                                           _%$%tl953710018%_
                                                           _%$%e953810021%_
                                                           _%$%hd953910025%_
                                                           _%$%tl954010028%_
                                                           _%$%e954110031%_
                                                           _%$%hd954210035%_
                                                           _%$%tl954310038%_
                                                           _%$%e954410041%_
                                                           _%$%hd954510045%_
                                                           _%$%tl954610048%_
                                                           _%__splice2179521796%_
                                                           _%$%target954710051%_
                                                           _%$%tl954910054%_)
                                                          (_%__match2185921860%_
                                                           _%$%e953510011%_
                                                           _%$%hd953610015%_
                                                           _%$%tl953710018%_
                                                           _%$%e953810021%_
                                                           _%$%hd953910025%_
                                                           _%$%tl954010028%_
                                                           _%$%e954110031%_
                                                           _%$%hd954210035%_
                                                           _%$%tl954310038%_))))
                                                  (_%__match2185921860%_
                                                   _%$%e953510011%_
                                                   _%$%hd953610015%_
                                                   _%$%tl953710018%_
                                                   _%$%e953810021%_
                                                   _%$%hd953910025%_
                                                   _%$%tl954010028%_
                                                   _%$%e954110031%_
                                                   _%$%hd954210035%_
                                                   _%$%tl954310038%_))))
                                          (_%__match2185921860%_
                                           _%$%e953510011%_
                                           _%$%hd953610015%_
                                           _%$%tl953710018%_
                                           _%$%e953810021%_
                                           _%$%hd953910025%_
                                           _%$%tl954010028%_
                                           _%$%e954110031%_
                                           _%$%hd954210035%_
                                           _%$%tl954310038%_))))
                                  (_%__match2192321924%_
                                   _%$%e953510011%_
                                   _%$%hd953610015%_
                                   _%$%tl953710018%_
                                   _%$%e953810021%_
                                   _%$%hd953910025%_
                                   _%$%tl954010028%_))))
                          (let () (declare (not safe)) (_%$%g95299641%_)))))
                  (let () (declare (not safe)) (_%$%g95299641%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def*|
      (lambda (_%$stx10121%_)
        (let* ((_%$%g1012510149%_
                (lambda (_%$%g1012610145%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1012610145%_)))
               (_%$%g1012410232%_
                (lambda (_%$%g1012610153%_)
                  (if (gx#stx-pair? _%$%g1012610153%_)
                      (let ((_%$%e1012910156%_
                             (gx#syntax-e _%$%g1012610153%_)))
                        (let ((_%$%hd1013010160%_ (##car _%$%e1012910156%_))
                              (_%$%tl1013110163%_ (##cdr _%$%e1012910156%_)))
                          (if (gx#stx-pair? _%$%tl1013110163%_)
                              (let ((_%$%e1013210166%_
                                     (gx#syntax-e _%$%tl1013110163%_)))
                                (let ((_%$%hd1013310170%_
                                       (##car _%$%e1013210166%_))
                                      (_%$%tl1013410173%_
                                       (##cdr _%$%e1013210166%_)))
                                  (if (gx#stx-pair/null? _%$%tl1013410173%_)
                                      (let ((_g23935_
                                             (gx#syntax-split-splice
                                              _%$%tl1013410173%_
                                              '0)))
                                        (begin
                                          (let ((_g23936_
                                                 (if (##values? _g23935_)
                                                     (##values-length _g23935_)
                                                     1)))
                                            (if (not (##fx= _g23936_ 2))
                                                (error "Context expects 2 values"
                                                       _g23936_)))
                                          (let ((_%$%target1013510176%_
                                                 (##values-ref _g23935_ 0))
                                                (_%$%tl1013710179%_
                                                 (##values-ref _g23935_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1013710179%_)
                                                (letrec ((_%$%loop1013810182%_
                                                          (lambda (_%$%hd1013610186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clauses1014210189%_)
                    (if (gx#stx-pair? _%$%hd1013610186%_)
                        (let ((_%$%e1013910191%_
                               (gx#syntax-e _%$%hd1013610186%_)))
                          (let ((_%$%lp-hd1014010195%_
                                 (##car _%$%e1013910191%_))
                                (_%$%lp-tl1014110198%_
                                 (##cdr _%$%e1013910191%_)))
                            (let ((__tmp23937
                                   (cons _%$%lp-hd1014010195%_
                                         _%$%clauses1014210189%_)))
                              (declare (not safe))
                              (_%$%loop1013810182%_
                               _%$%lp-tl1014110198%_
                               __tmp23937))))
                        (let ((_%$%clauses1014310201%_
                               (reverse _%$%clauses1014210189%_)))
                          (if (gx#identifier? _%$%hd1013310170%_)
                              (cons (gx#datum->syntax '#f 'define-values)
                                    (cons (cons _%$%hd1013310170%_ '())
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'case-lambda)
                                                      (foldr (lambda (_%$%g1022310226%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1022410229%_)
                       (cons _%$%g1022310226%_ _%$%g1022410229%_))
                     '()
                     _%$%clauses1014310201%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              (let ()
                                (declare (not safe))
                                (_%$%g1012510149%_ _%$%g1012610153%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1013810182%_
                                                     _%$%target1013510176%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1012510149%_
                                                   _%$%g1012610153%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1012510149%_
                                         _%$%g1012610153%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1012510149%_ _%$%g1012610153%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1012510149%_ _%$%g1012610153%_))))))
          (declare (not safe))
          (_%$%g1012410232%_ _%$stx10121%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#defvalues|
      (lambda (_%$stx10237%_)
        (let* ((_%$%g1024110259%_
                (lambda (_%$%g1024210255%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1024210255%_)))
               (_%$%g1024010314%_
                (lambda (_%$%g1024210263%_)
                  (if (gx#stx-pair? _%$%g1024210263%_)
                      (let ((_%$%e1024510266%_
                             (gx#syntax-e _%$%g1024210263%_)))
                        (let ((_%$%hd1024610270%_ (##car _%$%e1024510266%_))
                              (_%$%tl1024710273%_ (##cdr _%$%e1024510266%_)))
                          (if (gx#stx-pair? _%$%tl1024710273%_)
                              (let ((_%$%e1024810276%_
                                     (gx#syntax-e _%$%tl1024710273%_)))
                                (let ((_%$%hd1024910280%_
                                       (##car _%$%e1024810276%_))
                                      (_%$%tl1025010283%_
                                       (##cdr _%$%e1024810276%_)))
                                  (if (gx#stx-pair? _%$%tl1025010283%_)
                                      (let ((_%$%e1025110286%_
                                             (gx#syntax-e _%$%tl1025010283%_)))
                                        (let ((_%$%hd1025210290%_
                                               (##car _%$%e1025110286%_))
                                              (_%$%tl1025310293%_
                                               (##cdr _%$%e1025110286%_)))
                                          (if (gx#stx-null? _%$%tl1025310293%_)
                                              (if (gx#identifier-list?
                                                   _%$%hd1024910280%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'define-values)
                                                        (cons _%$%hd1024910280%_
                                                              (cons _%$%hd1025210290%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1024110259%_
                                                     _%$%g1024210263%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1024110259%_
                                                 _%$%g1024210263%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1024110259%_
                                         _%$%g1024210263%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1024110259%_ _%$%g1024210263%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1024110259%_ _%$%g1024210263%_))))))
          (declare (not safe))
          (_%$%g1024010314%_ _%$stx10237%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
      (lambda (_%x10329%_)
        (if (or (eq? (gx#current-compilation-target) 'js)
                (gx#current-portable-fixnums?))
            (gx#portable-fixnum? _%x10329%_)
            (fixnum? _%x10329%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
      (lambda (_%x10318%_)
        (let ((_%$e10321%_ (symbol? _%x10318%_)))
          (if _%$e10321%_
              _%$e10321%_
              (let ((_%$e10325%_ (keyword? _%x10318%_)))
                (if _%$e10325%_
                    _%$e10325%_
                    (if (number? _%x10318%_)
                        (|gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                         _%x10318%_)
                        (immediate? _%x10318%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#case|
      (lambda (_%$stx10336%_)
        (let* ((_%$%g1034010364%_
                (lambda (_%$%g1034110360%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1034110360%_)))
               (_%$%g1033910447%_
                (lambda (_%$%g1034110368%_)
                  (if (gx#stx-pair? _%$%g1034110368%_)
                      (let ((_%$%e1034410371%_
                             (gx#syntax-e _%$%g1034110368%_)))
                        (let ((_%$%hd1034510375%_ (##car _%$%e1034410371%_))
                              (_%$%tl1034610378%_ (##cdr _%$%e1034410371%_)))
                          (if (gx#stx-pair? _%$%tl1034610378%_)
                              (let ((_%$%e1034710381%_
                                     (gx#syntax-e _%$%tl1034610378%_)))
                                (let ((_%$%hd1034810385%_
                                       (##car _%$%e1034710381%_))
                                      (_%$%tl1034910388%_
                                       (##cdr _%$%e1034710381%_)))
                                  (if (gx#stx-pair/null? _%$%tl1034910388%_)
                                      (let ((_g23938_
                                             (gx#syntax-split-splice
                                              _%$%tl1034910388%_
                                              '0)))
                                        (begin
                                          (let ((_g23939_
                                                 (if (##values? _g23938_)
                                                     (##values-length _g23938_)
                                                     1)))
                                            (if (not (##fx= _g23939_ 2))
                                                (error "Context expects 2 values"
                                                       _g23939_)))
                                          (let ((_%$%target1035010391%_
                                                 (##values-ref _g23938_ 0))
                                                (_%$%tl1035210394%_
                                                 (##values-ref _g23938_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1035210394%_)
                                                (letrec ((_%$%loop1035310397%_
                                                          (lambda (_%$%hd1035110401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause1035710404%_)
                    (if (gx#stx-pair? _%$%hd1035110401%_)
                        (let ((_%$%e1035410406%_
                               (gx#syntax-e _%$%hd1035110401%_)))
                          (let ((_%$%lp-hd1035510410%_
                                 (##car _%$%e1035410406%_))
                                (_%$%lp-tl1035610413%_
                                 (##cdr _%$%e1035410406%_)))
                            (let ((__tmp23940
                                   (cons _%$%lp-hd1035510410%_
                                         _%$%clause1035710404%_)))
                              (declare (not safe))
                              (_%$%loop1035310397%_
                               _%$%lp-tl1035610413%_
                               __tmp23940))))
                        (let ((_%$%clause1035810416%_
                               (reverse _%$%clause1035710404%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons (gx#datum->syntax '#f '$e)
                                            (cons _%$%hd1034810385%_ '()))
                                      (cons (cons (gx#datum->syntax '#f '~case)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         '$e)
                                                        (foldr (lambda (_%$%g1043810441%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g1043910444%_)
                         (cons _%$%g1043810441%_ _%$%g1043910444%_))
                       '()
                       _%$%clause1035810416%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1035310397%_
                                                     _%$%target1035010391%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1034010364%_
                                                   _%$%g1034110368%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1034010364%_
                                         _%$%g1034110368%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1034010364%_ _%$%g1034110368%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1034010364%_ _%$%g1034110368%_))))))
          (declare (not safe))
          (_%$%g1033910447%_ _%$stx10336%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case|
      (lambda (_%stx10452%_)
        (letrec ((_%parse-clauses10455%_
                  (lambda (_%e12900%_ _%clauses12902%_)
                    (let _%lp12904%_ ((_%rest12907%_ _%clauses12902%_)
                                      (_%datums12909%_ '())
                                      (_%dispatch12910%_ '())
                                      (_%default12911%_ '#f))
                      (let* ((_%__stx2206822070%_ _%rest12907%_)
                             (_%$%g1291412926%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2206822070%_))))
                        (let ((_%__kont2207122072%_
                               (lambda (_%$%g1291612958%_ _%$%g1291712960%_)
                                 (let* ((_%__stx2197221974%_ _%$%g1291712960%_)
                                        (_%$%g1297813051%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2197221974%_))))
                                   (let ((_%__kont2197521976%_
                                          (lambda (_%$%g1298013408%_)
                                            (if (gx#stx-null?
                                                 _%$%g1291612958%_)
                                                (let* ((_%$%g1342313431%_
                                                        (lambda (_%$%g1342413427%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1342413427%_)))
                                                       (_%$%g1342213450%_
                                                        (lambda (_%$%g1342413435%_)
                                                          (let ((__tmp23941
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g1298013408%_
                               (cons _%$%g1342413435%_ '()))))
                    (declare (not safe))
                    (_%lp12904%_
                     '()
                     _%datums12909%_
                     _%dispatch12910%_
                     __tmp23941)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1342213450%_
                                                   _%e12900%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10452%_
                                                 _%$%g1291712960%_))))
                                         (_%__kont2197721978%_
                                          (lambda (_%$%g1299013348%_)
                                            (if (gx#stx-null?
                                                 _%$%g1291612958%_)
                                                (let ((__tmp23942
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'begin)
                                                             (foldr (lambda (_%$%g1336213365%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1336313368%_)
                              (cons _%$%g1336213365%_ _%$%g1336313368%_))
                            '()
                            _%$%g1299013348%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12904%_
                                                   '()
                                                   _%datums12909%_
                                                   _%dispatch12910%_
                                                   __tmp23942))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10452%_
                                                 _%$%g1291712960%_))))
                                         (_%__kont2198121982%_
                                          (lambda (_%$%g1300313235%_
                                                   _%$%g1300413237%_)
                                            (if (null? (foldr (lambda (_%$%g1325513258%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1325613261%_)
                        (cons _%$%g1325513258%_ _%$%g1325613261%_))
                      '()
                      _%$%g1300413237%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12904%_
                                                   _%$%g1291612958%_
                                                   _%datums12909%_
                                                   _%dispatch12910%_
                                                   _%default12911%_))
                                                (let* ((_%$%g1326413272%_
                                                        (lambda (_%$%g1326513268%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1326513268%_)))
                                                       (_%$%g1326313299%_
                                                        (lambda (_%$%g1326513276%_)
                                                          (let ((__tmp23944
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (map gx#stx-e
                                    (foldr (lambda (_%$%g1329013293%_
                                                    _%$%g1329113296%_)
                                             (cons _%$%g1329013293%_
                                                   _%$%g1329113296%_))
                                           '()
                                           _%$%g1300413237%_))
                               _%datums12909%_))
                        (__tmp23943
                         (cons (cons _%$%g1300313235%_
                                     (cons _%$%g1326513276%_ '()))
                               _%dispatch12910%_)))
                    (declare (not safe))
                    (_%lp12904%_
                     _%$%g1291612958%_
                     __tmp23944
                     __tmp23943
                     _%default12911%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1326313299%_
                                                   _%e12900%_)))))
                                         (_%__kont2198521986%_
                                          (lambda (_%$%g1302313124%_
                                                   _%$%g1302413126%_)
                                            (if (null? (foldr (lambda (_%$%g1314513148%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1314613151%_)
                        (cons _%$%g1314513148%_ _%$%g1314613151%_))
                      '()
                      _%$%g1302413126%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12904%_
                                                   _%$%g1291612958%_
                                                   _%datums12909%_
                                                   _%dispatch12910%_
                                                   _%default12911%_))
                                                (let ((__tmp23946
                                                       (cons (map gx#stx-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1315313156%_ _%$%g1315413159%_)
                                   (cons _%$%g1315313156%_ _%$%g1315413159%_))
                                 '()
                                 _%$%g1302413126%_))
                     _%datums12909%_))
              (__tmp23945
               (cons (cons (gx#datum->syntax '#f 'begin)
                           (foldr (lambda (_%$%g1316113164%_ _%$%g1316213167%_)
                                    (cons _%$%g1316113164%_ _%$%g1316213167%_))
                                  '()
                                  _%$%g1302313124%_))
                     _%dispatch12910%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12904%_
                                                   _%$%g1291612958%_
                                                   __tmp23946
                                                   __tmp23945
                                                   _%default12911%_))))))
                                     (let* ((_%__match2206522066%_
                                             (lambda (_%$%e1302513058%_
                                                      _%$%hd1302613062%_
                                                      _%$%tl1302713065%_
                                                      _%__splice2198721988%_
                                                      _%$%target1302813068%_
                                                      _%$%tl1303013071%_)
                                               (letrec ((_%$%loop1303113074%_
                                                         (lambda (_%$%hd1302913078%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1303513081%_)
                   (if (gx#stx-pair? _%$%hd1302913078%_)
                       (let ((_%$%e1303213083%_
                              (gx#syntax-e _%$%hd1302913078%_)))
                         (let ((_%$%lp-tl1303413090%_
                                (##cdr _%$%e1303213083%_))
                               (_%$%lp-hd1303313087%_
                                (##car _%$%e1303213083%_)))
                           (let ((__tmp23947
                                  (cons _%$%lp-hd1303313087%_
                                        _%$%datum1303513081%_)))
                             (declare (not safe))
                             (_%$%loop1303113074%_
                              _%$%lp-tl1303413090%_
                              __tmp23947))))
                       (let ((_%$%datum1303613093%_
                              (reverse _%$%datum1303513081%_)))
                         (if (gx#stx-pair/null? _%$%tl1302713065%_)
                             (let ((_%__splice2198921990%_
                                    (gx#syntax-split-splice->vector
                                     _%$%tl1302713065%_
                                     '0)))
                               (let ((_%$%tl1303913099%_
                                      (##vector-ref _%__splice2198921990%_ '1))
                                     (_%$%target1303713096%_
                                      (##vector-ref
                                       _%__splice2198921990%_
                                       '0)))
                                 (if (gx#stx-null? _%$%tl1303913099%_)
                                     (letrec ((_%$%loop1304013102%_
                                               (lambda (_%$%hd1303813106%_
                                                        _%$%body1304413109%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd1303813106%_)
                                                     (let ((_%$%e1304113111%_
                                                            (gx#syntax-e
                                                             _%$%hd1303813106%_)))
                                                       (let ((_%$%lp-tl1304313118%_
                                                              (##cdr _%$%e1304113111%_))
                                                             (_%$%lp-hd1304213115%_
                                                              (##car _%$%e1304113111%_)))
                                                         (let ((__tmp23948
                                                                (cons _%$%lp-hd1304213115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body1304413109%_)))
                   (declare (not safe))
                   (_%$%loop1304013102%_ _%$%lp-tl1304313118%_ __tmp23948))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body1304513121%_
                                                            (reverse _%$%body1304413109%_)))
                                                       (_%__kont2198521986%_
                                                        _%$%body1304513121%_
                                                        _%$%datum1303613093%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop1304013102%_
                                          _%$%target1303713096%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1297813051%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1297813051%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1303113074%_
                                                    _%$%target1302813068%_
                                                    '())))))
                                            (_%__match2205122052%_
                                             (lambda (_%$%e1300513177%_
                                                      _%$%hd1300613181%_
                                                      _%$%tl1300713184%_
                                                      _%__splice2198321984%_
                                                      _%$%target1300813187%_
                                                      _%$%tl1301013190%_)
                                               (letrec ((_%$%loop1301113193%_
                                                         (lambda (_%$%hd1300913197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1301513200%_)
                   (if (gx#stx-pair? _%$%hd1300913197%_)
                       (let ((_%$%e1301213202%_
                              (gx#syntax-e _%$%hd1300913197%_)))
                         (let ((_%$%lp-tl1301413209%_
                                (##cdr _%$%e1301213202%_))
                               (_%$%lp-hd1301313206%_
                                (##car _%$%e1301213202%_)))
                           (let ((__tmp23949
                                  (cons _%$%lp-hd1301313206%_
                                        _%$%datum1301513200%_)))
                             (declare (not safe))
                             (_%$%loop1301113193%_
                              _%$%lp-tl1301413209%_
                              __tmp23949))))
                       (let ((_%$%datum1301613212%_
                              (reverse _%$%datum1301513200%_)))
                         (if (gx#stx-pair? _%$%tl1300713184%_)
                             (let ((_%$%e1301713215%_
                                    (gx#syntax-e _%$%tl1300713184%_)))
                               (let ((_%$%tl1301913222%_
                                      (##cdr _%$%e1301713215%_))
                                     (_%$%hd1301813219%_
                                      (##car _%$%e1301713215%_)))
                                 (if (gx#identifier? _%$%hd1301813219%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/sugar~Sugar-2[1]#_g23950_|
                                          _%$%hd1301813219%_)
                                         (if (gx#stx-pair? _%$%tl1301913222%_)
                                             (let ((_%$%e1302013225%_
                                                    (gx#syntax-e
                                                     _%$%tl1301913222%_)))
                                               (let ((_%$%tl1302213232%_
                                                      (##cdr _%$%e1302013225%_))
                                                     (_%$%hd1302113229%_
                                                      (##car _%$%e1302013225%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl1302213232%_)
                                                     (_%__kont2198121982%_
                                                      _%$%hd1302113229%_
                                                      _%$%datum1301613212%_)
                                                     (_%__match2206522066%_
                                                      _%$%e1300513177%_
                                                      _%$%hd1300613181%_
                                                      _%$%tl1300713184%_
                                                      _%__splice2198321984%_
                                                      _%$%target1300813187%_
                                                      _%$%tl1301013190%_))))
                                             (_%__match2206522066%_
                                              _%$%e1300513177%_
                                              _%$%hd1300613181%_
                                              _%$%tl1300713184%_
                                              _%__splice2198321984%_
                                              _%$%target1300813187%_
                                              _%$%tl1301013190%_))
                                         (_%__match2206522066%_
                                          _%$%e1300513177%_
                                          _%$%hd1300613181%_
                                          _%$%tl1300713184%_
                                          _%__splice2198321984%_
                                          _%$%target1300813187%_
                                          _%$%tl1301013190%_))
                                     (_%__match2206522066%_
                                      _%$%e1300513177%_
                                      _%$%hd1300613181%_
                                      _%$%tl1300713184%_
                                      _%__splice2198321984%_
                                      _%$%target1300813187%_
                                      _%$%tl1301013190%_))))
                             (_%__match2206522066%_
                              _%$%e1300513177%_
                              _%$%hd1300613181%_
                              _%$%tl1300713184%_
                              _%__splice2198321984%_
                              _%$%target1300813187%_
                              _%$%tl1301013190%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1301113193%_
                                                    _%$%target1300813187%_
                                                    '())))))
                                            (_%__match2204322044%_
                                             (lambda (_%$%e1300513177%_
                                                      _%$%hd1300613181%_
                                                      _%$%tl1300713184%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%hd1300613181%_)
                                                   (let ((_%__splice2198321984%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%hd1300613181%_
                                                           '0)))
                                                     (let ((_%$%tl1301013190%_
                                                            (##vector-ref
                                                             _%__splice2198321984%_
                                                             '1))
                                                           (_%$%target1300813187%_
                                                            (##vector-ref
                                                             _%__splice2198321984%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1301013190%_)
                                                           (_%__match2205122052%_
                                                            _%$%e1300513177%_
                                                            _%$%hd1300613181%_
                                                            _%$%tl1300713184%_
                                                            _%__splice2198321984%_
                                                            _%$%target1300813187%_
                                                            _%$%tl1301013190%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g1297813051%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g1297813051%_)))))
                                            (_%__match2203722038%_
                                             (lambda (_%$%e1299113310%_
                                                      _%$%hd1299213314%_
                                                      _%$%tl1299313317%_
                                                      _%__splice2197921980%_
                                                      _%$%target1299413320%_
                                                      _%$%tl1299613323%_)
                                               (letrec ((_%$%loop1299713326%_
                                                         (lambda (_%$%hd1299513330%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body1300113333%_)
                   (if (gx#stx-pair? _%$%hd1299513330%_)
                       (let ((_%$%e1299813335%_
                              (gx#syntax-e _%$%hd1299513330%_)))
                         (let ((_%$%lp-tl1300013342%_
                                (##cdr _%$%e1299813335%_))
                               (_%$%lp-hd1299913339%_
                                (##car _%$%e1299813335%_)))
                           (let ((__tmp23951
                                  (cons _%$%lp-hd1299913339%_
                                        _%$%body1300113333%_)))
                             (declare (not safe))
                             (_%$%loop1299713326%_
                              _%$%lp-tl1300013342%_
                              __tmp23951))))
                       (let ((_%$%body1300213345%_
                              (reverse _%$%body1300113333%_)))
                         (_%__kont2197721978%_ _%$%body1300213345%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1299713326%_
                                                    _%$%target1299413320%_
                                                    '())))))
                                            (_%__match2202922030%_
                                             (lambda (_%$%e1299113310%_
                                                      _%$%hd1299213314%_
                                                      _%$%tl1299313317%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%tl1299313317%_)
                                                   (let ((_%__splice2197921980%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%tl1299313317%_
                                                           '0)))
                                                     (let ((_%$%tl1299613323%_
                                                            (##vector-ref
                                                             _%__splice2197921980%_
                                                             '1))
                                                           (_%$%target1299413320%_
                                                            (##vector-ref
                                                             _%__splice2197921980%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1299613323%_)
                                                           (_%__match2203722038%_
                                                            _%$%e1299113310%_
                                                            _%$%hd1299213314%_
                                                            _%$%tl1299313317%_
                                                            _%__splice2197921980%_
                                                            _%$%target1299413320%_
                                                            _%$%tl1299613323%_)
                                                           (_%__match2204322044%_
                                                            _%$%e1299113310%_
                                                            _%$%hd1299213314%_
                                                            _%$%tl1299313317%_))))
                                                   (_%__match2204322044%_
                                                    _%$%e1299113310%_
                                                    _%$%hd1299213314%_
                                                    _%$%tl1299313317%_)))))
                                       (if (gx#stx-pair? _%__stx2197221974%_)
                                           (let ((_%$%e1298113378%_
                                                  (gx#syntax-e
                                                   _%__stx2197221974%_)))
                                             (let ((_%$%tl1298313385%_
                                                    (##cdr _%$%e1298113378%_))
                                                   (_%$%hd1298213382%_
                                                    (##car _%$%e1298113378%_)))
                                               (if (gx#identifier?
                                                    _%$%hd1298213382%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/sugar~Sugar-2[1]#_g23952_|
                                                        _%$%hd1298213382%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl1298313385%_)
                                                           (let ((_%$%e1298413388%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl1298313385%_)))
                     (let ((_%$%tl1298613395%_ (##cdr _%$%e1298413388%_))
                           (_%$%hd1298513392%_ (##car _%$%e1298413388%_)))
                       (if (gx#identifier? _%$%hd1298513392%_)
                           (if (gx#free-identifier=?
                                |gerbil/core/sugar~Sugar-2[1]#_g23953_|
                                _%$%hd1298513392%_)
                               (if (gx#stx-pair? _%$%tl1298613395%_)
                                   (let ((_%$%e1298713398%_
                                          (gx#syntax-e _%$%tl1298613395%_)))
                                     (let ((_%$%tl1298913405%_
                                            (##cdr _%$%e1298713398%_))
                                           (_%$%hd1298813402%_
                                            (##car _%$%e1298713398%_)))
                                       (if (gx#stx-null? _%$%tl1298913405%_)
                                           (_%__kont2197521976%_
                                            _%$%hd1298813402%_)
                                           (_%__match2202922030%_
                                            _%$%e1298113378%_
                                            _%$%hd1298213382%_
                                            _%$%tl1298313385%_))))
                                   (_%__match2202922030%_
                                    _%$%e1298113378%_
                                    _%$%hd1298213382%_
                                    _%$%tl1298313385%_))
                               (_%__match2202922030%_
                                _%$%e1298113378%_
                                _%$%hd1298213382%_
                                _%$%tl1298313385%_))
                           (_%__match2202922030%_
                            _%$%e1298113378%_
                            _%$%hd1298213382%_
                            _%$%tl1298313385%_))))
                   (_%__match2202922030%_
                    _%$%e1298113378%_
                    _%$%hd1298213382%_
                    _%$%tl1298313385%_))
               (_%__match2204322044%_
                _%$%e1298113378%_
                _%$%hd1298213382%_
                _%$%tl1298313385%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match2204322044%_
                                                    _%$%e1298113378%_
                                                    _%$%hd1298213382%_
                                                    _%$%tl1298313385%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g1297813051%_))))))))
                              (_%__kont2207322074%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (_%check-duplicate-datums10457%_
                                    _%datums12909%_))
                                 (values (reverse _%datums12909%_)
                                         (reverse _%dispatch12910%_)
                                         (let ((_%$e12937%_ _%default12911%_))
                                           (if _%$e12937%_
                                               _%$e12937%_
                                               '#!void))))))
                          (let ((_%$%g1291312941%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx2206822070%_)
                                       (_%__kont2207322074%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1291412926%_))))))
                            (if (gx#stx-pair? _%__stx2206822070%_)
                                (let ((_%$%e1291812948%_
                                       (gx#syntax-e _%__stx2206822070%_)))
                                  (let ((_%$%tl1292012955%_
                                         (##cdr _%$%e1291812948%_))
                                        (_%$%hd1291912952%_
                                         (##car _%$%e1291812948%_)))
                                    (_%__kont2207122072%_
                                     _%$%tl1292012955%_
                                     _%$%hd1291912952%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1291312941%_)))))))))
                 (_%check-duplicate-datums10457%_
                  (lambda (_%datums12888%_)
                    (let ((_%ht12891%_ (make-hash-table)))
                      (for-each
                       (lambda (_%lst12894%_)
                         (for-each
                          (lambda (_%datum12897%_)
                            (if (hash-get _%ht12891%_ _%datum12897%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Duplicate datum"
                                 _%stx10452%_
                                 _%datum12897%_)
                                (hash-put! _%ht12891%_ _%datum12897%_ '#t)))
                          _%lst12894%_))
                       _%datums12888%_))))
                 (_%count-datums10458%_
                  (lambda (_%datums12881%_)
                    (foldl (lambda (_%lst12884%_ _%r12886%_)
                             (+ (length _%lst12884%_) _%r12886%_))
                           '0
                           _%datums12881%_)))
                 (_%symbolic-datums?10459%_
                  (lambda (_%datums12875%_)
                    (andmap (lambda (_%lst12878%_)
                              (andmap symbol? _%lst12878%_))
                            _%datums12875%_)))
                 (_%char-datums?10460%_
                  (lambda (_%datums12869%_)
                    (andmap (lambda (_%lst12872%_) (andmap char? _%lst12872%_))
                            _%datums12869%_)))
                 (_%fixnum-datums?10461%_
                  (lambda (_%datums12863%_)
                    (andmap (lambda (_%lst12866%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                                      _%lst12866%_))
                            _%datums12863%_)))
                 (_%eq-datums?10462%_
                  (lambda (_%datums12857%_)
                    (andmap (lambda (_%lst12860%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                      _%lst12860%_))
                            _%datums12857%_)))
                 (_%generate-simple-case10463%_
                  (lambda (_%e12623%_
                           _%datums12625%_
                           _%dispatch12626%_
                           _%default12627%_)
                    (let* ((_%$%g1262912637%_
                            (lambda (_%$%g1263012633%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1263012633%_)))
                           (_%$%g1262812853%_
                            (lambda (_%$%g1263012641%_)
                              (let _%recur12656%_ ((_%datums12659%_
                                                    _%datums12625%_)
                                                   (_%dispatch12661%_
                                                    _%dispatch12626%_))
                                (let* ((_%__stx2208622088%_ _%datums12659%_)
                                       (_%$%g1266412685%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx2208622088%_))))
                                  (let ((_%__kont2208922090%_
                                         (lambda (_%$%g1266612741%_
                                                  _%$%g1266712743%_)
                                           (let* ((_%$%g1276312775%_
                                                   (lambda (_%$%g1276412771%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g1276412771%_)))
                                                  (_%$%g1276212845%_
                                                   (lambda (_%$%g1276412779%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g1276412779%_)
                                                         (let ((_%$%e1276712782%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1276412779%_)))
                   (let ((_%$%hd1276812786%_ (##car _%$%e1276712782%_))
                         (_%$%tl1276912789%_ (##cdr _%$%e1276712782%_)))
                     (let* ((_%$%g1280612814%_
                             (lambda (_%$%g1280712810%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1280712810%_)))
                            (_%$%g1280512841%_
                             (lambda (_%$%g1280712818%_)
                               (cons (gx#datum->syntax '#f 'if)
                                     (cons (cons (gx#datum->syntax '#f 'or)
                                                 (foldr (lambda (_%$%g1283212835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1283312838%_)
                  (cons (cons (gx#datum->syntax '#f '~case-test)
                              (cons _%$%g1283212835%_
                                    (cons _%$%g1263012641%_ '())))
                        _%$%g1283312838%_))
                '()
                _%$%g1266712743%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%hd1276812786%_
                                                 (cons _%$%g1280712818%_
                                                       '()))))))
                            (__tmp23954
                             (let ()
                               (declare (not safe))
                               (_%recur12656%_
                                _%$%g1266612741%_
                                _%$%tl1276912789%_))))
                       (declare (not safe))
                       (_%$%g1280512841%_ __tmp23954))))
                 (let ()
                   (declare (not safe))
                   (_%$%g1276312775%_ _%$%g1276412779%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g1276212845%_
                                              _%dispatch12661%_))))
                                        (_%__kont2209322094%_
                                         (lambda () _%default12627%_)))
                                    (let ((_%__match2210922110%_
                                           (lambda (_%$%e1266812703%_
                                                    _%$%hd1266912707%_
                                                    _%$%tl1267012710%_
                                                    _%__splice2209122092%_
                                                    _%$%target1267112713%_
                                                    _%$%tl1267312716%_)
                                             (letrec ((_%$%loop1267412719%_
                                                       (lambda (_%$%hd1267212723%_
                                                                _%$%datum1267812726%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1267212723%_)
                                                             (let ((_%$%e1267512728%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1267212723%_)))
                       (let ((_%$%lp-tl1267712735%_ (##cdr _%$%e1267512728%_))
                             (_%$%lp-hd1267612732%_ (##car _%$%e1267512728%_)))
                         (let ((__tmp23955
                                (cons _%$%lp-hd1267612732%_
                                      _%$%datum1267812726%_)))
                           (declare (not safe))
                           (_%$%loop1267412719%_
                            _%$%lp-tl1267712735%_
                            __tmp23955))))
                     (let ((_%$%datum1267912738%_
                            (reverse _%$%datum1267812726%_)))
                       (declare (not safe))
                       (_%__kont2208922090%_
                        _%$%tl1267012710%_
                        _%$%datum1267912738%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1267412719%_
                                                  _%$%target1267112713%_
                                                  '()))))))
                                      (if (gx#stx-pair? _%__stx2208622088%_)
                                          (let ((_%$%e1266812703%_
                                                 (gx#syntax-e
                                                  _%__stx2208622088%_)))
                                            (let ((_%$%tl1267012710%_
                                                   (##cdr _%$%e1266812703%_))
                                                  (_%$%hd1266912707%_
                                                   (##car _%$%e1266812703%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd1266912707%_)
                                                  (let ((_%__splice2209122092%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd1266912707%_
                                                          '0)))
                                                    (let ((_%$%tl1267312716%_
                                                           (##vector-ref
                                                            _%__splice2209122092%_
                                                            '1))
                                                          (_%$%target1267112713%_
                                                           (##vector-ref
                                                            _%__splice2209122092%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1267312716%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match2210922110%_
                                                             _%$%e1266812703%_
                                                             _%$%hd1266912707%_
                                                             _%$%tl1267012710%_
                                                             _%__splice2209122092%_
                                                             _%$%target1267112713%_
                                                             _%$%tl1267312716%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont2209322094%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2209322094%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2209322094%_))))))))))
                      (declare (not safe))
                      (_%$%g1262812853%_ _%e12623%_))))
                 (_%datum-dispatch-index10464%_
                  (lambda (_%datums12497%_)
                    (let _%lp12500%_ ((_%rest12503%_ _%datums12497%_)
                                      (_%ix12505%_ '0)
                                      (_%r12506%_ '()))
                      (let* ((_%__stx2211222114%_ _%rest12503%_)
                             (_%$%g1250912530%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2211222114%_))))
                        (let ((_%__kont2211522116%_
                               (lambda (_%$%g1251112586%_ _%$%g1251212588%_)
                                 (let ((__tmp23957 (fx1+ _%ix12505%_))
                                       (__tmp23956
                                        (foldl (lambda (_%x12607%_ _%r12609%_)
                                                 (cons (cons _%x12607%_
                                                             _%ix12505%_)
                                                       _%r12609%_))
                                               _%r12506%_
                                               (foldr (lambda (_%$%g1261012613%_
                                                               _%$%g1261112616%_)
                                                        (cons _%$%g1261012613%_
                                                              _%$%g1261112616%_))
                                                      '()
                                                      _%$%g1251212588%_))))
                                   (declare (not safe))
                                   (_%lp12500%_
                                    _%$%g1251112586%_
                                    __tmp23957
                                    __tmp23956))))
                              (_%__kont2211922120%_ (lambda () _%r12506%_)))
                          (let ((_%__match2213522136%_
                                 (lambda (_%$%e1251312548%_
                                          _%$%hd1251412552%_
                                          _%$%tl1251512555%_
                                          _%__splice2211722118%_
                                          _%$%target1251612558%_
                                          _%$%tl1251812561%_)
                                   (letrec ((_%$%loop1251912564%_
                                             (lambda (_%$%hd1251712568%_
                                                      _%$%datum1252312571%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd1251712568%_)
                                                   (let ((_%$%e1252012573%_
                                                          (gx#syntax-e
                                                           _%$%hd1251712568%_)))
                                                     (let ((_%$%lp-tl1252212580%_
                                                            (##cdr _%$%e1252012573%_))
                                                           (_%$%lp-hd1252112577%_
                                                            (##car _%$%e1252012573%_)))
                                                       (let ((__tmp23958
                                                              (cons _%$%lp-hd1252112577%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%datum1252312571%_)))
                 (declare (not safe))
                 (_%$%loop1251912564%_ _%$%lp-tl1252212580%_ __tmp23958))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%datum1252412583%_
                                                          (reverse _%$%datum1252312571%_)))
                                                     (_%__kont2211522116%_
                                                      _%$%tl1251512555%_
                                                      _%$%datum1252412583%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop1251912564%_
                                        _%$%target1251612558%_
                                        '()))))))
                            (if (gx#stx-pair? _%__stx2211222114%_)
                                (let ((_%$%e1251312548%_
                                       (gx#syntax-e _%__stx2211222114%_)))
                                  (let ((_%$%tl1251512555%_
                                         (##cdr _%$%e1251312548%_))
                                        (_%$%hd1251412552%_
                                         (##car _%$%e1251312548%_)))
                                    (if (gx#stx-pair/null? _%$%hd1251412552%_)
                                        (let ((_%__splice2211722118%_
                                               (gx#syntax-split-splice->vector
                                                _%$%hd1251412552%_
                                                '0)))
                                          (let ((_%$%tl1251812561%_
                                                 (##vector-ref
                                                  _%__splice2211722118%_
                                                  '1))
                                                (_%$%target1251612558%_
                                                 (##vector-ref
                                                  _%__splice2211722118%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl1251812561%_)
                                                (_%__match2213522136%_
                                                 _%$%e1251312548%_
                                                 _%$%hd1251412552%_
                                                 _%$%tl1251512555%_
                                                 _%__splice2211722118%_
                                                 _%$%target1251612558%_
                                                 _%$%tl1251812561%_)
                                                (_%__kont2211922120%_))))
                                        (_%__kont2211922120%_))))
                                (_%__kont2211922120%_))))))))
                 (_%duplicate-indexes?10465%_
                  (lambda (_%xs12478%_)
                    (let ((_%ht12481%_ (make-hash-table-eq)))
                      (let _%lp12484%_ ((_%rest12487%_ _%xs12478%_))
                        (if (pair? _%rest12487%_)
                            (let* ((_%ix12490%_ (##car _%rest12487%_))
                                   (_%$e12493%_
                                    (hash-get _%ht12481%_ _%ix12490%_)))
                              (if _%$e12493%_
                                  _%$e12493%_
                                  (begin
                                    (hash-put! _%ht12481%_ _%ix12490%_ '#t)
                                    (let ((__tmp23959 (##cdr _%rest12487%_)))
                                      (declare (not safe))
                                      (_%lp12484%_ __tmp23959)))))
                            '#f)))))
                 (_%generate-hash-dispatch-table10466%_
                  (lambda (_%indexes12449%_ _%hash-e12451%_)
                    (let ((_%hs12456%_
                           (map (lambda (_%x12453%_)
                                  (_%hash-e12451%_ (car _%x12453%_)))
                                _%indexes12449%_)))
                      (if (let ()
                            (declare (not safe))
                            (_%duplicate-indexes?10465%_ _%hs12456%_))
                          '#f
                          (let _%lp12459%_ ((_%len12462%_
                                             (let ((_g20735_ '2)
                                                   (_g20736_
                                                    (length _%indexes12449%_)))
                                               (let ((_g20737_
                                                      (##fx*? _g20735_
                                                              _g20736_)))
                                                 (if _g20737_
                                                     _g20737_
                                                     (* _g20735_ _g20736_))))))
                            (if (<= _%len12462%_ '131072)
                                (let ((_%xs12468%_
                                       (map (lambda (_%h12465%_)
                                              (fxmodulo
                                               _%h12465%_
                                               _%len12462%_))
                                            _%hs12456%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (_%duplicate-indexes?10465%_
                                         _%xs12468%_))
                                      (let ((__tmp23960
                                             (##fxquotient
                                              (fx* _%len12462%_ '3)
                                              '2)))
                                        (declare (not safe))
                                        (_%lp12459%_ __tmp23960))
                                      (let ((_%tab12471%_
                                             (make-vector _%len12462%_ '#f)))
                                        (for-each
                                         (lambda (_%entry12474%_ _%x12476%_)
                                           (vector-set!
                                            _%tab12471%_
                                            _%x12476%_
                                            _%entry12474%_))
                                         _%indexes12449%_
                                         _%xs12468%_)
                                        _%tab12471%_)))
                                '#f))))))
                 (_%generate-hash-dispatch10467%_
                  (lambda (_%e12438%_
                           _%datums12440%_
                           _%dispatch12441%_
                           _%default12442%_
                           _%hash-e12443%_
                           _%generate12444%_)
                    (let ((_%tab12446%_
                           (let ((__tmp23961
                                  (let ()
                                    (declare (not safe))
                                    (_%datum-dispatch-index10464%_
                                     _%datums12440%_))))
                             (declare (not safe))
                             (_%generate-hash-dispatch-table10466%_
                              __tmp23961
                              _%hash-e12443%_))))
                      (if _%tab12446%_
                          (_%generate12444%_ _%tab12446%_)
                          (let ()
                            (declare (not safe))
                            (_%generate-simple-case10463%_
                             _%e12438%_
                             _%datums12440%_
                             _%dispatch12441%_
                             _%default12442%_))))))
                 (_%generate-symbolic-dispatch10468%_
                  (lambda (_%e12046%_
                           _%datums12048%_
                           _%dispatch12049%_
                           _%default12050%_)
                    (letrec ((_%generate12052%_
                              (lambda (_%tab12055%_)
                                (if (##fx= (length _%dispatch12049%_) '1)
                                    (let* ((_%tab12061%_
                                            (vector-map
                                             (lambda (_%x12058%_)
                                               (if _%x12058%_
                                                   (car _%x12058%_)
                                                   '#f))
                                             _%tab12055%_))
                                           (_%$%g1206412102%_
                                            (lambda (_%$%g1206512098%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1206512098%_)))
                                           (_%$%g1206312232%_
                                            (lambda (_%$%g1206512106%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1206512106%_)
                                                  (let ((_%$%e1207312109%_
                                                         (gx#syntax-e
                                                          _%$%g1206512106%_)))
                                                    (let ((_%$%hd1207412113%_
                                                           (##car _%$%e1207312109%_))
                                                          (_%$%tl1207512116%_
                                                           (##cdr _%$%e1207312109%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1207512116%_)
                                                          (let ((_%$%e1207612119%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1207512116%_)))
                    (let ((_%$%hd1207712123%_ (##car _%$%e1207612119%_))
                          (_%$%tl1207812126%_ (##cdr _%$%e1207612119%_)))
                      (if (gx#stx-pair? _%$%tl1207812126%_)
                          (let ((_%$%e1207912129%_
                                 (gx#syntax-e _%$%tl1207812126%_)))
                            (let ((_%$%hd1208012133%_
                                   (##car _%$%e1207912129%_))
                                  (_%$%tl1208112136%_
                                   (##cdr _%$%e1207912129%_)))
                              (if (gx#stx-pair? _%$%tl1208112136%_)
                                  (let ((_%$%e1208212139%_
                                         (gx#syntax-e _%$%tl1208112136%_)))
                                    (let ((_%$%hd1208312143%_
                                           (##car _%$%e1208212139%_))
                                          (_%$%tl1208412146%_
                                           (##cdr _%$%e1208212139%_)))
                                      (if (gx#stx-pair? _%$%hd1208312143%_)
                                          (let ((_%$%e1208512149%_
                                                 (gx#syntax-e
                                                  _%$%hd1208312143%_)))
                                            (let ((_%$%hd1208612153%_
                                                   (##car _%$%e1208512149%_))
                                                  (_%$%tl1208712156%_
                                                   (##cdr _%$%e1208512149%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1208712156%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl1208412146%_)
                                                      (let ((_%$%e1208812159%_
                                                             (gx#syntax-e
                                                              _%$%tl1208412146%_)))
                                                        (let ((_%$%hd1208912163%_
                                                               (##car _%$%e1208812159%_))
                                                              (_%$%tl1209012166%_
                                                               (##cdr _%$%e1208812159%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1209012166%_)
                                                              (let ((_%$%e1209112169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1209012166%_)))
                        (let ((_%$%hd1209212173%_ (##car _%$%e1209112169%_))
                              (_%$%tl1209312176%_ (##cdr _%$%e1209112169%_)))
                          (if (gx#stx-pair? _%$%tl1209312176%_)
                              (let ((_%$%e1209412179%_
                                     (gx#syntax-e _%$%tl1209312176%_)))
                                (let ((_%$%hd1209512183%_
                                       (##car _%$%e1209412179%_))
                                      (_%$%tl1209612186%_
                                       (##cdr _%$%e1209412179%_)))
                                  (if (gx#stx-null? _%$%tl1209612186%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%hd1207712123%_
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'lambda)
                                  (cons '() (cons _%$%hd1208912163%_ '())))
                            '()))
                (cons (cons _%$%hd1208012133%_
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%hd1209212173%_ '()))
                                  '()))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'symbol?)
                                  (cons _%$%hd1207412113%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'let*)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##symbol-hash)
                              (cons _%$%hd1207412113%_ '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        (cons (cons (gx#datum->syntax '#f '##fxmodulo)
                                    (cons (gx#datum->syntax '#f 'h)
                                          (cons _%$%hd1209512183%_ '())))
                              '()))
                  (cons (cons (gx#datum->syntax '#f 'q)
                              (cons (cons (gx#datum->syntax '#f '##vector-ref)
                                          (cons _%$%hd1208012133%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'ix)
                                                      '())))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'q)
                                    (cons _%$%hd1207412113%_ '())))
                        (cons _%$%hd1208612153%_
                              (cons (cons _%$%hd1207712123%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons _%$%hd1207712123%_ '()) '()))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1206412102%_
                                         _%$%g1206512106%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1206412102%_ _%$%g1206512106%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1206412102%_ _%$%g1206512106%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1206412102%_ _%$%g1206512106%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1206412102%_
                                                     _%$%g1206512106%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1206412102%_
                                             _%$%g1206512106%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1206412102%_ _%$%g1206512106%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1206412102%_ _%$%g1206512106%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1206412102%_ _%$%g1206512106%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1206412102%_
                                                     _%$%g1206512106%_)))))
                                           (__tmp23962
                                            (list _%e12046%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12049%_
                                                  _%default12050%_
                                                  _%tab12061%_
                                                  (##vector-length
                                                   _%tab12061%_))))
                                      (declare (not safe))
                                      (_%$%g1206312232%_ __tmp23962))
                                    (let* ((_%$%g1223612280%_
                                            (lambda (_%$%g1223712276%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1223712276%_)))
                                           (_%$%g1223512434%_
                                            (lambda (_%$%g1223712284%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1223712284%_)
                                                  (let ((_%$%e1224512287%_
                                                         (gx#syntax-e
                                                          _%$%g1223712284%_)))
                                                    (let ((_%$%hd1224612291%_
                                                           (##car _%$%e1224512287%_))
                                                          (_%$%tl1224712294%_
                                                           (##cdr _%$%e1224512287%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1224712294%_)
                                                          (let ((_%$%e1224812297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1224712294%_)))
                    (let ((_%$%hd1224912301%_ (##car _%$%e1224812297%_))
                          (_%$%tl1225012304%_ (##cdr _%$%e1224812297%_)))
                      (if (gx#stx-pair? _%$%tl1225012304%_)
                          (let ((_%$%e1225112307%_
                                 (gx#syntax-e _%$%tl1225012304%_)))
                            (let ((_%$%hd1225212311%_
                                   (##car _%$%e1225112307%_))
                                  (_%$%tl1225312314%_
                                   (##cdr _%$%e1225112307%_)))
                              (if (gx#stx-pair? _%$%tl1225312314%_)
                                  (let ((_%$%e1225412317%_
                                         (gx#syntax-e _%$%tl1225312314%_)))
                                    (let ((_%$%hd1225512321%_
                                           (##car _%$%e1225412317%_))
                                          (_%$%tl1225612324%_
                                           (##cdr _%$%e1225412317%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd1225512321%_)
                                          (let ((_g23963_
                                                 (gx#syntax-split-splice
                                                  _%$%hd1225512321%_
                                                  '0)))
                                            (begin
                                              (let ((_g23964_
                                                     (if (##values? _g23963_)
                                                         (##values-length
                                                          _g23963_)
                                                         1)))
                                                (if (not (##fx= _g23964_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23964_)))
                                              (let ((_%$%target1225712327%_
                                                     (##values-ref _g23963_ 0))
                                                    (_%$%tl1225912330%_
                                                     (##values-ref
                                                      _g23963_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl1225912330%_)
                                                    (letrec ((_%$%loop1226012333%_
                                                              (lambda (_%$%hd1225812337%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%dispatch1226412340%_)
                        (if (gx#stx-pair? _%$%hd1225812337%_)
                            (let ((_%$%e1226112342%_
                                   (gx#syntax-e _%$%hd1225812337%_)))
                              (let ((_%$%lp-hd1226212346%_
                                     (##car _%$%e1226112342%_))
                                    (_%$%lp-tl1226312349%_
                                     (##cdr _%$%e1226112342%_)))
                                (let ((__tmp23965
                                       (cons _%$%lp-hd1226212346%_
                                             _%$%dispatch1226412340%_)))
                                  (declare (not safe))
                                  (_%$%loop1226012333%_
                                   _%$%lp-tl1226312349%_
                                   __tmp23965))))
                            (let ((_%$%dispatch1226512352%_
                                   (reverse _%$%dispatch1226412340%_)))
                              (if (gx#stx-pair? _%$%tl1225612324%_)
                                  (let ((_%$%e1226612355%_
                                         (gx#syntax-e _%$%tl1225612324%_)))
                                    (let ((_%$%hd1226712359%_
                                           (##car _%$%e1226612355%_))
                                          (_%$%tl1226812362%_
                                           (##cdr _%$%e1226612355%_)))
                                      (if (gx#stx-pair? _%$%tl1226812362%_)
                                          (let ((_%$%e1226912365%_
                                                 (gx#syntax-e
                                                  _%$%tl1226812362%_)))
                                            (let ((_%$%hd1227012369%_
                                                   (##car _%$%e1226912365%_))
                                                  (_%$%tl1227112372%_
                                                   (##cdr _%$%e1226912365%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1227112372%_)
                                                  (let ((_%$%e1227212375%_
                                                         (gx#syntax-e
                                                          _%$%tl1227112372%_)))
                                                    (let ((_%$%hd1227312379%_
                                                           (##car _%$%e1227212375%_))
                                                          (_%$%tl1227412382%_
                                                           (##cdr _%$%e1227212375%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1227412382%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (cons _%$%hd1224912301%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons _%$%hd1226712359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons _%$%hd1225212311%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd1227012369%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'if)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'symbol?)
                                                      (cons _%$%hd1224612291%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let*)
                                                            (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '#f
                                       'h)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   '##symbol-hash)
                                                  (cons _%$%hd1224612291%_
                                                        '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'ix)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##fxmodulo)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'h)
                                                              (cons _%$%hd1227312379%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'q)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons _%$%hd1225212311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'ix) '())))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (gx#datum->syntax '#f 'q)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'if)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'eq?)
                            (cons (cons (gx#datum->syntax '#f '##car)
                                        (cons (gx#datum->syntax '#f 'q) '()))
                                  (cons _%$%hd1224612291%_ '())))
                      (cons (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (gx#datum->syntax '#f 'x)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##cdr)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'q)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '~case-dispatch)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'x)
                                                          (foldr (lambda (_%$%g1242512428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g1242612431%_)
                           (cons _%$%g1242512428%_ _%$%g1242612431%_))
                         '()
                         _%$%dispatch1226512352%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons _%$%hd1224912301%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1224912301%_
                                                              '())
                                                        '()))))
                                '())))
              (cons (cons _%$%hd1224912301%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1223612280%_ _%$%g1223712284%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1223612280%_
                                                     _%$%g1223712284%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1223612280%_
                                             _%$%g1223712284%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1223612280%_
                                     _%$%g1223712284%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop1226012333%_ _%$%target1225712327%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1223612280%_
                                                       _%$%g1223712284%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1223612280%_
                                             _%$%g1223712284%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1223612280%_ _%$%g1223712284%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1223612280%_ _%$%g1223712284%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1223612280%_ _%$%g1223712284%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1223612280%_
                                                     _%$%g1223712284%_)))))
                                           (__tmp23966
                                            (list _%e12046%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12049%_
                                                  _%default12050%_
                                                  _%tab12055%_
                                                  (vector-length
                                                   _%tab12055%_))))
                                      (declare (not safe))
                                      (_%$%g1223512434%_ __tmp23966))))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10467%_
                         _%e12046%_
                         _%datums12048%_
                         _%dispatch12049%_
                         _%default12050%_
                         symbol-hash
                         _%generate12052%_)))))
                 (_%max-char10469%_
                  (lambda (_%datums12035%_)
                    (foldl (lambda (_%lst12038%_ _%r12040%_)
                             (foldl (lambda (_%char12042%_ _%r12044%_)
                                      (max (char->integer _%char12042%_)
                                           _%r12044%_))
                                    _%r12040%_
                                    _%lst12038%_))
                           '0
                           _%datums12035%_)))
                 (_%generate-char-dispatch-table10470%_
                  (lambda (_%indexes12014%_)
                    (let* ((_%ixs12020%_
                            (map (lambda (_%x12017%_)
                                   (char->integer (car _%x12017%_)))
                                 _%indexes12014%_))
                           (_%len12023%_ (fx1+ (foldl max '0 _%ixs12020%_)))
                           (_%vec12026%_ (make-vector _%len12023%_ '#f)))
                      (for-each
                       (lambda (_%entry12031%_ _%x12033%_)
                         (vector-set!
                          _%vec12026%_
                          _%x12033%_
                          (cdr _%entry12031%_)))
                       _%indexes12014%_
                       _%ixs12020%_)
                      _%vec12026%_)))
                 (_%simple-char-range?10471%_
                  (lambda (_%tab11990%_)
                    (let ((_%end11993%_ (vector-length _%tab11990%_)))
                      (let _%lp11996%_ ((_%i11999%_ '0))
                        (let ((_%ix12002%_
                               (vector-ref _%tab11990%_ _%i11999%_)))
                          (if _%ix12002%_
                              (let _%lp212005%_ ((_%i12008%_
                                                  (fx1+ _%i11999%_)))
                                (if (fx< _%i12008%_ _%end11993%_)
                                    (let ((_%ix*12011%_
                                           (vector-ref
                                            _%tab11990%_
                                            _%i12008%_)))
                                      (if (eq? _%ix12002%_ _%ix*12011%_)
                                          (let ((__tmp23967 (fx1+ _%i12008%_)))
                                            (declare (not safe))
                                            (_%lp212005%_ __tmp23967))
                                          '#f))
                                    '#t))
                              (let ((__tmp23968 (fx1+ _%i11999%_)))
                                (declare (not safe))
                                (_%lp11996%_ __tmp23968))))))))
                 (_%char-range-start10472%_
                  (lambda (_%tab11981%_)
                    (let _%lp11984%_ ((_%i11987%_ '0))
                      (if (vector-ref _%tab11981%_ _%i11987%_)
                          _%i11987%_
                          (let ((__tmp23969 (fx1+ _%i11987%_)))
                            (declare (not safe))
                            (_%lp11984%_ __tmp23969))))))
                 (_%generate-char-dispatch10473%_
                  (lambda (_%e11606%_
                           _%datums11608%_
                           _%dispatch11609%_
                           _%default11610%_)
                    (if (< (let ()
                             (declare (not safe))
                             (_%max-char10469%_ _%datums11608%_))
                           '128)
                        (let* ((_%indexes11612%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10464%_
                                   _%datums11608%_)))
                               (_%tab11615%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-char-dispatch-table10470%_
                                   _%indexes11612%_))))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-char-range?10471%_ _%tab11615%_))
                              (let ((_%start11620%_
                                     (let ()
                                       (declare (not safe))
                                       (_%char-range-start10472%_
                                        _%tab11615%_)))
                                    (_%end11622%_
                                     (##vector-length _%tab11615%_)))
                                (let* ((_%$%g1162411658%_
                                        (lambda (_%$%g1162511654%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1162511654%_)))
                                       (_%$%g1162311775%_
                                        (lambda (_%$%g1162511662%_)
                                          (if (gx#stx-pair? _%$%g1162511662%_)
                                              (let ((_%$%e1163211665%_
                                                     (gx#syntax-e
                                                      _%$%g1162511662%_)))
                                                (let ((_%$%hd1163311669%_
                                                       (##car _%$%e1163211665%_))
                                                      (_%$%tl1163411672%_
                                                       (##cdr _%$%e1163211665%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1163411672%_)
                                                      (let ((_%$%e1163511675%_
                                                             (gx#syntax-e
                                                              _%$%tl1163411672%_)))
                                                        (let ((_%$%hd1163611679%_
                                                               (##car _%$%e1163511675%_))
                                                              (_%$%tl1163711682%_
                                                               (##cdr _%$%e1163511675%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1163711682%_)
                                                              (let ((_%$%e1163811685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1163711682%_)))
                        (let ((_%$%hd1163911689%_ (##car _%$%e1163811685%_))
                              (_%$%tl1164011692%_ (##cdr _%$%e1163811685%_)))
                          (if (gx#stx-pair? _%$%hd1163911689%_)
                              (let ((_%$%e1164111695%_
                                     (gx#syntax-e _%$%hd1163911689%_)))
                                (let ((_%$%hd1164211699%_
                                       (##car _%$%e1164111695%_))
                                      (_%$%tl1164311702%_
                                       (##cdr _%$%e1164111695%_)))
                                  (if (gx#stx-null? _%$%tl1164311702%_)
                                      (if (gx#stx-pair? _%$%tl1164011692%_)
                                          (let ((_%$%e1164411705%_
                                                 (gx#syntax-e
                                                  _%$%tl1164011692%_)))
                                            (let ((_%$%hd1164511709%_
                                                   (##car _%$%e1164411705%_))
                                                  (_%$%tl1164611712%_
                                                   (##cdr _%$%e1164411705%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1164611712%_)
                                                  (let ((_%$%e1164711715%_
                                                         (gx#syntax-e
                                                          _%$%tl1164611712%_)))
                                                    (let ((_%$%hd1164811719%_
                                                           (##car _%$%e1164711715%_))
                                                          (_%$%tl1164911722%_
                                                           (##cdr _%$%e1164711715%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1164911722%_)
                                                          (let ((_%$%e1165011725%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1164911722%_)))
                    (let ((_%$%hd1165111729%_ (##car _%$%e1165011725%_))
                          (_%$%tl1165211732%_ (##cdr _%$%e1165011725%_)))
                      (if (gx#stx-null? _%$%tl1165211732%_)
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons _%$%hd1163611679%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda)
                                                        (cons '()
                                                              (cons _%$%hd1164511709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'if)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'char?)
                                                              (cons _%$%hd1163311669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##char->integer)
                                                    (cons _%$%hd1163311669%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'if)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'and)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##fx>=)
                              (cons (gx#datum->syntax '#f 'ix)
                                    (cons _%$%hd1164811719%_ '())))
                        (cons (cons (gx#datum->syntax '#f '##fx<)
                                    (cons (gx#datum->syntax '#f 'ix)
                                          (cons _%$%hd1165111729%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd1164211699%_
                                                          (cons (cons _%$%hd1163611679%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons _%$%hd1163611679%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g1162411658%_ _%$%g1162511662%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1162411658%_ _%$%g1162511662%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1162411658%_
                                                     _%$%g1162511662%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1162411658%_
                                             _%$%g1162511662%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1162411658%_
                                         _%$%g1162511662%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1162411658%_ _%$%g1162511662%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1162411658%_ _%$%g1162511662%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1162411658%_ _%$%g1162511662%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1162411658%_
                                                 _%$%g1162511662%_)))))
                                       (__tmp23970
                                        (list _%e11606%_
                                              (gx#genident 'default)
                                              _%dispatch11609%_
                                              _%default11610%_
                                              _%start11620%_
                                              _%end11622%_)))
                                  (declare (not safe))
                                  (_%$%g1162311775%_ __tmp23970)))
                              (let* ((_%$%g1177911823%_
                                      (lambda (_%$%g1178011819%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g1178011819%_)))
                                     (_%$%g1177811977%_
                                      (lambda (_%$%g1178011827%_)
                                        (if (gx#stx-pair? _%$%g1178011827%_)
                                            (let ((_%$%e1178811830%_
                                                   (gx#syntax-e
                                                    _%$%g1178011827%_)))
                                              (let ((_%$%hd1178911834%_
                                                     (##car _%$%e1178811830%_))
                                                    (_%$%tl1179011837%_
                                                     (##cdr _%$%e1178811830%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1179011837%_)
                                                    (let ((_%$%e1179111840%_
                                                           (gx#syntax-e
                                                            _%$%tl1179011837%_)))
                                                      (let ((_%$%hd1179211844%_
                                                             (##car _%$%e1179111840%_))
                                                            (_%$%tl1179311847%_
                                                             (##cdr _%$%e1179111840%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1179311847%_)
                                                            (let ((_%$%e1179411850%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1179311847%_)))
                      (let ((_%$%hd1179511854%_ (##car _%$%e1179411850%_))
                            (_%$%tl1179611857%_ (##cdr _%$%e1179411850%_)))
                        (if (gx#stx-pair? _%$%tl1179611857%_)
                            (let ((_%$%e1179711860%_
                                   (gx#syntax-e _%$%tl1179611857%_)))
                              (let ((_%$%hd1179811864%_
                                     (##car _%$%e1179711860%_))
                                    (_%$%tl1179911867%_
                                     (##cdr _%$%e1179711860%_)))
                                (if (gx#stx-pair/null? _%$%hd1179811864%_)
                                    (let ((_g23971_
                                           (gx#syntax-split-splice
                                            _%$%hd1179811864%_
                                            '0)))
                                      (begin
                                        (let ((_g23972_
                                               (if (##values? _g23971_)
                                                   (##values-length _g23971_)
                                                   1)))
                                          (if (not (##fx= _g23972_ 2))
                                              (error "Context expects 2 values"
                                                     _g23972_)))
                                        (let ((_%$%target1180011870%_
                                               (##values-ref _g23971_ 0))
                                              (_%$%tl1180211873%_
                                               (##values-ref _g23971_ 1)))
                                          (if (gx#stx-null? _%$%tl1180211873%_)
                                              (letrec ((_%$%loop1180311876%_
                                                        (lambda (_%$%hd1180111880%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%dispatch1180711883%_)
                  (if (gx#stx-pair? _%$%hd1180111880%_)
                      (let ((_%$%e1180411885%_
                             (gx#syntax-e _%$%hd1180111880%_)))
                        (let ((_%$%lp-hd1180511889%_ (##car _%$%e1180411885%_))
                              (_%$%lp-tl1180611892%_
                               (##cdr _%$%e1180411885%_)))
                          (let ((__tmp23973
                                 (cons _%$%lp-hd1180511889%_
                                       _%$%dispatch1180711883%_)))
                            (declare (not safe))
                            (_%$%loop1180311876%_
                             _%$%lp-tl1180611892%_
                             __tmp23973))))
                      (let ((_%$%dispatch1180811895%_
                             (reverse _%$%dispatch1180711883%_)))
                        (if (gx#stx-pair? _%$%tl1179911867%_)
                            (let ((_%$%e1180911898%_
                                   (gx#syntax-e _%$%tl1179911867%_)))
                              (let ((_%$%hd1181011902%_
                                     (##car _%$%e1180911898%_))
                                    (_%$%tl1181111905%_
                                     (##cdr _%$%e1180911898%_)))
                                (if (gx#stx-pair? _%$%tl1181111905%_)
                                    (let ((_%$%e1181211908%_
                                           (gx#syntax-e _%$%tl1181111905%_)))
                                      (let ((_%$%hd1181311912%_
                                             (##car _%$%e1181211908%_))
                                            (_%$%tl1181411915%_
                                             (##cdr _%$%e1181211908%_)))
                                        (if (gx#stx-pair? _%$%tl1181411915%_)
                                            (let ((_%$%e1181511918%_
                                                   (gx#syntax-e
                                                    _%$%tl1181411915%_)))
                                              (let ((_%$%hd1181611922%_
                                                     (##car _%$%e1181511918%_))
                                                    (_%$%tl1181711925%_
                                                     (##cdr _%$%e1181511918%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl1181711925%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons _%$%hd1179211844%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons _%$%hd1181011902%_
                                                            '())))
                                          '()))
                              (cons (cons _%$%hd1179511854%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd1181311912%_
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f 'char?)
                                                (cons _%$%hd1178911834%_ '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'let)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'ix)
                          (cons (cons (gx#datum->syntax '#f '##char->integer)
                                      (cons _%$%hd1178911834%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'if)
                                (cons (cons (gx#datum->syntax '#f '##fx<)
                                            (cons (gx#datum->syntax '#f 'ix)
                                                  (cons _%$%hd1181611922%_
                                                        '())))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'x)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##vector-ref)
                                  (cons _%$%hd1179511854%_
                                        (cons (gx#datum->syntax '#f 'ix) '())))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'if)
                            (cons (gx#datum->syntax '#f 'x)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '~case-dispatch)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    (foldr (lambda (_%$%g1196811971%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g1196911974%_)
                     (cons _%$%g1196811971%_ _%$%g1196911974%_))
                   '()
                   _%$%dispatch1180811895%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd1179211844%_ '())
                                              '()))))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons _%$%hd1179211844%_ '())
                                                  '()))))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons _%$%hd1179211844%_
                                                            '())
                                                      '()))))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1177911823%_
                                                       _%$%g1178011827%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1177911823%_
                                               _%$%g1178011827%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1177911823%_ _%$%g1178011827%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1177911823%_ _%$%g1178011827%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1180311876%_
                                                   _%$%target1180011870%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1177911823%_
                                                 _%$%g1178011827%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1177911823%_ _%$%g1178011827%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1177911823%_ _%$%g1178011827%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1177911823%_ _%$%g1178011827%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1177911823%_
                                                       _%$%g1178011827%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1177911823%_
                                               _%$%g1178011827%_)))))
                                     (__tmp23974
                                      (list _%e11606%_
                                            (gx#genident 'default)
                                            (gx#genident 'table)
                                            _%dispatch11609%_
                                            _%default11610%_
                                            _%tab11615%_
                                            (##vector-length _%tab11615%_))))
                                (declare (not safe))
                                (_%$%g1177811977%_ __tmp23974))))
                        (let ()
                          (declare (not safe))
                          (_%generate-char-dispatch/hash10474%_
                           _%e11606%_
                           _%datums11608%_
                           _%dispatch11609%_
                           _%default11610%_)))))
                 (_%generate-char-dispatch/hash10474%_
                  (lambda (_%e11389%_
                           _%datums11391%_
                           _%dispatch11392%_
                           _%default11393%_)
                    (letrec ((_%generate11395%_
                              (lambda (_%tab11398%_)
                                (let* ((_%$%g1140111445%_
                                        (lambda (_%$%g1140211441%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1140211441%_)))
                                       (_%$%g1140011602%_
                                        (lambda (_%$%g1140211449%_)
                                          (if (gx#stx-pair? _%$%g1140211449%_)
                                              (let ((_%$%e1141011452%_
                                                     (gx#syntax-e
                                                      _%$%g1140211449%_)))
                                                (let ((_%$%hd1141111456%_
                                                       (##car _%$%e1141011452%_))
                                                      (_%$%tl1141211459%_
                                                       (##cdr _%$%e1141011452%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1141211459%_)
                                                      (let ((_%$%e1141311462%_
                                                             (gx#syntax-e
                                                              _%$%tl1141211459%_)))
                                                        (let ((_%$%hd1141411466%_
                                                               (##car _%$%e1141311462%_))
                                                              (_%$%tl1141511469%_
                                                               (##cdr _%$%e1141311462%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1141511469%_)
                                                              (let ((_%$%e1141611472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1141511469%_)))
                        (let ((_%$%hd1141711476%_ (##car _%$%e1141611472%_))
                              (_%$%tl1141811479%_ (##cdr _%$%e1141611472%_)))
                          (if (gx#stx-pair? _%$%tl1141811479%_)
                              (let ((_%$%e1141911482%_
                                     (gx#syntax-e _%$%tl1141811479%_)))
                                (let ((_%$%hd1142011486%_
                                       (##car _%$%e1141911482%_))
                                      (_%$%tl1142111489%_
                                       (##cdr _%$%e1141911482%_)))
                                  (if (gx#stx-pair/null? _%$%hd1142011486%_)
                                      (let ((_g23975_
                                             (gx#syntax-split-splice
                                              _%$%hd1142011486%_
                                              '0)))
                                        (begin
                                          (let ((_g23976_
                                                 (if (##values? _g23975_)
                                                     (##values-length _g23975_)
                                                     1)))
                                            (if (not (##fx= _g23976_ 2))
                                                (error "Context expects 2 values"
                                                       _g23976_)))
                                          (let ((_%$%target1142211492%_
                                                 (##values-ref _g23975_ 0))
                                                (_%$%tl1142411495%_
                                                 (##values-ref _g23975_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1142411495%_)
                                                (letrec ((_%$%loop1142511498%_
                                                          (lambda (_%$%hd1142311502%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1142911505%_)
                    (if (gx#stx-pair? _%$%hd1142311502%_)
                        (let ((_%$%e1142611507%_
                               (gx#syntax-e _%$%hd1142311502%_)))
                          (let ((_%$%lp-hd1142711511%_
                                 (##car _%$%e1142611507%_))
                                (_%$%lp-tl1142811514%_
                                 (##cdr _%$%e1142611507%_)))
                            (let ((__tmp23977
                                   (cons _%$%lp-hd1142711511%_
                                         _%$%dispatch1142911505%_)))
                              (declare (not safe))
                              (_%$%loop1142511498%_
                               _%$%lp-tl1142811514%_
                               __tmp23977))))
                        (let ((_%$%dispatch1143011517%_
                               (reverse _%$%dispatch1142911505%_)))
                          (if (gx#stx-pair? _%$%tl1142111489%_)
                              (let ((_%$%e1143111520%_
                                     (gx#syntax-e _%$%tl1142111489%_)))
                                (let ((_%$%hd1143211524%_
                                       (##car _%$%e1143111520%_))
                                      (_%$%tl1143311527%_
                                       (##cdr _%$%e1143111520%_)))
                                  (if (gx#stx-pair? _%$%tl1143311527%_)
                                      (let ((_%$%e1143411530%_
                                             (gx#syntax-e _%$%tl1143311527%_)))
                                        (let ((_%$%hd1143511534%_
                                               (##car _%$%e1143411530%_))
                                              (_%$%tl1143611537%_
                                               (##cdr _%$%e1143411530%_)))
                                          (if (gx#stx-pair? _%$%tl1143611537%_)
                                              (let ((_%$%e1143711540%_
                                                     (gx#syntax-e
                                                      _%$%tl1143611537%_)))
                                                (let ((_%$%hd1143811544%_
                                                       (##car _%$%e1143711540%_))
                                                      (_%$%tl1143911547%_
                                                       (##cdr _%$%e1143711540%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1143911547%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1141411466%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1143211524%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1141711476%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1143511534%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'char?)
                                                  (cons _%$%hd1141111456%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'h)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##char->integer)
                                              (cons _%$%hd1141111456%_ '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##fxmodulo)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons _%$%hd1143811544%_
                                                                '())))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'q)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons _%$%hd1141711476%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'ix)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1141111456%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1159311596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1159411599%_)
                       (cons _%$%g1159311596%_ _%$%g1159411599%_))
                     '()
                     _%$%dispatch1143011517%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1141411466%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1141411466%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1141411466%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1140111445%_ _%$%g1140211449%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1140111445%_
                                                 _%$%g1140211449%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1140111445%_
                                         _%$%g1140211449%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1140111445%_ _%$%g1140211449%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1142511498%_
                                                     _%$%target1142211492%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1140111445%_
                                                   _%$%g1140211449%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1140111445%_
                                         _%$%g1140211449%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1140111445%_ _%$%g1140211449%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1140111445%_ _%$%g1140211449%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1140111445%_ _%$%g1140211449%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1140111445%_
                                                 _%$%g1140211449%_)))))
                                       (__tmp23978
                                        (list _%e11389%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch11392%_
                                              _%default11393%_
                                              _%tab11398%_
                                              (vector-length _%tab11398%_))))
                                  (declare (not safe))
                                  (_%$%g1140011602%_ __tmp23978)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10467%_
                         _%e11389%_
                         _%datums11391%_
                         _%dispatch11392%_
                         _%default11393%_
                         char->integer
                         _%generate11395%_)))))
                 (_%min-fixnum10475%_
                  (lambda (_%datums11382%_)
                    (foldl (lambda (_%lst11385%_ _%r11387%_)
                             (foldl min _%r11387%_ _%lst11385%_))
                           (##greatest-fixnum)
                           _%datums11382%_)))
                 (_%max-fixnum10476%_
                  (lambda (_%datums11375%_)
                    (foldl (lambda (_%lst11378%_ _%r11380%_)
                             (foldl max _%r11380%_ _%lst11378%_))
                           (##least-fixnum)
                           _%datums11375%_)))
                 (_%generate-fixnum-dispatch-table10477%_
                  (lambda (_%indexes11357%_)
                    (let* ((_%ixs11360%_ (map car _%indexes11357%_))
                           (_%len11363%_ (fx1+ (foldl max '0 _%ixs11360%_)))
                           (_%vec11366%_ (make-vector _%len11363%_ '#f)))
                      (for-each
                       (lambda (_%entry11371%_ _%x11373%_)
                         (vector-set!
                          _%vec11366%_
                          _%x11373%_
                          (cdr _%entry11371%_)))
                       _%indexes11357%_
                       _%ixs11360%_)
                      _%vec11366%_)))
                 (_%generate-fixnum-dispatch10478%_
                  (lambda (_%e11093%_
                           _%datums11095%_
                           _%dispatch11096%_
                           _%default11097%_)
                    (if (and (>= (let ()
                                   (declare (not safe))
                                   (_%min-fixnum10475%_ _%datums11095%_))
                                 '0)
                             (< (let ()
                                  (declare (not safe))
                                  (_%max-fixnum10476%_ _%datums11095%_))
                                '1024))
                        (let* ((_%indexes11099%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10464%_
                                   _%datums11095%_)))
                               (_%tab11102%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-fixnum-dispatch-table10477%_
                                   _%indexes11099%_)))
                               (_%dense?11105%_
                                (andmap values (##vector->list _%tab11102%_)))
                               (_%$%g1111011154%_
                                (lambda (_%$%g1111111150%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g1111111150%_)))
                               (_%$%g1110911353%_
                                (lambda (_%$%g1111111158%_)
                                  (if (gx#stx-pair? _%$%g1111111158%_)
                                      (let ((_%$%e1111911161%_
                                             (gx#syntax-e _%$%g1111111158%_)))
                                        (let ((_%$%hd1112011165%_
                                               (##car _%$%e1111911161%_))
                                              (_%$%tl1112111168%_
                                               (##cdr _%$%e1111911161%_)))
                                          (if (gx#stx-pair? _%$%tl1112111168%_)
                                              (let ((_%$%e1112211171%_
                                                     (gx#syntax-e
                                                      _%$%tl1112111168%_)))
                                                (let ((_%$%hd1112311175%_
                                                       (##car _%$%e1112211171%_))
                                                      (_%$%tl1112411178%_
                                                       (##cdr _%$%e1112211171%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1112411178%_)
                                                      (let ((_%$%e1112511181%_
                                                             (gx#syntax-e
                                                              _%$%tl1112411178%_)))
                                                        (let ((_%$%hd1112611185%_
                                                               (##car _%$%e1112511181%_))
                                                              (_%$%tl1112711188%_
                                                               (##cdr _%$%e1112511181%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1112711188%_)
                                                              (let ((_%$%e1112811191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1112711188%_)))
                        (let ((_%$%hd1112911195%_ (##car _%$%e1112811191%_))
                              (_%$%tl1113011198%_ (##cdr _%$%e1112811191%_)))
                          (if (gx#stx-pair/null? _%$%hd1112911195%_)
                              (let ((_g23979_
                                     (gx#syntax-split-splice
                                      _%$%hd1112911195%_
                                      '0)))
                                (begin
                                  (let ((_g23980_
                                         (if (##values? _g23979_)
                                             (##values-length _g23979_)
                                             1)))
                                    (if (not (##fx= _g23980_ 2))
                                        (error "Context expects 2 values"
                                               _g23980_)))
                                  (let ((_%$%target1113111201%_
                                         (##values-ref _g23979_ 0))
                                        (_%$%tl1113311204%_
                                         (##values-ref _g23979_ 1)))
                                    (if (gx#stx-null? _%$%tl1113311204%_)
                                        (letrec ((_%$%loop1113411207%_
                                                  (lambda (_%$%hd1113211211%_
                                                           _%$%dispatch1113811214%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1113211211%_)
                                                        (let ((_%$%e1113511216%_
                                                               (gx#syntax-e
                                                                _%$%hd1113211211%_)))
                                                          (let ((_%$%lp-hd1113611220%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1113511216%_))
                        (_%$%lp-tl1113711223%_ (##cdr _%$%e1113511216%_)))
                    (let ((__tmp23981
                           (cons _%$%lp-hd1113611220%_
                                 _%$%dispatch1113811214%_)))
                      (declare (not safe))
                      (_%$%loop1113411207%_
                       _%$%lp-tl1113711223%_
                       __tmp23981))))
                (let ((_%$%dispatch1113911226%_
                       (reverse _%$%dispatch1113811214%_)))
                  (if (gx#stx-pair? _%$%tl1113011198%_)
                      (let ((_%$%e1114011229%_
                             (gx#syntax-e _%$%tl1113011198%_)))
                        (let ((_%$%hd1114111233%_ (##car _%$%e1114011229%_))
                              (_%$%tl1114211236%_ (##cdr _%$%e1114011229%_)))
                          (if (gx#stx-pair? _%$%tl1114211236%_)
                              (let ((_%$%e1114311239%_
                                     (gx#syntax-e _%$%tl1114211236%_)))
                                (let ((_%$%hd1114411243%_
                                       (##car _%$%e1114311239%_))
                                      (_%$%tl1114511246%_
                                       (##cdr _%$%e1114311239%_)))
                                  (if (gx#stx-pair? _%$%tl1114511246%_)
                                      (let ((_%$%e1114611249%_
                                             (gx#syntax-e _%$%tl1114511246%_)))
                                        (let ((_%$%hd1114711253%_
                                               (##car _%$%e1114611249%_))
                                              (_%$%tl1114811256%_
                                               (##cdr _%$%e1114611249%_)))
                                          (if (gx#stx-null? _%$%tl1114811256%_)
                                              (let* ((_%$%g1130511313%_
                                                      (lambda (_%$%g1130611309%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g1130611309%_)))
                                                     (_%$%g1130411333%_
                                                      (lambda (_%$%g1130611317%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons _%$%hd1112311175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd1114111233%_
                                                                '())))
                                              '()))
                                  (cons (cons _%$%hd1112611185%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%hd1114411243%_
                                                                '()))
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'fixnum?)
                                                    (cons _%$%hd1112011165%_
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'and)
                              (cons (cons (gx#datum->syntax '#f '##fx>=)
                                          (cons _%$%hd1112011165%_
                                                (cons '0 '())))
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1112011165%_
                                                      (cons _%$%hd1114711253%_
                                                            '())))
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (cons (gx#datum->syntax '#f 'x)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-ref)
                                                            (cons _%$%hd1112611185%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1112011165%_ '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons _%$%g1130611317%_ '())))
                              (cons (cons _%$%hd1112311175%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1112311175%_
                                                                '())
                                                          '()))))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp23982
                                                      (if _%dense?11105%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '~case-dispatch)
                        (cons (gx#datum->syntax '#f 'x)
                              (foldr (lambda (_%$%g1133611339%_
                                              _%$%g1133711342%_)
                                       (cons _%$%g1133611339%_
                                             _%$%g1133711342%_))
                                     '()
                                     _%$%dispatch1113911226%_)))
                  (cons (gx#datum->syntax '#f 'if)
                        (cons (gx#datum->syntax '#f 'x)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '~case-dispatch)
                                          (cons (gx#datum->syntax '#f 'x)
                                                (foldr (lambda (_%$%g1134411347%_
                                                                _%$%g1134511350%_)
                                                         (cons _%$%g1134411347%_
                                                               _%$%g1134511350%_))
                                                       '()
                                                       _%$%dispatch1113911226%_)))
                                    (cons (cons _%$%hd1112311175%_ '())
                                          '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g1130411333%_ __tmp23982))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1111011154%_
                                                 _%$%g1111111158%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1111011154%_
                                         _%$%g1111111158%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1111011154%_ _%$%g1111111158%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1111011154%_ _%$%g1111111158%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1113411207%_
                                             _%$%target1113111201%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1111011154%_
                                           _%$%g1111111158%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1111011154%_ _%$%g1111111158%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1111011154%_ _%$%g1111111158%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1111011154%_ _%$%g1111111158%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1111011154%_
                                                 _%$%g1111111158%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1111011154%_
                                         _%$%g1111111158%_)))))
                               (__tmp23983
                                (list _%e11093%_
                                      (gx#genident 'default)
                                      (gx#genident 'table)
                                      _%dispatch11096%_
                                      _%default11097%_
                                      _%tab11102%_
                                      (##vector-length _%tab11102%_))))
                          (declare (not safe))
                          (_%$%g1110911353%_ __tmp23983))
                        (let ()
                          (declare (not safe))
                          (_%generate-fixnum-dispatch/hash10479%_
                           _%e11093%_
                           _%datums11095%_
                           _%dispatch11096%_
                           _%default11097%_)))))
                 (_%generate-fixnum-dispatch/hash10479%_
                  (lambda (_%e10876%_
                           _%datums10878%_
                           _%dispatch10879%_
                           _%default10880%_)
                    (letrec ((_%generate10882%_
                              (lambda (_%tab10885%_)
                                (let* ((_%$%g1088810932%_
                                        (lambda (_%$%g1088910928%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1088910928%_)))
                                       (_%$%g1088711089%_
                                        (lambda (_%$%g1088910936%_)
                                          (if (gx#stx-pair? _%$%g1088910936%_)
                                              (let ((_%$%e1089710939%_
                                                     (gx#syntax-e
                                                      _%$%g1088910936%_)))
                                                (let ((_%$%hd1089810943%_
                                                       (##car _%$%e1089710939%_))
                                                      (_%$%tl1089910946%_
                                                       (##cdr _%$%e1089710939%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1089910946%_)
                                                      (let ((_%$%e1090010949%_
                                                             (gx#syntax-e
                                                              _%$%tl1089910946%_)))
                                                        (let ((_%$%hd1090110953%_
                                                               (##car _%$%e1090010949%_))
                                                              (_%$%tl1090210956%_
                                                               (##cdr _%$%e1090010949%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1090210956%_)
                                                              (let ((_%$%e1090310959%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1090210956%_)))
                        (let ((_%$%hd1090410963%_ (##car _%$%e1090310959%_))
                              (_%$%tl1090510966%_ (##cdr _%$%e1090310959%_)))
                          (if (gx#stx-pair? _%$%tl1090510966%_)
                              (let ((_%$%e1090610969%_
                                     (gx#syntax-e _%$%tl1090510966%_)))
                                (let ((_%$%hd1090710973%_
                                       (##car _%$%e1090610969%_))
                                      (_%$%tl1090810976%_
                                       (##cdr _%$%e1090610969%_)))
                                  (if (gx#stx-pair/null? _%$%hd1090710973%_)
                                      (let ((_g23984_
                                             (gx#syntax-split-splice
                                              _%$%hd1090710973%_
                                              '0)))
                                        (begin
                                          (let ((_g23985_
                                                 (if (##values? _g23984_)
                                                     (##values-length _g23984_)
                                                     1)))
                                            (if (not (##fx= _g23985_ 2))
                                                (error "Context expects 2 values"
                                                       _g23985_)))
                                          (let ((_%$%target1090910979%_
                                                 (##values-ref _g23984_ 0))
                                                (_%$%tl1091110982%_
                                                 (##values-ref _g23984_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1091110982%_)
                                                (letrec ((_%$%loop1091210985%_
                                                          (lambda (_%$%hd1091010989%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1091610992%_)
                    (if (gx#stx-pair? _%$%hd1091010989%_)
                        (let ((_%$%e1091310994%_
                               (gx#syntax-e _%$%hd1091010989%_)))
                          (let ((_%$%lp-hd1091410998%_
                                 (##car _%$%e1091310994%_))
                                (_%$%lp-tl1091511001%_
                                 (##cdr _%$%e1091310994%_)))
                            (let ((__tmp23986
                                   (cons _%$%lp-hd1091410998%_
                                         _%$%dispatch1091610992%_)))
                              (declare (not safe))
                              (_%$%loop1091210985%_
                               _%$%lp-tl1091511001%_
                               __tmp23986))))
                        (let ((_%$%dispatch1091711004%_
                               (reverse _%$%dispatch1091610992%_)))
                          (if (gx#stx-pair? _%$%tl1090810976%_)
                              (let ((_%$%e1091811007%_
                                     (gx#syntax-e _%$%tl1090810976%_)))
                                (let ((_%$%hd1091911011%_
                                       (##car _%$%e1091811007%_))
                                      (_%$%tl1092011014%_
                                       (##cdr _%$%e1091811007%_)))
                                  (if (gx#stx-pair? _%$%tl1092011014%_)
                                      (let ((_%$%e1092111017%_
                                             (gx#syntax-e _%$%tl1092011014%_)))
                                        (let ((_%$%hd1092211021%_
                                               (##car _%$%e1092111017%_))
                                              (_%$%tl1092311024%_
                                               (##cdr _%$%e1092111017%_)))
                                          (if (gx#stx-pair? _%$%tl1092311024%_)
                                              (let ((_%$%e1092411027%_
                                                     (gx#syntax-e
                                                      _%$%tl1092311024%_)))
                                                (let ((_%$%hd1092511031%_
                                                       (##car _%$%e1092411027%_))
                                                      (_%$%tl1092611034%_
                                                       (##cdr _%$%e1092411027%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1092611034%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1090110953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1091911011%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1090410963%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1092211021%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fixnum?)
                                                  (cons _%$%hd1089810943%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'ix)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##fxmodulo)
                                              (cons _%$%hd1089810943%_
                                                    (cons _%$%hd1092511031%_
                                                          '())))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-ref)
                                                    (cons _%$%hd1090410963%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1089810943%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1108011083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1108111086%_)
                       (cons _%$%g1108011083%_ _%$%g1108111086%_))
                     '()
                     _%$%dispatch1091711004%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1090110953%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1090110953%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1090110953%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1088810932%_ _%$%g1088910936%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1088810932%_
                                                 _%$%g1088910936%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1088810932%_
                                         _%$%g1088910936%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1088810932%_ _%$%g1088910936%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1091210985%_
                                                     _%$%target1090910979%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1088810932%_
                                                   _%$%g1088910936%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1088810932%_
                                         _%$%g1088910936%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1088810932%_ _%$%g1088910936%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1088810932%_ _%$%g1088910936%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1088810932%_ _%$%g1088910936%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1088810932%_
                                                 _%$%g1088910936%_)))))
                                       (__tmp23987
                                        (list _%e10876%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch10879%_
                                              _%default10880%_
                                              _%tab10885%_
                                              (vector-length _%tab10885%_))))
                                  (declare (not safe))
                                  (_%$%g1088711089%_ __tmp23987)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10467%_
                         _%e10876%_
                         _%datums10878%_
                         _%dispatch10879%_
                         _%default10880%_
                         values
                         _%generate10882%_)))))
                 (_%generate-generic-dispatch10480%_
                  (lambda (_%e10622%_
                           _%datums10624%_
                           _%dispatch10625%_
                           _%default10626%_)
                    (letrec* ((_%eq-only?10628%_
                               (let ()
                                 (declare (not safe))
                                 (_%eq-datums?10462%_ _%datums10624%_)))
                              (_%generate10630%_
                               (lambda (_%tab10632%_)
                                 (let* ((_%$%g1063510687%_
                                         (lambda (_%$%g1063610683%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g1063610683%_)))
                                        (_%$%g1063410872%_
                                         (lambda (_%$%g1063610691%_)
                                           (if (gx#stx-pair? _%$%g1063610691%_)
                                               (let ((_%$%e1064610694%_
                                                      (gx#syntax-e
                                                       _%$%g1063610691%_)))
                                                 (let ((_%$%hd1064710698%_
                                                        (##car _%$%e1064610694%_))
                                                       (_%$%tl1064810701%_
                                                        (##cdr _%$%e1064610694%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1064810701%_)
                                                       (let ((_%$%e1064910704%_
                                                              (gx#syntax-e
                                                               _%$%tl1064810701%_)))
                                                         (let ((_%$%hd1065010708%_
                                                                (##car _%$%e1064910704%_))
                                                               (_%$%tl1065110711%_
                                                                (##cdr _%$%e1064910704%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1065110711%_)
                                                               (let ((_%$%e1065210714%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1065110711%_)))
                         (let ((_%$%hd1065310718%_ (##car _%$%e1065210714%_))
                               (_%$%tl1065410721%_ (##cdr _%$%e1065210714%_)))
                           (if (gx#stx-pair? _%$%tl1065410721%_)
                               (let ((_%$%e1065510724%_
                                      (gx#syntax-e _%$%tl1065410721%_)))
                                 (let ((_%$%hd1065610728%_
                                        (##car _%$%e1065510724%_))
                                       (_%$%tl1065710731%_
                                        (##cdr _%$%e1065510724%_)))
                                   (if (gx#stx-pair/null? _%$%hd1065610728%_)
                                       (let ((_g23988_
                                              (gx#syntax-split-splice
                                               _%$%hd1065610728%_
                                               '0)))
                                         (begin
                                           (let ((_g23989_
                                                  (if (##values? _g23988_)
                                                      (##values-length
                                                       _g23988_)
                                                      1)))
                                             (if (not (##fx= _g23989_ 2))
                                                 (error "Context expects 2 values"
                                                        _g23989_)))
                                           (let ((_%$%target1065810734%_
                                                  (##values-ref _g23988_ 0))
                                                 (_%$%tl1066010737%_
                                                  (##values-ref _g23988_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl1066010737%_)
                                                 (letrec ((_%$%loop1066110740%_
                                                           (lambda (_%$%hd1065910744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%dispatch1066510747%_)
                     (if (gx#stx-pair? _%$%hd1065910744%_)
                         (let ((_%$%e1066210749%_
                                (gx#syntax-e _%$%hd1065910744%_)))
                           (let ((_%$%lp-hd1066310753%_
                                  (##car _%$%e1066210749%_))
                                 (_%$%lp-tl1066410756%_
                                  (##cdr _%$%e1066210749%_)))
                             (let ((__tmp23990
                                    (cons _%$%lp-hd1066310753%_
                                          _%$%dispatch1066510747%_)))
                               (declare (not safe))
                               (_%$%loop1066110740%_
                                _%$%lp-tl1066410756%_
                                __tmp23990))))
                         (let ((_%$%dispatch1066610759%_
                                (reverse _%$%dispatch1066510747%_)))
                           (if (gx#stx-pair? _%$%tl1065710731%_)
                               (let ((_%$%e1066710762%_
                                      (gx#syntax-e _%$%tl1065710731%_)))
                                 (let ((_%$%hd1066810766%_
                                        (##car _%$%e1066710762%_))
                                       (_%$%tl1066910769%_
                                        (##cdr _%$%e1066710762%_)))
                                   (if (gx#stx-pair? _%$%tl1066910769%_)
                                       (let ((_%$%e1067010772%_
                                              (gx#syntax-e
                                               _%$%tl1066910769%_)))
                                         (let ((_%$%hd1067110776%_
                                                (##car _%$%e1067010772%_))
                                               (_%$%tl1067210779%_
                                                (##cdr _%$%e1067010772%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl1067210779%_)
                                               (let ((_%$%e1067310782%_
                                                      (gx#syntax-e
                                                       _%$%tl1067210779%_)))
                                                 (let ((_%$%hd1067410786%_
                                                        (##car _%$%e1067310782%_))
                                                       (_%$%tl1067510789%_
                                                        (##cdr _%$%e1067310782%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1067510789%_)
                                                       (let ((_%$%e1067610792%_
                                                              (gx#syntax-e
                                                               _%$%tl1067510789%_)))
                                                         (let ((_%$%hd1067710796%_
                                                                (##car _%$%e1067610792%_))
                                                               (_%$%tl1067810799%_
                                                                (##cdr _%$%e1067610792%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1067810799%_)
                                                               (let ((_%$%e1067910802%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1067810799%_)))
                         (let ((_%$%hd1068010806%_ (##car _%$%e1067910802%_))
                               (_%$%tl1068110809%_ (##cdr _%$%e1067910802%_)))
                           (if (gx#stx-null? _%$%tl1068110809%_)
                               (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%hd1065010708%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'lambda)
                           (cons '() (cons _%$%hd1066810766%_ '())))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%hd1065310718%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%hd1067110776%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'let*)
                                                       (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'h)
                                 (cons (cons _%$%hd1067710796%_
                                             (cons _%$%hd1064710698%_ '()))
                                       '()))
                           (cons (cons (gx#datum->syntax '#f 'ix)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fxmodulo)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'h)
                                                         (cons _%$%hd1067410786%_
                                                               '())))
                                             '()))
                                 (cons (cons (gx#datum->syntax '#f 'q)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '##vector-ref)
                                                         (cons _%$%hd1065310718%_
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'ix)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))
                                       '())))
                     (cons (cons (gx#datum->syntax '#f 'if)
                                 (cons (gx#datum->syntax '#f 'q)
                                       (cons (cons (gx#datum->syntax '#f 'if)
                                                   (cons (cons _%$%hd1068010806%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '##car)
                                   (cons (gx#datum->syntax '#f 'q) '()))
                             (cons _%$%hd1064710698%_ '())))
                 (cons (cons (gx#datum->syntax '#f 'let)
                             (cons (cons (gx#datum->syntax '#f 'x)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '##cdr)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'q)
                                                           '()))
                                               '()))
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '~case-dispatch)
                                               (cons (gx#datum->syntax '#f 'x)
                                                     (foldr (lambda (_%$%g1086310866%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1086410869%_)
                      (cons _%$%g1086310866%_ _%$%g1086410869%_))
                    '()
                    _%$%dispatch1066610759%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         '())))
                       (cons (cons _%$%hd1065010708%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (cons (cons _%$%hd1065010708%_
                                                         '())
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1063510687%_ _%$%g1063610691%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1063510687%_ _%$%g1063610691%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1063510687%_ _%$%g1063610691%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1063510687%_
                                                  _%$%g1063610691%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1063510687%_
                                          _%$%g1063610691%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1063510687%_ _%$%g1063610691%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop1066110740%_
                                                      _%$%target1065810734%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1063510687%_
                                                    _%$%g1063610691%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1063510687%_
                                          _%$%g1063610691%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1063510687%_ _%$%g1063610691%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1063510687%_ _%$%g1063610691%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1063510687%_ _%$%g1063610691%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1063510687%_
                                                  _%$%g1063610691%_)))))
                                        (__tmp23991
                                         (list _%e10622%_
                                               (gx#genident 'default)
                                               (gx#genident 'table)
                                               _%dispatch10625%_
                                               _%default10626%_
                                               _%tab10632%_
                                               (vector-length _%tab10632%_)
                                               (if _%eq-only?10628%_
                                                   'eq?-hash
                                                   'equal?-hash)
                                               (if _%eq-only?10628%_
                                                   'eq?
                                                   'equal?))))
                                   (declare (not safe))
                                   (_%$%g1063410872%_ __tmp23991)))))
                      (let ((__tmp23992
                             (if _%eq-only?10628%_ eq?-hash equal?-hash)))
                        (declare (not safe))
                        (_%generate-hash-dispatch10467%_
                         _%e10622%_
                         _%datums10624%_
                         _%dispatch10625%_
                         _%default10626%_
                         __tmp23992
                         _%generate10630%_))))))
          (let* ((_%$%g1048210506%_
                  (lambda (_%$%g1048310502%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1048310502%_)))
                 (_%$%g1048110618%_
                  (lambda (_%$%g1048310510%_)
                    (if (gx#stx-pair? _%$%g1048310510%_)
                        (let ((_%$%e1048610513%_
                               (gx#syntax-e _%$%g1048310510%_)))
                          (let ((_%$%hd1048710517%_ (##car _%$%e1048610513%_))
                                (_%$%tl1048810520%_ (##cdr _%$%e1048610513%_)))
                            (if (gx#stx-pair? _%$%tl1048810520%_)
                                (let ((_%$%e1048910523%_
                                       (gx#syntax-e _%$%tl1048810520%_)))
                                  (let ((_%$%hd1049010527%_
                                         (##car _%$%e1048910523%_))
                                        (_%$%tl1049110530%_
                                         (##cdr _%$%e1048910523%_)))
                                    (if (gx#stx-pair/null? _%$%tl1049110530%_)
                                        (let ((_g23993_
                                               (gx#syntax-split-splice
                                                _%$%tl1049110530%_
                                                '0)))
                                          (begin
                                            (let ((_g23994_
                                                   (if (##values? _g23993_)
                                                       (##values-length
                                                        _g23993_)
                                                       1)))
                                              (if (not (##fx= _g23994_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23994_)))
                                            (let ((_%$%target1049210533%_
                                                   (##values-ref _g23993_ 0))
                                                  (_%$%tl1049410536%_
                                                   (##values-ref _g23993_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl1049410536%_)
                                                  (letrec ((_%$%loop1049510539%_
                                                            (lambda (_%$%hd1049310543%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%clause1049910546%_)
                      (if (gx#stx-pair? _%$%hd1049310543%_)
                          (let ((_%$%e1049610548%_
                                 (gx#syntax-e _%$%hd1049310543%_)))
                            (let ((_%$%lp-hd1049710552%_
                                   (##car _%$%e1049610548%_))
                                  (_%$%lp-tl1049810555%_
                                   (##cdr _%$%e1049610548%_)))
                              (let ((__tmp23995
                                     (cons _%$%lp-hd1049710552%_
                                           _%$%clause1049910546%_)))
                                (declare (not safe))
                                (_%$%loop1049510539%_
                                 _%$%lp-tl1049810555%_
                                 __tmp23995))))
                          (let* ((_%$%clause1050010558%_
                                  (reverse _%$%clause1049910546%_))
                                 (_g23996_
                                  (let ((__tmp23998
                                         (foldr (lambda (_%$%g1058110584%_
                                                         _%$%g1058210587%_)
                                                  (cons _%$%g1058110584%_
                                                        _%$%g1058210587%_))
                                                '()
                                                _%$%clause1050010558%_)))
                                    (declare (not safe))
                                    (_%parse-clauses10455%_
                                     _%$%hd1049010527%_
                                     __tmp23998))))
                            (begin
                              (let ((_g23997_
                                     (if (##values? _g23996_)
                                         (##values-length _g23996_)
                                         1)))
                                (if (not (##fx= _g23997_ 3))
                                    (error "Context expects 3 values"
                                           _g23997_)))
                              (let ((_%datums10590%_ (##values-ref _g23996_ 0))
                                    (_%dispatch10592%_
                                     (##values-ref _g23996_ 1))
                                    (_%default10593%_
                                     (##values-ref _g23996_ 2)))
                                (let ((_%datum-count10595%_
                                       (let ()
                                         (declare (not safe))
                                         (_%count-datums10458%_
                                          _%datums10590%_))))
                                  (if (< _%datum-count10595%_ '6)
                                      (let ()
                                        (declare (not safe))
                                        (_%generate-simple-case10463%_
                                         _%$%hd1049010527%_
                                         _%datums10590%_
                                         _%dispatch10592%_
                                         _%default10593%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%char-datums?10460%_
                                             _%datums10590%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%generate-char-dispatch10473%_
                                             _%$%hd1049010527%_
                                             _%datums10590%_
                                             _%dispatch10592%_
                                             _%default10593%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%fixnum-datums?10461%_
                                                 _%datums10590%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-fixnum-dispatch10478%_
                                                 _%$%hd1049010527%_
                                                 _%datums10590%_
                                                 _%dispatch10592%_
                                                 _%default10593%_))
                                              (if (< _%datum-count10595%_ '12)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%generate-simple-case10463%_
                                                     _%$%hd1049010527%_
                                                     _%datums10590%_
                                                     _%dispatch10592%_
                                                     _%default10593%_))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (_%symbolic-datums?10459%_
                                                         _%datums10590%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate-symbolic-dispatch10468%_
                                                         _%$%hd1049010527%_
                                                         _%datums10590%_
                                                         _%dispatch10592%_
                                                         _%default10593%_))
                                                      (if (or (not (eq? (gx#current-compilation-target)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                'C))
                      (gx#current-portable-fixnums?))
                  (let ()
                    (declare (not safe))
                    (_%generate-simple-case10463%_
                     _%$%hd1049010527%_
                     _%datums10590%_
                     _%dispatch10592%_
                     _%default10593%_))
                  (let ()
                    (declare (not safe))
                    (_%generate-generic-dispatch10480%_
                     _%$%hd1049010527%_
                     _%datums10590%_
                     _%dispatch10592%_
                     _%default10593%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1049510539%_
                                                       _%$%target1049210533%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1048210506%_
                                                     _%$%g1048310510%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1048210506%_
                                           _%$%g1048310510%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1048210506%_ _%$%g1048310510%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1048210506%_ _%$%g1048310510%_))))))
            (declare (not safe))
            (_%$%g1048110618%_ _%stx10452%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-test|
      (lambda (_%stx13476%_)
        (let* ((_%$%g1347913497%_
                (lambda (_%$%g1348013493%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1348013493%_)))
               (_%$%g1347813561%_
                (lambda (_%$%g1348013501%_)
                  (if (gx#stx-pair? _%$%g1348013501%_)
                      (let ((_%$%e1348313504%_
                             (gx#syntax-e _%$%g1348013501%_)))
                        (let ((_%$%hd1348413508%_ (##car _%$%e1348313504%_))
                              (_%$%tl1348513511%_ (##cdr _%$%e1348313504%_)))
                          (if (gx#stx-pair? _%$%tl1348513511%_)
                              (let ((_%$%e1348613514%_
                                     (gx#syntax-e _%$%tl1348513511%_)))
                                (let ((_%$%hd1348713518%_
                                       (##car _%$%e1348613514%_))
                                      (_%$%tl1348813521%_
                                       (##cdr _%$%e1348613514%_)))
                                  (if (gx#stx-pair? _%$%tl1348813521%_)
                                      (let ((_%$%e1348913524%_
                                             (gx#syntax-e _%$%tl1348813521%_)))
                                        (let ((_%$%hd1349013528%_
                                               (##car _%$%e1348913524%_))
                                              (_%$%tl1349113531%_
                                               (##cdr _%$%e1348913524%_)))
                                          (if (gx#stx-null? _%$%tl1349113531%_)
                                              (let ((_%datum-e13552%_
                                                     (gx#stx-e
                                                      _%$%hd1348713518%_)))
                                                (if (|gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                                     _%datum-e13552%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'eq?)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%hd1348713518%_ '()))
                        (cons _%$%hd1349013528%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (number? _%datum-e13552%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'eqv?)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd1348713518%_ '()))
                            (cons _%$%hd1349013528%_ '())))
                (cons (gx#datum->syntax '#f 'equal?)
                      (cons (cons (gx#datum->syntax '#f 'quote)
                                  (cons _%$%hd1348713518%_ '()))
                            (cons _%$%hd1349013528%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1347913497%_
                                                 _%$%g1348013501%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1347913497%_
                                         _%$%g1348013501%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1347913497%_ _%$%g1348013501%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1347913497%_ _%$%g1348013501%_))))))
          (declare (not safe))
          (_%$%g1347813561%_ _%stx13476%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch|
      (lambda (_%$stx13565%_)
        (let* ((_%$%g1356913593%_
                (lambda (_%$%g1357013589%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1357013589%_)))
               (_%$%g1356813676%_
                (lambda (_%$%g1357013597%_)
                  (if (gx#stx-pair? _%$%g1357013597%_)
                      (let ((_%$%e1357313600%_
                             (gx#syntax-e _%$%g1357013597%_)))
                        (let ((_%$%hd1357413604%_ (##car _%$%e1357313600%_))
                              (_%$%tl1357513607%_ (##cdr _%$%e1357313600%_)))
                          (if (gx#stx-pair? _%$%tl1357513607%_)
                              (let ((_%$%e1357613610%_
                                     (gx#syntax-e _%$%tl1357513607%_)))
                                (let ((_%$%hd1357713614%_
                                       (##car _%$%e1357613610%_))
                                      (_%$%tl1357813617%_
                                       (##cdr _%$%e1357613610%_)))
                                  (if (gx#stx-pair/null? _%$%tl1357813617%_)
                                      (let ((_g23999_
                                             (gx#syntax-split-splice
                                              _%$%tl1357813617%_
                                              '0)))
                                        (begin
                                          (let ((_g24000_
                                                 (if (##values? _g23999_)
                                                     (##values-length _g23999_)
                                                     1)))
                                            (if (not (##fx= _g24000_ 2))
                                                (error "Context expects 2 values"
                                                       _g24000_)))
                                          (let ((_%$%target1357913620%_
                                                 (##values-ref _g23999_ 0))
                                                (_%$%tl1358113623%_
                                                 (##values-ref _g23999_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1358113623%_)
                                                (letrec ((_%$%loop1358213626%_
                                                          (lambda (_%$%hd1358013630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%K1358613633%_)
                    (if (gx#stx-pair? _%$%hd1358013630%_)
                        (let ((_%$%e1358313635%_
                               (gx#syntax-e _%$%hd1358013630%_)))
                          (let ((_%$%lp-hd1358413639%_
                                 (##car _%$%e1358313635%_))
                                (_%$%lp-tl1358513642%_
                                 (##cdr _%$%e1358313635%_)))
                            (let ((__tmp24001
                                   (cons _%$%lp-hd1358413639%_
                                         _%$%K1358613633%_)))
                              (declare (not safe))
                              (_%$%loop1358213626%_
                               _%$%lp-tl1358513642%_
                               __tmp24001))))
                        (let ((_%$%K1358713645%_ (reverse _%$%K1358613633%_)))
                          (cons (gx#datum->syntax '#f '~case-dispatch*)
                                (cons '0
                                      (cons _%$%hd1357713614%_
                                            (foldr (lambda (_%$%g1366713670%_
                                                            _%$%g1366813673%_)
                                                     (cons _%$%g1366713670%_
                                                           _%$%g1366813673%_))
                                                   '()
                                                   _%$%K1358713645%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1358213626%_
                                                     _%$%target1357913620%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1356913593%_
                                                   _%$%g1357013597%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1356913593%_
                                         _%$%g1357013597%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1356913593%_ _%$%g1357013597%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1356913593%_ _%$%g1357013597%_))))))
          (declare (not safe))
          (_%$%g1356813676%_ _%$stx13565%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch*|
      (lambda (_%stx13681%_)
        (let* ((_%__stx2213822140%_ _%stx13681%_)
               (_%$%g1368813784%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2213822140%_))))
          (let ((_%__kont2214122142%_
                 (lambda (_%$%g1369014259%_ _%$%g1369114261%_)
                   (cons (gx#datum->syntax '#f 'quote) (cons '#!void '()))))
                (_%__kont2214322144%_
                 (lambda (_%$%g1370114201%_
                          _%$%g1370214203%_
                          _%$%g1370314204%_)
                   _%$%g1370114201%_))
                (_%__kont2214522146%_
                 (lambda (_%$%g1371614098%_
                          _%$%g1371714100%_
                          _%$%g1371814101%_
                          _%$%g1371914102%_)
                   (let* ((_%$%g1412314131%_
                           (lambda (_%$%g1412414127%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1412414127%_)))
                          (_%$%g1412214150%_
                           (lambda (_%$%g1412414135%_)
                             (cons (gx#datum->syntax '#f 'if)
                                   (cons (cons (gx#datum->syntax '#f '##fx=)
                                               (cons _%$%g1371814101%_
                                                     (cons _%$%g1412414135%_
                                                           '())))
                                         (cons _%$%g1371714100%_
                                               (cons _%$%g1371614098%_
                                                     '()))))))
                          (__tmp24002 (gx#stx-e _%$%g1371914102%_)))
                     (declare (not safe))
                     (_%$%g1412214150%_ __tmp24002))))
                (_%__kont2214722148%_
                 (lambda (_%$%g1373513948%_
                          _%$%g1373613950%_
                          _%$%g1373713951%_
                          _%$%g1373813952%_
                          _%$%g1373913953%_)
                   (let* ((_%$%g1397713992%_
                           (lambda (_%$%g1397813988%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1397813988%_)))
                          (_%$%g1397614037%_
                           (lambda (_%$%g1397813996%_)
                             (if (gx#stx-pair? _%$%g1397813996%_)
                                 (let ((_%$%e1398113999%_
                                        (gx#syntax-e _%$%g1397813996%_)))
                                   (let ((_%$%hd1398214003%_
                                          (##car _%$%e1398113999%_))
                                         (_%$%tl1398314006%_
                                          (##cdr _%$%e1398113999%_)))
                                     (if (gx#stx-pair? _%$%tl1398314006%_)
                                         (let ((_%$%e1398414009%_
                                                (gx#syntax-e
                                                 _%$%tl1398314006%_)))
                                           (let ((_%$%hd1398514013%_
                                                  (##car _%$%e1398414009%_))
                                                 (_%$%tl1398614016%_
                                                  (##cdr _%$%e1398414009%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl1398614016%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'if)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##fx=)
                           (cons _%$%g1373813952%_
                                 (cons _%$%hd1398214003%_ '())))
                     (cons _%$%g1373713951%_
                           (cons (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fx=)
                                                   (cons _%$%g1373813952%_
                                                         (cons _%$%hd1398514013%_
                                                               '())))
                                             (cons _%$%g1373613950%_
                                                   (cons _%$%g1373513948%_
                                                         '()))))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1397713992%_
                                                    _%$%g1397813996%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g1397713992%_
                                            _%$%g1397813996%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g1397713992%_ _%$%g1397813996%_)))))
                          (__tmp24003
                           (list (gx#stx-e _%$%g1373913953%_)
                                 (fx1+ (gx#stx-e _%$%g1373913953%_)))))
                     (declare (not safe))
                     (_%$%g1397614037%_ __tmp24003))))
                (_%__kont2214922150%_
                 (lambda (_%$%g1375813849%_
                          _%$%g1375913851%_
                          _%$%g1376013852%_)
                   (cons (gx#datum->syntax '#f '~case-dispatch-bsearch)
                         (cons _%$%g1376013852%_
                               (cons _%$%g1375913851%_
                                     (foldr (lambda (_%$%g1387213875%_
                                                     _%$%g1387313878%_)
                                              (cons _%$%g1387213875%_
                                                    _%$%g1387313878%_))
                                            '()
                                            _%$%g1375813849%_)))))))
            (let* ((_%__match2229522296%_
                    (lambda (_%$%e1376113791%_
                             _%$%hd1376213795%_
                             _%$%tl1376313798%_
                             _%$%e1376413801%_
                             _%$%hd1376513805%_
                             _%$%tl1376613808%_
                             _%$%e1376713811%_
                             _%$%hd1376813815%_
                             _%$%tl1376913818%_
                             _%__splice2215122152%_
                             _%$%target1377013821%_
                             _%$%tl1377213824%_)
                      (letrec ((_%$%loop1377313827%_
                                (lambda (_%$%hd1377113831%_ _%$%K1377713834%_)
                                  (if (gx#stx-pair? _%$%hd1377113831%_)
                                      (let ((_%$%e1377413836%_
                                             (gx#syntax-e _%$%hd1377113831%_)))
                                        (let ((_%$%lp-tl1377613843%_
                                               (##cdr _%$%e1377413836%_))
                                              (_%$%lp-hd1377513840%_
                                               (##car _%$%e1377413836%_)))
                                          (let ((__tmp24004
                                                 (cons _%$%lp-hd1377513840%_
                                                       _%$%K1377713834%_)))
                                            (declare (not safe))
                                            (_%$%loop1377313827%_
                                             _%$%lp-tl1377613843%_
                                             __tmp24004))))
                                      (let ((_%$%K1377813846%_
                                             (reverse _%$%K1377713834%_)))
                                        (_%__kont2214922150%_
                                         _%$%K1377813846%_
                                         _%$%hd1376813815%_
                                         _%$%hd1376513805%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1377313827%_ _%$%target1377013821%_ '())))))
                   (_%__match2228722288%_
                    (lambda (_%$%e1376113791%_
                             _%$%hd1376213795%_
                             _%$%tl1376313798%_
                             _%$%e1376413801%_
                             _%$%hd1376513805%_
                             _%$%tl1376613808%_
                             _%$%e1376713811%_
                             _%$%hd1376813815%_
                             _%$%tl1376913818%_)
                      (if (gx#stx-pair/null? _%$%tl1376913818%_)
                          (let ((_%__splice2215122152%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1376913818%_
                                  '0)))
                            (let ((_%$%tl1377213824%_
                                   (##vector-ref _%__splice2215122152%_ '1))
                                  (_%$%target1377013821%_
                                   (##vector-ref _%__splice2215122152%_ '0)))
                              (if (gx#stx-null? _%$%tl1377213824%_)
                                  (_%__match2229522296%_
                                   _%$%e1376113791%_
                                   _%$%hd1376213795%_
                                   _%$%tl1376313798%_
                                   _%$%e1376413801%_
                                   _%$%hd1376513805%_
                                   _%$%tl1376613808%_
                                   _%$%e1376713811%_
                                   _%$%hd1376813815%_
                                   _%$%tl1376913818%_
                                   _%__splice2215122152%_
                                   _%$%target1377013821%_
                                   _%$%tl1377213824%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1368813784%_)))))
                          (let () (declare (not safe)) (_%$%g1368813784%_)))))
                   (_%__match2226122262%_
                    (lambda (_%$%e1374013888%_
                             _%$%hd1374113892%_
                             _%$%tl1374213895%_
                             _%$%e1374313898%_
                             _%$%hd1374413902%_
                             _%$%tl1374513905%_
                             _%$%e1374613908%_
                             _%$%hd1374713912%_
                             _%$%tl1374813915%_
                             _%$%e1374913918%_
                             _%$%hd1375013922%_
                             _%$%tl1375113925%_
                             _%$%e1375213928%_
                             _%$%hd1375313932%_
                             _%$%tl1375413935%_)
                      (if (gx#stx-pair? _%$%tl1375413935%_)
                          (let ((_%$%e1375513938%_
                                 (gx#syntax-e _%$%tl1375413935%_)))
                            (let ((_%$%tl1375713945%_
                                   (##cdr _%$%e1375513938%_))
                                  (_%$%hd1375613942%_
                                   (##car _%$%e1375513938%_)))
                              (if (gx#stx-null? _%$%tl1375713945%_)
                                  (_%__kont2214722148%_
                                   _%$%hd1375613942%_
                                   _%$%hd1375313932%_
                                   _%$%hd1375013922%_
                                   _%$%hd1374713912%_
                                   _%$%hd1374413902%_)
                                  (_%__match2228722288%_
                                   _%$%e1374013888%_
                                   _%$%hd1374113892%_
                                   _%$%tl1374213895%_
                                   _%$%e1374313898%_
                                   _%$%hd1374413902%_
                                   _%$%tl1374513905%_
                                   _%$%e1374613908%_
                                   _%$%hd1374713912%_
                                   _%$%tl1374813915%_))))
                          (_%__match2228722288%_
                           _%$%e1374013888%_
                           _%$%hd1374113892%_
                           _%$%tl1374213895%_
                           _%$%e1374313898%_
                           _%$%hd1374413902%_
                           _%$%tl1374513905%_
                           _%$%e1374613908%_
                           _%$%hd1374713912%_
                           _%$%tl1374813915%_))))
                   (_%__match2222322224%_
                    (lambda (_%$%e1372014048%_
                             _%$%hd1372114052%_
                             _%$%tl1372214055%_
                             _%$%e1372314058%_
                             _%$%hd1372414062%_
                             _%$%tl1372514065%_
                             _%$%e1372614068%_
                             _%$%hd1372714072%_
                             _%$%tl1372814075%_
                             _%$%e1372914078%_
                             _%$%hd1373014082%_
                             _%$%tl1373114085%_)
                      (if (gx#stx-pair? _%$%tl1373114085%_)
                          (let ((_%$%e1373214088%_
                                 (gx#syntax-e _%$%tl1373114085%_)))
                            (let ((_%$%tl1373414095%_
                                   (##cdr _%$%e1373214088%_))
                                  (_%$%hd1373314092%_
                                   (##car _%$%e1373214088%_)))
                              (if (gx#stx-null? _%$%tl1373414095%_)
                                  (_%__kont2214522146%_
                                   _%$%hd1373314092%_
                                   _%$%hd1373014082%_
                                   _%$%hd1372714072%_
                                   _%$%hd1372414062%_)
                                  (_%__match2226122262%_
                                   _%$%e1372014048%_
                                   _%$%hd1372114052%_
                                   _%$%tl1372214055%_
                                   _%$%e1372314058%_
                                   _%$%hd1372414062%_
                                   _%$%tl1372514065%_
                                   _%$%e1372614068%_
                                   _%$%hd1372714072%_
                                   _%$%tl1372814075%_
                                   _%$%e1372914078%_
                                   _%$%hd1373014082%_
                                   _%$%tl1373114085%_
                                   _%$%e1373214088%_
                                   _%$%hd1373314092%_
                                   _%$%tl1373414095%_))))
                          (_%__match2228722288%_
                           _%$%e1372014048%_
                           _%$%hd1372114052%_
                           _%$%tl1372214055%_
                           _%$%e1372314058%_
                           _%$%hd1372414062%_
                           _%$%tl1372514065%_
                           _%$%e1372614068%_
                           _%$%hd1372714072%_
                           _%$%tl1372814075%_))))
                   (_%__match2219122192%_
                    (lambda (_%$%e1370414161%_
                             _%$%hd1370514165%_
                             _%$%tl1370614168%_
                             _%$%e1370714171%_
                             _%$%hd1370814175%_
                             _%$%tl1370914178%_
                             _%$%e1371014181%_
                             _%$%hd1371114185%_
                             _%$%tl1371214188%_)
                      (if (gx#stx-pair? _%$%tl1371214188%_)
                          (let ((_%$%e1371314191%_
                                 (gx#syntax-e _%$%tl1371214188%_)))
                            (let ((_%$%tl1371514198%_
                                   (##cdr _%$%e1371314191%_))
                                  (_%$%hd1371414195%_
                                   (##car _%$%e1371314191%_)))
                              (if (gx#stx-null? _%$%tl1371514198%_)
                                  (_%__kont2214322144%_
                                   _%$%hd1371414195%_
                                   _%$%hd1371114185%_
                                   _%$%hd1370814175%_)
                                  (_%__match2222322224%_
                                   _%$%e1370414161%_
                                   _%$%hd1370514165%_
                                   _%$%tl1370614168%_
                                   _%$%e1370714171%_
                                   _%$%hd1370814175%_
                                   _%$%tl1370914178%_
                                   _%$%e1371014181%_
                                   _%$%hd1371114185%_
                                   _%$%tl1371214188%_
                                   _%$%e1371314191%_
                                   _%$%hd1371414195%_
                                   _%$%tl1371514198%_))))
                          (_%__match2228722288%_
                           _%$%e1370414161%_
                           _%$%hd1370514165%_
                           _%$%tl1370614168%_
                           _%$%e1370714171%_
                           _%$%hd1370814175%_
                           _%$%tl1370914178%_
                           _%$%e1371014181%_
                           _%$%hd1371114185%_
                           _%$%tl1371214188%_)))))
              (if (gx#stx-pair? _%__stx2213822140%_)
                  (let ((_%$%e1369214229%_ (gx#syntax-e _%__stx2213822140%_)))
                    (let ((_%$%tl1369414236%_ (##cdr _%$%e1369214229%_))
                          (_%$%hd1369314233%_ (##car _%$%e1369214229%_)))
                      (if (gx#stx-pair? _%$%tl1369414236%_)
                          (let ((_%$%e1369514239%_
                                 (gx#syntax-e _%$%tl1369414236%_)))
                            (let ((_%$%tl1369714246%_
                                   (##cdr _%$%e1369514239%_))
                                  (_%$%hd1369614243%_
                                   (##car _%$%e1369514239%_)))
                              (if (gx#stx-pair? _%$%tl1369714246%_)
                                  (let ((_%$%e1369814249%_
                                         (gx#syntax-e _%$%tl1369714246%_)))
                                    (let ((_%$%tl1370014256%_
                                           (##cdr _%$%e1369814249%_))
                                          (_%$%hd1369914253%_
                                           (##car _%$%e1369814249%_)))
                                      (if (gx#stx-null? _%$%tl1370014256%_)
                                          (_%__kont2214122142%_
                                           _%$%hd1369914253%_
                                           _%$%hd1369614243%_)
                                          (_%__match2219122192%_
                                           _%$%e1369214229%_
                                           _%$%hd1369314233%_
                                           _%$%tl1369414236%_
                                           _%$%e1369514239%_
                                           _%$%hd1369614243%_
                                           _%$%tl1369714246%_
                                           _%$%e1369814249%_
                                           _%$%hd1369914253%_
                                           _%$%tl1370014256%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1368813784%_)))))
                          (let () (declare (not safe)) (_%$%g1368813784%_)))))
                  (let () (declare (not safe)) (_%$%g1368813784%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch-bsearch|
      (lambda (_%stx14281%_)
        (letrec ((_%split14284%_
                  (lambda (_%lst14639%_ _%mid14641%_)
                    (let _%lp14643%_ ((_%i14646%_ '0)
                                      (_%rest14648%_ _%lst14639%_)
                                      (_%left14649%_ '()))
                      (if (fx< _%i14646%_ _%mid14641%_)
                          (let ((__tmp24007 (fx1+ _%i14646%_))
                                (__tmp24006 (cdr _%rest14648%_))
                                (__tmp24005
                                 (cons (car _%rest14648%_) _%left14649%_)))
                            (declare (not safe))
                            (_%lp14643%_ __tmp24007 __tmp24006 __tmp24005))
                          (values (reverse _%left14649%_) _%rest14648%_))))))
          (let* ((_%$%g1428714315%_
                  (lambda (_%$%g1428814311%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1428814311%_)))
                 (_%$%g1428614635%_
                  (lambda (_%$%g1428814319%_)
                    (if (gx#stx-pair? _%$%g1428814319%_)
                        (let ((_%$%e1429214322%_
                               (gx#syntax-e _%$%g1428814319%_)))
                          (let ((_%$%hd1429314326%_ (##car _%$%e1429214322%_))
                                (_%$%tl1429414329%_ (##cdr _%$%e1429214322%_)))
                            (if (gx#stx-pair? _%$%tl1429414329%_)
                                (let ((_%$%e1429514332%_
                                       (gx#syntax-e _%$%tl1429414329%_)))
                                  (let ((_%$%hd1429614336%_
                                         (##car _%$%e1429514332%_))
                                        (_%$%tl1429714339%_
                                         (##cdr _%$%e1429514332%_)))
                                    (if (gx#stx-pair? _%$%tl1429714339%_)
                                        (let ((_%$%e1429814342%_
                                               (gx#syntax-e
                                                _%$%tl1429714339%_)))
                                          (let ((_%$%hd1429914346%_
                                                 (##car _%$%e1429814342%_))
                                                (_%$%tl1430014349%_
                                                 (##cdr _%$%e1429814342%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl1430014349%_)
                                                (let ((_g24008_
                                                       (gx#syntax-split-splice
                                                        _%$%tl1430014349%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g24009_
                                                           (if (##values?
                                                                _g24008_)
                                                               (##values-length
                                                                _g24008_)
                                                               1)))
                                                      (if (not (##fx= _g24009_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g24009_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target1430114352%_
                                                           (##values-ref
                                                            _g24008_
                                                            0))
                                                          (_%$%tl1430314355%_
                                                           (##values-ref
                                                            _g24008_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1430314355%_)
                                                          (letrec ((_%$%loop1430414358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd1430214362%_ _%$%K1430814365%_)
                              (if (gx#stx-pair? _%$%hd1430214362%_)
                                  (let ((_%$%e1430514367%_
                                         (gx#syntax-e _%$%hd1430214362%_)))
                                    (let ((_%$%lp-hd1430614371%_
                                           (##car _%$%e1430514367%_))
                                          (_%$%lp-tl1430714374%_
                                           (##cdr _%$%e1430514367%_)))
                                      (let ((__tmp24010
                                             (cons _%$%lp-hd1430614371%_
                                                   _%$%K1430814365%_)))
                                        (declare (not safe))
                                        (_%$%loop1430414358%_
                                         _%$%lp-tl1430714374%_
                                         __tmp24010))))
                                  (let* ((_%$%K1430914377%_
                                          (reverse _%$%K1430814365%_))
                                         (_%len14413%_
                                          (length (foldr (lambda (_%$%g1440414407%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g1440514410%_)
                   (cons _%$%g1440414407%_ _%$%g1440514410%_))
                 '()
                 _%$%K1430914377%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%mid14416%_
                                          (##fxquotient _%len14413%_ '2))
                                         (_g24011_
                                          (let ((__tmp24013
                                                 (foldr (lambda (_%$%g1441814421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1441914424%_)
                  (cons _%$%g1441814421%_ _%$%g1441914424%_))
                '()
                _%$%K1430914377%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%split14284%_
                                             __tmp24013
                                             _%mid14416%_))))
                                    (begin
                                      (let ((_g24012_
                                             (if (##values? _g24011_)
                                                 (##values-length _g24011_)
                                                 1)))
                                        (if (not (##fx= _g24012_ 2))
                                            (error "Context expects 2 values"
                                                   _g24012_)))
                                      (let ((_%left14427%_
                                             (##values-ref _g24011_ 0))
                                            (_%right14429%_
                                             (##values-ref _g24011_ 1)))
                                        (let* ((_%$%g1443314474%_
                                                (lambda (_%$%g1443414470%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g1443414470%_)))
                                               (_%$%g1443214631%_
                                                (lambda (_%$%g1443414478%_)
                                                  (if (gx#stx-pair?
                                                       _%$%g1443414478%_)
                                                      (let ((_%$%e1443914481%_
                                                             (gx#syntax-e
                                                              _%$%g1443414478%_)))
                                                        (let ((_%$%hd1444014485%_
                                                               (##car _%$%e1443914481%_))
                                                              (_%$%tl1444114488%_
                                                               (##cdr _%$%e1443914481%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1444114488%_)
                                                              (let ((_%$%e1444214491%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1444114488%_)))
                        (let ((_%$%hd1444314495%_ (##car _%$%e1444214491%_))
                              (_%$%tl1444414498%_ (##cdr _%$%e1444214491%_)))
                          (if (gx#stx-pair/null? _%$%hd1444314495%_)
                              (let ((_g24014_
                                     (gx#syntax-split-splice
                                      _%$%hd1444314495%_
                                      '0)))
                                (begin
                                  (let ((_g24015_
                                         (if (##values? _g24014_)
                                             (##values-length _g24014_)
                                             1)))
                                    (if (not (##fx= _g24015_ 2))
                                        (error "Context expects 2 values"
                                               _g24015_)))
                                  (let ((_%$%target1444514501%_
                                         (##values-ref _g24014_ 0))
                                        (_%$%tl1444714504%_
                                         (##values-ref _g24014_ 1)))
                                    (if (gx#stx-null? _%$%tl1444714504%_)
                                        (letrec ((_%$%loop1444814507%_
                                                  (lambda (_%$%hd1444614511%_
                                                           _%$%K-left1445214514%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1444614511%_)
                                                        (let ((_%$%e1444914516%_
                                                               (gx#syntax-e
                                                                _%$%hd1444614511%_)))
                                                          (let ((_%$%lp-hd1445014520%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1444914516%_))
                        (_%$%lp-tl1445114523%_ (##cdr _%$%e1444914516%_)))
                    (let ((__tmp24016
                           (cons _%$%lp-hd1445014520%_
                                 _%$%K-left1445214514%_)))
                      (declare (not safe))
                      (_%$%loop1444814507%_
                       _%$%lp-tl1445114523%_
                       __tmp24016))))
                (let ((_%$%K-left1445314526%_
                       (reverse _%$%K-left1445214514%_)))
                  (if (gx#stx-pair? _%$%tl1444414498%_)
                      (let ((_%$%e1445414529%_
                             (gx#syntax-e _%$%tl1444414498%_)))
                        (let ((_%$%hd1445514533%_ (##car _%$%e1445414529%_))
                              (_%$%tl1445614536%_ (##cdr _%$%e1445414529%_)))
                          (if (gx#stx-pair/null? _%$%hd1445514533%_)
                              (let ((_g24017_
                                     (gx#syntax-split-splice
                                      _%$%hd1445514533%_
                                      '0)))
                                (begin
                                  (let ((_g24018_
                                         (if (##values? _g24017_)
                                             (##values-length _g24017_)
                                             1)))
                                    (if (not (##fx= _g24018_ 2))
                                        (error "Context expects 2 values"
                                               _g24018_)))
                                  (let ((_%$%target1445714539%_
                                         (##values-ref _g24017_ 0))
                                        (_%$%tl1445914542%_
                                         (##values-ref _g24017_ 1)))
                                    (if (gx#stx-null? _%$%tl1445914542%_)
                                        (letrec ((_%$%loop1446014545%_
                                                  (lambda (_%$%hd1445814549%_
                                                           _%$%K-right1446414552%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1445814549%_)
                                                        (let ((_%$%e1446114554%_
                                                               (gx#syntax-e
                                                                _%$%hd1445814549%_)))
                                                          (let ((_%$%lp-hd1446214558%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1446114554%_))
                        (_%$%lp-tl1446314561%_ (##cdr _%$%e1446114554%_)))
                    (let ((__tmp24019
                           (cons _%$%lp-hd1446214558%_
                                 _%$%K-right1446414552%_)))
                      (declare (not safe))
                      (_%$%loop1446014545%_
                       _%$%lp-tl1446314561%_
                       __tmp24019))))
                (let ((_%$%K-right1446514564%_
                       (reverse _%$%K-right1446414552%_)))
                  (if (gx#stx-pair? _%$%tl1445614536%_)
                      (let ((_%$%e1446614567%_
                             (gx#syntax-e _%$%tl1445614536%_)))
                        (let ((_%$%hd1446714571%_ (##car _%$%e1446614567%_))
                              (_%$%tl1446814574%_ (##cdr _%$%e1446614567%_)))
                          (if (gx#stx-null? _%$%tl1446814574%_)
                              (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1429914346%_
                                                      (cons _%$%hd1446714571%_
                                                            '())))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '~case-dispatch*)
                                                      (cons _%$%hd1429614336%_
                                                            (cons _%$%hd1429914346%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1461414619%_ _%$%g1461514622%_)
                                   (cons _%$%g1461414619%_ _%$%g1461514622%_))
                                 '()
                                 _%$%K-left1445314526%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '~case-dispatch*)
                                                            (cons _%$%hd1446714571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1429914346%_
                                (foldr (lambda (_%$%g1461614625%_
                                                _%$%g1461714628%_)
                                         (cons _%$%g1461614625%_
                                               _%$%g1461714628%_))
                                       '()
                                       _%$%K-right1446514564%_))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g1443314474%_ _%$%g1443414478%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443314474%_ _%$%g1443414478%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1446014545%_
                                             _%$%target1445714539%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1443314474%_
                                           _%$%g1443414478%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1443314474%_ _%$%g1443414478%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443314474%_ _%$%g1443414478%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1444814507%_
                                             _%$%target1444514501%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1443314474%_
                                           _%$%g1443414478%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1443314474%_ _%$%g1443414478%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443314474%_ _%$%g1443414478%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1443314474%_ _%$%g1443414478%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp24020
                                                (list _%mid14416%_
                                                      _%left14427%_
                                                      _%right14429%_
                                                      (fx+ _%mid14416%_
                                                           (gx#stx-e
                                                            _%$%hd1429614336%_)))))
                                          (declare (not safe))
                                          (_%$%g1443214631%_
                                           __tmp24020)))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop1430414358%_ _%$%target1430114352%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1428714315%_ _%$%g1428814319%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1428714315%_
                                                   _%$%g1428814319%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1428714315%_
                                           _%$%g1428814319%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1428714315%_ _%$%g1428814319%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1428714315%_ _%$%g1428814319%_))))))
            (declare (not safe))
            (_%$%g1428614635%_ _%stx14281%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#begin0|
      (lambda (_%$stx14655%_)
        (let* ((_%__stx2229822300%_ _%$stx14655%_)
               (_%$%g1466014691%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2229822300%_))))
          (let ((_%__kont2230122302%_
                 (lambda (_%$%g1466214801%_) _%$%g1466214801%_))
                (_%__kont2230322304%_
                 (lambda (_%$%g1466914746%_ _%$%g1467014748%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons (gx#datum->syntax '#f '$r)
                                     (cons _%$%g1467014748%_ '()))
                               (cons (cons (gx#datum->syntax '#f '%#expression)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'begin)
                                                       (foldr (lambda (_%$%g1476514768%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1476614771%_)
                        (cons _%$%g1476514768%_ _%$%g1476614771%_))
                      '()
                      _%$%g1466914746%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     (cons (gx#datum->syntax '#f '$r)
                                           '())))))))
            (let* ((_%__match2234122342%_
                    (lambda (_%$%e1467114698%_
                             _%$%hd1467214702%_
                             _%$%tl1467314705%_
                             _%$%e1467414708%_
                             _%$%hd1467514712%_
                             _%$%tl1467614715%_
                             _%__splice2230522306%_
                             _%$%target1467714718%_
                             _%$%tl1467914721%_)
                      (letrec ((_%$%loop1468014724%_
                                (lambda (_%$%hd1467814728%_
                                         _%$%rest1468414731%_)
                                  (if (gx#stx-pair? _%$%hd1467814728%_)
                                      (let ((_%$%e1468114733%_
                                             (gx#syntax-e _%$%hd1467814728%_)))
                                        (let ((_%$%lp-tl1468314740%_
                                               (##cdr _%$%e1468114733%_))
                                              (_%$%lp-hd1468214737%_
                                               (##car _%$%e1468114733%_)))
                                          (let ((__tmp24021
                                                 (cons _%$%lp-hd1468214737%_
                                                       _%$%rest1468414731%_)))
                                            (declare (not safe))
                                            (_%$%loop1468014724%_
                                             _%$%lp-tl1468314740%_
                                             __tmp24021))))
                                      (let ((_%$%rest1468514743%_
                                             (reverse _%$%rest1468414731%_)))
                                        (_%__kont2230322304%_
                                         _%$%rest1468514743%_
                                         _%$%hd1467514712%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1468014724%_ _%$%target1467714718%_ '())))))
                   (_%__match2233322334%_
                    (lambda (_%$%e1467114698%_
                             _%$%hd1467214702%_
                             _%$%tl1467314705%_
                             _%$%e1467414708%_
                             _%$%hd1467514712%_
                             _%$%tl1467614715%_)
                      (if (gx#stx-pair/null? _%$%tl1467614715%_)
                          (let ((_%__splice2230522306%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1467614715%_
                                  '0)))
                            (let ((_%$%tl1467914721%_
                                   (##vector-ref _%__splice2230522306%_ '1))
                                  (_%$%target1467714718%_
                                   (##vector-ref _%__splice2230522306%_ '0)))
                              (if (gx#stx-null? _%$%tl1467914721%_)
                                  (_%__match2234122342%_
                                   _%$%e1467114698%_
                                   _%$%hd1467214702%_
                                   _%$%tl1467314705%_
                                   _%$%e1467414708%_
                                   _%$%hd1467514712%_
                                   _%$%tl1467614715%_
                                   _%__splice2230522306%_
                                   _%$%target1467714718%_
                                   _%$%tl1467914721%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1466014691%_)))))
                          (let () (declare (not safe)) (_%$%g1466014691%_))))))
              (if (gx#stx-pair? _%__stx2229822300%_)
                  (let ((_%$%e1466314781%_ (gx#syntax-e _%__stx2229822300%_)))
                    (let ((_%$%tl1466514788%_ (##cdr _%$%e1466314781%_))
                          (_%$%hd1466414785%_ (##car _%$%e1466314781%_)))
                      (if (gx#stx-pair? _%$%tl1466514788%_)
                          (let ((_%$%e1466614791%_
                                 (gx#syntax-e _%$%tl1466514788%_)))
                            (let ((_%$%tl1466814798%_
                                   (##cdr _%$%e1466614791%_))
                                  (_%$%hd1466714795%_
                                   (##car _%$%e1466614791%_)))
                              (if (gx#stx-null? _%$%tl1466814798%_)
                                  (_%__kont2230122302%_ _%$%hd1466714795%_)
                                  (_%__match2233322334%_
                                   _%$%e1466314781%_
                                   _%$%hd1466414785%_
                                   _%$%tl1466514788%_
                                   _%$%e1466614791%_
                                   _%$%hd1466714795%_
                                   _%$%tl1466814798%_))))
                          (let () (declare (not safe)) (_%$%g1466014691%_)))))
                  (let () (declare (not safe)) (_%$%g1466014691%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#rec|
      (lambda (_%$stx14819%_)
        (let* ((_%__stx2234422346%_ _%$stx14819%_)
               (_%$%g1482514878%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2234422346%_))))
          (let ((_%__kont2234722348%_
                 (lambda (_%$%g1482715078%_ _%$%g1482815080%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1482815080%_
                                           (cons _%$%g1482715078%_ '()))
                                     '())
                               (cons _%$%g1482815080%_ '())))))
                (_%__kont2234922350%_
                 (lambda (_%$%g1483815022%_ _%$%g1483915024%_)
                   (cons (gx#datum->syntax '#f 'letrec-values)
                         (cons (cons (cons _%$%g1483915024%_
                                           (cons _%$%g1483815022%_ '()))
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'values)
                                           _%$%g1483915024%_)
                                     '())))))
                (_%__kont2235122352%_
                 (lambda (_%$%g1485214943%_
                          _%$%g1485314945%_
                          _%$%g1485414946%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1485414946%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda)
                                                       (cons _%$%g1485314945%_
                                                             (foldr (lambda (_%$%g1496614969%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1496714972%_)
                              (cons _%$%g1496614969%_ _%$%g1496714972%_))
                            '()
                            _%$%g1485214943%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     '())
                               (cons _%$%g1485414946%_ '()))))))
            (let* ((_%__match2243122432%_
                    (lambda (_%$%e1485514885%_
                             _%$%hd1485614889%_
                             _%$%tl1485714892%_
                             _%$%e1485814895%_
                             _%$%hd1485914899%_
                             _%$%tl1486014902%_
                             _%$%e1486114905%_
                             _%$%hd1486214909%_
                             _%$%tl1486314912%_
                             _%__splice2235322354%_
                             _%$%target1486414915%_
                             _%$%tl1486614918%_)
                      (letrec ((_%$%loop1486714921%_
                                (lambda (_%$%hd1486514925%_
                                         _%$%body1487114928%_)
                                  (if (gx#stx-pair? _%$%hd1486514925%_)
                                      (let ((_%$%e1486814930%_
                                             (gx#syntax-e _%$%hd1486514925%_)))
                                        (let ((_%$%lp-tl1487014937%_
                                               (##cdr _%$%e1486814930%_))
                                              (_%$%lp-hd1486914934%_
                                               (##car _%$%e1486814930%_)))
                                          (let ((__tmp24022
                                                 (cons _%$%lp-hd1486914934%_
                                                       _%$%body1487114928%_)))
                                            (declare (not safe))
                                            (_%$%loop1486714921%_
                                             _%$%lp-tl1487014937%_
                                             __tmp24022))))
                                      (let ((_%$%body1487214940%_
                                             (reverse _%$%body1487114928%_)))
                                        (let ((_%$%g1485214943%_
                                               _%$%body1487214940%_)
                                              (_%$%g1485314945%_
                                               _%$%tl1486314912%_)
                                              (_%$%g1485414946%_
                                               _%$%hd1486214909%_))
                                          (if (gx#identifier?
                                               _%$%g1485414946%_)
                                              (_%__kont2235122352%_
                                               _%$%g1485214943%_
                                               _%$%g1485314945%_
                                               _%$%g1485414946%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1482514878%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1486714921%_ _%$%target1486414915%_ '())))))
                   (_%__match2242322424%_
                    (lambda (_%$%e1485514885%_
                             _%$%hd1485614889%_
                             _%$%tl1485714892%_
                             _%$%e1485814895%_
                             _%$%hd1485914899%_
                             _%$%tl1486014902%_
                             _%$%e1486114905%_
                             _%$%hd1486214909%_
                             _%$%tl1486314912%_)
                      (if (gx#stx-pair/null? _%$%tl1486014902%_)
                          (let ((_%__splice2235322354%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1486014902%_
                                  '0)))
                            (let ((_%$%tl1486614918%_
                                   (##vector-ref _%__splice2235322354%_ '1))
                                  (_%$%target1486414915%_
                                   (##vector-ref _%__splice2235322354%_ '0)))
                              (if (gx#stx-null? _%$%tl1486614918%_)
                                  (_%__match2243122432%_
                                   _%$%e1485514885%_
                                   _%$%hd1485614889%_
                                   _%$%tl1485714892%_
                                   _%$%e1485814895%_
                                   _%$%hd1485914899%_
                                   _%$%tl1486014902%_
                                   _%$%e1486114905%_
                                   _%$%hd1486214909%_
                                   _%$%tl1486314912%_
                                   _%__splice2235322354%_
                                   _%$%target1486414915%_
                                   _%$%tl1486614918%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1482514878%_)))))
                          (let () (declare (not safe)) (_%$%g1482514878%_)))))
                   (_%__match2240522406%_
                    (lambda (_%$%e1484014982%_
                             _%$%hd1484114986%_
                             _%$%tl1484214989%_
                             _%$%e1484314992%_
                             _%$%hd1484414996%_
                             _%$%tl1484514999%_
                             _%$%e1484615002%_
                             _%$%hd1484715006%_
                             _%$%tl1484815009%_
                             _%$%e1484915012%_
                             _%$%hd1485015016%_
                             _%$%tl1485115019%_)
                      (let ((_%$%g1483815022%_ _%$%hd1485015016%_)
                            (_%$%g1483915024%_ _%$%tl1484815009%_))
                        (if (gx#identifier-list? _%$%g1483915024%_)
                            (_%__kont2234922350%_
                             _%$%g1483815022%_
                             _%$%g1483915024%_)
                            (_%__match2242322424%_
                             _%$%e1484014982%_
                             _%$%hd1484114986%_
                             _%$%tl1484214989%_
                             _%$%e1484314992%_
                             _%$%hd1484414996%_
                             _%$%tl1484514999%_
                             _%$%e1484615002%_
                             _%$%hd1484715006%_
                             _%$%tl1484815009%_)))))
                   (_%__match2238722388%_
                    (lambda (_%$%e1484014982%_
                             _%$%hd1484114986%_
                             _%$%tl1484214989%_
                             _%$%e1484314992%_
                             _%$%hd1484414996%_
                             _%$%tl1484514999%_)
                      (if (gx#stx-pair? _%$%hd1484414996%_)
                          (let ((_%$%e1484615002%_
                                 (gx#syntax-e _%$%hd1484414996%_)))
                            (let ((_%$%tl1484815009%_
                                   (##cdr _%$%e1484615002%_))
                                  (_%$%hd1484715006%_
                                   (##car _%$%e1484615002%_)))
                              (if (gx#identifier? _%$%hd1484715006%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24023_|
                                       _%$%hd1484715006%_)
                                      (if (gx#stx-pair? _%$%tl1484514999%_)
                                          (let ((_%$%e1484915012%_
                                                 (gx#syntax-e
                                                  _%$%tl1484514999%_)))
                                            (let ((_%$%tl1485115019%_
                                                   (##cdr _%$%e1484915012%_))
                                                  (_%$%hd1485015016%_
                                                   (##car _%$%e1484915012%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1485115019%_)
                                                  (_%__match2240522406%_
                                                   _%$%e1484014982%_
                                                   _%$%hd1484114986%_
                                                   _%$%tl1484214989%_
                                                   _%$%e1484314992%_
                                                   _%$%hd1484414996%_
                                                   _%$%tl1484514999%_
                                                   _%$%e1484615002%_
                                                   _%$%hd1484715006%_
                                                   _%$%tl1484815009%_
                                                   _%$%e1484915012%_
                                                   _%$%hd1485015016%_
                                                   _%$%tl1485115019%_)
                                                  (_%__match2242322424%_
                                                   _%$%e1484014982%_
                                                   _%$%hd1484114986%_
                                                   _%$%tl1484214989%_
                                                   _%$%e1484314992%_
                                                   _%$%hd1484414996%_
                                                   _%$%tl1484514999%_
                                                   _%$%e1484615002%_
                                                   _%$%hd1484715006%_
                                                   _%$%tl1484815009%_))))
                                          (_%__match2242322424%_
                                           _%$%e1484014982%_
                                           _%$%hd1484114986%_
                                           _%$%tl1484214989%_
                                           _%$%e1484314992%_
                                           _%$%hd1484414996%_
                                           _%$%tl1484514999%_
                                           _%$%e1484615002%_
                                           _%$%hd1484715006%_
                                           _%$%tl1484815009%_))
                                      (_%__match2242322424%_
                                       _%$%e1484014982%_
                                       _%$%hd1484114986%_
                                       _%$%tl1484214989%_
                                       _%$%e1484314992%_
                                       _%$%hd1484414996%_
                                       _%$%tl1484514999%_
                                       _%$%e1484615002%_
                                       _%$%hd1484715006%_
                                       _%$%tl1484815009%_))
                                  (_%__match2242322424%_
                                   _%$%e1484014982%_
                                   _%$%hd1484114986%_
                                   _%$%tl1484214989%_
                                   _%$%e1484314992%_
                                   _%$%hd1484414996%_
                                   _%$%tl1484514999%_
                                   _%$%e1484615002%_
                                   _%$%hd1484715006%_
                                   _%$%tl1484815009%_))))
                          (let () (declare (not safe)) (_%$%g1482514878%_)))))
                   (_%__match2237522376%_
                    (lambda (_%$%e1482915048%_
                             _%$%hd1483015052%_
                             _%$%tl1483115055%_
                             _%$%e1483215058%_
                             _%$%hd1483315062%_
                             _%$%tl1483415065%_
                             _%$%e1483515068%_
                             _%$%hd1483615072%_
                             _%$%tl1483715075%_)
                      (let ((_%$%g1482715078%_ _%$%hd1483615072%_)
                            (_%$%g1482815080%_ _%$%hd1483315062%_))
                        (if (gx#identifier? _%$%g1482815080%_)
                            (_%__kont2234722348%_
                             _%$%g1482715078%_
                             _%$%g1482815080%_)
                            (_%__match2238722388%_
                             _%$%e1482915048%_
                             _%$%hd1483015052%_
                             _%$%tl1483115055%_
                             _%$%e1483215058%_
                             _%$%hd1483315062%_
                             _%$%tl1483415065%_))))))
              (if (gx#stx-pair? _%__stx2234422346%_)
                  (let ((_%$%e1482915048%_ (gx#syntax-e _%__stx2234422346%_)))
                    (let ((_%$%tl1483115055%_ (##cdr _%$%e1482915048%_))
                          (_%$%hd1483015052%_ (##car _%$%e1482915048%_)))
                      (if (gx#stx-pair? _%$%tl1483115055%_)
                          (let ((_%$%e1483215058%_
                                 (gx#syntax-e _%$%tl1483115055%_)))
                            (let ((_%$%tl1483415065%_
                                   (##cdr _%$%e1483215058%_))
                                  (_%$%hd1483315062%_
                                   (##car _%$%e1483215058%_)))
                              (if (gx#stx-pair? _%$%tl1483415065%_)
                                  (let ((_%$%e1483515068%_
                                         (gx#syntax-e _%$%tl1483415065%_)))
                                    (let ((_%$%tl1483715075%_
                                           (##cdr _%$%e1483515068%_))
                                          (_%$%hd1483615072%_
                                           (##car _%$%e1483515068%_)))
                                      (if (gx#stx-null? _%$%tl1483715075%_)
                                          (_%__match2237522376%_
                                           _%$%e1482915048%_
                                           _%$%hd1483015052%_
                                           _%$%tl1483115055%_
                                           _%$%e1483215058%_
                                           _%$%hd1483315062%_
                                           _%$%tl1483415065%_
                                           _%$%e1483515068%_
                                           _%$%hd1483615072%_
                                           _%$%tl1483715075%_)
                                          (_%__match2238722388%_
                                           _%$%e1482915048%_
                                           _%$%hd1483015052%_
                                           _%$%tl1483115055%_
                                           _%$%e1483215058%_
                                           _%$%hd1483315062%_
                                           _%$%tl1483415065%_))))
                                  (_%__match2238722388%_
                                   _%$%e1482915048%_
                                   _%$%hd1483015052%_
                                   _%$%tl1483115055%_
                                   _%$%e1483215058%_
                                   _%$%hd1483315062%_
                                   _%$%tl1483415065%_))))
                          (let () (declare (not safe)) (_%$%g1482514878%_)))))
                  (let () (declare (not safe)) (_%$%g1482514878%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet|
      (lambda (_%$stx15100%_)
        (let* ((_%$%g1510415115%_
                (lambda (_%$%g1510515111%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1510515111%_)))
               (_%$%g1510315144%_
                (lambda (_%$%g1510515119%_)
                  (if (gx#stx-pair? _%$%g1510515119%_)
                      (let ((_%$%e1510715122%_
                             (gx#syntax-e _%$%g1510515119%_)))
                        (let ((_%$%hd1510815126%_ (##car _%$%e1510715122%_))
                              (_%$%tl1510915129%_ (##cdr _%$%e1510715122%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let)
                                      _%$%tl1510915129%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1510415115%_ _%$%g1510515119%_))))))
          (declare (not safe))
          (_%$%g1510315144%_ _%$stx15100%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet|
      (lambda (_%stx15148%_)
        (letrec ((_%let-bind?15151%_
                  (lambda (_%x15972%_)
                    (let* ((_%__stx2243422436%_ _%x15972%_)
                           (_%$%g1597715996%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2243422436%_))))
                      (let ((_%__kont2243722438%_
                             (lambda (_%$%g1597916064%_ _%$%g1598016066%_)
                               (let ()
                                 (declare (not safe))
                                 (_%let-head?15154%_ _%$%g1598016066%_))))
                            (_%__kont2243922440%_
                             (lambda (_%$%g1598716024%_) '#t))
                            (_%__kont2244122442%_ (lambda () '#f)))
                        (let ((_%__match2246322464%_
                               (lambda (_%$%e1598816014%_
                                        _%$%hd1598916018%_
                                        _%$%tl1599016021%_)
                                 (if (gx#stx-null? _%$%tl1599016021%_)
                                     (_%__kont2243922440%_ _%$%hd1598916018%_)
                                     (_%__kont2244122442%_)))))
                          (if (gx#stx-pair? _%__stx2243422436%_)
                              (let ((_%$%e1598116044%_
                                     (gx#syntax-e _%__stx2243422436%_)))
                                (let ((_%$%tl1598316051%_
                                       (##cdr _%$%e1598116044%_))
                                      (_%$%hd1598216048%_
                                       (##car _%$%e1598116044%_)))
                                  (if (gx#stx-pair? _%$%tl1598316051%_)
                                      (let ((_%$%e1598416054%_
                                             (gx#syntax-e _%$%tl1598316051%_)))
                                        (let ((_%$%tl1598616061%_
                                               (##cdr _%$%e1598416054%_))
                                              (_%$%hd1598516058%_
                                               (##car _%$%e1598416054%_)))
                                          (if (gx#stx-null? _%$%tl1598616061%_)
                                              (_%__kont2243722438%_
                                               _%$%hd1598516058%_
                                               _%$%hd1598216048%_)
                                              (_%__kont2244122442%_))))
                                      (_%__match2246322464%_
                                       _%$%e1598116044%_
                                       _%$%hd1598216048%_
                                       _%$%tl1598316051%_))))
                              (_%__kont2244122442%_)))))))
                 (_%let-bind15153%_
                  (lambda (_%x15874%_)
                    (let* ((_%__stx2246822470%_ _%x15874%_)
                           (_%$%g1587815897%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2246822470%_))))
                      (let ((_%__kont2247122472%_
                             (lambda (_%$%g1588015953%_ _%$%g1588115955%_)
                               _%x15874%_))
                            (_%__kont2247322474%_
                             (lambda (_%$%g1588815914%_)
                               (cons (gx#datum->syntax '#f '_)
                                     (cons _%$%g1588815914%_ '())))))
                        (let ((_%__match2249522496%_
                               (lambda (_%$%e1588915904%_
                                        _%$%hd1589015908%_
                                        _%$%tl1589115911%_)
                                 (if (gx#stx-null? _%$%tl1589115911%_)
                                     (_%__kont2247322474%_ _%$%hd1589015908%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1587815897%_))))))
                          (if (gx#stx-pair? _%__stx2246822470%_)
                              (let ((_%$%e1588215933%_
                                     (gx#syntax-e _%__stx2246822470%_)))
                                (let ((_%$%tl1588415940%_
                                       (##cdr _%$%e1588215933%_))
                                      (_%$%hd1588315937%_
                                       (##car _%$%e1588215933%_)))
                                  (if (gx#stx-pair? _%$%tl1588415940%_)
                                      (let ((_%$%e1588515943%_
                                             (gx#syntax-e _%$%tl1588415940%_)))
                                        (let ((_%$%tl1588715950%_
                                               (##cdr _%$%e1588515943%_))
                                              (_%$%hd1588615947%_
                                               (##car _%$%e1588515943%_)))
                                          (if (gx#stx-null? _%$%tl1588715950%_)
                                              (_%__kont2247122472%_
                                               _%$%hd1588615947%_
                                               _%$%hd1588315937%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1587815897%_)))))
                                      (_%__match2249522496%_
                                       _%$%e1588215933%_
                                       _%$%hd1588315937%_
                                       _%$%tl1588415940%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1587815897%_))))))))
                 (_%let-head?15154%_
                  (lambda (_%x15814%_)
                    (let* ((_%__stx2250022502%_ _%x15814%_)
                           (_%$%g1581815829%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2250022502%_))))
                      (let ((_%__kont2250322504%_
                             (lambda (_%$%g1582015857%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g1582015857%_)))
                            (_%__kont2250522506%_
                             (lambda () (gx#identifier? _%x15814%_))))
                        (if (gx#stx-pair? _%__stx2250022502%_)
                            (let ((_%$%e1582115847%_
                                   (gx#syntax-e _%__stx2250022502%_)))
                              (let ((_%$%tl1582315854%_
                                     (##cdr _%$%e1582115847%_))
                                    (_%$%hd1582215851%_
                                     (##car _%$%e1582115847%_)))
                                (if (gx#identifier? _%$%hd1582215851%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/sugar~Sugar-2[1]#_g24024_|
                                         _%$%hd1582215851%_)
                                        (_%__kont2250322504%_
                                         _%$%tl1582315854%_)
                                        (_%__kont2250522506%_))
                                    (_%__kont2250522506%_))))
                            (_%__kont2250522506%_)))))))
          (let* ((_%__stx2252022522%_ _%stx15148%_)
                 (_%$%g1515815242%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2252022522%_))))
            (let ((_%__kont2252322524%_
                   (lambda (_%$%g1516015783%_
                            _%$%g1516115785%_
                            _%$%g1516215786%_
                            _%$%g1516315787%_
                            _%$%g1516415788%_)
                     (cons _%$%g1516415788%_
                           (cons _%$%g1516315787%_
                                 (cons (cons (cons _%$%g1516215786%_
                                                   (cons _%$%g1516115785%_
                                                         '()))
                                             '())
                                       _%$%g1516015783%_)))))
                  (_%__kont2252522526%_
                   (lambda (_%$%g1518015691%_
                            _%$%g1518115693%_
                            _%$%g1518215694%_)
                     (cons (gx#datum->syntax '#f 'and)
                           (cons _%$%g1518115693%_
                                 (cons (cons (gx#datum->syntax '#f 'let)
                                             (cons '()
                                                   (foldr (lambda (_%$%g1571715720%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g1571815723%_)
                    (cons _%$%g1571715720%_ _%$%g1571815723%_))
                  '()
                  _%$%g1518015691%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))))
                  (_%__kont2252922530%_
                   (lambda (_%$%g1520715335%_
                            _%$%g1520815337%_
                            _%$%g1520915338%_)
                     (let* ((_%$%g1537215398%_
                             (lambda (_%$%g1537315394%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1537315394%_)))
                            (_%$%g1537115594%_
                             (lambda (_%$%g1537315402%_)
                               (if (gx#stx-pair/null? _%$%g1537315402%_)
                                   (let ((_g24025_
                                          (gx#syntax-split-splice
                                           _%$%g1537315402%_
                                           '0)))
                                     (begin
                                       (let ((_g24026_
                                              (if (##values? _g24025_)
                                                  (##values-length _g24025_)
                                                  1)))
                                         (if (not (##fx= _g24026_ 2))
                                             (error "Context expects 2 values"
                                                    _g24026_)))
                                       (let ((_%$%target1537615405%_
                                              (##values-ref _g24025_ 0))
                                             (_%$%tl1537815408%_
                                              (##values-ref _g24025_ 1)))
                                         (if (gx#stx-null? _%$%tl1537815408%_)
                                             (letrec ((_%$%loop1537915411%_
                                                       (lambda (_%$%hd1537715415%_
                                                                _%$%e1538315418%_
                                                                _%$%hd1538415419%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1537715415%_)
                                                             (let ((_%$%e1538015421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1537715415%_)))
                       (let ((_%$%lp-hd1538115425%_ (##car _%$%e1538015421%_))
                             (_%$%lp-tl1538215428%_ (##cdr _%$%e1538015421%_)))
                         (if (gx#stx-pair? _%$%lp-hd1538115425%_)
                             (let ((_%$%e1538715431%_
                                    (gx#syntax-e _%$%lp-hd1538115425%_)))
                               (let ((_%$%hd1538815435%_
                                      (##car _%$%e1538715431%_))
                                     (_%$%tl1538915438%_
                                      (##cdr _%$%e1538715431%_)))
                                 (if (gx#stx-pair? _%$%tl1538915438%_)
                                     (let ((_%$%e1539015441%_
                                            (gx#syntax-e _%$%tl1538915438%_)))
                                       (let ((_%$%hd1539115445%_
                                              (##car _%$%e1539015441%_))
                                             (_%$%tl1539215448%_
                                              (##cdr _%$%e1539015441%_)))
                                         (if (gx#stx-null? _%$%tl1539215448%_)
                                             (let ((__tmp24028
                                                    (cons _%$%hd1539115445%_
                                                          _%$%e1538315418%_))
                                                   (__tmp24027
                                                    (cons _%$%hd1538815435%_
                                                          _%$%hd1538415419%_)))
                                               (declare (not safe))
                                               (_%$%loop1537915411%_
                                                _%$%lp-tl1538215428%_
                                                __tmp24028
                                                __tmp24027))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1537215398%_
                                                _%$%g1537315402%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1537215398%_
                                        _%$%g1537315402%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1537215398%_ _%$%g1537315402%_)))))
                     (let ((_%$%e1538515451%_ (reverse _%$%e1538315418%_))
                           (_%$%hd1538615453%_ (reverse _%$%hd1538415419%_)))
                       (let* ((_%$%g1547315490%_
                               (lambda (_%$%g1547415486%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g1547415486%_)))
                              (_%$%g1547215582%_
                               (lambda (_%$%g1547415494%_)
                                 (if (gx#stx-pair/null? _%$%g1547415494%_)
                                     (let ((_g24029_
                                            (gx#syntax-split-splice
                                             _%$%g1547415494%_
                                             '0)))
                                       (begin
                                         (let ((_g24030_
                                                (if (##values? _g24029_)
                                                    (##values-length _g24029_)
                                                    1)))
                                           (if (not (##fx= _g24030_ 2))
                                               (error "Context expects 2 values"
                                                      _g24030_)))
                                         (let ((_%$%target1547615497%_
                                                (##values-ref _g24029_ 0))
                                               (_%$%tl1547815500%_
                                                (##values-ref _g24029_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl1547815500%_)
                                               (letrec ((_%$%loop1547915503%_
                                                         (lambda (_%$%hd1547715507%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%$e1548315510%_)
                   (if (gx#stx-pair? _%$%hd1547715507%_)
                       (let ((_%$%e1548015512%_
                              (gx#syntax-e _%$%hd1547715507%_)))
                         (let ((_%$%lp-hd1548115516%_
                                (##car _%$%e1548015512%_))
                               (_%$%lp-tl1548215519%_
                                (##cdr _%$%e1548015512%_)))
                           (let ((__tmp24031
                                  (cons _%$%lp-hd1548115516%_
                                        _%$%$e1548315510%_)))
                             (declare (not safe))
                             (_%$%loop1547915503%_
                              _%$%lp-tl1548215519%_
                              __tmp24031))))
                       (let ((_%$%$e1548415522%_ (reverse _%$%$e1548315510%_)))
                         (cons _%$%g1520915338%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%e1538515451%_
                                        _%$%$e1548415522%_)
                                       (foldr (lambda (_%$%g1554315554%_
                                                       _%$%g1554415557%_
                                                       _%$%g1554515559%_)
                                                (cons (cons _%$%g1554415557%_
                                                            (cons _%$%g1554315554%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g1554515559%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%e1538515451%_
                                              _%$%$e1548415522%_))
                                     (cons (cons (gx#datum->syntax '#f 'and)
                                                 (foldr (lambda (_%$%g1554615562%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1554715565%_)
                  (cons _%$%g1554615562%_ _%$%g1554715565%_))
                (cons (cons _%$%g1520915338%_
                            (cons (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%$e1548415522%_
                                     _%$%hd1538615453%_)
                                    (foldr (lambda (_%$%g1554815568%_
                                                    _%$%g1554915571%_
                                                    _%$%g1555015573%_)
                                             (cons (cons _%$%g1554915571%_
                                                         (cons _%$%g1554815568%_
                                                               '()))
                                                   _%$%g1555015573%_))
                                           '()
                                           _%$%$e1548415522%_
                                           _%$%hd1538615453%_))
                                  (foldr (lambda (_%$%g1555115576%_
                                                  _%$%g1555215579%_)
                                           (cons _%$%g1555115576%_
                                                 _%$%g1555215579%_))
                                         '()
                                         _%$%g1520715335%_)))
                      '())
                _%$%$e1548415522%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1547915503%_
                                                    _%$%target1547615497%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1547315490%_
                                                  _%$%g1547415494%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1547315490%_
                                        _%$%g1547415494%_)))))
                              (__tmp24032
                               (gx#gentemps
                                (foldr (lambda (_%$%g1558515588%_
                                                _%$%g1558615591%_)
                                         (cons _%$%g1558515588%_
                                               _%$%g1558615591%_))
                                       '()
                                       _%$%hd1538615453%_))))
                         (declare (not safe))
                         (_%$%g1547215582%_ __tmp24032)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1537915411%_
                                                  _%$%target1537615405%_
                                                  '()
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1537215398%_
                                                _%$%g1537315402%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g1537215398%_ _%$%g1537315402%_)))))
                            (__tmp24033
                             (gx#stx-map
                              _%let-bind15153%_
                              (foldr (lambda (_%$%g1559715600%_
                                              _%$%g1559815603%_)
                                       (cons _%$%g1559715600%_
                                             _%$%g1559815603%_))
                                     '()
                                     _%$%g1520815337%_))))
                       (declare (not safe))
                       (_%$%g1537115594%_ __tmp24033)))))
              (let* ((_%__match2263522636%_
                      (lambda (_%$%e1521015249%_
                               _%$%hd1521115253%_
                               _%$%tl1521215256%_
                               _%$%e1521315259%_
                               _%$%hd1521415263%_
                               _%$%tl1521515266%_
                               _%$%e1521615269%_
                               _%$%hd1521715273%_
                               _%$%tl1521815276%_
                               _%__splice2253122532%_
                               _%$%target1521915279%_
                               _%$%tl1522115282%_)
                        (letrec ((_%$%loop1522215285%_
                                  (lambda (_%$%hd1522015289%_
                                           _%$%clause1522615292%_)
                                    (if (gx#stx-pair? _%$%hd1522015289%_)
                                        (let ((_%$%e1522315294%_
                                               (gx#syntax-e
                                                _%$%hd1522015289%_)))
                                          (let ((_%$%lp-tl1522515301%_
                                                 (##cdr _%$%e1522315294%_))
                                                (_%$%lp-hd1522415298%_
                                                 (##car _%$%e1522315294%_)))
                                            (let ((__tmp24034
                                                   (cons _%$%lp-hd1522415298%_
                                                         _%$%clause1522615292%_)))
                                              (declare (not safe))
                                              (_%$%loop1522215285%_
                                               _%$%lp-tl1522515301%_
                                               __tmp24034))))
                                        (let ((_%$%clause1522715304%_
                                               (reverse _%$%clause1522615292%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl1521815276%_)
                                              (let ((_%__splice2253322534%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl1521815276%_
                                                      '0)))
                                                (let ((_%$%tl1523015310%_
                                                       (##vector-ref
                                                        _%__splice2253322534%_
                                                        '1))
                                                      (_%$%target1522815307%_
                                                       (##vector-ref
                                                        _%__splice2253322534%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1523015310%_)
                                                      (letrec ((_%$%loop1523115313%_
                                                                (lambda (_%$%hd1522915317%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%body1523515320%_)
                          (if (gx#stx-pair? _%$%hd1522915317%_)
                              (let ((_%$%e1523215322%_
                                     (gx#syntax-e _%$%hd1522915317%_)))
                                (let ((_%$%lp-tl1523415329%_
                                       (##cdr _%$%e1523215322%_))
                                      (_%$%lp-hd1523315326%_
                                       (##car _%$%e1523215322%_)))
                                  (let ((__tmp24035
                                         (cons _%$%lp-hd1523315326%_
                                               _%$%body1523515320%_)))
                                    (declare (not safe))
                                    (_%$%loop1523115313%_
                                     _%$%lp-tl1523415329%_
                                     __tmp24035))))
                              (let ((_%$%body1523615332%_
                                     (reverse _%$%body1523515320%_)))
                                (let ((_%$%g1520715335%_ _%$%body1523615332%_)
                                      (_%$%g1520815337%_
                                       _%$%clause1522715304%_)
                                      (_%$%g1520915338%_ _%$%hd1521415263%_))
                                  (if (gx#stx-andmap
                                       _%let-bind?15151%_
                                       (foldr (lambda (_%$%g1536315366%_
                                                       _%$%g1536415369%_)
                                                (cons _%$%g1536315366%_
                                                      _%$%g1536415369%_))
                                              '()
                                              _%$%g1520815337%_))
                                      (_%__kont2252922530%_
                                       _%$%g1520715335%_
                                       _%$%g1520815337%_
                                       _%$%g1520915338%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1515815242%_)))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop1523115313%_ _%$%target1522815307%_ '())))
              (let () (declare (not safe)) (_%$%g1515815242%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1515815242%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1522215285%_
                             _%$%target1521915279%_
                             '())))))
                     (_%__match2262722628%_
                      (lambda (_%$%e1521015249%_
                               _%$%hd1521115253%_
                               _%$%tl1521215256%_
                               _%$%e1521315259%_
                               _%$%hd1521415263%_
                               _%$%tl1521515266%_
                               _%$%e1521615269%_
                               _%$%hd1521715273%_
                               _%$%tl1521815276%_)
                        (if (gx#stx-pair/null? _%$%hd1521715273%_)
                            (let ((_%__splice2253122532%_
                                   (gx#syntax-split-splice->vector
                                    _%$%hd1521715273%_
                                    '0)))
                              (let ((_%$%tl1522115282%_
                                     (##vector-ref _%__splice2253122532%_ '1))
                                    (_%$%target1521915279%_
                                     (##vector-ref _%__splice2253122532%_ '0)))
                                (if (gx#stx-null? _%$%tl1522115282%_)
                                    (_%__match2263522636%_
                                     _%$%e1521015249%_
                                     _%$%hd1521115253%_
                                     _%$%tl1521215256%_
                                     _%$%e1521315259%_
                                     _%$%hd1521415263%_
                                     _%$%tl1521515266%_
                                     _%$%e1521615269%_
                                     _%$%hd1521715273%_
                                     _%$%tl1521815276%_
                                     _%__splice2253122532%_
                                     _%$%target1521915279%_
                                     _%$%tl1522115282%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1515815242%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1515815242%_)))))
                     (_%__match2260922610%_
                      (lambda (_%$%e1518315613%_
                               _%$%hd1518415617%_
                               _%$%tl1518515620%_
                               _%$%e1518615623%_
                               _%$%hd1518715627%_
                               _%$%tl1518815630%_
                               _%$%e1518915633%_
                               _%$%hd1519015637%_
                               _%$%tl1519115640%_
                               _%$%e1519215643%_
                               _%$%hd1519315647%_
                               _%$%tl1519415650%_
                               _%$%e1519515653%_
                               _%$%hd1519615657%_
                               _%$%tl1519715660%_
                               _%__splice2252722528%_
                               _%$%target1519815663%_
                               _%$%tl1520015666%_)
                        (letrec ((_%$%loop1520115669%_
                                  (lambda (_%$%hd1519915673%_
                                           _%$%body1520515676%_)
                                    (if (gx#stx-pair? _%$%hd1519915673%_)
                                        (let ((_%$%e1520215678%_
                                               (gx#syntax-e
                                                _%$%hd1519915673%_)))
                                          (let ((_%$%lp-tl1520415685%_
                                                 (##cdr _%$%e1520215678%_))
                                                (_%$%lp-hd1520315682%_
                                                 (##car _%$%e1520215678%_)))
                                            (let ((__tmp24036
                                                   (cons _%$%lp-hd1520315682%_
                                                         _%$%body1520515676%_)))
                                              (declare (not safe))
                                              (_%$%loop1520115669%_
                                               _%$%lp-tl1520415685%_
                                               __tmp24036))))
                                        (let ((_%$%body1520615688%_
                                               (reverse _%$%body1520515676%_)))
                                          (_%__kont2252522526%_
                                           _%$%body1520615688%_
                                           _%$%hd1519615657%_
                                           _%$%hd1518715627%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1520115669%_
                             _%$%target1519815663%_
                             '())))))
                     (_%__match2259122592%_
                      (lambda (_%$%e1518315613%_
                               _%$%hd1518415617%_
                               _%$%tl1518515620%_
                               _%$%e1518615623%_
                               _%$%hd1518715627%_
                               _%$%tl1518815630%_
                               _%$%e1518915633%_
                               _%$%hd1519015637%_
                               _%$%tl1519115640%_
                               _%$%e1519215643%_
                               _%$%hd1519315647%_
                               _%$%tl1519415650%_)
                        (if (gx#stx-pair? _%$%hd1519315647%_)
                            (let ((_%$%e1519515653%_
                                   (gx#syntax-e _%$%hd1519315647%_)))
                              (let ((_%$%tl1519715660%_
                                     (##cdr _%$%e1519515653%_))
                                    (_%$%hd1519615657%_
                                     (##car _%$%e1519515653%_)))
                                (if (gx#stx-null? _%$%tl1519715660%_)
                                    (if (gx#stx-null? _%$%tl1519415650%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl1519115640%_)
                                            (let ((_%__splice2252722528%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl1519115640%_
                                                    '0)))
                                              (let ((_%$%tl1520015666%_
                                                     (##vector-ref
                                                      _%__splice2252722528%_
                                                      '1))
                                                    (_%$%target1519815663%_
                                                     (##vector-ref
                                                      _%__splice2252722528%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl1520015666%_)
                                                    (_%__match2260922610%_
                                                     _%$%e1518315613%_
                                                     _%$%hd1518415617%_
                                                     _%$%tl1518515620%_
                                                     _%$%e1518615623%_
                                                     _%$%hd1518715627%_
                                                     _%$%tl1518815630%_
                                                     _%$%e1518915633%_
                                                     _%$%hd1519015637%_
                                                     _%$%tl1519115640%_
                                                     _%$%e1519215643%_
                                                     _%$%hd1519315647%_
                                                     _%$%tl1519415650%_
                                                     _%$%e1519515653%_
                                                     _%$%hd1519615657%_
                                                     _%$%tl1519715660%_
                                                     _%__splice2252722528%_
                                                     _%$%target1519815663%_
                                                     _%$%tl1520015666%_)
                                                    (_%__match2262722628%_
                                                     _%$%e1518315613%_
                                                     _%$%hd1518415617%_
                                                     _%$%tl1518515620%_
                                                     _%$%e1518615623%_
                                                     _%$%hd1518715627%_
                                                     _%$%tl1518815630%_
                                                     _%$%e1518915633%_
                                                     _%$%hd1519015637%_
                                                     _%$%tl1519115640%_))))
                                            (_%__match2262722628%_
                                             _%$%e1518315613%_
                                             _%$%hd1518415617%_
                                             _%$%tl1518515620%_
                                             _%$%e1518615623%_
                                             _%$%hd1518715627%_
                                             _%$%tl1518815630%_
                                             _%$%e1518915633%_
                                             _%$%hd1519015637%_
                                             _%$%tl1519115640%_))
                                        (_%__match2262722628%_
                                         _%$%e1518315613%_
                                         _%$%hd1518415617%_
                                         _%$%tl1518515620%_
                                         _%$%e1518615623%_
                                         _%$%hd1518715627%_
                                         _%$%tl1518815630%_
                                         _%$%e1518915633%_
                                         _%$%hd1519015637%_
                                         _%$%tl1519115640%_))
                                    (_%__match2262722628%_
                                     _%$%e1518315613%_
                                     _%$%hd1518415617%_
                                     _%$%tl1518515620%_
                                     _%$%e1518615623%_
                                     _%$%hd1518715627%_
                                     _%$%tl1518815630%_
                                     _%$%e1518915633%_
                                     _%$%hd1519015637%_
                                     _%$%tl1519115640%_))))
                            (_%__match2262722628%_
                             _%$%e1518315613%_
                             _%$%hd1518415617%_
                             _%$%tl1518515620%_
                             _%$%e1518615623%_
                             _%$%hd1518715627%_
                             _%$%tl1518815630%_
                             _%$%e1518915633%_
                             _%$%hd1519015637%_
                             _%$%tl1519115640%_))))
                     (_%__match2256722568%_
                      (lambda (_%$%e1516515733%_
                               _%$%hd1516615737%_
                               _%$%tl1516715740%_
                               _%$%e1516815743%_
                               _%$%hd1516915747%_
                               _%$%tl1517015750%_
                               _%$%e1517115753%_
                               _%$%hd1517215757%_
                               _%$%tl1517315760%_
                               _%$%e1517415763%_
                               _%$%hd1517515767%_
                               _%$%tl1517615770%_
                               _%$%e1517715773%_
                               _%$%hd1517815777%_
                               _%$%tl1517915780%_)
                        (let ((_%$%g1516015783%_ _%$%tl1517315760%_)
                              (_%$%g1516115785%_ _%$%hd1517815777%_)
                              (_%$%g1516215786%_ _%$%hd1517515767%_)
                              (_%$%g1516315787%_ _%$%hd1516915747%_)
                              (_%$%g1516415788%_ _%$%hd1516615737%_))
                          (if (let ()
                                (declare (not safe))
                                (_%let-head?15154%_ _%$%g1516215786%_))
                              (_%__kont2252322524%_
                               _%$%g1516015783%_
                               _%$%g1516115785%_
                               _%$%g1516215786%_
                               _%$%g1516315787%_
                               _%$%g1516415788%_)
                              (_%__match2259122592%_
                               _%$%e1516515733%_
                               _%$%hd1516615737%_
                               _%$%tl1516715740%_
                               _%$%e1516815743%_
                               _%$%hd1516915747%_
                               _%$%tl1517015750%_
                               _%$%e1517115753%_
                               _%$%hd1517215757%_
                               _%$%tl1517315760%_
                               _%$%e1517415763%_
                               _%$%hd1517515767%_
                               _%$%tl1517615770%_))))))
                (if (gx#stx-pair? _%__stx2252022522%_)
                    (let ((_%$%e1516515733%_
                           (gx#syntax-e _%__stx2252022522%_)))
                      (let ((_%$%tl1516715740%_ (##cdr _%$%e1516515733%_))
                            (_%$%hd1516615737%_ (##car _%$%e1516515733%_)))
                        (if (gx#stx-pair? _%$%tl1516715740%_)
                            (let ((_%$%e1516815743%_
                                   (gx#syntax-e _%$%tl1516715740%_)))
                              (let ((_%$%tl1517015750%_
                                     (##cdr _%$%e1516815743%_))
                                    (_%$%hd1516915747%_
                                     (##car _%$%e1516815743%_)))
                                (if (gx#stx-pair? _%$%tl1517015750%_)
                                    (let ((_%$%e1517115753%_
                                           (gx#syntax-e _%$%tl1517015750%_)))
                                      (let ((_%$%tl1517315760%_
                                             (##cdr _%$%e1517115753%_))
                                            (_%$%hd1517215757%_
                                             (##car _%$%e1517115753%_)))
                                        (if (gx#stx-pair? _%$%hd1517215757%_)
                                            (let ((_%$%e1517415763%_
                                                   (gx#syntax-e
                                                    _%$%hd1517215757%_)))
                                              (let ((_%$%tl1517615770%_
                                                     (##cdr _%$%e1517415763%_))
                                                    (_%$%hd1517515767%_
                                                     (##car _%$%e1517415763%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1517615770%_)
                                                    (let ((_%$%e1517715773%_
                                                           (gx#syntax-e
                                                            _%$%tl1517615770%_)))
                                                      (let ((_%$%tl1517915780%_
                                                             (##cdr _%$%e1517715773%_))
                                                            (_%$%hd1517815777%_
                                                             (##car _%$%e1517715773%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1517915780%_)
                                                            (_%__match2256722568%_
                                                             _%$%e1516515733%_
                                                             _%$%hd1516615737%_
                                                             _%$%tl1516715740%_
                                                             _%$%e1516815743%_
                                                             _%$%hd1516915747%_
                                                             _%$%tl1517015750%_
                                                             _%$%e1517115753%_
                                                             _%$%hd1517215757%_
                                                             _%$%tl1517315760%_
                                                             _%$%e1517415763%_
                                                             _%$%hd1517515767%_
                                                             _%$%tl1517615770%_
                                                             _%$%e1517715773%_
                                                             _%$%hd1517815777%_
                                                             _%$%tl1517915780%_)
                                                            (_%__match2259122592%_
                                                             _%$%e1516515733%_
                                                             _%$%hd1516615737%_
                                                             _%$%tl1516715740%_
                                                             _%$%e1516815743%_
                                                             _%$%hd1516915747%_
                                                             _%$%tl1517015750%_
                                                             _%$%e1517115753%_
                                                             _%$%hd1517215757%_
                                                             _%$%tl1517315760%_
                                                             _%$%e1517415763%_
                                                             _%$%hd1517515767%_
                                                             _%$%tl1517615770%_))))
                                                    (_%__match2259122592%_
                                                     _%$%e1516515733%_
                                                     _%$%hd1516615737%_
                                                     _%$%tl1516715740%_
                                                     _%$%e1516815743%_
                                                     _%$%hd1516915747%_
                                                     _%$%tl1517015750%_
                                                     _%$%e1517115753%_
                                                     _%$%hd1517215757%_
                                                     _%$%tl1517315760%_
                                                     _%$%e1517415763%_
                                                     _%$%hd1517515767%_
                                                     _%$%tl1517615770%_))))
                                            (_%__match2262722628%_
                                             _%$%e1516515733%_
                                             _%$%hd1516615737%_
                                             _%$%tl1516715740%_
                                             _%$%e1516815743%_
                                             _%$%hd1516915747%_
                                             _%$%tl1517015750%_
                                             _%$%e1517115753%_
                                             _%$%hd1517215757%_
                                             _%$%tl1517315760%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1515815242%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1515815242%_)))))
                    (let () (declare (not safe)) (_%$%g1515815242%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet*|
      (lambda (_%$stx16088%_)
        (let* ((_%$%g1609216103%_
                (lambda (_%$%g1609316099%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1609316099%_)))
               (_%$%g1609116132%_
                (lambda (_%$%g1609316107%_)
                  (if (gx#stx-pair? _%$%g1609316107%_)
                      (let ((_%$%e1609516110%_
                             (gx#syntax-e _%$%g1609316107%_)))
                        (let ((_%$%hd1609616114%_ (##car _%$%e1609516110%_))
                              (_%$%tl1609716117%_ (##cdr _%$%e1609516110%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet)
                                      _%$%tl1609716117%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1609216103%_ _%$%g1609316107%_))))))
          (declare (not safe))
          (_%$%g1609116132%_ _%$stx16088%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet*|
      (lambda (_%$stx16136%_)
        (let* ((_%__stx2263822640%_ _%$stx16136%_)
               (_%$%g1614216205%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2263822640%_))))
          (let ((_%__kont2264122642%_ (lambda (_%$%g1614416449%_) '#t))
                (_%__kont2264322644%_
                 (lambda (_%$%g1615416383%_ _%$%g1615516385%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g1640316406%_
                                               _%$%g1640416409%_)
                                        (cons _%$%g1640316406%_
                                              _%$%g1640416409%_))
                                      '()
                                      _%$%g1615416383%_)))))
                (_%__kont2264722648%_
                 (lambda (_%$%g1617416280%_
                          _%$%g1617516282%_
                          _%$%g1617616283%_
                          _%$%g1617716284%_
                          _%$%g1617816285%_)
                   (cons _%$%g1617716284%_
                         (cons (cons _%$%g1617616283%_ '())
                               (cons (cons _%$%g1617816285%_
                                           (cons _%$%g1617716284%_
                                                 (cons _%$%g1617516282%_
                                                       (foldr (lambda (_%$%g1630916312%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1631016315%_)
                        (cons _%$%g1630916312%_ _%$%g1631016315%_))
                      '()
                      _%$%g1617416280%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match2273322734%_
                    (lambda (_%$%e1617916212%_
                             _%$%hd1618016216%_
                             _%$%tl1618116219%_
                             _%$%e1618216222%_
                             _%$%hd1618316226%_
                             _%$%tl1618416229%_
                             _%$%e1618516232%_
                             _%$%hd1618616236%_
                             _%$%tl1618716239%_
                             _%$%e1618816242%_
                             _%$%hd1618916246%_
                             _%$%tl1619016249%_
                             _%__splice2264922650%_
                             _%$%target1619116252%_
                             _%$%tl1619316255%_)
                      (letrec ((_%$%loop1619416258%_
                                (lambda (_%$%hd1619216262%_
                                         _%$%body1619816265%_)
                                  (if (gx#stx-pair? _%$%hd1619216262%_)
                                      (let ((_%$%e1619516267%_
                                             (gx#syntax-e _%$%hd1619216262%_)))
                                        (let ((_%$%lp-tl1619716274%_
                                               (##cdr _%$%e1619516267%_))
                                              (_%$%lp-hd1619616271%_
                                               (##car _%$%e1619516267%_)))
                                          (let ((__tmp24037
                                                 (cons _%$%lp-hd1619616271%_
                                                       _%$%body1619816265%_)))
                                            (declare (not safe))
                                            (_%$%loop1619416258%_
                                             _%$%lp-tl1619716274%_
                                             __tmp24037))))
                                      (let ((_%$%body1619916277%_
                                             (reverse _%$%body1619816265%_)))
                                        (_%__kont2264722648%_
                                         _%$%body1619916277%_
                                         _%$%tl1619016249%_
                                         _%$%hd1618916246%_
                                         _%$%hd1618316226%_
                                         _%$%hd1618016216%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1619416258%_ _%$%target1619116252%_ '())))))
                   (_%__match2271922720%_
                    (lambda (_%$%e1617916212%_
                             _%$%hd1618016216%_
                             _%$%tl1618116219%_
                             _%$%e1618216222%_
                             _%$%hd1618316226%_
                             _%$%tl1618416229%_
                             _%$%e1618516232%_
                             _%$%hd1618616236%_
                             _%$%tl1618716239%_)
                      (if (gx#stx-pair? _%$%hd1618616236%_)
                          (let ((_%$%e1618816242%_
                                 (gx#syntax-e _%$%hd1618616236%_)))
                            (let ((_%$%tl1619016249%_
                                   (##cdr _%$%e1618816242%_))
                                  (_%$%hd1618916246%_
                                   (##car _%$%e1618816242%_)))
                              (if (gx#stx-pair/null? _%$%tl1618716239%_)
                                  (let ((_%__splice2264922650%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1618716239%_
                                          '0)))
                                    (let ((_%$%tl1619316255%_
                                           (##vector-ref
                                            _%__splice2264922650%_
                                            '1))
                                          (_%$%target1619116252%_
                                           (##vector-ref
                                            _%__splice2264922650%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1619316255%_)
                                          (_%__match2273322734%_
                                           _%$%e1617916212%_
                                           _%$%hd1618016216%_
                                           _%$%tl1618116219%_
                                           _%$%e1618216222%_
                                           _%$%hd1618316226%_
                                           _%$%tl1618416229%_
                                           _%$%e1618516232%_
                                           _%$%hd1618616236%_
                                           _%$%tl1618716239%_
                                           _%$%e1618816242%_
                                           _%$%hd1618916246%_
                                           _%$%tl1619016249%_
                                           _%__splice2264922650%_
                                           _%$%target1619116252%_
                                           _%$%tl1619316255%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1614216205%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614216205%_)))))
                          (let () (declare (not safe)) (_%$%g1614216205%_)))))
                   (_%__match2270122702%_
                    (lambda (_%$%e1615616325%_
                             _%$%hd1615716329%_
                             _%$%tl1615816332%_
                             _%$%e1615916335%_
                             _%$%hd1616016339%_
                             _%$%tl1616116342%_
                             _%$%e1616216345%_
                             _%$%hd1616316349%_
                             _%$%tl1616416352%_
                             _%__splice2264522646%_
                             _%$%target1616516355%_
                             _%$%tl1616716358%_)
                      (letrec ((_%$%loop1616816361%_
                                (lambda (_%$%hd1616616365%_
                                         _%$%body1617216368%_)
                                  (if (gx#stx-pair? _%$%hd1616616365%_)
                                      (let ((_%$%e1616916370%_
                                             (gx#syntax-e _%$%hd1616616365%_)))
                                        (let ((_%$%lp-tl1617116377%_
                                               (##cdr _%$%e1616916370%_))
                                              (_%$%lp-hd1617016374%_
                                               (##car _%$%e1616916370%_)))
                                          (let ((__tmp24038
                                                 (cons _%$%lp-hd1617016374%_
                                                       _%$%body1617216368%_)))
                                            (declare (not safe))
                                            (_%$%loop1616816361%_
                                             _%$%lp-tl1617116377%_
                                             __tmp24038))))
                                      (let ((_%$%body1617316380%_
                                             (reverse _%$%body1617216368%_)))
                                        (_%__kont2264322644%_
                                         _%$%body1617316380%_
                                         _%$%hd1616016339%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1616816361%_ _%$%target1616516355%_ '())))))
                   (_%__match2269322694%_
                    (lambda (_%$%e1615616325%_
                             _%$%hd1615716329%_
                             _%$%tl1615816332%_
                             _%$%e1615916335%_
                             _%$%hd1616016339%_
                             _%$%tl1616116342%_
                             _%$%e1616216345%_
                             _%$%hd1616316349%_
                             _%$%tl1616416352%_)
                      (if (gx#stx-pair/null? _%$%tl1616416352%_)
                          (let ((_%__splice2264522646%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1616416352%_
                                  '0)))
                            (let ((_%$%tl1616716358%_
                                   (##vector-ref _%__splice2264522646%_ '1))
                                  (_%$%target1616516355%_
                                   (##vector-ref _%__splice2264522646%_ '0)))
                              (if (gx#stx-null? _%$%tl1616716358%_)
                                  (_%__match2270122702%_
                                   _%$%e1615616325%_
                                   _%$%hd1615716329%_
                                   _%$%tl1615816332%_
                                   _%$%e1615916335%_
                                   _%$%hd1616016339%_
                                   _%$%tl1616116342%_
                                   _%$%e1616216345%_
                                   _%$%hd1616316349%_
                                   _%$%tl1616416352%_
                                   _%__splice2264522646%_
                                   _%$%target1616516355%_
                                   _%$%tl1616716358%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614216205%_)))))
                          (let () (declare (not safe)) (_%$%g1614216205%_))))))
              (if (gx#stx-pair? _%__stx2263822640%_)
                  (let ((_%$%e1614516419%_ (gx#syntax-e _%__stx2263822640%_)))
                    (let ((_%$%tl1614716426%_ (##cdr _%$%e1614516419%_))
                          (_%$%hd1614616423%_ (##car _%$%e1614516419%_)))
                      (if (gx#stx-pair? _%$%tl1614716426%_)
                          (let ((_%$%e1614816429%_
                                 (gx#syntax-e _%$%tl1614716426%_)))
                            (let ((_%$%tl1615016436%_
                                   (##cdr _%$%e1614816429%_))
                                  (_%$%hd1614916433%_
                                   (##car _%$%e1614816429%_)))
                              (if (gx#stx-pair? _%$%tl1615016436%_)
                                  (let ((_%$%e1615116439%_
                                         (gx#syntax-e _%$%tl1615016436%_)))
                                    (let ((_%$%tl1615316446%_
                                           (##cdr _%$%e1615116439%_))
                                          (_%$%hd1615216443%_
                                           (##car _%$%e1615116439%_)))
                                      (if (gx#stx-null? _%$%hd1615216443%_)
                                          (if (gx#stx-null? _%$%tl1615316446%_)
                                              (_%__kont2264122642%_
                                               _%$%hd1614916433%_)
                                              (_%__match2269322694%_
                                               _%$%e1614516419%_
                                               _%$%hd1614616423%_
                                               _%$%tl1614716426%_
                                               _%$%e1614816429%_
                                               _%$%hd1614916433%_
                                               _%$%tl1615016436%_
                                               _%$%e1615116439%_
                                               _%$%hd1615216443%_
                                               _%$%tl1615316446%_))
                                          (_%__match2271922720%_
                                           _%$%e1614516419%_
                                           _%$%hd1614616423%_
                                           _%$%tl1614716426%_
                                           _%$%e1614816429%_
                                           _%$%hd1614916433%_
                                           _%$%tl1615016436%_
                                           _%$%e1615116439%_
                                           _%$%hd1615216443%_
                                           _%$%tl1615316446%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614216205%_)))))
                          (let () (declare (not safe)) (_%$%g1614216205%_)))))
                  (let () (declare (not safe)) (_%$%g1614216205%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@list|
      (lambda (_%$stx16470%_)
        (let* ((_%__stx2273622738%_ _%$stx16470%_)
               (_%$%g1648116559%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2273622738%_))))
          (let ((_%__kont2273922740%_
                 (lambda ()
                   (cons (gx#datum->syntax '#f 'quote) (cons '() '()))))
                (_%__kont2274122742%_
                 (lambda (_%$%g1648616890%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1648616890%_ '()))))
                (_%__kont2274322744%_
                 (lambda (_%$%g1649616838%_)
                   (cons (gx#datum->syntax '#f 'quasiquote)
                         (cons _%$%g1649616838%_ '()))))
                (_%__kont2274522746%_
                 (lambda (_%$%g1650616785%_) _%$%g1650616785%_))
                (_%__kont2274722748%_
                 (lambda (_%$%g1651716727%_ _%$%g1651816729%_)
                   _%$%g1651816729%_))
                (_%__kont2274922750%_
                 (lambda (_%$%g1652816669%_
                          _%$%g1652916671%_
                          _%$%g1653016672%_
                          _%$%g1653116673%_)
                   (cons (gx#datum->syntax '#f 'append)
                         (cons _%$%g1653016672%_
                               (cons (cons _%$%g1653116673%_ _%$%g1652816669%_)
                                     '())))))
                (_%__kont2275122752%_
                 (lambda (_%$%g1654116615%_
                          _%$%g1654216617%_
                          _%$%g1654316618%_)
                   (cons (gx#datum->syntax '#f 'cons)
                         (cons _%$%g1654216617%_
                               (cons (cons _%$%g1654316618%_ _%$%g1654116615%_)
                                     '())))))
                (_%__kont2275322754%_
                 (lambda (_%$%g1655016576%_) _%$%g1655016576%_)))
            (let* ((_%__match2287522876%_
                    (lambda (_%$%e1653216639%_
                             _%$%hd1653316643%_
                             _%$%tl1653416646%_
                             _%$%e1653516649%_
                             _%$%hd1653616653%_
                             _%$%tl1653716656%_
                             _%$%e1653816659%_
                             _%$%hd1653916663%_
                             _%$%tl1654016666%_)
                      (let ((_%$%g1652816669%_ _%$%tl1654016666%_)
                            (_%$%g1652916671%_ _%$%hd1653916663%_)
                            (_%$%g1653016672%_ _%$%hd1653616653%_)
                            (_%$%g1653116673%_ _%$%hd1653316643%_))
                        (if (gx#ellipsis? _%$%g1652916671%_)
                            (_%__kont2274922750%_
                             _%$%g1652816669%_
                             _%$%g1652916671%_
                             _%$%g1653016672%_
                             _%$%g1653116673%_)
                            (_%__kont2275122752%_
                             _%$%tl1653716656%_
                             _%$%hd1653616653%_
                             _%$%hd1653316643%_)))))
                   (_%__match2285722858%_
                    (lambda (_%$%e1651916697%_
                             _%$%hd1652016701%_
                             _%$%tl1652116704%_
                             _%$%e1652216707%_
                             _%$%hd1652316711%_
                             _%$%tl1652416714%_
                             _%$%e1652516717%_
                             _%$%hd1652616721%_
                             _%$%tl1652716724%_)
                      (let ((_%$%g1651716727%_ _%$%hd1652616721%_)
                            (_%$%g1651816729%_ _%$%hd1652316711%_))
                        (if (gx#ellipsis? _%$%g1651716727%_)
                            (_%__kont2274722748%_
                             _%$%g1651716727%_
                             _%$%g1651816729%_)
                            (_%__match2287522876%_
                             _%$%e1651916697%_
                             _%$%hd1652016701%_
                             _%$%tl1652116704%_
                             _%$%e1652216707%_
                             _%$%hd1652316711%_
                             _%$%tl1652416714%_
                             _%$%e1652516717%_
                             _%$%hd1652616721%_
                             _%$%tl1652716724%_)))))
                   (_%__match2284922850%_
                    (lambda (_%$%e1651916697%_
                             _%$%hd1652016701%_
                             _%$%tl1652116704%_
                             _%$%e1652216707%_
                             _%$%hd1652316711%_
                             _%$%tl1652416714%_)
                      (if (gx#stx-pair? _%$%tl1652416714%_)
                          (let ((_%$%e1652516717%_
                                 (gx#syntax-e _%$%tl1652416714%_)))
                            (let ((_%$%tl1652716724%_
                                   (##cdr _%$%e1652516717%_))
                                  (_%$%hd1652616721%_
                                   (##car _%$%e1652516717%_)))
                              (if (gx#stx-null? _%$%tl1652716724%_)
                                  (_%__match2285722858%_
                                   _%$%e1651916697%_
                                   _%$%hd1652016701%_
                                   _%$%tl1652116704%_
                                   _%$%e1652216707%_
                                   _%$%hd1652316711%_
                                   _%$%tl1652416714%_
                                   _%$%e1652516717%_
                                   _%$%hd1652616721%_
                                   _%$%tl1652716724%_)
                                  (_%__match2287522876%_
                                   _%$%e1651916697%_
                                   _%$%hd1652016701%_
                                   _%$%tl1652116704%_
                                   _%$%e1652216707%_
                                   _%$%hd1652316711%_
                                   _%$%tl1652416714%_
                                   _%$%e1652516717%_
                                   _%$%hd1652616721%_
                                   _%$%tl1652716724%_))))
                          (_%__kont2275122752%_
                           _%$%tl1652416714%_
                           _%$%hd1652316711%_
                           _%$%hd1652016701%_))))
                   (_%__match2282322824%_
                    (lambda (_%$%e1650716751%_
                             _%$%hd1650816755%_
                             _%$%tl1650916758%_
                             _%$%e1651016761%_
                             _%$%hd1651116765%_
                             _%$%tl1651216768%_)
                      (if (gx#stx-datum? _%$%hd1651116765%_)
                          (let ((_%$%e1651316771%_
                                 (gx#stx-e _%$%hd1651116765%_)))
                            (if (equal? _%$%e1651316771%_ '::)
                                (if (gx#stx-pair? _%$%tl1651216768%_)
                                    (let ((_%$%e1651416775%_
                                           (gx#syntax-e _%$%tl1651216768%_)))
                                      (let ((_%$%tl1651616782%_
                                             (##cdr _%$%e1651416775%_))
                                            (_%$%hd1651516779%_
                                             (##car _%$%e1651416775%_)))
                                        (if (gx#stx-null? _%$%tl1651616782%_)
                                            (_%__kont2274522746%_
                                             _%$%hd1651516779%_)
                                            (_%__match2287522876%_
                                             _%$%e1650716751%_
                                             _%$%hd1650816755%_
                                             _%$%tl1650916758%_
                                             _%$%e1651016761%_
                                             _%$%hd1651116765%_
                                             _%$%tl1651216768%_
                                             _%$%e1651416775%_
                                             _%$%hd1651516779%_
                                             _%$%tl1651616782%_))))
                                    (_%__kont2275122752%_
                                     _%$%tl1651216768%_
                                     _%$%hd1651116765%_
                                     _%$%hd1650816755%_))
                                (_%__match2284922850%_
                                 _%$%e1650716751%_
                                 _%$%hd1650816755%_
                                 _%$%tl1650916758%_
                                 _%$%e1651016761%_
                                 _%$%hd1651116765%_
                                 _%$%tl1651216768%_)))
                          (_%__match2284922850%_
                           _%$%e1650716751%_
                           _%$%hd1650816755%_
                           _%$%tl1650916758%_
                           _%$%e1651016761%_
                           _%$%hd1651116765%_
                           _%$%tl1651216768%_))))
                   (_%__match2280122802%_
                    (lambda (_%$%e1649716808%_
                             _%$%hd1649816812%_
                             _%$%tl1649916815%_
                             _%$%e1650016818%_
                             _%$%hd1650116822%_
                             _%$%tl1650216825%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/sugar~Sugar-2[1]#_g24039_|
                           _%$%hd1650116822%_)
                          (if (gx#stx-pair? _%$%tl1650216825%_)
                              (let ((_%$%e1650316828%_
                                     (gx#syntax-e _%$%tl1650216825%_)))
                                (let ((_%$%tl1650516835%_
                                       (##cdr _%$%e1650316828%_))
                                      (_%$%hd1650416832%_
                                       (##car _%$%e1650316828%_)))
                                  (if (gx#stx-null? _%$%tl1650516835%_)
                                      (_%__kont2274322744%_ _%$%hd1650416832%_)
                                      (_%__match2282322824%_
                                       _%$%e1649716808%_
                                       _%$%hd1649816812%_
                                       _%$%tl1649916815%_
                                       _%$%e1650016818%_
                                       _%$%hd1650116822%_
                                       _%$%tl1650216825%_))))
                              (_%__match2282322824%_
                               _%$%e1649716808%_
                               _%$%hd1649816812%_
                               _%$%tl1649916815%_
                               _%$%e1650016818%_
                               _%$%hd1650116822%_
                               _%$%tl1650216825%_))
                          (_%__match2282322824%_
                           _%$%e1649716808%_
                           _%$%hd1649816812%_
                           _%$%tl1649916815%_
                           _%$%e1650016818%_
                           _%$%hd1650116822%_
                           _%$%tl1650216825%_))))
                   (_%__match2276922770%_
                    (lambda (_%$%e1648716860%_
                             _%$%hd1648816864%_
                             _%$%tl1648916867%_)
                      (if (gx#stx-pair? _%$%tl1648916867%_)
                          (let ((_%$%e1649016870%_
                                 (gx#syntax-e _%$%tl1648916867%_)))
                            (let ((_%$%tl1649216877%_
                                   (##cdr _%$%e1649016870%_))
                                  (_%$%hd1649116874%_
                                   (##car _%$%e1649016870%_)))
                              (if (gx#identifier? _%$%hd1649116874%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24040_|
                                       _%$%hd1649116874%_)
                                      (if (gx#stx-pair? _%$%tl1649216877%_)
                                          (let ((_%$%e1649316880%_
                                                 (gx#syntax-e
                                                  _%$%tl1649216877%_)))
                                            (let ((_%$%tl1649516887%_
                                                   (##cdr _%$%e1649316880%_))
                                                  (_%$%hd1649416884%_
                                                   (##car _%$%e1649316880%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1649516887%_)
                                                  (_%__kont2274122742%_
                                                   _%$%hd1649416884%_)
                                                  (_%__match2282322824%_
                                                   _%$%e1648716860%_
                                                   _%$%hd1648816864%_
                                                   _%$%tl1648916867%_
                                                   _%$%e1649016870%_
                                                   _%$%hd1649116874%_
                                                   _%$%tl1649216877%_))))
                                          (_%__match2282322824%_
                                           _%$%e1648716860%_
                                           _%$%hd1648816864%_
                                           _%$%tl1648916867%_
                                           _%$%e1649016870%_
                                           _%$%hd1649116874%_
                                           _%$%tl1649216877%_))
                                      (_%__match2280122802%_
                                       _%$%e1648716860%_
                                       _%$%hd1648816864%_
                                       _%$%tl1648916867%_
                                       _%$%e1649016870%_
                                       _%$%hd1649116874%_
                                       _%$%tl1649216877%_))
                                  (_%__match2282322824%_
                                   _%$%e1648716860%_
                                   _%$%hd1648816864%_
                                   _%$%tl1648916867%_
                                   _%$%e1649016870%_
                                   _%$%hd1649116874%_
                                   _%$%tl1649216877%_))))
                          (_%__kont2275322754%_ _%$%tl1648916867%_)))))
              (if (gx#stx-pair? _%__stx2273622738%_)
                  (let ((_%$%e1648316912%_ (gx#syntax-e _%__stx2273622738%_)))
                    (let ((_%$%tl1648516919%_ (##cdr _%$%e1648316912%_))
                          (_%$%hd1648416916%_ (##car _%$%e1648316912%_)))
                      (if (gx#stx-null? _%$%tl1648516919%_)
                          (_%__kont2273922740%_)
                          (_%__match2276922770%_
                           _%$%e1648316912%_
                           _%$%hd1648416916%_
                           _%$%tl1648516919%_))))
                  (let () (declare (not safe)) (_%$%g1648116559%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@template|
      (lambda (_%$stx16930%_)
        (let* ((_%__stx2289622898%_ _%$stx16930%_)
               (_%$%g1693516984%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2289622898%_))))
          (let ((_%__kont2289922900%_
                 (lambda (_%$%g1693717150%_ _%$%g1693817152%_)
                   (cons (gx#datum->syntax '#f '~template)
                         (cons '()
                               (cons _%$%g1693817152%_
                                     (foldr (lambda (_%$%g1717117174%_
                                                     _%$%g1717217177%_)
                                              (cons _%$%g1717117174%_
                                                    _%$%g1717217177%_))
                                            '()
                                            _%$%g1693717150%_))))))
                (_%__kont2290322904%_
                 (lambda (_%$%g1695817049%_
                          _%$%g1695917051%_
                          _%$%g1696017052%_)
                   (cons _%$%g1696017052%_
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g1695917051%_ '()))
                               (foldr (lambda (_%$%g1707217075%_
                                               _%$%g1707317078%_)
                                        (cons _%$%g1707217075%_
                                              _%$%g1707317078%_))
                                      '()
                                      _%$%g1695817049%_))))))
            (let* ((_%__match2296522966%_
                    (lambda (_%$%e1696116991%_
                             _%$%hd1696216995%_
                             _%$%tl1696316998%_
                             _%$%e1696417001%_
                             _%$%hd1696517005%_
                             _%$%tl1696617008%_
                             _%$%e1696717011%_
                             _%$%hd1696817015%_
                             _%$%tl1696917018%_
                             _%__splice2290522906%_
                             _%$%target1697017021%_
                             _%$%tl1697217024%_)
                      (letrec ((_%$%loop1697317027%_
                                (lambda (_%$%hd1697117031%_
                                         _%$%datum1697717034%_)
                                  (if (gx#stx-pair? _%$%hd1697117031%_)
                                      (let ((_%$%e1697417036%_
                                             (gx#syntax-e _%$%hd1697117031%_)))
                                        (let ((_%$%lp-tl1697617043%_
                                               (##cdr _%$%e1697417036%_))
                                              (_%$%lp-hd1697517040%_
                                               (##car _%$%e1697417036%_)))
                                          (let ((__tmp24041
                                                 (cons _%$%lp-hd1697517040%_
                                                       _%$%datum1697717034%_)))
                                            (declare (not safe))
                                            (_%$%loop1697317027%_
                                             _%$%lp-tl1697617043%_
                                             __tmp24041))))
                                      (let ((_%$%datum1697817046%_
                                             (reverse _%$%datum1697717034%_)))
                                        (_%__kont2290322904%_
                                         _%$%datum1697817046%_
                                         _%$%hd1696817015%_
                                         _%$%hd1696517005%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1697317027%_ _%$%target1697017021%_ '())))))
                   (_%__match2295122952%_
                    (lambda (_%$%e1696116991%_
                             _%$%hd1696216995%_
                             _%$%tl1696316998%_
                             _%$%e1696417001%_
                             _%$%hd1696517005%_
                             _%$%tl1696617008%_)
                      (if (gx#stx-pair? _%$%tl1696617008%_)
                          (let ((_%$%e1696717011%_
                                 (gx#syntax-e _%$%tl1696617008%_)))
                            (let ((_%$%tl1696917018%_
                                   (##cdr _%$%e1696717011%_))
                                  (_%$%hd1696817015%_
                                   (##car _%$%e1696717011%_)))
                              (if (gx#stx-pair/null? _%$%tl1696917018%_)
                                  (let ((_%__splice2290522906%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1696917018%_
                                          '0)))
                                    (let ((_%$%tl1697217024%_
                                           (##vector-ref
                                            _%__splice2290522906%_
                                            '1))
                                          (_%$%target1697017021%_
                                           (##vector-ref
                                            _%__splice2290522906%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1697217024%_)
                                          (_%__match2296522966%_
                                           _%$%e1696116991%_
                                           _%$%hd1696216995%_
                                           _%$%tl1696316998%_
                                           _%$%e1696417001%_
                                           _%$%hd1696517005%_
                                           _%$%tl1696617008%_
                                           _%$%e1696717011%_
                                           _%$%hd1696817015%_
                                           _%$%tl1696917018%_
                                           _%__splice2290522906%_
                                           _%$%target1697017021%_
                                           _%$%tl1697217024%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1693516984%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1693516984%_)))))
                          (let () (declare (not safe)) (_%$%g1693516984%_)))))
                   (_%__match2293922940%_
                    (lambda (_%$%e1693917088%_
                             _%$%hd1694017092%_
                             _%$%tl1694117095%_
                             _%$%e1694217098%_
                             _%$%hd1694317102%_
                             _%$%tl1694417105%_
                             _%$%e1694517108%_
                             _%$%e1694617112%_
                             _%$%hd1694717116%_
                             _%$%tl1694817119%_
                             _%__splice2290122902%_
                             _%$%target1694917122%_
                             _%$%tl1695117125%_)
                      (letrec ((_%$%loop1695217128%_
                                (lambda (_%$%hd1695017132%_
                                         _%$%datum1695617135%_)
                                  (if (gx#stx-pair? _%$%hd1695017132%_)
                                      (let ((_%$%e1695317137%_
                                             (gx#syntax-e _%$%hd1695017132%_)))
                                        (let ((_%$%lp-tl1695517144%_
                                               (##cdr _%$%e1695317137%_))
                                              (_%$%lp-hd1695417141%_
                                               (##car _%$%e1695317137%_)))
                                          (let ((__tmp24042
                                                 (cons _%$%lp-hd1695417141%_
                                                       _%$%datum1695617135%_)))
                                            (declare (not safe))
                                            (_%$%loop1695217128%_
                                             _%$%lp-tl1695517144%_
                                             __tmp24042))))
                                      (let ((_%$%datum1695717147%_
                                             (reverse _%$%datum1695617135%_)))
                                        (_%__kont2289922900%_
                                         _%$%datum1695717147%_
                                         _%$%hd1694717116%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1695217128%_
                           _%$%target1694917122%_
                           '()))))))
              (if (gx#stx-pair? _%__stx2289622898%_)
                  (let ((_%$%e1693917088%_ (gx#syntax-e _%__stx2289622898%_)))
                    (let ((_%$%tl1694117095%_ (##cdr _%$%e1693917088%_))
                          (_%$%hd1694017092%_ (##car _%$%e1693917088%_)))
                      (if (gx#stx-pair? _%$%tl1694117095%_)
                          (let ((_%$%e1694217098%_
                                 (gx#syntax-e _%$%tl1694117095%_)))
                            (let ((_%$%tl1694417105%_
                                   (##cdr _%$%e1694217098%_))
                                  (_%$%hd1694317102%_
                                   (##car _%$%e1694217098%_)))
                              (if (gx#stx-datum? _%$%hd1694317102%_)
                                  (let ((_%$%e1694517108%_
                                         (gx#stx-e _%$%hd1694317102%_)))
                                    (if (equal? _%$%e1694517108%_ '#f)
                                        (if (gx#stx-pair? _%$%tl1694417105%_)
                                            (let ((_%$%e1694617112%_
                                                   (gx#syntax-e
                                                    _%$%tl1694417105%_)))
                                              (let ((_%$%tl1694817119%_
                                                     (##cdr _%$%e1694617112%_))
                                                    (_%$%hd1694717116%_
                                                     (##car _%$%e1694617112%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl1694817119%_)
                                                    (let ((_%__splice2290122902%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl1694817119%_
                                                            '0)))
                                                      (let ((_%$%tl1695117125%_
                                                             (##vector-ref
                                                              _%__splice2290122902%_
                                                              '1))
                                                            (_%$%target1694917122%_
                                                             (##vector-ref
                                                              _%__splice2290122902%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1695117125%_)
                                                            (_%__match2293922940%_
                                                             _%$%e1693917088%_
                                                             _%$%hd1694017092%_
                                                             _%$%tl1694117095%_
                                                             _%$%e1694217098%_
                                                             _%$%hd1694317102%_
                                                             _%$%tl1694417105%_
                                                             _%$%e1694517108%_
                                                             _%$%e1694617112%_
                                                             _%$%hd1694717116%_
                                                             _%$%tl1694817119%_
                                                             _%__splice2290122902%_
                                                             _%$%target1694917122%_
                                                             _%$%tl1695117125%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g1693516984%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1693516984%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1693516984%_)))
                                        (_%__match2295122952%_
                                         _%$%e1693917088%_
                                         _%$%hd1694017092%_
                                         _%$%tl1694117095%_
                                         _%$%e1694217098%_
                                         _%$%hd1694317102%_
                                         _%$%tl1694417105%_)))
                                  (_%__match2295122952%_
                                   _%$%e1693917088%_
                                   _%$%hd1694017092%_
                                   _%$%tl1694117095%_
                                   _%$%e1694217098%_
                                   _%$%hd1694317102%_
                                   _%$%tl1694417105%_))))
                          (let () (declare (not safe)) (_%$%g1693516984%_)))))
                  (let () (declare (not safe)) (_%$%g1693516984%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~template|
      (lambda (_%$stx17186%_)
        (let* ((_%__stx2296822970%_ _%$stx17186%_)
               (_%$%g1719417311%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2296822970%_))))
          (let ((_%__kont2297122972%_
                 (lambda (_%$%g1719617789%_) _%$%g1719617789%_))
                (_%__kont2297322974%_
                 (lambda (_%$%g1720917724%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         _%$%g1720917724%_)))
                (_%__kont2297522976%_
                 (lambda (_%$%g1722317642%_ _%$%g1722417644%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         (foldr (lambda (_%$%g1766417667%_ _%$%g1766517670%_)
                                  (cons _%$%g1766417667%_ _%$%g1766517670%_))
                                (cons _%$%g1722317642%_ '())
                                _%$%g1722417644%_))))
                (_%__kont2297922980%_
                 (lambda (_%$%g1724617527%_
                          _%$%g1724717529%_
                          _%$%g1724817530%_
                          _%$%g1724917531%_
                          _%$%g1725017532%_)
                   (cons _%$%g1725017532%_
                         (cons (foldr (lambda (_%$%g1755817561%_
                                               _%$%g1755917564%_)
                                        (cons _%$%g1755817561%_
                                              _%$%g1755917564%_))
                                      (cons _%$%g1724717529%_ '())
                                      _%$%g1724917531%_)
                               (cons _%$%g1724817530%_ _%$%g1724617527%_)))))
                (_%__kont2298322984%_
                 (lambda (_%$%g1727617396%_
                          _%$%g1727717398%_
                          _%$%g1727817399%_
                          _%$%g1727917400%_
                          _%$%g1728017401%_
                          _%$%g1728117402%_)
                   (cons _%$%g1728117402%_
                         (cons (foldr (lambda (_%$%g1742917432%_
                                               _%$%g1743017435%_)
                                        (cons _%$%g1742917432%_
                                              _%$%g1743017435%_))
                                      (cons _%$%g1727917400%_
                                            (cons _%$%g1727717398%_ '()))
                                      _%$%g1728017401%_)
                               (cons _%$%g1727817399%_ _%$%g1727617396%_))))))
            (let* ((_%__match2311123112%_
                    (lambda (_%$%e1728217318%_
                             _%$%hd1728317322%_
                             _%$%tl1728417325%_
                             _%$%e1728517328%_
                             _%$%hd1728617332%_
                             _%$%tl1728717335%_
                             _%__splice2298522986%_
                             _%$%target1728817338%_
                             _%$%tl1729017341%_)
                      (letrec ((_%$%loop1729117344%_
                                (lambda (_%$%hd1728917348%_
                                         _%$%part1729517351%_)
                                  (if (gx#stx-pair? _%$%hd1728917348%_)
                                      (let ((_%$%e1729217353%_
                                             (gx#syntax-e _%$%hd1728917348%_)))
                                        (let ((_%$%lp-tl1729417360%_
                                               (##cdr _%$%e1729217353%_))
                                              (_%$%lp-hd1729317357%_
                                               (##car _%$%e1729217353%_)))
                                          (let ((__tmp24043
                                                 (cons _%$%lp-hd1729317357%_
                                                       _%$%part1729517351%_)))
                                            (declare (not safe))
                                            (_%$%loop1729117344%_
                                             _%$%lp-tl1729417360%_
                                             __tmp24043))))
                                      (let ((_%$%part1729617363%_
                                             (reverse _%$%part1729517351%_)))
                                        (if (gx#stx-pair? _%$%tl1728717335%_)
                                            (let ((_%$%e1729717366%_
                                                   (gx#syntax-e
                                                    _%$%tl1728717335%_)))
                                              (let ((_%$%tl1729917373%_
                                                     (##cdr _%$%e1729717366%_))
                                                    (_%$%hd1729817370%_
                                                     (##car _%$%e1729717366%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1729817370%_)
                                                    (let ((_%$%e1730017376%_
                                                           (gx#syntax-e
                                                            _%$%hd1729817370%_)))
                                                      (let ((_%$%tl1730217383%_
                                                             (##cdr _%$%e1730017376%_))
                                                            (_%$%hd1730117380%_
                                                             (##car _%$%e1730017376%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1729917373%_)
                                                            (let ((_%$%e1730317386%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1729917373%_)))
                      (let ((_%$%tl1730517393%_ (##cdr _%$%e1730317386%_))
                            (_%$%hd1730417390%_ (##car _%$%e1730317386%_)))
                        (_%__kont2298322984%_
                         _%$%tl1730517393%_
                         _%$%hd1730417390%_
                         _%$%tl1730217383%_
                         _%$%hd1730117380%_
                         _%$%part1729617363%_
                         _%$%hd1728317322%_)))
                    (let () (declare (not safe)) (_%$%g1719417311%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1719417311%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1719417311%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1729117344%_ _%$%target1728817338%_ '())))))
                   (_%__match2309123092%_
                    (lambda (_%$%e1725117445%_
                             _%$%hd1725217449%_
                             _%$%tl1725317452%_
                             _%$%e1725417455%_
                             _%$%hd1725517459%_
                             _%$%tl1725617462%_
                             _%__splice2298122982%_
                             _%$%target1725717465%_
                             _%$%tl1725917468%_)
                      (letrec ((_%$%loop1726017471%_
                                (lambda (_%$%hd1725817475%_
                                         _%$%part1726417478%_)
                                  (if (gx#stx-pair? _%$%hd1725817475%_)
                                      (let ((_%$%e1726117480%_
                                             (gx#syntax-e _%$%hd1725817475%_)))
                                        (let ((_%$%lp-tl1726317487%_
                                               (##cdr _%$%e1726117480%_))
                                              (_%$%lp-hd1726217484%_
                                               (##car _%$%e1726117480%_)))
                                          (let ((__tmp24044
                                                 (cons _%$%lp-hd1726217484%_
                                                       _%$%part1726417478%_)))
                                            (declare (not safe))
                                            (_%$%loop1726017471%_
                                             _%$%lp-tl1726317487%_
                                             __tmp24044))))
                                      (let ((_%$%part1726517490%_
                                             (reverse _%$%part1726417478%_)))
                                        (if (gx#stx-pair? _%$%tl1725617462%_)
                                            (let ((_%$%e1726617493%_
                                                   (gx#syntax-e
                                                    _%$%tl1725617462%_)))
                                              (let ((_%$%tl1726817500%_
                                                     (##cdr _%$%e1726617493%_))
                                                    (_%$%hd1726717497%_
                                                     (##car _%$%e1726617493%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1726717497%_)
                                                    (let ((_%$%e1726917503%_
                                                           (gx#syntax-e
                                                            _%$%hd1726717497%_)))
                                                      (let ((_%$%tl1727117510%_
                                                             (##cdr _%$%e1726917503%_))
                                                            (_%$%hd1727017507%_
                                                             (##car _%$%e1726917503%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd1727017507%_)
                                                            (let ((_%$%e1727217513%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd1727017507%_)))
                      (if (equal? _%$%e1727217513%_ '"")
                          (if (gx#stx-pair? _%$%tl1726817500%_)
                              (let ((_%$%e1727317517%_
                                     (gx#syntax-e _%$%tl1726817500%_)))
                                (let ((_%$%tl1727517524%_
                                       (##cdr _%$%e1727317517%_))
                                      (_%$%hd1727417521%_
                                       (##car _%$%e1727317517%_)))
                                  (_%__kont2297922980%_
                                   _%$%tl1727517524%_
                                   _%$%hd1727417521%_
                                   _%$%tl1727117510%_
                                   _%$%part1726517490%_
                                   _%$%hd1725217449%_)))
                              (_%__match2311123112%_
                               _%$%e1725117445%_
                               _%$%hd1725217449%_
                               _%$%tl1725317452%_
                               _%$%e1725417455%_
                               _%$%hd1725517459%_
                               _%$%tl1725617462%_
                               _%__splice2298122982%_
                               _%$%target1725717465%_
                               _%$%tl1725917468%_))
                          (_%__match2311123112%_
                           _%$%e1725117445%_
                           _%$%hd1725217449%_
                           _%$%tl1725317452%_
                           _%$%e1725417455%_
                           _%$%hd1725517459%_
                           _%$%tl1725617462%_
                           _%__splice2298122982%_
                           _%$%target1725717465%_
                           _%$%tl1725917468%_)))
                    (_%__match2311123112%_
                     _%$%e1725117445%_
                     _%$%hd1725217449%_
                     _%$%tl1725317452%_
                     _%$%e1725417455%_
                     _%$%hd1725517459%_
                     _%$%tl1725617462%_
                     _%__splice2298122982%_
                     _%$%target1725717465%_
                     _%$%tl1725917468%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2311123112%_
                                                     _%$%e1725117445%_
                                                     _%$%hd1725217449%_
                                                     _%$%tl1725317452%_
                                                     _%$%e1725417455%_
                                                     _%$%hd1725517459%_
                                                     _%$%tl1725617462%_
                                                     _%__splice2298122982%_
                                                     _%$%target1725717465%_
                                                     _%$%tl1725917468%_))))
                                            (_%__match2311123112%_
                                             _%$%e1725117445%_
                                             _%$%hd1725217449%_
                                             _%$%tl1725317452%_
                                             _%$%e1725417455%_
                                             _%$%hd1725517459%_
                                             _%$%tl1725617462%_
                                             _%__splice2298122982%_
                                             _%$%target1725717465%_
                                             _%$%tl1725917468%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1726017471%_ _%$%target1725717465%_ '())))))
                   (_%__match2307123072%_
                    (lambda (_%$%e1722517574%_
                             _%$%hd1722617578%_
                             _%$%tl1722717581%_
                             _%$%e1722817584%_
                             _%$%hd1722917588%_
                             _%$%tl1723017591%_
                             _%__splice2297722978%_
                             _%$%target1723117594%_
                             _%$%tl1723317597%_)
                      (letrec ((_%$%loop1723417600%_
                                (lambda (_%$%hd1723217604%_
                                         _%$%part1723817607%_)
                                  (if (gx#stx-pair? _%$%hd1723217604%_)
                                      (let ((_%$%e1723517609%_
                                             (gx#syntax-e _%$%hd1723217604%_)))
                                        (let ((_%$%lp-tl1723717616%_
                                               (##cdr _%$%e1723517609%_))
                                              (_%$%lp-hd1723617613%_
                                               (##car _%$%e1723517609%_)))
                                          (let ((__tmp24045
                                                 (cons _%$%lp-hd1723617613%_
                                                       _%$%part1723817607%_)))
                                            (declare (not safe))
                                            (_%$%loop1723417600%_
                                             _%$%lp-tl1723717616%_
                                             __tmp24045))))
                                      (let ((_%$%part1723917619%_
                                             (reverse _%$%part1723817607%_)))
                                        (if (gx#stx-pair? _%$%tl1723017591%_)
                                            (let ((_%$%e1724017622%_
                                                   (gx#syntax-e
                                                    _%$%tl1723017591%_)))
                                              (let ((_%$%tl1724217629%_
                                                     (##cdr _%$%e1724017622%_))
                                                    (_%$%hd1724117626%_
                                                     (##car _%$%e1724017622%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1724117626%_)
                                                    (let ((_%$%e1724317632%_
                                                           (gx#syntax-e
                                                            _%$%hd1724117626%_)))
                                                      (let ((_%$%tl1724517639%_
                                                             (##cdr _%$%e1724317632%_))
                                                            (_%$%hd1724417636%_
                                                             (##car _%$%e1724317632%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1724517639%_)
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl1724217629%_)
                        (_%__kont2297522976%_
                         _%$%hd1724417636%_
                         _%$%part1723917619%_)
                        (_%__match2309123092%_
                         _%$%e1722517574%_
                         _%$%hd1722617578%_
                         _%$%tl1722717581%_
                         _%$%e1722817584%_
                         _%$%hd1722917588%_
                         _%$%tl1723017591%_
                         _%__splice2297722978%_
                         _%$%target1723117594%_
                         _%$%tl1723317597%_))
                    (_%__match2309123092%_
                     _%$%e1722517574%_
                     _%$%hd1722617578%_
                     _%$%tl1722717581%_
                     _%$%e1722817584%_
                     _%$%hd1722917588%_
                     _%$%tl1723017591%_
                     _%__splice2297722978%_
                     _%$%target1723117594%_
                     _%$%tl1723317597%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2309123092%_
                                                     _%$%e1722517574%_
                                                     _%$%hd1722617578%_
                                                     _%$%tl1722717581%_
                                                     _%$%e1722817584%_
                                                     _%$%hd1722917588%_
                                                     _%$%tl1723017591%_
                                                     _%__splice2297722978%_
                                                     _%$%target1723117594%_
                                                     _%$%tl1723317597%_))))
                                            (_%__match2309123092%_
                                             _%$%e1722517574%_
                                             _%$%hd1722617578%_
                                             _%$%tl1722717581%_
                                             _%$%e1722817584%_
                                             _%$%hd1722917588%_
                                             _%$%tl1723017591%_
                                             _%__splice2297722978%_
                                             _%$%target1723117594%_
                                             _%$%tl1723317597%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1723417600%_ _%$%target1723117594%_ '())))))
                   (_%__match2306323064%_
                    (lambda (_%$%e1722517574%_
                             _%$%hd1722617578%_
                             _%$%tl1722717581%_
                             _%$%e1722817584%_
                             _%$%hd1722917588%_
                             _%$%tl1723017591%_)
                      (if (gx#stx-pair/null? _%$%hd1722917588%_)
                          (let ((_%__splice2297722978%_
                                 (gx#syntax-split-splice->vector
                                  _%$%hd1722917588%_
                                  '0)))
                            (let ((_%$%tl1723317597%_
                                   (##vector-ref _%__splice2297722978%_ '1))
                                  (_%$%target1723117594%_
                                   (##vector-ref _%__splice2297722978%_ '0)))
                              (if (gx#stx-null? _%$%tl1723317597%_)
                                  (_%__match2307123072%_
                                   _%$%e1722517574%_
                                   _%$%hd1722617578%_
                                   _%$%tl1722717581%_
                                   _%$%e1722817584%_
                                   _%$%hd1722917588%_
                                   _%$%tl1723017591%_
                                   _%__splice2297722978%_
                                   _%$%target1723117594%_
                                   _%$%tl1723317597%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1719417311%_)))))
                          (let () (declare (not safe)) (_%$%g1719417311%_)))))
                   (_%__match2304123042%_
                    (lambda (_%$%e1721017680%_
                             _%$%hd1721117684%_
                             _%$%tl1721217687%_
                             _%$%e1721317690%_
                             _%$%hd1721417694%_
                             _%$%tl1721517697%_
                             _%$%e1721617700%_
                             _%$%hd1721717704%_
                             _%$%tl1721817707%_
                             _%$%e1721917710%_
                             _%$%hd1722017714%_
                             _%$%tl1722117717%_)
                      (if (gx#stx-datum? _%$%hd1722017714%_)
                          (let ((_%$%e1722217720%_
                                 (gx#stx-e _%$%hd1722017714%_)))
                            (if (equal? _%$%e1722217720%_ '"")
                                (if (gx#stx-null? _%$%tl1722117717%_)
                                    (if (gx#stx-null? _%$%tl1721817707%_)
                                        (_%__kont2297322974%_
                                         _%$%hd1721417694%_)
                                        (_%__match2306323064%_
                                         _%$%e1721017680%_
                                         _%$%hd1721117684%_
                                         _%$%tl1721217687%_
                                         _%$%e1721317690%_
                                         _%$%hd1721417694%_
                                         _%$%tl1721517697%_))
                                    (_%__match2306323064%_
                                     _%$%e1721017680%_
                                     _%$%hd1721117684%_
                                     _%$%tl1721217687%_
                                     _%$%e1721317690%_
                                     _%$%hd1721417694%_
                                     _%$%tl1721517697%_))
                                (_%__match2306323064%_
                                 _%$%e1721017680%_
                                 _%$%hd1721117684%_
                                 _%$%tl1721217687%_
                                 _%$%e1721317690%_
                                 _%$%hd1721417694%_
                                 _%$%tl1721517697%_)))
                          (_%__match2306323064%_
                           _%$%e1721017680%_
                           _%$%hd1721117684%_
                           _%$%tl1721217687%_
                           _%$%e1721317690%_
                           _%$%hd1721417694%_
                           _%$%tl1721517697%_))))
                   (_%__match2302923030%_
                    (lambda (_%$%e1721017680%_
                             _%$%hd1721117684%_
                             _%$%tl1721217687%_
                             _%$%e1721317690%_
                             _%$%hd1721417694%_
                             _%$%tl1721517697%_)
                      (if (gx#stx-pair? _%$%tl1721517697%_)
                          (let ((_%$%e1721617700%_
                                 (gx#syntax-e _%$%tl1721517697%_)))
                            (let ((_%$%tl1721817707%_
                                   (##cdr _%$%e1721617700%_))
                                  (_%$%hd1721717704%_
                                   (##car _%$%e1721617700%_)))
                              (if (gx#stx-pair? _%$%hd1721717704%_)
                                  (let ((_%$%e1721917710%_
                                         (gx#syntax-e _%$%hd1721717704%_)))
                                    (let ((_%$%tl1722117717%_
                                           (##cdr _%$%e1721917710%_))
                                          (_%$%hd1722017714%_
                                           (##car _%$%e1721917710%_)))
                                      (if (gx#stx-datum? _%$%hd1722017714%_)
                                          (let ((_%$%e1722217720%_
                                                 (gx#stx-e
                                                  _%$%hd1722017714%_)))
                                            (if (equal? _%$%e1722217720%_ '"")
                                                (if (gx#stx-null?
                                                     _%$%tl1722117717%_)
                                                    (if (gx#stx-null?
                                                         _%$%tl1721817707%_)
                                                        (_%__kont2297322974%_
                                                         _%$%hd1721417694%_)
                                                        (_%__match2306323064%_
                                                         _%$%e1721017680%_
                                                         _%$%hd1721117684%_
                                                         _%$%tl1721217687%_
                                                         _%$%e1721317690%_
                                                         _%$%hd1721417694%_
                                                         _%$%tl1721517697%_))
                                                    (_%__match2306323064%_
                                                     _%$%e1721017680%_
                                                     _%$%hd1721117684%_
                                                     _%$%tl1721217687%_
                                                     _%$%e1721317690%_
                                                     _%$%hd1721417694%_
                                                     _%$%tl1721517697%_))
                                                (_%__match2306323064%_
                                                 _%$%e1721017680%_
                                                 _%$%hd1721117684%_
                                                 _%$%tl1721217687%_
                                                 _%$%e1721317690%_
                                                 _%$%hd1721417694%_
                                                 _%$%tl1721517697%_)))
                                          (_%__match2306323064%_
                                           _%$%e1721017680%_
                                           _%$%hd1721117684%_
                                           _%$%tl1721217687%_
                                           _%$%e1721317690%_
                                           _%$%hd1721417694%_
                                           _%$%tl1721517697%_))))
                                  (_%__match2306323064%_
                                   _%$%e1721017680%_
                                   _%$%hd1721117684%_
                                   _%$%tl1721217687%_
                                   _%$%e1721317690%_
                                   _%$%hd1721417694%_
                                   _%$%tl1721517697%_))))
                          (_%__match2306323064%_
                           _%$%e1721017680%_
                           _%$%hd1721117684%_
                           _%$%tl1721217687%_
                           _%$%e1721317690%_
                           _%$%hd1721417694%_
                           _%$%tl1721517697%_)))))
              (if (gx#stx-pair? _%__stx2296822970%_)
                  (let ((_%$%e1719717749%_ (gx#syntax-e _%__stx2296822970%_)))
                    (let ((_%$%tl1719917756%_ (##cdr _%$%e1719717749%_))
                          (_%$%hd1719817753%_ (##car _%$%e1719717749%_)))
                      (if (gx#stx-pair? _%$%tl1719917756%_)
                          (let ((_%$%e1720017759%_
                                 (gx#syntax-e _%$%tl1719917756%_)))
                            (let ((_%$%tl1720217766%_
                                   (##cdr _%$%e1720017759%_))
                                  (_%$%hd1720117763%_
                                   (##car _%$%e1720017759%_)))
                              (if (gx#stx-null? _%$%hd1720117763%_)
                                  (if (gx#stx-pair? _%$%tl1720217766%_)
                                      (let ((_%$%e1720317769%_
                                             (gx#syntax-e _%$%tl1720217766%_)))
                                        (let ((_%$%tl1720517776%_
                                               (##cdr _%$%e1720317769%_))
                                              (_%$%hd1720417773%_
                                               (##car _%$%e1720317769%_)))
                                          (if (gx#stx-pair? _%$%hd1720417773%_)
                                              (let ((_%$%e1720617779%_
                                                     (gx#syntax-e
                                                      _%$%hd1720417773%_)))
                                                (let ((_%$%tl1720817786%_
                                                       (##cdr _%$%e1720617779%_))
                                                      (_%$%hd1720717783%_
                                                       (##car _%$%e1720617779%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1720817786%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl1720517776%_)
                                                          (_%__kont2297122972%_
                                                           _%$%hd1720717783%_)
                                                          (_%__match2304123042%_
                                                           _%$%e1719717749%_
                                                           _%$%hd1719817753%_
                                                           _%$%tl1719917756%_
                                                           _%$%e1720017759%_
                                                           _%$%hd1720117763%_
                                                           _%$%tl1720217766%_
                                                           _%$%e1720317769%_
                                                           _%$%hd1720417773%_
                                                           _%$%tl1720517776%_
                                                           _%$%e1720617779%_
                                                           _%$%hd1720717783%_
                                                           _%$%tl1720817786%_))
                                                      (_%__match2304123042%_
                                                       _%$%e1719717749%_
                                                       _%$%hd1719817753%_
                                                       _%$%tl1719917756%_
                                                       _%$%e1720017759%_
                                                       _%$%hd1720117763%_
                                                       _%$%tl1720217766%_
                                                       _%$%e1720317769%_
                                                       _%$%hd1720417773%_
                                                       _%$%tl1720517776%_
                                                       _%$%e1720617779%_
                                                       _%$%hd1720717783%_
                                                       _%$%tl1720817786%_))))
                                              (_%__match2306323064%_
                                               _%$%e1719717749%_
                                               _%$%hd1719817753%_
                                               _%$%tl1719917756%_
                                               _%$%e1720017759%_
                                               _%$%hd1720117763%_
                                               _%$%tl1720217766%_))))
                                      (_%__match2306323064%_
                                       _%$%e1719717749%_
                                       _%$%hd1719817753%_
                                       _%$%tl1719917756%_
                                       _%$%e1720017759%_
                                       _%$%hd1720117763%_
                                       _%$%tl1720217766%_))
                                  (_%__match2302923030%_
                                   _%$%e1719717749%_
                                   _%$%hd1719817753%_
                                   _%$%tl1719917756%_
                                   _%$%e1720017759%_
                                   _%$%hd1720117763%_
                                   _%$%tl1720217766%_))))
                          (let () (declare (not safe)) (_%$%g1719417311%_)))))
                  (let () (declare (not safe)) (_%$%g1719417311%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay|
      (lambda (_%$stx17813%_)
        (let* ((_%__stx2311423116%_ _%$stx17813%_)
               (_%$%g1781917853%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2311423116%_))))
          (let ((_%__kont2311723118%_
                 (lambda (_%$%g1782117985%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1782117985%_ '()))))
                (_%__kont2311923120%_
                 (lambda (_%$%g1782817941%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1782817941%_ '()))))
                (_%__kont2312123122%_
                 (lambda (_%$%g1784117880%_)
                   (cons (gx#datum->syntax '#f 'make-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1784117880%_ '())))
                               '())))))
            (let* ((_%__match2318123182%_
                    (lambda (_%$%e1784217860%_
                             _%$%hd1784317864%_
                             _%$%tl1784417867%_
                             _%$%e1784517870%_
                             _%$%hd1784617874%_
                             _%$%tl1784717877%_)
                      (if (gx#stx-null? _%$%tl1784717877%_)
                          (_%__kont2312123122%_ _%$%hd1784617874%_)
                          (let () (declare (not safe)) (_%$%g1781917853%_)))))
                   (_%__match2314923150%_
                    (lambda (_%$%e1782917901%_
                             _%$%hd1783017905%_
                             _%$%tl1783117908%_
                             _%$%e1783217911%_
                             _%$%hd1783317915%_
                             _%$%tl1783417918%_)
                      (if (gx#stx-pair? _%$%hd1783317915%_)
                          (let ((_%$%e1783517921%_
                                 (gx#syntax-e _%$%hd1783317915%_)))
                            (let ((_%$%tl1783717928%_
                                   (##cdr _%$%e1783517921%_))
                                  (_%$%hd1783617925%_
                                   (##car _%$%e1783517921%_)))
                              (if (gx#identifier? _%$%hd1783617925%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24046_|
                                       _%$%hd1783617925%_)
                                      (if (gx#stx-pair? _%$%tl1783717928%_)
                                          (let ((_%$%e1783817931%_
                                                 (gx#syntax-e
                                                  _%$%tl1783717928%_)))
                                            (let ((_%$%tl1784017938%_
                                                   (##cdr _%$%e1783817931%_))
                                                  (_%$%hd1783917935%_
                                                   (##car _%$%e1783817931%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1784017938%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1783417918%_)
                                                      (_%__kont2311923120%_
                                                       _%$%hd1783917935%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1781917853%_)))
                                                  (_%__match2318123182%_
                                                   _%$%e1782917901%_
                                                   _%$%hd1783017905%_
                                                   _%$%tl1783117908%_
                                                   _%$%e1783217911%_
                                                   _%$%hd1783317915%_
                                                   _%$%tl1783417918%_))))
                                          (_%__match2318123182%_
                                           _%$%e1782917901%_
                                           _%$%hd1783017905%_
                                           _%$%tl1783117908%_
                                           _%$%e1783217911%_
                                           _%$%hd1783317915%_
                                           _%$%tl1783417918%_))
                                      (_%__match2318123182%_
                                       _%$%e1782917901%_
                                       _%$%hd1783017905%_
                                       _%$%tl1783117908%_
                                       _%$%e1783217911%_
                                       _%$%hd1783317915%_
                                       _%$%tl1783417918%_))
                                  (_%__match2318123182%_
                                   _%$%e1782917901%_
                                   _%$%hd1783017905%_
                                   _%$%tl1783117908%_
                                   _%$%e1783217911%_
                                   _%$%hd1783317915%_
                                   _%$%tl1783417918%_))))
                          (_%__match2318123182%_
                           _%$%e1782917901%_
                           _%$%hd1783017905%_
                           _%$%tl1783117908%_
                           _%$%e1783217911%_
                           _%$%hd1783317915%_
                           _%$%tl1783417918%_))))
                   (_%__match2313723138%_
                    (lambda (_%$%e1782217965%_
                             _%$%hd1782317969%_
                             _%$%tl1782417972%_
                             _%$%e1782517975%_
                             _%$%hd1782617979%_
                             _%$%tl1782717982%_)
                      (let ((_%$%g1782117985%_ _%$%hd1782617979%_))
                        (if (gx#stx-datum? _%$%g1782117985%_)
                            (_%__kont2311723118%_ _%$%g1782117985%_)
                            (_%__match2314923150%_
                             _%$%e1782217965%_
                             _%$%hd1782317969%_
                             _%$%tl1782417972%_
                             _%$%e1782517975%_
                             _%$%hd1782617979%_
                             _%$%tl1782717982%_))))))
              (if (gx#stx-pair? _%__stx2311423116%_)
                  (let ((_%$%e1782217965%_ (gx#syntax-e _%__stx2311423116%_)))
                    (let ((_%$%tl1782417972%_ (##cdr _%$%e1782217965%_))
                          (_%$%hd1782317969%_ (##car _%$%e1782217965%_)))
                      (if (gx#stx-pair? _%$%tl1782417972%_)
                          (let ((_%$%e1782517975%_
                                 (gx#syntax-e _%$%tl1782417972%_)))
                            (let ((_%$%tl1782717982%_
                                   (##cdr _%$%e1782517975%_))
                                  (_%$%hd1782617979%_
                                   (##car _%$%e1782517975%_)))
                              (if (gx#stx-null? _%$%tl1782717982%_)
                                  (_%__match2313723138%_
                                   _%$%e1782217965%_
                                   _%$%hd1782317969%_
                                   _%$%tl1782417972%_
                                   _%$%e1782517975%_
                                   _%$%hd1782617979%_
                                   _%$%tl1782717982%_)
                                  (_%__match2314923150%_
                                   _%$%e1782217965%_
                                   _%$%hd1782317969%_
                                   _%$%tl1782417972%_
                                   _%$%e1782517975%_
                                   _%$%hd1782617979%_
                                   _%$%tl1782717982%_))))
                          (let () (declare (not safe)) (_%$%g1781917853%_)))))
                  (let () (declare (not safe)) (_%$%g1781917853%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay-atomic|
      (lambda (_%$stx18002%_)
        (let* ((_%__stx2318623188%_ _%$stx18002%_)
               (_%$%g1800818042%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2318623188%_))))
          (let ((_%__kont2318923190%_
                 (lambda (_%$%g1801018174%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1801018174%_ '()))))
                (_%__kont2319123192%_
                 (lambda (_%$%g1801718130%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1801718130%_ '()))))
                (_%__kont2319323194%_
                 (lambda (_%$%g1803018069%_)
                   (cons (gx#datum->syntax '#f 'make-atomic-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1803018069%_ '())))
                               '())))))
            (let* ((_%__match2325323254%_
                    (lambda (_%$%e1803118049%_
                             _%$%hd1803218053%_
                             _%$%tl1803318056%_
                             _%$%e1803418059%_
                             _%$%hd1803518063%_
                             _%$%tl1803618066%_)
                      (if (gx#stx-null? _%$%tl1803618066%_)
                          (_%__kont2319323194%_ _%$%hd1803518063%_)
                          (let () (declare (not safe)) (_%$%g1800818042%_)))))
                   (_%__match2322123222%_
                    (lambda (_%$%e1801818090%_
                             _%$%hd1801918094%_
                             _%$%tl1802018097%_
                             _%$%e1802118100%_
                             _%$%hd1802218104%_
                             _%$%tl1802318107%_)
                      (if (gx#stx-pair? _%$%hd1802218104%_)
                          (let ((_%$%e1802418110%_
                                 (gx#syntax-e _%$%hd1802218104%_)))
                            (let ((_%$%tl1802618117%_
                                   (##cdr _%$%e1802418110%_))
                                  (_%$%hd1802518114%_
                                   (##car _%$%e1802418110%_)))
                              (if (gx#identifier? _%$%hd1802518114%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24047_|
                                       _%$%hd1802518114%_)
                                      (if (gx#stx-pair? _%$%tl1802618117%_)
                                          (let ((_%$%e1802718120%_
                                                 (gx#syntax-e
                                                  _%$%tl1802618117%_)))
                                            (let ((_%$%tl1802918127%_
                                                   (##cdr _%$%e1802718120%_))
                                                  (_%$%hd1802818124%_
                                                   (##car _%$%e1802718120%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1802918127%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1802318107%_)
                                                      (_%__kont2319123192%_
                                                       _%$%hd1802818124%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1800818042%_)))
                                                  (_%__match2325323254%_
                                                   _%$%e1801818090%_
                                                   _%$%hd1801918094%_
                                                   _%$%tl1802018097%_
                                                   _%$%e1802118100%_
                                                   _%$%hd1802218104%_
                                                   _%$%tl1802318107%_))))
                                          (_%__match2325323254%_
                                           _%$%e1801818090%_
                                           _%$%hd1801918094%_
                                           _%$%tl1802018097%_
                                           _%$%e1802118100%_
                                           _%$%hd1802218104%_
                                           _%$%tl1802318107%_))
                                      (_%__match2325323254%_
                                       _%$%e1801818090%_
                                       _%$%hd1801918094%_
                                       _%$%tl1802018097%_
                                       _%$%e1802118100%_
                                       _%$%hd1802218104%_
                                       _%$%tl1802318107%_))
                                  (_%__match2325323254%_
                                   _%$%e1801818090%_
                                   _%$%hd1801918094%_
                                   _%$%tl1802018097%_
                                   _%$%e1802118100%_
                                   _%$%hd1802218104%_
                                   _%$%tl1802318107%_))))
                          (_%__match2325323254%_
                           _%$%e1801818090%_
                           _%$%hd1801918094%_
                           _%$%tl1802018097%_
                           _%$%e1802118100%_
                           _%$%hd1802218104%_
                           _%$%tl1802318107%_))))
                   (_%__match2320923210%_
                    (lambda (_%$%e1801118154%_
                             _%$%hd1801218158%_
                             _%$%tl1801318161%_
                             _%$%e1801418164%_
                             _%$%hd1801518168%_
                             _%$%tl1801618171%_)
                      (let ((_%$%g1801018174%_ _%$%hd1801518168%_))
                        (if (gx#stx-datum? _%$%g1801018174%_)
                            (_%__kont2318923190%_ _%$%g1801018174%_)
                            (_%__match2322123222%_
                             _%$%e1801118154%_
                             _%$%hd1801218158%_
                             _%$%tl1801318161%_
                             _%$%e1801418164%_
                             _%$%hd1801518168%_
                             _%$%tl1801618171%_))))))
              (if (gx#stx-pair? _%__stx2318623188%_)
                  (let ((_%$%e1801118154%_ (gx#syntax-e _%__stx2318623188%_)))
                    (let ((_%$%tl1801318161%_ (##cdr _%$%e1801118154%_))
                          (_%$%hd1801218158%_ (##car _%$%e1801118154%_)))
                      (if (gx#stx-pair? _%$%tl1801318161%_)
                          (let ((_%$%e1801418164%_
                                 (gx#syntax-e _%$%tl1801318161%_)))
                            (let ((_%$%tl1801618171%_
                                   (##cdr _%$%e1801418164%_))
                                  (_%$%hd1801518168%_
                                   (##car _%$%e1801418164%_)))
                              (if (gx#stx-null? _%$%tl1801618171%_)
                                  (_%__match2320923210%_
                                   _%$%e1801118154%_
                                   _%$%hd1801218158%_
                                   _%$%tl1801318161%_
                                   _%$%e1801418164%_
                                   _%$%hd1801518168%_
                                   _%$%tl1801618171%_)
                                  (_%__match2322123222%_
                                   _%$%e1801118154%_
                                   _%$%hd1801218158%_
                                   _%$%tl1801318161%_
                                   _%$%e1801418164%_
                                   _%$%hd1801518168%_
                                   _%$%tl1801618171%_))))
                          (let () (declare (not safe)) (_%$%g1800818042%_)))))
                  (let () (declare (not safe)) (_%$%g1800818042%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#cut|
      (lambda (_%stx18191%_)
        (letrec ((_%generate18194%_
                  (lambda (_%rest18313%_)
                    (let _%lp18316%_ ((_%rest18319%_ _%rest18313%_)
                                      (_%hd18321%_ '())
                                      (_%body18322%_ '()))
                      (let* ((_%__stx2327823280%_ _%rest18319%_)
                             (_%$%g1832518337%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2327823280%_))))
                        (let ((_%__kont2328123282%_
                               (lambda (_%$%g1832718365%_ _%$%g1832818367%_)
                                 (let* ((_%__stx2325823260%_ _%$%g1832818367%_)
                                        (_%$%g1838418391%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2325823260%_))))
                                   (let ((_%__kont2326123262%_
                                          (lambda ()
                                            (let ((_%arg18427%_ (gx#genident)))
                                              (let ((__tmp24049
                                                     (cons _%arg18427%_
                                                           _%hd18321%_))
                                                    (__tmp24048
                                                     (cons _%arg18427%_
                                                           _%body18322%_)))
                                                (declare (not safe))
                                                (_%lp18316%_
                                                 _%$%g1832718365%_
                                                 __tmp24049
                                                 __tmp24048)))))
                                         (_%__kont2326323264%_
                                          (lambda ()
                                            (if (gx#stx-null?
                                                 _%$%g1832718365%_)
                                                (let ((_%tail18413%_
                                                       (gx#genident)))
                                                  (values (foldl cons
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%tail18413%_
                         _%hd18321%_)
                  (foldl cons (list _%tail18413%_) _%body18322%_)
                  '#t))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; cut ellipsis <...> not in tail position"
                                                 _%stx18191%_
                                                 _%$%g1832818367%_))))
                                         (_%__kont2326523266%_
                                          (lambda ()
                                            (let ((__tmp24050
                                                   (cons _%$%g1832818367%_
                                                         _%body18322%_)))
                                              (declare (not safe))
                                              (_%lp18316%_
                                               _%$%g1832718365%_
                                               _%hd18321%_
                                               __tmp24050)))))
                                     (let ((_%__match2327323274%_
                                            (lambda ()
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/sugar~Sugar-2[1]#_g24051_|
                                                   _%__stx2325823260%_)
                                                  (_%__kont2326323264%_)
                                                  (_%__kont2326523266%_)))))
                                       (if (gx#identifier? _%__stx2325823260%_)
                                           (if (gx#free-identifier=?
                                                |gerbil/core/sugar~Sugar-2[1]#_g24052_|
                                                _%__stx2325823260%_)
                                               (_%__kont2326123262%_)
                                               (_%__match2327323274%_))
                                           (_%__kont2326523266%_)))))))
                              (_%__kont2328323284%_
                               (lambda ()
                                 (values (reverse _%hd18321%_)
                                         (reverse _%body18322%_)
                                         '#f))))
                          (if (gx#stx-pair? _%__stx2327823280%_)
                              (let ((_%$%e1832918355%_
                                     (gx#syntax-e _%__stx2327823280%_)))
                                (let ((_%$%tl1833118362%_
                                       (##cdr _%$%e1832918355%_))
                                      (_%$%hd1833018359%_
                                       (##car _%$%e1832918355%_)))
                                  (_%__kont2328123282%_
                                   _%$%tl1833118362%_
                                   _%$%hd1833018359%_)))
                              (_%__kont2328323284%_))))))))
          (let* ((_%$%g1819718208%_
                  (lambda (_%$%g1819818204%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1819818204%_)))
                 (_%$%g1819618309%_
                  (lambda (_%$%g1819818212%_)
                    (if (gx#stx-pair? _%$%g1819818212%_)
                        (let ((_%$%e1820018215%_
                               (gx#syntax-e _%$%g1819818212%_)))
                          (let ((_%$%hd1820118219%_ (##car _%$%e1820018215%_))
                                (_%$%tl1820218222%_ (##cdr _%$%e1820018215%_)))
                            (if (and (gx#stx-list? _%$%tl1820218222%_)
                                     (not (gx#stx-null? _%$%tl1820218222%_)))
                                (let ((_g24053_
                                       (let ()
                                         (declare (not safe))
                                         (_%generate18194%_
                                          _%$%tl1820218222%_))))
                                  (begin
                                    (let ((_g24054_
                                           (if (##values? _g24053_)
                                               (##values-length _g24053_)
                                               1)))
                                      (if (not (##fx= _g24054_ 3))
                                          (error "Context expects 3 values"
                                                 _g24054_)))
                                    (let ((_%hd18238%_
                                           (##values-ref _g24053_ 0))
                                          (_%body18240%_
                                           (##values-ref _g24053_ 1))
                                          (_%tail?18241%_
                                           (##values-ref _g24053_ 2)))
                                      (let* ((_%$%g1824318251%_
                                              (lambda (_%$%g1824418247%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g1824418247%_)))
                                             (_%$%g1824218305%_
                                              (lambda (_%$%g1824418255%_)
                                                (let* ((_%$%g1827118279%_
                                                        (lambda (_%$%g1827218275%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1827218275%_)))
                                                       (_%$%g1827018301%_
                                                        (lambda (_%$%g1827218283%_)
                                                          (if _%tail?18241%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'lambda%)
                            (cons _%$%g1824418255%_
                                  (cons (cons (gx#datum->syntax '#f 'apply)
                                              _%$%g1827218283%_)
                                        '())))
                      (cons (gx#datum->syntax '#f 'lambda%)
                            (cons _%$%g1824418255%_
                                  (cons _%$%g1827218283%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1827018301%_
                                                   _%body18240%_)))))
                                        (declare (not safe))
                                        (_%$%g1824218305%_ _%hd18238%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1819718208%_ _%$%g1819818212%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1819718208%_ _%$%g1819818212%_))))))
            (declare (not safe))
            (_%$%g1819618309%_ _%stx18191%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<>|
      (lambda (_%$stx18439%_)
        (let ((_%$%g1844218449%_
               (lambda (_%$%g1844318445%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1844318445%_))))
          (declare (not safe))
          (_%$%g1844218449%_ _%$stx18439%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<...>|
      (lambda (_%$stx18453%_)
        (let ((_%$%g1845618463%_
               (lambda (_%$%g1845718459%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1845718459%_))))
          (declare (not safe))
          (_%$%g1845618463%_ _%$stx18453%_))))))
