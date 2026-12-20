(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~Sugar-2[1]#_g23953_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23955_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23956_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24025_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24026_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24041_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24042_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24048_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24049_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24053_|
    (##structure
     gx#syntax-quote::t
     '<...>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24054_|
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
                      (let* ((_%__stx2147721479%_ _%rest9362%_)
                             (_%$%g93679379%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2147721479%_))))
                        (let ((_%__kont2148021481%_
                               (lambda (_%$%g93699411%_ _%$%g93709413%_)
                                 (let* ((_%__stx2145321455%_ _%$%g93709413%_)
                                        (_%$%g94299443%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2145321455%_))))
                                   (let ((_%__kont2145621457%_
                                          (lambda (_%$%g94319481%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%lp9359%_
                                               _%$%g93699411%_
                                               '#t))))
                                         (_%__kont2145821459%_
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
                                     (let ((_%__match2147421475%_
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
                                                    (_%__kont2145621457%_
                                                     _%$%g94319481%_)
                                                    (_%__kont2145821459%_))))))
                                       (if (gx#stx-pair? _%__stx2145321455%_)
                                           (let ((_%$%e94329461%_
                                                  (gx#syntax-e
                                                   _%__stx2145321455%_)))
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
                                                           (_%__match2147421475%_
                                                            _%$%e94329461%_
                                                            _%$%hd94339465%_
                                                            _%$%tl94349468%_
                                                            _%$%e94359471%_
                                                            _%$%hd94369475%_
                                                            _%$%tl94379478%_)
                                                           (_%__kont2145821459%_))))
                                                   (_%__kont2145821459%_))))
                                           (_%__kont2145821459%_)))))))
                              (_%__kont2148221483%_
                               (lambda ()
                                 (if _%opt?9364%_
                                     (let ((_%$e9390%_
                                            (gx#stx-null? _%rest9362%_)))
                                       (if _%$e9390%_
                                           _%$e9390%_
                                           (gx#identifier? _%rest9362%_)))
                                     '#f))))
                          (if (gx#stx-pair? _%__stx2147721479%_)
                              (let ((_%$%e93719401%_
                                     (gx#syntax-e _%__stx2147721479%_)))
                                (let ((_%$%tl93739408%_
                                       (##cdr _%$%e93719401%_))
                                      (_%$%hd93729405%_
                                       (##car _%$%e93719401%_)))
                                  (_%__kont2148021481%_
                                   _%$%tl93739408%_
                                   _%$%hd93729405%_)))
                              (_%__kont2148221483%_)))))))
                 (_%opt-lambda-split6010%_
                  (lambda (_%hd9208%_)
                    (let _%lp9211%_ ((_%rest9214%_ _%hd9208%_)
                                     (_%pre9216%_ '())
                                     (_%opt9217%_ '()))
                      (let* ((_%__stx2151721519%_ _%rest9214%_)
                             (_%$%g92209232%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2151721519%_))))
                        (let ((_%__kont2152021521%_
                               (lambda (_%$%g92229260%_ _%$%g92239262%_)
                                 (let* ((_%__stx2149321495%_ _%$%g92239262%_)
                                        (_%$%g92789293%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2149321495%_))))
                                   (let ((_%__kont2149621497%_
                                          (lambda (_%$%g92809331%_
                                                   _%$%g92819333%_)
                                            (let ((__tmp23851
                                                   (cons (cons _%$%g92819333%_
                                                               _%$%g92809331%_)
                                                         _%opt9217%_)))
                                              (declare (not safe))
                                              (_%lp9211%_
                                               _%$%g92229260%_
                                               _%pre9216%_
                                               __tmp23851))))
                                         (_%__kont2149821499%_
                                          (lambda ()
                                            (let ((__tmp23852
                                                   (cons _%$%g92239262%_
                                                         _%pre9216%_)))
                                              (declare (not safe))
                                              (_%lp9211%_
                                               _%$%g92229260%_
                                               __tmp23852
                                               _%opt9217%_)))))
                                     (if (gx#stx-pair? _%__stx2149321495%_)
                                         (let ((_%$%e92829311%_
                                                (gx#syntax-e
                                                 _%__stx2149321495%_)))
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
                                                         (_%__kont2149621497%_
                                                          _%$%hd92869325%_
                                                          _%$%hd92839315%_)
                                                         (_%__kont2149821499%_))))
                                                 (_%__kont2149821499%_))))
                                         (_%__kont2149821499%_))))))
                              (_%__kont2152221523%_
                               (lambda ()
                                 (values (reverse _%pre9216%_)
                                         (reverse _%opt9217%_)
                                         _%rest9214%_))))
                          (if (gx#stx-pair? _%__stx2151721519%_)
                              (let ((_%$%e92249250%_
                                     (gx#syntax-e _%__stx2151721519%_)))
                                (let ((_%$%tl92269257%_
                                       (##cdr _%$%e92249250%_))
                                      (_%$%hd92259254%_
                                       (##car _%$%e92249250%_)))
                                  (_%__kont2152021521%_
                                   _%$%tl92269257%_
                                   _%$%hd92259254%_)))
                              (_%__kont2152221523%_)))))))
                 (_%kw-lambda?6011%_
                  (lambda (_%hd8876%_)
                    (let _%lp8879%_ ((_%rest8882%_ _%hd8876%_)
                                     (_%opt?8884%_ '#f)
                                     (_%key?8885%_ '#f))
                      (let* ((_%__stx2158121583%_ _%rest8882%_)
                             (_%$%g88908920%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2158121583%_))))
                        (let ((_%__kont2158421585%_
                               (lambda (_%$%g88929115%_
                                        _%$%g88939117%_
                                        _%$%g88949118%_)
                                 (let* ((_%__stx2155721559%_ _%$%g88939117%_)
                                        (_%$%g91339147%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2155721559%_))))
                                   (let ((_%__kont2156021561%_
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
                                         (_%__kont2156221563%_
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
                                     (if (gx#stx-pair? _%__stx2155721559%_)
                                         (let ((_%$%e91369165%_
                                                (gx#syntax-e
                                                 _%__stx2155721559%_)))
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
                                                         (_%__kont2156021561%_
                                                          _%$%hd91379169%_)
                                                         (_%__kont2156221563%_))))
                                                 (_%__kont2156221563%_))))
                                         (_%__kont2156221563%_))))))
                              (_%__kont2158621587%_
                               (lambda (_%$%g89019072%_ _%$%g89029074%_)
                                 (if (gx#identifier? _%$%g89029074%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8879%_
                                        _%$%g89019072%_
                                        _%opt?8884%_
                                        '#t))
                                     '#f)))
                              (_%__kont2158821589%_
                               (lambda (_%$%g89108952%_ _%$%g89118954%_)
                                 (let* ((_%__stx2153321535%_ _%$%g89118954%_)
                                        (_%$%g89708984%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2153321535%_))))
                                   (let ((_%__kont2153621537%_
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
                                         (_%__kont2153821539%_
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
                                     (if (gx#stx-pair? _%__stx2153321535%_)
                                         (let ((_%$%e89739002%_
                                                (gx#syntax-e
                                                 _%__stx2153321535%_)))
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
                                                         (_%__kont2153621537%_
                                                          _%$%hd89749006%_)
                                                         (_%__kont2153821539%_))))
                                                 (_%__kont2153821539%_))))
                                         (_%__kont2153821539%_))))))
                              (_%__kont2159021591%_
                               (lambda ()
                                 (if _%key?8885%_
                                     (let ((_%$e8931%_
                                            (gx#stx-null? _%rest8882%_)))
                                       (if _%$e8931%_
                                           _%$e8931%_
                                           (gx#identifier? _%rest8882%_)))
                                     '#f))))
                          (let* ((_%__match2161021611%_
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
                                                      (_%__kont2158621587%_
                                                       _%$%tl89099069%_
                                                       _%$%hd89089066%_)))
                                                  (_%__kont2158821589%_
                                                   _%$%tl89059055%_
                                                   _%$%hd89049052%_))
                                              (_%__kont2158821589%_
                                               _%$%tl89059055%_
                                               _%$%hd89049052%_)))
                                        (_%__kont2158821589%_
                                         _%$%tl89059055%_
                                         _%$%hd89049052%_))))
                                 (_%__match2160421605%_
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
                                          (_%__kont2158421585%_
                                           _%$%g88929115%_
                                           _%$%g88939117%_
                                           _%$%g88949118%_)
                                          (_%__match2161021611%_
                                           _%$%e88959095%_
                                           _%$%hd88969099%_
                                           _%$%tl88979102%_))))))
                            (if (gx#stx-pair? _%__stx2158121583%_)
                                (let ((_%$%e88959095%_
                                       (gx#syntax-e _%__stx2158121583%_)))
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
                                            (_%__match2160421605%_
                                             _%$%e88959095%_
                                             _%$%hd88969099%_
                                             _%$%tl88979102%_
                                             _%$%e88989105%_
                                             _%$%hd88999109%_
                                             _%$%tl89009112%_)))
                                        (_%__match2161021611%_
                                         _%$%e88959095%_
                                         _%$%hd88969099%_
                                         _%$%tl88979102%_))))
                                (_%__kont2159021591%_))))))))
                 (_%kw-lambda-split6012%_
                  (lambda (_%hd8609%_)
                    (let _%lp8612%_ ((_%rest8615%_ _%hd8609%_)
                                     (_%kwvar8617%_ '#f)
                                     (_%kwargs8618%_ '())
                                     (_%args8619%_ '()))
                      (let* ((_%__stx2165521657%_ _%rest8615%_)
                             (_%$%g86248654%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2165521657%_))))
                        (let ((_%__kont2165821659%_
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
                                       (let* ((_%__stx2163121633%_
                                               _%$%g86278775%_)
                                              (_%$%g87978812%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx2163121633%_))))
                                         (let ((_%__kont2163421635%_
                                                (lambda (_%$%g87998850%_
                                                         _%$%g88008852%_)
                                                  (let ((__tmp23853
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
                                                     __tmp23853
                                                     _%args8619%_))))
                                               (_%__kont2163621637%_
                                                (lambda ()
                                                  (let ((__tmp23854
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
                                                     __tmp23854
                                                     _%args8619%_)))))
                                           (if (gx#stx-pair?
                                                _%__stx2163121633%_)
                                               (let ((_%$%e88018830%_
                                                      (gx#syntax-e
                                                       _%__stx2163121633%_)))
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
                                                               (_%__kont2163421635%_
                                                                _%$%hd88058844%_
                                                                _%$%hd88028834%_)
                                                               (_%__kont2163621637%_))))
                                                       (_%__kont2163621637%_))))
                                               (_%__kont2163621637%_))))))))
                              (_%__kont2166021661%_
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
                              (_%__kont2166221663%_
                               (lambda (_%$%g86448682%_ _%$%g86458684%_)
                                 (let ((__tmp23855
                                        (cons _%$%g86458684%_ _%args8619%_)))
                                   (declare (not safe))
                                   (_%lp8612%_
                                    _%$%g86448682%_
                                    _%kwvar8617%_
                                    _%kwargs8618%_
                                    __tmp23855))))
                              (_%__kont2166421665%_
                               (lambda ()
                                 (values _%kwvar8617%_
                                         (reverse _%kwargs8618%_)
                                         (foldl cons
                                                _%rest8615%_
                                                _%args8619%_)))))
                          (let* ((_%__match2168421685%_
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
                                                      (_%__kont2166021661%_
                                                       _%$%tl86438727%_
                                                       _%$%hd86428724%_)))
                                                  (_%__kont2166221663%_
                                                   _%$%tl86398713%_
                                                   _%$%hd86388710%_))
                                              (_%__kont2166221663%_
                                               _%$%tl86398713%_
                                               _%$%hd86388710%_)))
                                        (_%__kont2166221663%_
                                         _%$%tl86398713%_
                                         _%$%hd86388710%_))))
                                 (_%__match2167821679%_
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
                                          (_%__kont2165821659%_
                                           _%$%g86268773%_
                                           _%$%g86278775%_
                                           _%$%g86288776%_)
                                          (_%__match2168421685%_
                                           _%$%e86298753%_
                                           _%$%hd86308757%_
                                           _%$%tl86318760%_))))))
                            (if (gx#stx-pair? _%__stx2165521657%_)
                                (let ((_%$%e86298753%_
                                       (gx#syntax-e _%__stx2165521657%_)))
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
                                            (_%__match2167821679%_
                                             _%$%e86298753%_
                                             _%$%hd86308757%_
                                             _%$%tl86318760%_
                                             _%$%e86328763%_
                                             _%$%hd86338767%_
                                             _%$%tl86348770%_)))
                                        (_%__match2168421685%_
                                         _%$%e86298753%_
                                         _%$%hd86308757%_
                                         _%$%tl86318760%_))))
                                (_%__kont2166421665%_))))))))
                 (_%check-duplicate-bindings6013%_
                  (lambda (_%hd8301%_)
                    (let _%lp8304%_ ((_%rest8307%_ _%hd8301%_)
                                     (_%ids8309%_ '()))
                      (let* ((_%__stx2172921731%_ _%rest8307%_)
                             (_%$%g83128324%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2172921731%_))))
                        (let ((_%__kont2173221733%_
                               (lambda (_%$%g83148352%_ _%$%g83158354%_)
                                 (if (gx#identifier? _%$%g83158354%_)
                                     (let ((__tmp23856
                                            (cons _%$%g83158354%_
                                                  _%ids8309%_)))
                                       (declare (not safe))
                                       (_%lp8304%_ _%$%g83148352%_ __tmp23856))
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
                               (let ((__tmp23857
                                      (cons _%$%hd83778398%_ _%ids8309%_)))
                                 (declare (not safe))
                                 (_%lp8304%_ _%$%g83148352%_ __tmp23857))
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
                       (let* ((_%__stx2170521707%_ _%$%hd84408458%_)
                              (_%$%g84798493%_
                               (lambda ()
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx2170521707%_))))
                         (let ((_%__kont2170821709%_
                                (lambda (_%$%g84818531%_)
                                  (let ((__tmp23858
                                         (cons _%$%g84818531%_ _%ids8309%_)))
                                    (declare (not safe))
                                    (_%lp8304%_ _%$%tl84418461%_ __tmp23858))))
                               (_%__kont2171021711%_
                                (lambda ()
                                  (let ((__tmp23859
                                         (cons _%$%hd84408458%_ _%ids8309%_)))
                                    (declare (not safe))
                                    (_%lp8304%_
                                     _%$%tl84418461%_
                                     __tmp23859)))))
                           (if (gx#stx-pair? _%__stx2170521707%_)
                               (let ((_%$%e84828511%_
                                      (gx#syntax-e _%__stx2170521707%_)))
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
                                                 (_%__kont2170821709%_
                                                  _%$%hd84838515%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2171021711%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont2171021711%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%__kont2171021711%_)))))))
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
                           (let ((__tmp23860
                                  (cons _%$%hd85618579%_ _%ids8309%_)))
                             (declare (not safe))
                             (_%lp8304%_ _%$%tl85628582%_ __tmp23860))))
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
                              (_%__kont2173421735%_
                               (lambda ()
                                 (gx#check-duplicate-identifiers
                                  (if (gx#stx-null? _%rest8307%_)
                                      _%ids8309%_
                                      (cons _%rest8307%_ _%ids8309%_))
                                  _%stx6004%_))))
                          (if (gx#stx-pair? _%__stx2172921731%_)
                              (let ((_%$%e83168342%_
                                     (gx#syntax-e _%__stx2172921731%_)))
                                (let ((_%$%tl83188349%_
                                       (##cdr _%$%e83168342%_))
                                      (_%$%hd83178346%_
                                       (##car _%$%e83168342%_)))
                                  (_%__kont2173221733%_
                                   _%$%tl83188349%_
                                   _%$%hd83178346%_)))
                              (_%__kont2173421735%_)))))))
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
                                          (let ((_g23861_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81108155%_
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
                                              (let ((_%$%target81128161%_
                                                     (##values-ref _g23861_ 0))
                                                    (_%$%tl81148164%_
                                                     (##values-ref
                                                      _g23861_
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
                                (let ((__tmp23863
                                       (cons _%$%lp-hd81178180%_
                                             _%$%pre81198174%_)))
                                  (declare (not safe))
                                  (_%$%loop81158167%_
                                   _%$%lp-tl81188183%_
                                   __tmp23863))))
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
                                          (let ((_g23864_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81228193%_
                                                  '0)))
                                            (begin
                                              (let ((_g23865_
                                                     (if (##values? _g23864_)
                                                         (##values-length
                                                          _g23864_)
                                                         1)))
                                                (if (not (##fx= _g23865_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23865_)))
                                              (let ((_%$%target81248199%_
                                                     (##values-ref _g23864_ 0))
                                                    (_%$%tl81268202%_
                                                     (##values-ref
                                                      _g23864_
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
                                (let ((__tmp23866
                                       (cons _%$%lp-hd81298218%_
                                             _%$%opt81318212%_)))
                                  (declare (not safe))
                                  (_%$%loop81278205%_
                                   _%$%lp-tl81308221%_
                                   __tmp23866))))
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
                           (__tmp23867
                            (list _%pre8097%_
                                  (map car _%opt8099%_)
                                  _%tail8100%_
                                  _%body8101%_)))
                      (declare (not safe))
                      (_%$%g81028297%_ __tmp23867))))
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
                                        (let ((_g23868_
                                               (gx#syntax-split-splice
                                                _%$%g76737693%_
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
                                            (let ((_%$%target76757696%_
                                                   (##values-ref _g23868_ 0))
                                                  (_%$%tl76777699%_
                                                   (##values-ref _g23868_ 1)))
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
                              (let ((__tmp23870
                                     (cons _%$%lp-hd76807715%_
                                           _%$%pre-bind76827709%_)))
                                (declare (not safe))
                                (_%$%loop76787702%_
                                 _%$%lp-tl76817718%_
                                 __tmp23870))))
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
                                        (let ((_g23871_
                                               (gx#syntax-split-splice
                                                _%$%g77477767%_
                                                '0)))
                                          (begin
                                            (let ((_g23872_
                                                   (if (##values? _g23871_)
                                                       (##values-length
                                                        _g23871_)
                                                       1)))
                                              (if (not (##fx= _g23872_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23872_)))
                                            (let ((_%$%target77497770%_
                                                   (##values-ref _g23871_ 0))
                                                  (_%$%tl77517773%_
                                                   (##values-ref _g23871_ 1)))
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
                              (let ((__tmp23873
                                     (cons _%$%lp-hd77547789%_
                                           _%$%opt-bind77567783%_)))
                                (declare (not safe))
                                (_%$%loop77527776%_
                                 _%$%lp-tl77557792%_
                                 __tmp23873))))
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
                                                (let ((__tmp23874
                                                       (append _%pre7650%_
                                                               (reverse _%right*7669%_))))
                                                  (declare (not safe))
                                                  (_%generate-opt-clause6017%_
                                                   _%primary7648%_
                                                   __tmp23874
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
                                 (__tmp23875 (reverse _%right7659%_)))
                            (declare (not safe))
                            (_%$%g77457865%_ __tmp23875))))))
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
                                                    (let ((_g23876_
                                                           (gx#syntax-split-splice
                                                            _%$%hd78847929%_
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
                (let ((_%$%target78867935%_ (##values-ref _g23876_ 0))
                      (_%$%tl78887938%_ (##values-ref _g23876_ 1)))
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
                                          (let ((__tmp23878
                                                 (cons _%$%lp-hd78917954%_
                                                       _%$%pre78937948%_)))
                                            (declare (not safe))
                                            (_%$%loop78897941%_
                                             _%$%lp-tl78927957%_
                                             __tmp23878))))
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
                                                    (let ((_g23879_
                                                           (gx#syntax-split-splice
                                                            _%$%hd78967967%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23880_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23879_)
                           (##values-length _g23879_)
                           1)))
                  (if (not (##fx= _g23880_ 2))
                      (error "Context expects 2 values" _g23880_)))
                (let ((_%$%target78987973%_ (##values-ref _g23879_ 0))
                      (_%$%tl79007976%_ (##values-ref _g23879_ 1)))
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
                                          (let ((__tmp23881
                                                 (cons _%$%lp-hd79037992%_
                                                       _%$%opt79057986%_)))
                                            (declare (not safe))
                                            (_%$%loop79017979%_
                                             _%$%lp-tl79047995%_
                                             __tmp23881))))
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
                                     (__tmp23882
                                      (list _%pre7650%_
                                            (reverse _%right7659%_)
                                            _%tail7652%_
                                            _%primary7648%_)))
                                (declare (not safe))
                                (_%$%g78768087%_ __tmp23882)))))))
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
                                                     (__tmp23883
                                                      (let ((__tmp23884
                                                             (cons _%$%g73697380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%right7360%_)))
                (declare (not safe))
                (_%recur7355%_ _%rest7365%_ __tmp23884))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g74267457%_ __tmp23883))))
                                           (__tmp23885 (cdr _%hd7362%_)))
                                      (declare (not safe))
                                      (_%$%g73987461%_ __tmp23885))))
                                 (__tmp23886 (car _%hd7362%_)))
                            (declare (not safe))
                            (_%$%g73677465%_ __tmp23886))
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
                                                (let ((_g23887_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74757517%_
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
                                                    (let ((_%$%target74777523%_
                                                           (##values-ref
                                                            _g23887_
                                                            0))
                                                          (_%$%tl74797526%_
                                                           (##values-ref
                                                            _g23887_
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
                                      (let ((__tmp23889
                                             (cons _%$%lp-hd74827542%_
                                                   _%$%pre74847536%_)))
                                        (declare (not safe))
                                        (_%$%loop74807529%_
                                         _%$%lp-tl74837545%_
                                         __tmp23889))))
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
                                                (let ((_g23890_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74877555%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23891_
                                                           (if (##values?
                                                                _g23890_)
                                                               (##values-length
                                                                _g23890_)
                                                               1)))
                                                      (if (not (##fx= _g23891_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23891_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target74897561%_
                                                           (##values-ref
                                                            _g23890_
                                                            0))
                                                          (_%$%tl74917564%_
                                                           (##values-ref
                                                            _g23890_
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
                                      (let ((__tmp23892
                                             (cons _%$%lp-hd74947580%_
                                                   _%$%opt74967574%_)))
                                        (declare (not safe))
                                        (_%$%loop74927567%_
                                         _%$%lp-tl74957583%_
                                         __tmp23892))))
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
                                 (__tmp23893
                                  (list _%pre7352%_
                                        (reverse _%right7360%_)
                                        _%primary7350%_)))
                            (declare (not safe))
                            (_%$%g74687644%_ __tmp23893))))))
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
                                           (__tmp23894
                                            (list _%var7226%_
                                                  _%kwval7232%_
                                                  _%default7229%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-body6623%_
                                                     _%rest-kwargs7235%_
                                                     _%rest-kwvals7238%_)))))
                                      (declare (not safe))
                                      (_%$%g72427346%_ __tmp23894))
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
                                                        (let ((_g23895_
                                                               (gx#syntax-split-splice
                                                                _%$%g70577077%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23896_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23895_)
                               (##values-length _g23895_)
                               1)))
                      (if (not (##fx= _g23896_ 2))
                          (error "Context expects 2 values" _g23896_)))
                    (let ((_%$%target70597080%_ (##values-ref _g23895_ 0))
                          (_%$%tl70617083%_ (##values-ref _g23895_ 1)))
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
                                              (let ((__tmp23897
                                                     (cons _%$%lp-hd70647099%_
                                                           _%$%kwval70667093%_)))
                                                (declare (not safe))
                                                (_%$%loop70627086%_
                                                 _%$%lp-tl70657102%_
                                                 __tmp23897))))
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
                   (__tmp23898
                    (let ((__tmp23899
                           (foldr (lambda (_%$%g71947197%_ _%$%g71957200%_)
                                    (cons _%$%g71947197%_ _%$%g71957200%_))
                                  '()
                                  _%$%kwval70677105%_)))
                      (declare (not safe))
                      (_%make-body6623%_ _%kwargs6619%_ __tmp23899))))
              (declare (not safe))
              (_%$%g71527191%_ __tmp23898)))))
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
                                                 (__tmp23900
                                                  (gx#gentemps
                                                   (map cadr _%kwargs6619%_))))
                                            (declare (not safe))
                                            (_%$%g70557207%_ __tmp23900))))
                                       (__tmp23901
                                        (let ((_%$e7215%_ _%key6617%_))
                                          (if _%$e7215%_
                                              _%$e7215%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g70287211%_ __tmp23901))))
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
                                                        (let ((_g23902_
                                                               (gx#syntax-split-splice
                                                                _%$%g67576777%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23903_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23902_)
                               (##values-length _g23902_)
                               1)))
                      (if (not (##fx= _g23903_ 2))
                          (error "Context expects 2 values" _g23903_)))
                    (let ((_%$%target67596780%_ (##values-ref _g23902_ 0))
                          (_%$%tl67616783%_ (##values-ref _g23902_ 1)))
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
                                              (let ((__tmp23904
                                                     (cons _%$%lp-hd67646799%_
                                                           _%$%kw67666793%_)))
                                                (declare (not safe))
                                                (_%$%loop67626786%_
                                                 _%$%lp-tl67656802%_
                                                 __tmp23904))))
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
                                                        (let ((_g23905_
                                                               (gx#syntax-split-splice
                                                                _%$%g68266846%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23906_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23905_)
                               (##values-length _g23905_)
                               1)))
                      (if (not (##fx= _g23906_ 2))
                          (error "Context expects 2 values" _g23906_)))
                    (let ((_%$%target68286849%_ (##values-ref _g23905_ 0))
                          (_%$%tl68306852%_ (##values-ref _g23905_ 1)))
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
                                              (let ((__tmp23907
                                                     (cons _%$%lp-hd68336868%_
                                                           _%$%get-kw68356862%_)))
                                                (declare (not safe))
                                                (_%$%loop68316855%_
                                                 _%$%lp-tl68346871%_
                                                 __tmp23907))))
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
                   (__tmp23908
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
              (_%$%g69216960%_ __tmp23908)))))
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
                                                 (__tmp23909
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
                        (__tmp23910 (car _%kwarg6980%_)))
                   (declare (not safe))
                   (_%$%g69827011%_ __tmp23910)))
               _%kwargs6619%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g68246976%_ __tmp23909))))))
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
                                                 (__tmp23911
                                                  (map car _%kwargs6619%_)))
                                            (declare (not safe))
                                            (_%$%g67557015%_ __tmp23911))))
                                       (__tmp23912
                                        (let ((_%$e7023%_ _%key6617%_))
                                          (if _%$e7023%_
                                              _%$e7023%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g67287019%_ __tmp23912)))))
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
                                                 (__tmp23913
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-main6625%_))))
                                            (declare (not safe))
                                            (_%$%g66836714%_ __tmp23913))))
                                       (__tmp23914
                                        (let ()
                                          (declare (not safe))
                                          (_%make-dispatch6626%_
                                           _%$%g66296640%_))))
                                  (declare (not safe))
                                  (_%$%g66556718%_ __tmp23914))))
                             (__tmp23915 (gx#genident 'kw-lambda-main)))
                        (declare (not safe))
                        (_%$%g66276722%_ __tmp23915)))))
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
                           (__tmp23916
                            (list (if _%strict?6533%_
                                      (let ((__tmp23917
                                             (map car _%kwargs6532%_)))
                                        (declare (not safe))
                                        (_%generate-kw-table6020%_ __tmp23917))
                                      '#f)
                                  _%primary6530%_
                                  (gx#genident 'args))))
                      (declare (not safe))
                      (_%$%g65346613%_ __tmp23916))))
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
                                      (let ((__tmp23918
                                             (make-vector
                                              (quotient
                                               (let ((_g20734_ '3)
                                                     (_g20735_
                                                      (vector-length
                                                       _%pht6510%_)))
                                                 (let ((_g20736_
                                                        (##fx*? _g20734_
                                                                _g20735_)))
                                                   (if _g20736_
                                                       _g20736_
                                                       (fx* _g20734_
                                                            _g20735_))))
                                               '2)
                                              '#f)))
                                        (declare (not safe))
                                        (_%rehash6507%_ __tmp23918))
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
          (let* ((_%__stx2174521747%_ _%stx6004%_)
                 (_%$%g60246055%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2174521747%_))))
            (let ((_%__kont2174821749%_
                   (lambda (_%$%g60266485%_ _%$%g60276487%_)
                     (cons (gx#datum->syntax '#f 'lambda%)
                           (cons _%$%g60276487%_ _%$%g60266485%_))))
                  (_%__kont2175021751%_
                   (lambda (_%$%g60346259%_ _%$%g60356261%_)
                     (let ((_g23919_
                            (let ()
                              (declare (not safe))
                              (_%opt-lambda-split6010%_ _%$%g60356261%_))))
                       (begin
                         (let ((_g23920_
                                (if (##values? _g23919_)
                                    (##values-length _g23919_)
                                    1)))
                           (if (not (##fx= _g23920_ 3))
                               (error "Context expects 3 values" _g23920_)))
                         (let ((_%pre6274%_ (##values-ref _g23919_ 0))
                               (_%opt6276%_ (##values-ref _g23919_ 1))
                               (_%tail6277%_ (##values-ref _g23919_ 2)))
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
                                                             (let ((_g23921_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g63366356%_ '0)))
                       (begin
                         (let ((_g23922_
                                (if (##values? _g23921_)
                                    (##values-length _g23921_)
                                    1)))
                           (if (not (##fx= _g23922_ 2))
                               (error "Context expects 2 values" _g23922_)))
                         (let ((_%$%target63386359%_ (##values-ref _g23921_ 0))
                               (_%$%tl63406362%_ (##values-ref _g23921_ 1)))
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
                                                   (let ((__tmp23923
                                                          (cons _%$%lp-hd63436378%_
                                                                _%$%clause63456372%_)))
                                                     (declare (not safe))
                                                     (_%$%loop63416365%_
                                                      _%$%lp-tl63446381%_
                                                      __tmp23923))))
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
              (__tmp23924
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
                                                  __tmp23924))))))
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
              (__tmp23925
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
                                                  __tmp23925))))
                                            (__tmp23926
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
                                       (_%$%g63066450%_ __tmp23926))))
                                  (__tmp23927 (gx#genident 'opt-lambda)))
                             (declare (not safe))
                             (_%$%g62786454%_ __tmp23927)))))))
                  (_%__kont2175221753%_
                   (lambda (_%$%g60426082%_ _%$%g60436084%_)
                     (let* ((_%$%g61006107%_
                             (lambda (_%$%g61016103%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g61016103%_)))
                            (_%$%g60996228%_
                             (lambda (_%$%g61016111%_)
                               (let ((_g23928_
                                      (let ()
                                        (declare (not safe))
                                        (_%kw-lambda-split6012%_
                                         _%$%g60436084%_))))
                                 (begin
                                   (let ((_g23929_
                                          (if (##values? _g23928_)
                                              (##values-length _g23928_)
                                              1)))
                                     (if (not (##fx= _g23929_ 3))
                                         (error "Context expects 3 values"
                                                _g23929_)))
                                   (let ((_%key6120%_
                                          (##values-ref _g23928_ 0))
                                         (_%kwargs6122%_
                                          (##values-ref _g23928_ 1))
                                         (_%args6123%_
                                          (##values-ref _g23928_ 2)))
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
                        (__tmp23930
                         (gx#stx-wrap-source
                          (let ((__tmp23931 (not _%key6120%_)))
                            (declare (not safe))
                            (_%generate-kw-dispatch6019%_
                             _%$%g61266137%_
                             _%kwargs6122%_
                             __tmp23931))
                          (gx#stx-source _%stx6004%_))))
                   (declare (not safe))
                   (_%$%g61856216%_ __tmp23930))))
              (__tmp23932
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
                                                  __tmp23932))))
                                            (__tmp23933
                                             (gx#genident 'kw-lambda)))
                                       (declare (not safe))
                                       (_%$%g61246224%_ __tmp23933)))))))
                            (__tmp23934
                             (let ()
                               (declare (not safe))
                               (_%check-duplicate-bindings6013%_
                                _%$%g60436084%_))))
                       (declare (not safe))
                       (_%$%g60996228%_ __tmp23934)))))
              (let* ((_%__match2179021791%_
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
                              (_%__kont2175221753%_
                               _%$%g60426082%_
                               _%$%g60436084%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g60246055%_))))))
                     (_%__match2177821779%_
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
                              (_%__kont2175021751%_
                               _%$%g60346259%_
                               _%$%g60356261%_)
                              (_%__match2179021791%_
                               _%$%e60366239%_
                               _%$%hd60376243%_
                               _%$%tl60386246%_
                               _%$%e60396249%_
                               _%$%hd60406253%_
                               _%$%tl60416256%_)))))
                     (_%__match2176621767%_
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
                              (_%__kont2174821749%_
                               _%$%g60266485%_
                               _%$%g60276487%_)
                              (_%__match2177821779%_
                               _%$%e60286465%_
                               _%$%hd60296469%_
                               _%$%tl60306472%_
                               _%$%e60316475%_
                               _%$%hd60326479%_
                               _%$%tl60336482%_))))))
                (if (gx#stx-pair? _%__stx2174521747%_)
                    (let ((_%$%e60286465%_ (gx#syntax-e _%__stx2174521747%_)))
                      (let ((_%$%tl60306472%_ (##cdr _%$%e60286465%_))
                            (_%$%hd60296469%_ (##car _%$%e60286465%_)))
                        (if (gx#stx-pair? _%$%tl60306472%_)
                            (let ((_%$%e60316475%_
                                   (gx#syntax-e _%$%tl60306472%_)))
                              (let ((_%$%tl60336482%_ (##cdr _%$%e60316475%_))
                                    (_%$%hd60326479%_ (##car _%$%e60316475%_)))
                                (_%__match2176621767%_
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
        (let* ((_%__stx2179321795%_ _%$stx9521%_)
               (_%$%g95299641%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2179321795%_))))
          (let ((_%__kont2179621797%_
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
                (_%__kont2180021801%_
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
                (_%__kont2180421805%_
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
                (_%__kont2180821809%_
                 (lambda (_%$%g96069764%_ _%$%g96079766%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96079766%_ '())
                               (cons _%$%g96069764%_ '())))))
                (_%__kont2181021811%_
                 (lambda (_%$%g96179702%_ _%$%g96189704%_ _%$%g96199705%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96199705%_ '())
                               (cons _%$%g96189704%_
                                     (cons 'macro:
                                           (cons _%$%g96179702%_ '()))))))))
            (let* ((_%__match2197221973%_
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
                            (_%__kont2181021811%_
                             _%$%g96179702%_
                             _%$%g96189704%_
                             _%$%g96199705%_)
                            (let () (declare (not safe)) (_%$%g95299641%_))))))
                   (_%__match2195221953%_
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
                                                    (_%__match2197221973%_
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
                   (_%__match2193421935%_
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
                            (_%__kont2180821809%_
                             _%$%g96069764%_
                             _%$%g96079766%_)
                            (let () (declare (not safe)) (_%$%g95299641%_))))))
                   (_%__match2192621927%_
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
                                  (_%__match2193421935%_
                                   _%$%e96089734%_
                                   _%$%hd96099738%_
                                   _%$%tl96109741%_
                                   _%$%e96119744%_
                                   _%$%hd96129748%_
                                   _%$%tl96139751%_
                                   _%$%e96149754%_
                                   _%$%hd96159758%_
                                   _%$%tl96169761%_)
                                  (_%__match2195221953%_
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
                   (_%__match2191421915%_
                    (lambda (_%$%e95889788%_
                             _%$%hd95899792%_
                             _%$%tl95909795%_
                             _%$%e95919798%_
                             _%$%hd95929802%_
                             _%$%tl95939805%_
                             _%$%e95949808%_
                             _%$%hd95959812%_
                             _%$%tl95969815%_
                             _%__splice2180621807%_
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
                                          (let ((__tmp23935
                                                 (cons _%$%lp-hd96029837%_
                                                       _%$%body96049831%_)))
                                            (declare (not safe))
                                            (_%$%loop96009824%_
                                             _%$%lp-tl96039840%_
                                             __tmp23935))))
                                      (let ((_%$%body96059843%_
                                             (reverse _%$%body96049831%_)))
                                        (let ((_%$%g95859846%_
                                               _%$%body96059843%_)
                                              (_%$%g95869848%_
                                               _%$%tl95969815%_)
                                              (_%$%g95879849%_
                                               _%$%hd95959812%_))
                                          (if (gx#identifier? _%$%g95879849%_)
                                              (_%__kont2180421805%_
                                               _%$%g95859846%_
                                               _%$%g95869848%_
                                               _%$%g95879849%_)
                                              (_%__match2192621927%_
                                               _%$%e95889788%_
                                               _%$%hd95899792%_
                                               _%$%tl95909795%_
                                               _%$%e95919798%_
                                               _%$%hd95929802%_
                                               _%$%tl95939805%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96009824%_ _%$%target95979818%_ '())))))
                   (_%__match2190621907%_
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
                          (let ((_%__splice2180621807%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl95939805%_
                                  '0)))
                            (let ((_%$%tl95999821%_
                                   (##vector-ref _%__splice2180621807%_ '1))
                                  (_%$%target95979818%_
                                   (##vector-ref _%__splice2180621807%_ '0)))
                              (if (gx#stx-null? _%$%tl95999821%_)
                                  (_%__match2191421915%_
                                   _%$%e95889788%_
                                   _%$%hd95899792%_
                                   _%$%tl95909795%_
                                   _%$%e95919798%_
                                   _%$%hd95929802%_
                                   _%$%tl95939805%_
                                   _%$%e95949808%_
                                   _%$%hd95959812%_
                                   _%$%tl95969815%_
                                   _%__splice2180621807%_
                                   _%$%target95979818%_
                                   _%$%tl95999821%_)
                                  (_%__match2192621927%_
                                   _%$%e95889788%_
                                   _%$%hd95899792%_
                                   _%$%tl95909795%_
                                   _%$%e95919798%_
                                   _%$%hd95929802%_
                                   _%$%tl95939805%_))))
                          (_%__match2192621927%_
                           _%$%e95889788%_
                           _%$%hd95899792%_
                           _%$%tl95909795%_
                           _%$%e95919798%_
                           _%$%hd95929802%_
                           _%$%tl95939805%_))))
                   (_%__match2188821889%_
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
                             _%__splice2180221803%_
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
                                          (let ((__tmp23936
                                                 (cons _%$%lp-hd95819957%_
                                                       _%$%body95839951%_)))
                                            (declare (not safe))
                                            (_%$%loop95799944%_
                                             _%$%lp-tl95829960%_
                                             __tmp23936))))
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
                                              (_%__kont2180021801%_
                                               _%$%g95569966%_
                                               _%$%g95579968%_
                                               _%$%g95589969%_
                                               _%$%g95599970%_)
                                              (_%__match2190621907%_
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
                   (_%__match2186221863%_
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
                                                    (let ((_%__splice2180221803%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl95759935%_
                                                            '0)))
                                                      (let ((_%$%tl95789941%_
                                                             (##vector-ref
                                                              _%__splice2180221803%_
                                                              '1))
                                                            (_%$%target95769938%_
                                                             (##vector-ref
                                                              _%__splice2180221803%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl95789941%_)
                                                            (_%__match2188821889%_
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
                                                             _%__splice2180221803%_
                                                             _%$%target95769938%_
                                                             _%$%tl95789941%_)
                                                            (_%__match2190621907%_
                                                             _%$%e95609884%_
                                                             _%$%hd95619888%_
                                                             _%$%tl95629891%_
                                                             _%$%e95639894%_
                                                             _%$%hd95649898%_
                                                             _%$%tl95659901%_
                                                             _%$%e95669904%_
                                                             _%$%hd95679908%_
                                                             _%$%tl95689911%_))))
                                                    (_%__match2190621907%_
                                                     _%$%e95609884%_
                                                     _%$%hd95619888%_
                                                     _%$%tl95629891%_
                                                     _%$%e95639894%_
                                                     _%$%hd95649898%_
                                                     _%$%tl95659901%_
                                                     _%$%e95669904%_
                                                     _%$%hd95679908%_
                                                     _%$%tl95689911%_))))
                                            (_%__match2190621907%_
                                             _%$%e95609884%_
                                             _%$%hd95619888%_
                                             _%$%tl95629891%_
                                             _%$%e95639894%_
                                             _%$%hd95649898%_
                                             _%$%tl95659901%_
                                             _%$%e95669904%_
                                             _%$%hd95679908%_
                                             _%$%tl95689911%_))
                                        (_%__match2190621907%_
                                         _%$%e95609884%_
                                         _%$%hd95619888%_
                                         _%$%tl95629891%_
                                         _%$%e95639894%_
                                         _%$%hd95649898%_
                                         _%$%tl95659901%_
                                         _%$%e95669904%_
                                         _%$%hd95679908%_
                                         _%$%tl95689911%_)))
                                  (_%__match2190621907%_
                                   _%$%e95609884%_
                                   _%$%hd95619888%_
                                   _%$%tl95629891%_
                                   _%$%e95639894%_
                                   _%$%hd95649898%_
                                   _%$%tl95659901%_
                                   _%$%e95669904%_
                                   _%$%hd95679908%_
                                   _%$%tl95689911%_))))
                          (_%__match2190621907%_
                           _%$%e95609884%_
                           _%$%hd95619888%_
                           _%$%tl95629891%_
                           _%$%e95639894%_
                           _%$%hd95649898%_
                           _%$%tl95659901%_
                           _%$%e95669904%_
                           _%$%hd95679908%_
                           _%$%tl95689911%_))))
                   (_%__match2184421845%_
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
                             _%__splice2179821799%_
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
                                          (let ((__tmp23937
                                                 (cons _%$%lp-hd955210070%_
                                                       _%$%body955410064%_)))
                                            (declare (not safe))
                                            (_%$%loop955010057%_
                                             _%$%lp-tl955310073%_
                                             __tmp23937))))
                                      (let ((_%$%body955510076%_
                                             (reverse _%$%body955410064%_)))
                                        (_%__kont2179621797%_
                                         _%$%body955510076%_
                                         _%$%tl954310038%_
                                         _%$%tl954610048%_
                                         _%$%hd954510045%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop955010057%_ _%$%target954710051%_ '()))))))
              (if (gx#stx-pair? _%__stx2179321795%_)
                  (let ((_%$%e953510011%_ (gx#syntax-e _%__stx2179321795%_)))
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
                                                  (let ((_%__splice2179821799%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl954010028%_
                                                          '0)))
                                                    (let ((_%$%tl954910054%_
                                                           (##vector-ref
                                                            _%__splice2179821799%_
                                                            '1))
                                                          (_%$%target954710051%_
                                                           (##vector-ref
                                                            _%__splice2179821799%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl954910054%_)
                                                          (_%__match2184421845%_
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
                                                           _%__splice2179821799%_
                                                           _%$%target954710051%_
                                                           _%$%tl954910054%_)
                                                          (_%__match2186221863%_
                                                           _%$%e953510011%_
                                                           _%$%hd953610015%_
                                                           _%$%tl953710018%_
                                                           _%$%e953810021%_
                                                           _%$%hd953910025%_
                                                           _%$%tl954010028%_
                                                           _%$%e954110031%_
                                                           _%$%hd954210035%_
                                                           _%$%tl954310038%_))))
                                                  (_%__match2186221863%_
                                                   _%$%e953510011%_
                                                   _%$%hd953610015%_
                                                   _%$%tl953710018%_
                                                   _%$%e953810021%_
                                                   _%$%hd953910025%_
                                                   _%$%tl954010028%_
                                                   _%$%e954110031%_
                                                   _%$%hd954210035%_
                                                   _%$%tl954310038%_))))
                                          (_%__match2186221863%_
                                           _%$%e953510011%_
                                           _%$%hd953610015%_
                                           _%$%tl953710018%_
                                           _%$%e953810021%_
                                           _%$%hd953910025%_
                                           _%$%tl954010028%_
                                           _%$%e954110031%_
                                           _%$%hd954210035%_
                                           _%$%tl954310038%_))))
                                  (_%__match2192621927%_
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
                                      (let ((_g23938_
                                             (gx#syntax-split-splice
                                              _%$%tl1013410173%_
                                              '0)))
                                        (begin
                                          (let ((_g23939_
                                                 (if (##values? _g23938_)
                                                     (##values-length _g23938_)
                                                     1)))
                                            (if (not (##fx= _g23939_ 2))
                                                (error "Context expects 2 values"
                                                       _g23939_)))
                                          (let ((_%$%target1013510176%_
                                                 (##values-ref _g23938_ 0))
                                                (_%$%tl1013710179%_
                                                 (##values-ref _g23938_ 1)))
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
                            (let ((__tmp23940
                                   (cons _%$%lp-hd1014010195%_
                                         _%$%clauses1014210189%_)))
                              (declare (not safe))
                              (_%$%loop1013810182%_
                               _%$%lp-tl1014110198%_
                               __tmp23940))))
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
    (define |gerbil/core/sugar~Sugar-2[:0:]#case|
      (lambda (_%$stx10318%_)
        (let* ((_%$%g1032210346%_
                (lambda (_%$%g1032310342%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1032310342%_)))
               (_%$%g1032110429%_
                (lambda (_%$%g1032310350%_)
                  (if (gx#stx-pair? _%$%g1032310350%_)
                      (let ((_%$%e1032610353%_
                             (gx#syntax-e _%$%g1032310350%_)))
                        (let ((_%$%hd1032710357%_ (##car _%$%e1032610353%_))
                              (_%$%tl1032810360%_ (##cdr _%$%e1032610353%_)))
                          (if (gx#stx-pair? _%$%tl1032810360%_)
                              (let ((_%$%e1032910363%_
                                     (gx#syntax-e _%$%tl1032810360%_)))
                                (let ((_%$%hd1033010367%_
                                       (##car _%$%e1032910363%_))
                                      (_%$%tl1033110370%_
                                       (##cdr _%$%e1032910363%_)))
                                  (if (gx#stx-pair/null? _%$%tl1033110370%_)
                                      (let ((_g23941_
                                             (gx#syntax-split-splice
                                              _%$%tl1033110370%_
                                              '0)))
                                        (begin
                                          (let ((_g23942_
                                                 (if (##values? _g23941_)
                                                     (##values-length _g23941_)
                                                     1)))
                                            (if (not (##fx= _g23942_ 2))
                                                (error "Context expects 2 values"
                                                       _g23942_)))
                                          (let ((_%$%target1033210373%_
                                                 (##values-ref _g23941_ 0))
                                                (_%$%tl1033410376%_
                                                 (##values-ref _g23941_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1033410376%_)
                                                (letrec ((_%$%loop1033510379%_
                                                          (lambda (_%$%hd1033310383%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause1033910386%_)
                    (if (gx#stx-pair? _%$%hd1033310383%_)
                        (let ((_%$%e1033610388%_
                               (gx#syntax-e _%$%hd1033310383%_)))
                          (let ((_%$%lp-hd1033710392%_
                                 (##car _%$%e1033610388%_))
                                (_%$%lp-tl1033810395%_
                                 (##cdr _%$%e1033610388%_)))
                            (let ((__tmp23943
                                   (cons _%$%lp-hd1033710392%_
                                         _%$%clause1033910386%_)))
                              (declare (not safe))
                              (_%$%loop1033510379%_
                               _%$%lp-tl1033810395%_
                               __tmp23943))))
                        (let ((_%$%clause1034010398%_
                               (reverse _%$%clause1033910386%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons (gx#datum->syntax '#f '$e)
                                            (cons _%$%hd1033010367%_ '()))
                                      (cons (cons (gx#datum->syntax '#f '~case)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         '$e)
                                                        (foldr (lambda (_%$%g1042010423%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g1042110426%_)
                         (cons _%$%g1042010423%_ _%$%g1042110426%_))
                       '()
                       _%$%clause1034010398%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1033510379%_
                                                     _%$%target1033210373%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1032210346%_
                                                   _%$%g1032310350%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1032210346%_
                                         _%$%g1032310350%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1032210346%_ _%$%g1032310350%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1032210346%_ _%$%g1032310350%_))))))
          (declare (not safe))
          (_%$%g1032110429%_ _%$stx10318%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case|
      (lambda (_%stx10434%_)
        (letrec ((_%parse-clauses10437%_
                  (lambda (_%e12894%_ _%clauses12896%_)
                    (let _%lp12898%_ ((_%rest12901%_ _%clauses12896%_)
                                      (_%datums12903%_ '())
                                      (_%dispatch12904%_ '())
                                      (_%default12905%_ '#f))
                      (let* ((_%__stx2207122073%_ _%rest12901%_)
                             (_%$%g1290812920%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2207122073%_))))
                        (let ((_%__kont2207422075%_
                               (lambda (_%$%g1291012952%_ _%$%g1291112954%_)
                                 (let* ((_%__stx2197521977%_ _%$%g1291112954%_)
                                        (_%$%g1297213045%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2197521977%_))))
                                   (let ((_%__kont2197821979%_
                                          (lambda (_%$%g1297413402%_)
                                            (if (gx#stx-null?
                                                 _%$%g1291012952%_)
                                                (let* ((_%$%g1341713425%_
                                                        (lambda (_%$%g1341813421%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1341813421%_)))
                                                       (_%$%g1341613444%_
                                                        (lambda (_%$%g1341813429%_)
                                                          (let ((__tmp23944
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g1297413402%_
                               (cons _%$%g1341813429%_ '()))))
                    (declare (not safe))
                    (_%lp12898%_
                     '()
                     _%datums12903%_
                     _%dispatch12904%_
                     __tmp23944)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1341613444%_
                                                   _%e12894%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10434%_
                                                 _%$%g1291112954%_))))
                                         (_%__kont2198021981%_
                                          (lambda (_%$%g1298413342%_)
                                            (if (gx#stx-null?
                                                 _%$%g1291012952%_)
                                                (let ((__tmp23945
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'begin)
                                                             (foldr (lambda (_%$%g1335613359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1335713362%_)
                              (cons _%$%g1335613359%_ _%$%g1335713362%_))
                            '()
                            _%$%g1298413342%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12898%_
                                                   '()
                                                   _%datums12903%_
                                                   _%dispatch12904%_
                                                   __tmp23945))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10434%_
                                                 _%$%g1291112954%_))))
                                         (_%__kont2198421985%_
                                          (lambda (_%$%g1299713229%_
                                                   _%$%g1299813231%_)
                                            (if (null? (foldr (lambda (_%$%g1324913252%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1325013255%_)
                        (cons _%$%g1324913252%_ _%$%g1325013255%_))
                      '()
                      _%$%g1299813231%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12898%_
                                                   _%$%g1291012952%_
                                                   _%datums12903%_
                                                   _%dispatch12904%_
                                                   _%default12905%_))
                                                (let* ((_%$%g1325813266%_
                                                        (lambda (_%$%g1325913262%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1325913262%_)))
                                                       (_%$%g1325713293%_
                                                        (lambda (_%$%g1325913270%_)
                                                          (let ((__tmp23947
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (map gx#stx-e
                                    (foldr (lambda (_%$%g1328413287%_
                                                    _%$%g1328513290%_)
                                             (cons _%$%g1328413287%_
                                                   _%$%g1328513290%_))
                                           '()
                                           _%$%g1299813231%_))
                               _%datums12903%_))
                        (__tmp23946
                         (cons (cons _%$%g1299713229%_
                                     (cons _%$%g1325913270%_ '()))
                               _%dispatch12904%_)))
                    (declare (not safe))
                    (_%lp12898%_
                     _%$%g1291012952%_
                     __tmp23947
                     __tmp23946
                     _%default12905%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1325713293%_
                                                   _%e12894%_)))))
                                         (_%__kont2198821989%_
                                          (lambda (_%$%g1301713118%_
                                                   _%$%g1301813120%_)
                                            (if (null? (foldr (lambda (_%$%g1313913142%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1314013145%_)
                        (cons _%$%g1313913142%_ _%$%g1314013145%_))
                      '()
                      _%$%g1301813120%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12898%_
                                                   _%$%g1291012952%_
                                                   _%datums12903%_
                                                   _%dispatch12904%_
                                                   _%default12905%_))
                                                (let ((__tmp23949
                                                       (cons (map gx#stx-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1314713150%_ _%$%g1314813153%_)
                                   (cons _%$%g1314713150%_ _%$%g1314813153%_))
                                 '()
                                 _%$%g1301813120%_))
                     _%datums12903%_))
              (__tmp23948
               (cons (cons (gx#datum->syntax '#f 'begin)
                           (foldr (lambda (_%$%g1315513158%_ _%$%g1315613161%_)
                                    (cons _%$%g1315513158%_ _%$%g1315613161%_))
                                  '()
                                  _%$%g1301713118%_))
                     _%dispatch12904%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12898%_
                                                   _%$%g1291012952%_
                                                   __tmp23949
                                                   __tmp23948
                                                   _%default12905%_))))))
                                     (let* ((_%__match2206822069%_
                                             (lambda (_%$%e1301913052%_
                                                      _%$%hd1302013056%_
                                                      _%$%tl1302113059%_
                                                      _%__splice2199021991%_
                                                      _%$%target1302213062%_
                                                      _%$%tl1302413065%_)
                                               (letrec ((_%$%loop1302513068%_
                                                         (lambda (_%$%hd1302313072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1302913075%_)
                   (if (gx#stx-pair? _%$%hd1302313072%_)
                       (let ((_%$%e1302613077%_
                              (gx#syntax-e _%$%hd1302313072%_)))
                         (let ((_%$%lp-tl1302813084%_
                                (##cdr _%$%e1302613077%_))
                               (_%$%lp-hd1302713081%_
                                (##car _%$%e1302613077%_)))
                           (let ((__tmp23950
                                  (cons _%$%lp-hd1302713081%_
                                        _%$%datum1302913075%_)))
                             (declare (not safe))
                             (_%$%loop1302513068%_
                              _%$%lp-tl1302813084%_
                              __tmp23950))))
                       (let ((_%$%datum1303013087%_
                              (reverse _%$%datum1302913075%_)))
                         (if (gx#stx-pair/null? _%$%tl1302113059%_)
                             (let ((_%__splice2199221993%_
                                    (gx#syntax-split-splice->vector
                                     _%$%tl1302113059%_
                                     '0)))
                               (let ((_%$%tl1303313093%_
                                      (##vector-ref _%__splice2199221993%_ '1))
                                     (_%$%target1303113090%_
                                      (##vector-ref
                                       _%__splice2199221993%_
                                       '0)))
                                 (if (gx#stx-null? _%$%tl1303313093%_)
                                     (letrec ((_%$%loop1303413096%_
                                               (lambda (_%$%hd1303213100%_
                                                        _%$%body1303813103%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd1303213100%_)
                                                     (let ((_%$%e1303513105%_
                                                            (gx#syntax-e
                                                             _%$%hd1303213100%_)))
                                                       (let ((_%$%lp-tl1303713112%_
                                                              (##cdr _%$%e1303513105%_))
                                                             (_%$%lp-hd1303613109%_
                                                              (##car _%$%e1303513105%_)))
                                                         (let ((__tmp23951
                                                                (cons _%$%lp-hd1303613109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body1303813103%_)))
                   (declare (not safe))
                   (_%$%loop1303413096%_ _%$%lp-tl1303713112%_ __tmp23951))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body1303913115%_
                                                            (reverse _%$%body1303813103%_)))
                                                       (_%__kont2198821989%_
                                                        _%$%body1303913115%_
                                                        _%$%datum1303013087%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop1303413096%_
                                          _%$%target1303113090%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1297213045%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1297213045%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1302513068%_
                                                    _%$%target1302213062%_
                                                    '())))))
                                            (_%__match2205422055%_
                                             (lambda (_%$%e1299913171%_
                                                      _%$%hd1300013175%_
                                                      _%$%tl1300113178%_
                                                      _%__splice2198621987%_
                                                      _%$%target1300213181%_
                                                      _%$%tl1300413184%_)
                                               (letrec ((_%$%loop1300513187%_
                                                         (lambda (_%$%hd1300313191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1300913194%_)
                   (if (gx#stx-pair? _%$%hd1300313191%_)
                       (let ((_%$%e1300613196%_
                              (gx#syntax-e _%$%hd1300313191%_)))
                         (let ((_%$%lp-tl1300813203%_
                                (##cdr _%$%e1300613196%_))
                               (_%$%lp-hd1300713200%_
                                (##car _%$%e1300613196%_)))
                           (let ((__tmp23952
                                  (cons _%$%lp-hd1300713200%_
                                        _%$%datum1300913194%_)))
                             (declare (not safe))
                             (_%$%loop1300513187%_
                              _%$%lp-tl1300813203%_
                              __tmp23952))))
                       (let ((_%$%datum1301013206%_
                              (reverse _%$%datum1300913194%_)))
                         (if (gx#stx-pair? _%$%tl1300113178%_)
                             (let ((_%$%e1301113209%_
                                    (gx#syntax-e _%$%tl1300113178%_)))
                               (let ((_%$%tl1301313216%_
                                      (##cdr _%$%e1301113209%_))
                                     (_%$%hd1301213213%_
                                      (##car _%$%e1301113209%_)))
                                 (if (gx#identifier? _%$%hd1301213213%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/sugar~Sugar-2[1]#_g23953_|
                                          _%$%hd1301213213%_)
                                         (if (gx#stx-pair? _%$%tl1301313216%_)
                                             (let ((_%$%e1301413219%_
                                                    (gx#syntax-e
                                                     _%$%tl1301313216%_)))
                                               (let ((_%$%tl1301613226%_
                                                      (##cdr _%$%e1301413219%_))
                                                     (_%$%hd1301513223%_
                                                      (##car _%$%e1301413219%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl1301613226%_)
                                                     (_%__kont2198421985%_
                                                      _%$%hd1301513223%_
                                                      _%$%datum1301013206%_)
                                                     (_%__match2206822069%_
                                                      _%$%e1299913171%_
                                                      _%$%hd1300013175%_
                                                      _%$%tl1300113178%_
                                                      _%__splice2198621987%_
                                                      _%$%target1300213181%_
                                                      _%$%tl1300413184%_))))
                                             (_%__match2206822069%_
                                              _%$%e1299913171%_
                                              _%$%hd1300013175%_
                                              _%$%tl1300113178%_
                                              _%__splice2198621987%_
                                              _%$%target1300213181%_
                                              _%$%tl1300413184%_))
                                         (_%__match2206822069%_
                                          _%$%e1299913171%_
                                          _%$%hd1300013175%_
                                          _%$%tl1300113178%_
                                          _%__splice2198621987%_
                                          _%$%target1300213181%_
                                          _%$%tl1300413184%_))
                                     (_%__match2206822069%_
                                      _%$%e1299913171%_
                                      _%$%hd1300013175%_
                                      _%$%tl1300113178%_
                                      _%__splice2198621987%_
                                      _%$%target1300213181%_
                                      _%$%tl1300413184%_))))
                             (_%__match2206822069%_
                              _%$%e1299913171%_
                              _%$%hd1300013175%_
                              _%$%tl1300113178%_
                              _%__splice2198621987%_
                              _%$%target1300213181%_
                              _%$%tl1300413184%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1300513187%_
                                                    _%$%target1300213181%_
                                                    '())))))
                                            (_%__match2204622047%_
                                             (lambda (_%$%e1299913171%_
                                                      _%$%hd1300013175%_
                                                      _%$%tl1300113178%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%hd1300013175%_)
                                                   (let ((_%__splice2198621987%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%hd1300013175%_
                                                           '0)))
                                                     (let ((_%$%tl1300413184%_
                                                            (##vector-ref
                                                             _%__splice2198621987%_
                                                             '1))
                                                           (_%$%target1300213181%_
                                                            (##vector-ref
                                                             _%__splice2198621987%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1300413184%_)
                                                           (_%__match2205422055%_
                                                            _%$%e1299913171%_
                                                            _%$%hd1300013175%_
                                                            _%$%tl1300113178%_
                                                            _%__splice2198621987%_
                                                            _%$%target1300213181%_
                                                            _%$%tl1300413184%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g1297213045%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g1297213045%_)))))
                                            (_%__match2204022041%_
                                             (lambda (_%$%e1298513304%_
                                                      _%$%hd1298613308%_
                                                      _%$%tl1298713311%_
                                                      _%__splice2198221983%_
                                                      _%$%target1298813314%_
                                                      _%$%tl1299013317%_)
                                               (letrec ((_%$%loop1299113320%_
                                                         (lambda (_%$%hd1298913324%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body1299513327%_)
                   (if (gx#stx-pair? _%$%hd1298913324%_)
                       (let ((_%$%e1299213329%_
                              (gx#syntax-e _%$%hd1298913324%_)))
                         (let ((_%$%lp-tl1299413336%_
                                (##cdr _%$%e1299213329%_))
                               (_%$%lp-hd1299313333%_
                                (##car _%$%e1299213329%_)))
                           (let ((__tmp23954
                                  (cons _%$%lp-hd1299313333%_
                                        _%$%body1299513327%_)))
                             (declare (not safe))
                             (_%$%loop1299113320%_
                              _%$%lp-tl1299413336%_
                              __tmp23954))))
                       (let ((_%$%body1299613339%_
                              (reverse _%$%body1299513327%_)))
                         (_%__kont2198021981%_ _%$%body1299613339%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1299113320%_
                                                    _%$%target1298813314%_
                                                    '())))))
                                            (_%__match2203222033%_
                                             (lambda (_%$%e1298513304%_
                                                      _%$%hd1298613308%_
                                                      _%$%tl1298713311%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%tl1298713311%_)
                                                   (let ((_%__splice2198221983%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%tl1298713311%_
                                                           '0)))
                                                     (let ((_%$%tl1299013317%_
                                                            (##vector-ref
                                                             _%__splice2198221983%_
                                                             '1))
                                                           (_%$%target1298813314%_
                                                            (##vector-ref
                                                             _%__splice2198221983%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1299013317%_)
                                                           (_%__match2204022041%_
                                                            _%$%e1298513304%_
                                                            _%$%hd1298613308%_
                                                            _%$%tl1298713311%_
                                                            _%__splice2198221983%_
                                                            _%$%target1298813314%_
                                                            _%$%tl1299013317%_)
                                                           (_%__match2204622047%_
                                                            _%$%e1298513304%_
                                                            _%$%hd1298613308%_
                                                            _%$%tl1298713311%_))))
                                                   (_%__match2204622047%_
                                                    _%$%e1298513304%_
                                                    _%$%hd1298613308%_
                                                    _%$%tl1298713311%_)))))
                                       (if (gx#stx-pair? _%__stx2197521977%_)
                                           (let ((_%$%e1297513372%_
                                                  (gx#syntax-e
                                                   _%__stx2197521977%_)))
                                             (let ((_%$%tl1297713379%_
                                                    (##cdr _%$%e1297513372%_))
                                                   (_%$%hd1297613376%_
                                                    (##car _%$%e1297513372%_)))
                                               (if (gx#identifier?
                                                    _%$%hd1297613376%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/sugar~Sugar-2[1]#_g23955_|
                                                        _%$%hd1297613376%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl1297713379%_)
                                                           (let ((_%$%e1297813382%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl1297713379%_)))
                     (let ((_%$%tl1298013389%_ (##cdr _%$%e1297813382%_))
                           (_%$%hd1297913386%_ (##car _%$%e1297813382%_)))
                       (if (gx#identifier? _%$%hd1297913386%_)
                           (if (gx#free-identifier=?
                                |gerbil/core/sugar~Sugar-2[1]#_g23956_|
                                _%$%hd1297913386%_)
                               (if (gx#stx-pair? _%$%tl1298013389%_)
                                   (let ((_%$%e1298113392%_
                                          (gx#syntax-e _%$%tl1298013389%_)))
                                     (let ((_%$%tl1298313399%_
                                            (##cdr _%$%e1298113392%_))
                                           (_%$%hd1298213396%_
                                            (##car _%$%e1298113392%_)))
                                       (if (gx#stx-null? _%$%tl1298313399%_)
                                           (_%__kont2197821979%_
                                            _%$%hd1298213396%_)
                                           (_%__match2203222033%_
                                            _%$%e1297513372%_
                                            _%$%hd1297613376%_
                                            _%$%tl1297713379%_))))
                                   (_%__match2203222033%_
                                    _%$%e1297513372%_
                                    _%$%hd1297613376%_
                                    _%$%tl1297713379%_))
                               (_%__match2203222033%_
                                _%$%e1297513372%_
                                _%$%hd1297613376%_
                                _%$%tl1297713379%_))
                           (_%__match2203222033%_
                            _%$%e1297513372%_
                            _%$%hd1297613376%_
                            _%$%tl1297713379%_))))
                   (_%__match2203222033%_
                    _%$%e1297513372%_
                    _%$%hd1297613376%_
                    _%$%tl1297713379%_))
               (_%__match2204622047%_
                _%$%e1297513372%_
                _%$%hd1297613376%_
                _%$%tl1297713379%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match2204622047%_
                                                    _%$%e1297513372%_
                                                    _%$%hd1297613376%_
                                                    _%$%tl1297713379%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g1297213045%_))))))))
                              (_%__kont2207622077%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (_%check-duplicate-datums10439%_
                                    _%datums12903%_))
                                 (values (reverse _%datums12903%_)
                                         (reverse _%dispatch12904%_)
                                         (let ((_%$e12931%_ _%default12905%_))
                                           (if _%$e12931%_
                                               _%$e12931%_
                                               '#!void))))))
                          (let ((_%$%g1290712935%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx2207122073%_)
                                       (_%__kont2207622077%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1290812920%_))))))
                            (if (gx#stx-pair? _%__stx2207122073%_)
                                (let ((_%$%e1291212942%_
                                       (gx#syntax-e _%__stx2207122073%_)))
                                  (let ((_%$%tl1291412949%_
                                         (##cdr _%$%e1291212942%_))
                                        (_%$%hd1291312946%_
                                         (##car _%$%e1291212942%_)))
                                    (_%__kont2207422075%_
                                     _%$%tl1291412949%_
                                     _%$%hd1291312946%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1290712935%_)))))))))
                 (_%check-duplicate-datums10439%_
                  (lambda (_%datums12882%_)
                    (let ((_%ht12885%_ (make-hash-table)))
                      (for-each
                       (lambda (_%lst12888%_)
                         (for-each
                          (lambda (_%datum12891%_)
                            (if (hash-get _%ht12885%_ _%datum12891%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Duplicate datum"
                                 _%stx10434%_
                                 _%datum12891%_)
                                (hash-put! _%ht12885%_ _%datum12891%_ '#t)))
                          _%lst12888%_))
                       _%datums12882%_))))
                 (_%count-datums10440%_
                  (lambda (_%datums12875%_)
                    (foldl (lambda (_%lst12878%_ _%r12880%_)
                             (+ (length _%lst12878%_) _%r12880%_))
                           '0
                           _%datums12875%_)))
                 (_%symbolic-datums?10441%_
                  (lambda (_%datums12869%_)
                    (andmap (lambda (_%lst12872%_)
                              (andmap symbol? _%lst12872%_))
                            _%datums12869%_)))
                 (_%char-datums?10442%_
                  (lambda (_%datums12863%_)
                    (andmap (lambda (_%lst12866%_) (andmap char? _%lst12866%_))
                            _%datums12863%_)))
                 (_%fixnum-datums?10443%_
                  (lambda (_%datums12857%_)
                    (andmap (lambda (_%lst12860%_)
                              (andmap fixnum? _%lst12860%_))
                            _%datums12857%_)))
                 (_%eq-datums?10444%_
                  (lambda (_%datums12840%_)
                    (andmap (lambda (_%lst12843%_)
                              (andmap (lambda (_%x12846%_)
                                        (let ((_%$e12849%_
                                               (symbol? _%x12846%_)))
                                          (if _%$e12849%_
                                              _%$e12849%_
                                              (let ((_%$e12853%_
                                                     (keyword? _%x12846%_)))
                                                (if _%$e12853%_
                                                    _%$e12853%_
                                                    (immediate?
                                                     _%x12846%_))))))
                                      _%lst12843%_))
                            _%datums12840%_)))
                 (_%generate-simple-case10445%_
                  (lambda (_%e12606%_
                           _%datums12608%_
                           _%dispatch12609%_
                           _%default12610%_)
                    (let* ((_%$%g1261212620%_
                            (lambda (_%$%g1261312616%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1261312616%_)))
                           (_%$%g1261112836%_
                            (lambda (_%$%g1261312624%_)
                              (let _%recur12639%_ ((_%datums12642%_
                                                    _%datums12608%_)
                                                   (_%dispatch12644%_
                                                    _%dispatch12609%_))
                                (let* ((_%__stx2208922091%_ _%datums12642%_)
                                       (_%$%g1264712668%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx2208922091%_))))
                                  (let ((_%__kont2209222093%_
                                         (lambda (_%$%g1264912724%_
                                                  _%$%g1265012726%_)
                                           (let* ((_%$%g1274612758%_
                                                   (lambda (_%$%g1274712754%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g1274712754%_)))
                                                  (_%$%g1274512828%_
                                                   (lambda (_%$%g1274712762%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g1274712762%_)
                                                         (let ((_%$%e1275012765%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1274712762%_)))
                   (let ((_%$%hd1275112769%_ (##car _%$%e1275012765%_))
                         (_%$%tl1275212772%_ (##cdr _%$%e1275012765%_)))
                     (let* ((_%$%g1278912797%_
                             (lambda (_%$%g1279012793%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1279012793%_)))
                            (_%$%g1278812824%_
                             (lambda (_%$%g1279012801%_)
                               (cons (gx#datum->syntax '#f 'if)
                                     (cons (cons (gx#datum->syntax '#f 'or)
                                                 (foldr (lambda (_%$%g1281512818%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1281612821%_)
                  (cons (cons (gx#datum->syntax '#f '~case-test)
                              (cons _%$%g1281512818%_
                                    (cons _%$%g1261312624%_ '())))
                        _%$%g1281612821%_))
                '()
                _%$%g1265012726%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%hd1275112769%_
                                                 (cons _%$%g1279012801%_
                                                       '()))))))
                            (__tmp23957
                             (let ()
                               (declare (not safe))
                               (_%recur12639%_
                                _%$%g1264912724%_
                                _%$%tl1275212772%_))))
                       (declare (not safe))
                       (_%$%g1278812824%_ __tmp23957))))
                 (let ()
                   (declare (not safe))
                   (_%$%g1274612758%_ _%$%g1274712762%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g1274512828%_
                                              _%dispatch12644%_))))
                                        (_%__kont2209622097%_
                                         (lambda () _%default12610%_)))
                                    (let ((_%__match2211222113%_
                                           (lambda (_%$%e1265112686%_
                                                    _%$%hd1265212690%_
                                                    _%$%tl1265312693%_
                                                    _%__splice2209422095%_
                                                    _%$%target1265412696%_
                                                    _%$%tl1265612699%_)
                                             (letrec ((_%$%loop1265712702%_
                                                       (lambda (_%$%hd1265512706%_
                                                                _%$%datum1266112709%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1265512706%_)
                                                             (let ((_%$%e1265812711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1265512706%_)))
                       (let ((_%$%lp-tl1266012718%_ (##cdr _%$%e1265812711%_))
                             (_%$%lp-hd1265912715%_ (##car _%$%e1265812711%_)))
                         (let ((__tmp23958
                                (cons _%$%lp-hd1265912715%_
                                      _%$%datum1266112709%_)))
                           (declare (not safe))
                           (_%$%loop1265712702%_
                            _%$%lp-tl1266012718%_
                            __tmp23958))))
                     (let ((_%$%datum1266212721%_
                            (reverse _%$%datum1266112709%_)))
                       (declare (not safe))
                       (_%__kont2209222093%_
                        _%$%tl1265312693%_
                        _%$%datum1266212721%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1265712702%_
                                                  _%$%target1265412696%_
                                                  '()))))))
                                      (if (gx#stx-pair? _%__stx2208922091%_)
                                          (let ((_%$%e1265112686%_
                                                 (gx#syntax-e
                                                  _%__stx2208922091%_)))
                                            (let ((_%$%tl1265312693%_
                                                   (##cdr _%$%e1265112686%_))
                                                  (_%$%hd1265212690%_
                                                   (##car _%$%e1265112686%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd1265212690%_)
                                                  (let ((_%__splice2209422095%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd1265212690%_
                                                          '0)))
                                                    (let ((_%$%tl1265612699%_
                                                           (##vector-ref
                                                            _%__splice2209422095%_
                                                            '1))
                                                          (_%$%target1265412696%_
                                                           (##vector-ref
                                                            _%__splice2209422095%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1265612699%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match2211222113%_
                                                             _%$%e1265112686%_
                                                             _%$%hd1265212690%_
                                                             _%$%tl1265312693%_
                                                             _%__splice2209422095%_
                                                             _%$%target1265412696%_
                                                             _%$%tl1265612699%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont2209622097%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2209622097%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2209622097%_))))))))))
                      (declare (not safe))
                      (_%$%g1261112836%_ _%e12606%_))))
                 (_%datum-dispatch-index10446%_
                  (lambda (_%datums12480%_)
                    (let _%lp12483%_ ((_%rest12486%_ _%datums12480%_)
                                      (_%ix12488%_ '0)
                                      (_%r12489%_ '()))
                      (let* ((_%__stx2211522117%_ _%rest12486%_)
                             (_%$%g1249212513%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2211522117%_))))
                        (let ((_%__kont2211822119%_
                               (lambda (_%$%g1249412569%_ _%$%g1249512571%_)
                                 (let ((__tmp23960 (fx1+ _%ix12488%_))
                                       (__tmp23959
                                        (foldl (lambda (_%x12590%_ _%r12592%_)
                                                 (cons (cons _%x12590%_
                                                             _%ix12488%_)
                                                       _%r12592%_))
                                               _%r12489%_
                                               (foldr (lambda (_%$%g1259312596%_
                                                               _%$%g1259412599%_)
                                                        (cons _%$%g1259312596%_
                                                              _%$%g1259412599%_))
                                                      '()
                                                      _%$%g1249512571%_))))
                                   (declare (not safe))
                                   (_%lp12483%_
                                    _%$%g1249412569%_
                                    __tmp23960
                                    __tmp23959))))
                              (_%__kont2212222123%_ (lambda () _%r12489%_)))
                          (let ((_%__match2213822139%_
                                 (lambda (_%$%e1249612531%_
                                          _%$%hd1249712535%_
                                          _%$%tl1249812538%_
                                          _%__splice2212022121%_
                                          _%$%target1249912541%_
                                          _%$%tl1250112544%_)
                                   (letrec ((_%$%loop1250212547%_
                                             (lambda (_%$%hd1250012551%_
                                                      _%$%datum1250612554%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd1250012551%_)
                                                   (let ((_%$%e1250312556%_
                                                          (gx#syntax-e
                                                           _%$%hd1250012551%_)))
                                                     (let ((_%$%lp-tl1250512563%_
                                                            (##cdr _%$%e1250312556%_))
                                                           (_%$%lp-hd1250412560%_
                                                            (##car _%$%e1250312556%_)))
                                                       (let ((__tmp23961
                                                              (cons _%$%lp-hd1250412560%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%datum1250612554%_)))
                 (declare (not safe))
                 (_%$%loop1250212547%_ _%$%lp-tl1250512563%_ __tmp23961))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%datum1250712566%_
                                                          (reverse _%$%datum1250612554%_)))
                                                     (_%__kont2211822119%_
                                                      _%$%tl1249812538%_
                                                      _%$%datum1250712566%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop1250212547%_
                                        _%$%target1249912541%_
                                        '()))))))
                            (if (gx#stx-pair? _%__stx2211522117%_)
                                (let ((_%$%e1249612531%_
                                       (gx#syntax-e _%__stx2211522117%_)))
                                  (let ((_%$%tl1249812538%_
                                         (##cdr _%$%e1249612531%_))
                                        (_%$%hd1249712535%_
                                         (##car _%$%e1249612531%_)))
                                    (if (gx#stx-pair/null? _%$%hd1249712535%_)
                                        (let ((_%__splice2212022121%_
                                               (gx#syntax-split-splice->vector
                                                _%$%hd1249712535%_
                                                '0)))
                                          (let ((_%$%tl1250112544%_
                                                 (##vector-ref
                                                  _%__splice2212022121%_
                                                  '1))
                                                (_%$%target1249912541%_
                                                 (##vector-ref
                                                  _%__splice2212022121%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl1250112544%_)
                                                (_%__match2213822139%_
                                                 _%$%e1249612531%_
                                                 _%$%hd1249712535%_
                                                 _%$%tl1249812538%_
                                                 _%__splice2212022121%_
                                                 _%$%target1249912541%_
                                                 _%$%tl1250112544%_)
                                                (_%__kont2212222123%_))))
                                        (_%__kont2212222123%_))))
                                (_%__kont2212222123%_))))))))
                 (_%duplicate-indexes?10447%_
                  (lambda (_%xs12461%_)
                    (let ((_%ht12464%_ (make-hash-table-eq)))
                      (let _%lp12467%_ ((_%rest12470%_ _%xs12461%_))
                        (if (pair? _%rest12470%_)
                            (let* ((_%ix12473%_ (##car _%rest12470%_))
                                   (_%$e12476%_
                                    (hash-get _%ht12464%_ _%ix12473%_)))
                              (if _%$e12476%_
                                  _%$e12476%_
                                  (begin
                                    (hash-put! _%ht12464%_ _%ix12473%_ '#t)
                                    (let ((__tmp23962 (##cdr _%rest12470%_)))
                                      (declare (not safe))
                                      (_%lp12467%_ __tmp23962)))))
                            '#f)))))
                 (_%generate-hash-dispatch-table10448%_
                  (lambda (_%indexes12430%_ _%hash-e12432%_)
                    (let _%lp12434%_ ((_%len12437%_
                                       (let ((_g20738_ '2)
                                             (_g20739_
                                              (length _%indexes12430%_)))
                                         (let ((_g20740_
                                                (##fx*? _g20738_ _g20739_)))
                                           (if _g20740_
                                               _g20740_
                                               (* _g20738_ _g20739_))))))
                      (let* ((_%hs12443%_
                              (map (lambda (_%x12440%_)
                                     (_%hash-e12432%_ (car _%x12440%_)))
                                   _%indexes12430%_))
                             (_%xs12449%_
                              (map (lambda (_%h12446%_)
                                     (fxmodulo _%h12446%_ _%len12437%_))
                                   _%hs12443%_)))
                        (if (let ()
                              (declare (not safe))
                              (_%duplicate-indexes?10447%_ _%xs12449%_))
                            (if (< _%len12437%_ '131072)
                                (let ((__tmp23963
                                       (##fxquotient
                                        (fx* _%len12437%_ '3)
                                        '2)))
                                  (declare (not safe))
                                  (_%lp12434%_ __tmp23963))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Cannot create perfect dispatch table"
                                 _%stx10434%_
                                 _%indexes12430%_))
                            (let ((_%tab12454%_
                                   (make-vector _%len12437%_ '#f)))
                              (for-each
                               (lambda (_%entry12457%_ _%x12459%_)
                                 (vector-set!
                                  _%tab12454%_
                                  _%x12459%_
                                  _%entry12457%_))
                               _%indexes12430%_
                               _%xs12449%_)
                              _%tab12454%_))))))
                 (_%generate-symbolic-dispatch10449%_
                  (lambda (_%e12035%_
                           _%datums12037%_
                           _%dispatch12038%_
                           _%default12039%_)
                    (let* ((_%indexes12041%_
                            (let ()
                              (declare (not safe))
                              (_%datum-dispatch-index10446%_ _%datums12037%_)))
                           (_%tab12044%_
                            (let ()
                              (declare (not safe))
                              (_%generate-hash-dispatch-table10448%_
                               _%indexes12041%_
                               symbol-hash))))
                      (if (##fx= (length _%dispatch12038%_) '1)
                          (let* ((_%tab12052%_
                                  (vector-map
                                   (lambda (_%x12049%_)
                                     (if _%x12049%_ (car _%x12049%_) '#f))
                                   _%tab12044%_))
                                 (_%$%g1205512093%_
                                  (lambda (_%$%g1205612089%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g1205612089%_)))
                                 (_%$%g1205412224%_
                                  (lambda (_%$%g1205612097%_)
                                    (if (gx#stx-pair? _%$%g1205612097%_)
                                        (let ((_%$%e1206412100%_
                                               (gx#syntax-e
                                                _%$%g1205612097%_)))
                                          (let ((_%$%hd1206512104%_
                                                 (##car _%$%e1206412100%_))
                                                (_%$%tl1206612107%_
                                                 (##cdr _%$%e1206412100%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl1206612107%_)
                                                (let ((_%$%e1206712110%_
                                                       (gx#syntax-e
                                                        _%$%tl1206612107%_)))
                                                  (let ((_%$%hd1206812114%_
                                                         (##car _%$%e1206712110%_))
                                                        (_%$%tl1206912117%_
                                                         (##cdr _%$%e1206712110%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl1206912117%_)
                                                        (let ((_%$%e1207012120%_
                                                               (gx#syntax-e
                                                                _%$%tl1206912117%_)))
                                                          (let ((_%$%hd1207112124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1207012120%_))
                        (_%$%tl1207212127%_ (##cdr _%$%e1207012120%_)))
                    (if (gx#stx-pair? _%$%tl1207212127%_)
                        (let ((_%$%e1207312130%_
                               (gx#syntax-e _%$%tl1207212127%_)))
                          (let ((_%$%hd1207412134%_ (##car _%$%e1207312130%_))
                                (_%$%tl1207512137%_ (##cdr _%$%e1207312130%_)))
                            (if (gx#stx-pair? _%$%hd1207412134%_)
                                (let ((_%$%e1207612140%_
                                       (gx#syntax-e _%$%hd1207412134%_)))
                                  (let ((_%$%hd1207712144%_
                                         (##car _%$%e1207612140%_))
                                        (_%$%tl1207812147%_
                                         (##cdr _%$%e1207612140%_)))
                                    (if (gx#stx-null? _%$%tl1207812147%_)
                                        (if (gx#stx-pair? _%$%tl1207512137%_)
                                            (let ((_%$%e1207912150%_
                                                   (gx#syntax-e
                                                    _%$%tl1207512137%_)))
                                              (let ((_%$%hd1208012154%_
                                                     (##car _%$%e1207912150%_))
                                                    (_%$%tl1208112157%_
                                                     (##cdr _%$%e1207912150%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1208112157%_)
                                                    (let ((_%$%e1208212160%_
                                                           (gx#syntax-e
                                                            _%$%tl1208112157%_)))
                                                      (let ((_%$%hd1208312164%_
                                                             (##car _%$%e1208212160%_))
                                                            (_%$%tl1208412167%_
                                                             (##cdr _%$%e1208212160%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1208412167%_)
                                                            (let ((_%$%e1208512170%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1208412167%_)))
                      (let ((_%$%hd1208612174%_ (##car _%$%e1208512170%_))
                            (_%$%tl1208712177%_ (##cdr _%$%e1208512170%_)))
                        (if (gx#stx-null? _%$%tl1208712177%_)
                            (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (cons _%$%hd1206812114%_
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'lambda)
                        (cons '() (cons _%$%hd1208012154%_ '())))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1207112124%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%hd1208312164%_ '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'symbol?)
                        (cons _%$%hd1206512104%_ '()))
                  (cons (cons (gx#datum->syntax '#f 'let*)
                              (cons (cons (cons (gx#datum->syntax '#f 'h)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##symbol-hash)
                                                            (cons _%$%hd1206512104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'ix)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '##fxmodulo)
                          (cons (gx#datum->syntax '#f 'h)
                                (cons _%$%hd1208612174%_ '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '##vector-ref)
                                (cons _%$%hd1207112124%_
                                      (cons (gx#datum->syntax '#f 'ix) '())))
                          '()))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (cons (cons (gx#datum->syntax '#f 'if)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'eq?)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'q)
                          (cons _%$%hd1206512104%_ '())))
              (cons _%$%hd1207712144%_
                    (cons (cons _%$%hd1206812114%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1206812114%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (let ()
                              (declare (not safe))
                              (_%$%g1205512093%_ _%$%g1205612097%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1205512093%_ _%$%g1205612097%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1205512093%_
                                                       _%$%g1205612097%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1205512093%_
                                               _%$%g1205612097%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1205512093%_
                                           _%$%g1205612097%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1205512093%_ _%$%g1205612097%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1205512093%_ _%$%g1205612097%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g1205512093%_ _%$%g1205612097%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1205512093%_
                                                   _%$%g1205612097%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1205512093%_
                                           _%$%g1205612097%_)))))
                                 (__tmp23964
                                  (list _%e12035%_
                                        (gx#genident 'default)
                                        (gx#genident 'table)
                                        _%dispatch12038%_
                                        _%default12039%_
                                        _%tab12052%_
                                        (##vector-length _%tab12052%_))))
                            (declare (not safe))
                            (_%$%g1205412224%_ __tmp23964))
                          (let* ((_%$%g1222812272%_
                                  (lambda (_%$%g1222912268%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g1222912268%_)))
                                 (_%$%g1222712426%_
                                  (lambda (_%$%g1222912276%_)
                                    (if (gx#stx-pair? _%$%g1222912276%_)
                                        (let ((_%$%e1223712279%_
                                               (gx#syntax-e
                                                _%$%g1222912276%_)))
                                          (let ((_%$%hd1223812283%_
                                                 (##car _%$%e1223712279%_))
                                                (_%$%tl1223912286%_
                                                 (##cdr _%$%e1223712279%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl1223912286%_)
                                                (let ((_%$%e1224012289%_
                                                       (gx#syntax-e
                                                        _%$%tl1223912286%_)))
                                                  (let ((_%$%hd1224112293%_
                                                         (##car _%$%e1224012289%_))
                                                        (_%$%tl1224212296%_
                                                         (##cdr _%$%e1224012289%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl1224212296%_)
                                                        (let ((_%$%e1224312299%_
                                                               (gx#syntax-e
                                                                _%$%tl1224212296%_)))
                                                          (let ((_%$%hd1224412303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1224312299%_))
                        (_%$%tl1224512306%_ (##cdr _%$%e1224312299%_)))
                    (if (gx#stx-pair? _%$%tl1224512306%_)
                        (let ((_%$%e1224612309%_
                               (gx#syntax-e _%$%tl1224512306%_)))
                          (let ((_%$%hd1224712313%_ (##car _%$%e1224612309%_))
                                (_%$%tl1224812316%_ (##cdr _%$%e1224612309%_)))
                            (if (gx#stx-pair/null? _%$%hd1224712313%_)
                                (let ((_g23965_
                                       (gx#syntax-split-splice
                                        _%$%hd1224712313%_
                                        '0)))
                                  (begin
                                    (let ((_g23966_
                                           (if (##values? _g23965_)
                                               (##values-length _g23965_)
                                               1)))
                                      (if (not (##fx= _g23966_ 2))
                                          (error "Context expects 2 values"
                                                 _g23966_)))
                                    (let ((_%$%target1224912319%_
                                           (##values-ref _g23965_ 0))
                                          (_%$%tl1225112322%_
                                           (##values-ref _g23965_ 1)))
                                      (if (gx#stx-null? _%$%tl1225112322%_)
                                          (letrec ((_%$%loop1225212325%_
                                                    (lambda (_%$%hd1225012329%_
                                                             _%$%dispatch1225612332%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd1225012329%_)
                                                          (let ((_%$%e1225312334%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd1225012329%_)))
                    (let ((_%$%lp-hd1225412338%_ (##car _%$%e1225312334%_))
                          (_%$%lp-tl1225512341%_ (##cdr _%$%e1225312334%_)))
                      (let ((__tmp23967
                             (cons _%$%lp-hd1225412338%_
                                   _%$%dispatch1225612332%_)))
                        (declare (not safe))
                        (_%$%loop1225212325%_
                         _%$%lp-tl1225512341%_
                         __tmp23967))))
                  (let ((_%$%dispatch1225712344%_
                         (reverse _%$%dispatch1225612332%_)))
                    (if (gx#stx-pair? _%$%tl1224812316%_)
                        (let ((_%$%e1225812347%_
                               (gx#syntax-e _%$%tl1224812316%_)))
                          (let ((_%$%hd1225912351%_ (##car _%$%e1225812347%_))
                                (_%$%tl1226012354%_ (##cdr _%$%e1225812347%_)))
                            (if (gx#stx-pair? _%$%tl1226012354%_)
                                (let ((_%$%e1226112357%_
                                       (gx#syntax-e _%$%tl1226012354%_)))
                                  (let ((_%$%hd1226212361%_
                                         (##car _%$%e1226112357%_))
                                        (_%$%tl1226312364%_
                                         (##cdr _%$%e1226112357%_)))
                                    (if (gx#stx-pair? _%$%tl1226312364%_)
                                        (let ((_%$%e1226412367%_
                                               (gx#syntax-e
                                                _%$%tl1226312364%_)))
                                          (let ((_%$%hd1226512371%_
                                                 (##car _%$%e1226412367%_))
                                                (_%$%tl1226612374%_
                                                 (##cdr _%$%e1226412367%_)))
                                            (if (gx#stx-null?
                                                 _%$%tl1226612374%_)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'let)
                                                      (cons (cons (cons _%$%hd1224112293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'lambda)
                                            (cons '()
                                                  (cons _%$%hd1225912351%_
                                                        '())))
                                      '()))
                          (cons (cons _%$%hd1224412303%_
                                      (cons (cons (gx#datum->syntax '#f 'quote)
                                                  (cons _%$%hd1226212361%_
                                                        '()))
                                            '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'if)
                                (cons (cons (gx#datum->syntax '#f 'symbol?)
                                            (cons _%$%hd1223812283%_ '()))
                                      (cons (cons (gx#datum->syntax '#f 'let*)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (cons (gx#datum->syntax '#f '##symbol-hash)
                                        (cons _%$%hd1223812283%_ '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'ix)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##fxmodulo)
                                              (cons (gx#datum->syntax '#f 'h)
                                                    (cons _%$%hd1226512371%_
                                                          '())))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-ref)
                                                    (cons _%$%hd1224412303%_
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
                                                           '#f
                                                           'eq?)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##car)
                              (cons (gx#datum->syntax '#f 'q) '()))
                        (cons _%$%hd1223812283%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (gx#datum->syntax '#f 'x)
                                    (cons (cons (gx#datum->syntax '#f '##cdr)
                                                (cons (gx#datum->syntax '#f 'q)
                                                      '()))
                                          '()))
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '~case-dispatch)
                                          (cons (gx#datum->syntax '#f 'x)
                                                (foldr (lambda (_%$%g1241712420%_
                                                                _%$%g1241812423%_)
                                                         (cons _%$%g1241712420%_
                                                               _%$%g1241812423%_))
                                                       '()
                                                       _%$%dispatch1225712344%_)))
                                    '())))
                  (cons (cons _%$%hd1224112293%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd1224112293%_ '())
                                              '()))))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons _%$%hd1224112293%_ '())
                                                  '()))))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1222812272%_
                                                   _%$%g1222912276%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1222812272%_
                                           _%$%g1222912276%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1222812272%_ _%$%g1222912276%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1222812272%_ _%$%g1222912276%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop1225212325%_
                                               _%$%target1224912319%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1222812272%_
                                             _%$%g1222912276%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1222812272%_ _%$%g1222912276%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1222812272%_ _%$%g1222912276%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g1222812272%_ _%$%g1222912276%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1222812272%_
                                                   _%$%g1222912276%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1222812272%_
                                           _%$%g1222912276%_)))))
                                 (__tmp23968
                                  (list _%e12035%_
                                        (gx#genident 'default)
                                        (gx#genident 'table)
                                        _%dispatch12038%_
                                        _%default12039%_
                                        _%tab12044%_
                                        (vector-length _%tab12044%_))))
                            (declare (not safe))
                            (_%$%g1222712426%_ __tmp23968))))))
                 (_%max-char10450%_
                  (lambda (_%datums12024%_)
                    (foldl (lambda (_%lst12027%_ _%r12029%_)
                             (foldl (lambda (_%char12031%_ _%r12033%_)
                                      (max (char->integer _%char12031%_)
                                           _%r12033%_))
                                    _%r12029%_
                                    _%lst12027%_))
                           '0
                           _%datums12024%_)))
                 (_%generate-char-dispatch-table10451%_
                  (lambda (_%indexes12003%_)
                    (let* ((_%ixs12009%_
                            (map (lambda (_%x12006%_)
                                   (char->integer (car _%x12006%_)))
                                 _%indexes12003%_))
                           (_%len12012%_ (fx1+ (foldl max '0 _%ixs12009%_)))
                           (_%vec12015%_ (make-vector _%len12012%_ '#f)))
                      (for-each
                       (lambda (_%entry12020%_ _%x12022%_)
                         (vector-set!
                          _%vec12015%_
                          _%x12022%_
                          (cdr _%entry12020%_)))
                       _%indexes12003%_
                       _%ixs12009%_)
                      _%vec12015%_)))
                 (_%simple-char-range?10452%_
                  (lambda (_%tab11979%_)
                    (let ((_%end11982%_ (vector-length _%tab11979%_)))
                      (let _%lp11985%_ ((_%i11988%_ '0))
                        (let ((_%ix11991%_
                               (vector-ref _%tab11979%_ _%i11988%_)))
                          (if _%ix11991%_
                              (let _%lp211994%_ ((_%i11997%_
                                                  (fx1+ _%i11988%_)))
                                (if (fx< _%i11997%_ _%end11982%_)
                                    (let ((_%ix*12000%_
                                           (vector-ref
                                            _%tab11979%_
                                            _%i11997%_)))
                                      (if (eq? _%ix11991%_ _%ix*12000%_)
                                          (let ((__tmp23969 (fx1+ _%i11997%_)))
                                            (declare (not safe))
                                            (_%lp211994%_ __tmp23969))
                                          '#f))
                                    '#t))
                              (let ((__tmp23970 (fx1+ _%i11988%_)))
                                (declare (not safe))
                                (_%lp11985%_ __tmp23970))))))))
                 (_%char-range-start10453%_
                  (lambda (_%tab11970%_)
                    (let _%lp11973%_ ((_%i11976%_ '0))
                      (if (vector-ref _%tab11970%_ _%i11976%_)
                          _%i11976%_
                          (let ((__tmp23971 (fx1+ _%i11976%_)))
                            (declare (not safe))
                            (_%lp11973%_ __tmp23971))))))
                 (_%generate-char-dispatch10454%_
                  (lambda (_%e11595%_
                           _%datums11597%_
                           _%dispatch11598%_
                           _%default11599%_)
                    (if (< (let ()
                             (declare (not safe))
                             (_%max-char10450%_ _%datums11597%_))
                           '128)
                        (let* ((_%indexes11601%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10446%_
                                   _%datums11597%_)))
                               (_%tab11604%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-char-dispatch-table10451%_
                                   _%indexes11601%_))))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-char-range?10452%_ _%tab11604%_))
                              (let ((_%start11609%_
                                     (let ()
                                       (declare (not safe))
                                       (_%char-range-start10453%_
                                        _%tab11604%_)))
                                    (_%end11611%_
                                     (##vector-length _%tab11604%_)))
                                (let* ((_%$%g1161311647%_
                                        (lambda (_%$%g1161411643%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1161411643%_)))
                                       (_%$%g1161211764%_
                                        (lambda (_%$%g1161411651%_)
                                          (if (gx#stx-pair? _%$%g1161411651%_)
                                              (let ((_%$%e1162111654%_
                                                     (gx#syntax-e
                                                      _%$%g1161411651%_)))
                                                (let ((_%$%hd1162211658%_
                                                       (##car _%$%e1162111654%_))
                                                      (_%$%tl1162311661%_
                                                       (##cdr _%$%e1162111654%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1162311661%_)
                                                      (let ((_%$%e1162411664%_
                                                             (gx#syntax-e
                                                              _%$%tl1162311661%_)))
                                                        (let ((_%$%hd1162511668%_
                                                               (##car _%$%e1162411664%_))
                                                              (_%$%tl1162611671%_
                                                               (##cdr _%$%e1162411664%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1162611671%_)
                                                              (let ((_%$%e1162711674%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1162611671%_)))
                        (let ((_%$%hd1162811678%_ (##car _%$%e1162711674%_))
                              (_%$%tl1162911681%_ (##cdr _%$%e1162711674%_)))
                          (if (gx#stx-pair? _%$%hd1162811678%_)
                              (let ((_%$%e1163011684%_
                                     (gx#syntax-e _%$%hd1162811678%_)))
                                (let ((_%$%hd1163111688%_
                                       (##car _%$%e1163011684%_))
                                      (_%$%tl1163211691%_
                                       (##cdr _%$%e1163011684%_)))
                                  (if (gx#stx-null? _%$%tl1163211691%_)
                                      (if (gx#stx-pair? _%$%tl1162911681%_)
                                          (let ((_%$%e1163311694%_
                                                 (gx#syntax-e
                                                  _%$%tl1162911681%_)))
                                            (let ((_%$%hd1163411698%_
                                                   (##car _%$%e1163311694%_))
                                                  (_%$%tl1163511701%_
                                                   (##cdr _%$%e1163311694%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1163511701%_)
                                                  (let ((_%$%e1163611704%_
                                                         (gx#syntax-e
                                                          _%$%tl1163511701%_)))
                                                    (let ((_%$%hd1163711708%_
                                                           (##car _%$%e1163611704%_))
                                                          (_%$%tl1163811711%_
                                                           (##cdr _%$%e1163611704%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1163811711%_)
                                                          (let ((_%$%e1163911714%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1163811711%_)))
                    (let ((_%$%hd1164011718%_ (##car _%$%e1163911714%_))
                          (_%$%tl1164111721%_ (##cdr _%$%e1163911714%_)))
                      (if (gx#stx-null? _%$%tl1164111721%_)
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons _%$%hd1162511668%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda)
                                                        (cons '()
                                                              (cons _%$%hd1163411698%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'if)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'char?)
                                                              (cons _%$%hd1162211658%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##char->integer)
                                                    (cons _%$%hd1162211658%_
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
                                    (cons _%$%hd1163711708%_ '())))
                        (cons (cons (gx#datum->syntax '#f '##fx<)
                                    (cons (gx#datum->syntax '#f 'ix)
                                          (cons _%$%hd1164011718%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd1163111688%_
                                                          (cons (cons _%$%hd1162511668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons _%$%hd1162511668%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g1161311647%_ _%$%g1161411651%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1161311647%_ _%$%g1161411651%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1161311647%_
                                                     _%$%g1161411651%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1161311647%_
                                             _%$%g1161411651%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1161311647%_
                                         _%$%g1161411651%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1161311647%_ _%$%g1161411651%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1161311647%_ _%$%g1161411651%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1161311647%_ _%$%g1161411651%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1161311647%_
                                                 _%$%g1161411651%_)))))
                                       (__tmp23972
                                        (list _%e11595%_
                                              (gx#genident 'default)
                                              _%dispatch11598%_
                                              _%default11599%_
                                              _%start11609%_
                                              _%end11611%_)))
                                  (declare (not safe))
                                  (_%$%g1161211764%_ __tmp23972)))
                              (let* ((_%$%g1176811812%_
                                      (lambda (_%$%g1176911808%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g1176911808%_)))
                                     (_%$%g1176711966%_
                                      (lambda (_%$%g1176911816%_)
                                        (if (gx#stx-pair? _%$%g1176911816%_)
                                            (let ((_%$%e1177711819%_
                                                   (gx#syntax-e
                                                    _%$%g1176911816%_)))
                                              (let ((_%$%hd1177811823%_
                                                     (##car _%$%e1177711819%_))
                                                    (_%$%tl1177911826%_
                                                     (##cdr _%$%e1177711819%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1177911826%_)
                                                    (let ((_%$%e1178011829%_
                                                           (gx#syntax-e
                                                            _%$%tl1177911826%_)))
                                                      (let ((_%$%hd1178111833%_
                                                             (##car _%$%e1178011829%_))
                                                            (_%$%tl1178211836%_
                                                             (##cdr _%$%e1178011829%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1178211836%_)
                                                            (let ((_%$%e1178311839%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1178211836%_)))
                      (let ((_%$%hd1178411843%_ (##car _%$%e1178311839%_))
                            (_%$%tl1178511846%_ (##cdr _%$%e1178311839%_)))
                        (if (gx#stx-pair? _%$%tl1178511846%_)
                            (let ((_%$%e1178611849%_
                                   (gx#syntax-e _%$%tl1178511846%_)))
                              (let ((_%$%hd1178711853%_
                                     (##car _%$%e1178611849%_))
                                    (_%$%tl1178811856%_
                                     (##cdr _%$%e1178611849%_)))
                                (if (gx#stx-pair/null? _%$%hd1178711853%_)
                                    (let ((_g23973_
                                           (gx#syntax-split-splice
                                            _%$%hd1178711853%_
                                            '0)))
                                      (begin
                                        (let ((_g23974_
                                               (if (##values? _g23973_)
                                                   (##values-length _g23973_)
                                                   1)))
                                          (if (not (##fx= _g23974_ 2))
                                              (error "Context expects 2 values"
                                                     _g23974_)))
                                        (let ((_%$%target1178911859%_
                                               (##values-ref _g23973_ 0))
                                              (_%$%tl1179111862%_
                                               (##values-ref _g23973_ 1)))
                                          (if (gx#stx-null? _%$%tl1179111862%_)
                                              (letrec ((_%$%loop1179211865%_
                                                        (lambda (_%$%hd1179011869%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%dispatch1179611872%_)
                  (if (gx#stx-pair? _%$%hd1179011869%_)
                      (let ((_%$%e1179311874%_
                             (gx#syntax-e _%$%hd1179011869%_)))
                        (let ((_%$%lp-hd1179411878%_ (##car _%$%e1179311874%_))
                              (_%$%lp-tl1179511881%_
                               (##cdr _%$%e1179311874%_)))
                          (let ((__tmp23975
                                 (cons _%$%lp-hd1179411878%_
                                       _%$%dispatch1179611872%_)))
                            (declare (not safe))
                            (_%$%loop1179211865%_
                             _%$%lp-tl1179511881%_
                             __tmp23975))))
                      (let ((_%$%dispatch1179711884%_
                             (reverse _%$%dispatch1179611872%_)))
                        (if (gx#stx-pair? _%$%tl1178811856%_)
                            (let ((_%$%e1179811887%_
                                   (gx#syntax-e _%$%tl1178811856%_)))
                              (let ((_%$%hd1179911891%_
                                     (##car _%$%e1179811887%_))
                                    (_%$%tl1180011894%_
                                     (##cdr _%$%e1179811887%_)))
                                (if (gx#stx-pair? _%$%tl1180011894%_)
                                    (let ((_%$%e1180111897%_
                                           (gx#syntax-e _%$%tl1180011894%_)))
                                      (let ((_%$%hd1180211901%_
                                             (##car _%$%e1180111897%_))
                                            (_%$%tl1180311904%_
                                             (##cdr _%$%e1180111897%_)))
                                        (if (gx#stx-pair? _%$%tl1180311904%_)
                                            (let ((_%$%e1180411907%_
                                                   (gx#syntax-e
                                                    _%$%tl1180311904%_)))
                                              (let ((_%$%hd1180511911%_
                                                     (##car _%$%e1180411907%_))
                                                    (_%$%tl1180611914%_
                                                     (##cdr _%$%e1180411907%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl1180611914%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons _%$%hd1178111833%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons _%$%hd1179911891%_
                                                            '())))
                                          '()))
                              (cons (cons _%$%hd1178411843%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd1180211901%_
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f 'char?)
                                                (cons _%$%hd1177811823%_ '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'let)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'ix)
                          (cons (cons (gx#datum->syntax '#f '##char->integer)
                                      (cons _%$%hd1177811823%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'if)
                                (cons (cons (gx#datum->syntax '#f '##fx<)
                                            (cons (gx#datum->syntax '#f 'ix)
                                                  (cons _%$%hd1180511911%_
                                                        '())))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'x)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##vector-ref)
                                  (cons _%$%hd1178411843%_
                                        (cons (gx#datum->syntax '#f 'ix) '())))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'if)
                            (cons (gx#datum->syntax '#f 'x)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '~case-dispatch)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    (foldr (lambda (_%$%g1195711960%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g1195811963%_)
                     (cons _%$%g1195711960%_ _%$%g1195811963%_))
                   '()
                   _%$%dispatch1179711884%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd1178111833%_ '())
                                              '()))))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons _%$%hd1178111833%_ '())
                                                  '()))))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons _%$%hd1178111833%_
                                                            '())
                                                      '()))))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1176811812%_
                                                       _%$%g1176911816%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1176811812%_
                                               _%$%g1176911816%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1176811812%_ _%$%g1176911816%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1176811812%_ _%$%g1176911816%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1179211865%_
                                                   _%$%target1178911859%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1176811812%_
                                                 _%$%g1176911816%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1176811812%_ _%$%g1176911816%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1176811812%_ _%$%g1176911816%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1176811812%_ _%$%g1176911816%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1176811812%_
                                                       _%$%g1176911816%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1176811812%_
                                               _%$%g1176911816%_)))))
                                     (__tmp23976
                                      (list _%e11595%_
                                            (gx#genident 'default)
                                            (gx#genident 'table)
                                            _%dispatch11598%_
                                            _%default11599%_
                                            _%tab11604%_
                                            (##vector-length _%tab11604%_))))
                                (declare (not safe))
                                (_%$%g1176711966%_ __tmp23976))))
                        (let ()
                          (declare (not safe))
                          (_%generate-char-dispatch/hash10455%_
                           _%e11595%_
                           _%datums11597%_
                           _%dispatch11598%_
                           _%default11599%_)))))
                 (_%generate-char-dispatch/hash10455%_
                  (lambda (_%e11375%_
                           _%datums11377%_
                           _%dispatch11378%_
                           _%default11379%_)
                    (let* ((_%indexes11381%_
                            (let ()
                              (declare (not safe))
                              (_%datum-dispatch-index10446%_ _%datums11377%_)))
                           (_%tab11384%_
                            (let ()
                              (declare (not safe))
                              (_%generate-hash-dispatch-table10448%_
                               _%indexes11381%_
                               char->integer)))
                           (_%$%g1138911433%_
                            (lambda (_%$%g1139011429%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1139011429%_)))
                           (_%$%g1138811591%_
                            (lambda (_%$%g1139011437%_)
                              (if (gx#stx-pair? _%$%g1139011437%_)
                                  (let ((_%$%e1139811440%_
                                         (gx#syntax-e _%$%g1139011437%_)))
                                    (let ((_%$%hd1139911444%_
                                           (##car _%$%e1139811440%_))
                                          (_%$%tl1140011447%_
                                           (##cdr _%$%e1139811440%_)))
                                      (if (gx#stx-pair? _%$%tl1140011447%_)
                                          (let ((_%$%e1140111450%_
                                                 (gx#syntax-e
                                                  _%$%tl1140011447%_)))
                                            (let ((_%$%hd1140211454%_
                                                   (##car _%$%e1140111450%_))
                                                  (_%$%tl1140311457%_
                                                   (##cdr _%$%e1140111450%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1140311457%_)
                                                  (let ((_%$%e1140411460%_
                                                         (gx#syntax-e
                                                          _%$%tl1140311457%_)))
                                                    (let ((_%$%hd1140511464%_
                                                           (##car _%$%e1140411460%_))
                                                          (_%$%tl1140611467%_
                                                           (##cdr _%$%e1140411460%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1140611467%_)
                                                          (let ((_%$%e1140711470%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1140611467%_)))
                    (let ((_%$%hd1140811474%_ (##car _%$%e1140711470%_))
                          (_%$%tl1140911477%_ (##cdr _%$%e1140711470%_)))
                      (if (gx#stx-pair/null? _%$%hd1140811474%_)
                          (let ((_g23977_
                                 (gx#syntax-split-splice
                                  _%$%hd1140811474%_
                                  '0)))
                            (begin
                              (let ((_g23978_
                                     (if (##values? _g23977_)
                                         (##values-length _g23977_)
                                         1)))
                                (if (not (##fx= _g23978_ 2))
                                    (error "Context expects 2 values"
                                           _g23978_)))
                              (let ((_%$%target1141011480%_
                                     (##values-ref _g23977_ 0))
                                    (_%$%tl1141211483%_
                                     (##values-ref _g23977_ 1)))
                                (if (gx#stx-null? _%$%tl1141211483%_)
                                    (letrec ((_%$%loop1141311486%_
                                              (lambda (_%$%hd1141111490%_
                                                       _%$%dispatch1141711493%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd1141111490%_)
                                                    (let ((_%$%e1141411495%_
                                                           (gx#syntax-e
                                                            _%$%hd1141111490%_)))
                                                      (let ((_%$%lp-hd1141511499%_
                                                             (##car _%$%e1141411495%_))
                                                            (_%$%lp-tl1141611502%_
                                                             (##cdr _%$%e1141411495%_)))
                                                        (let ((__tmp23979
                                                               (cons _%$%lp-hd1141511499%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%dispatch1141711493%_)))
                  (declare (not safe))
                  (_%$%loop1141311486%_ _%$%lp-tl1141611502%_ __tmp23979))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%dispatch1141811505%_
                                                           (reverse _%$%dispatch1141711493%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1140911477%_)
                                                          (let ((_%$%e1141911508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1140911477%_)))
                    (let ((_%$%hd1142011512%_ (##car _%$%e1141911508%_))
                          (_%$%tl1142111515%_ (##cdr _%$%e1141911508%_)))
                      (if (gx#stx-pair? _%$%tl1142111515%_)
                          (let ((_%$%e1142211518%_
                                 (gx#syntax-e _%$%tl1142111515%_)))
                            (let ((_%$%hd1142311522%_
                                   (##car _%$%e1142211518%_))
                                  (_%$%tl1142411525%_
                                   (##cdr _%$%e1142211518%_)))
                              (if (gx#stx-pair? _%$%tl1142411525%_)
                                  (let ((_%$%e1142511528%_
                                         (gx#syntax-e _%$%tl1142411525%_)))
                                    (let ((_%$%hd1142611532%_
                                           (##car _%$%e1142511528%_))
                                          (_%$%tl1142711535%_
                                           (##cdr _%$%e1142511528%_)))
                                      (if (gx#stx-null? _%$%tl1142711535%_)
                                          (cons (gx#datum->syntax '#f 'let)
                                                (cons (cons (cons _%$%hd1140211454%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '() (cons _%$%hd1142011512%_ '())))
                                '()))
                    (cons (cons _%$%hd1140511464%_
                                (cons (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd1142311522%_ '()))
                                      '()))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'if)
                          (cons (cons (gx#datum->syntax '#f 'char?)
                                      (cons _%$%hd1139911444%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let*)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'h)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##char->integer)
                                  (cons _%$%hd1139911444%_ '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'ix)
                            (cons (cons (gx#datum->syntax '#f '##fxmodulo)
                                        (cons (gx#datum->syntax '#f 'h)
                                              (cons _%$%hd1142611532%_ '())))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'q)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##vector-ref)
                                              (cons _%$%hd1140511464%_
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
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'q)
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax '#f 'eq?)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '##car)
                        (cons (gx#datum->syntax '#f 'q) '()))
                  (cons _%$%hd1139911444%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'x)
                              (cons (cons (gx#datum->syntax '#f '##cdr)
                                          (cons (gx#datum->syntax '#f 'q) '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f '~case-dispatch)
                                    (cons (gx#datum->syntax '#f 'x)
                                          (foldr (lambda (_%$%g1158211585%_
                                                          _%$%g1158311588%_)
                                                   (cons _%$%g1158211585%_
                                                         _%$%g1158311588%_))
                                                 '()
                                                 _%$%dispatch1141811505%_)))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1140211454%_
                                                                '())
                                                          '()))))
                                  (cons (cons _%$%hd1140211454%_ '()) '()))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons _%$%hd1140211454%_ '())
                                            '()))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1138911433%_
                                             _%$%g1139011437%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1138911433%_ _%$%g1139011437%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1138911433%_ _%$%g1139011437%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1138911433%_ _%$%g1139011437%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop1141311486%_
                                         _%$%target1141011480%_
                                         '())))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1138911433%_
                                       _%$%g1139011437%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1138911433%_ _%$%g1139011437%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1138911433%_ _%$%g1139011437%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1138911433%_
                                                     _%$%g1139011437%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1138911433%_
                                             _%$%g1139011437%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1138911433%_ _%$%g1139011437%_)))))
                           (__tmp23980
                            (list _%e11375%_
                                  (gx#genident 'default)
                                  (gx#genident 'table)
                                  _%dispatch11378%_
                                  _%default11379%_
                                  _%tab11384%_
                                  (vector-length _%tab11384%_))))
                      (declare (not safe))
                      (_%$%g1138811591%_ __tmp23980))))
                 (_%min-fixnum10456%_
                  (lambda (_%datums11368%_)
                    (foldl (lambda (_%lst11371%_ _%r11373%_)
                             (foldl min _%r11373%_ _%lst11371%_))
                           (##greatest-fixnum)
                           _%datums11368%_)))
                 (_%max-fixnum10457%_
                  (lambda (_%datums11361%_)
                    (foldl (lambda (_%lst11364%_ _%r11366%_)
                             (foldl max _%r11366%_ _%lst11364%_))
                           (##least-fixnum)
                           _%datums11361%_)))
                 (_%generate-fixnum-dispatch-table10458%_
                  (lambda (_%indexes11343%_)
                    (let* ((_%ixs11346%_ (map car _%indexes11343%_))
                           (_%len11349%_ (fx1+ (foldl max '0 _%ixs11346%_)))
                           (_%vec11352%_ (make-vector _%len11349%_ '#f)))
                      (for-each
                       (lambda (_%entry11357%_ _%x11359%_)
                         (vector-set!
                          _%vec11352%_
                          _%x11359%_
                          (cdr _%entry11357%_)))
                       _%indexes11343%_
                       _%ixs11346%_)
                      _%vec11352%_)))
                 (_%generate-fixnum-dispatch10459%_
                  (lambda (_%e11079%_
                           _%datums11081%_
                           _%dispatch11082%_
                           _%default11083%_)
                    (if (and (>= (let ()
                                   (declare (not safe))
                                   (_%min-fixnum10456%_ _%datums11081%_))
                                 '0)
                             (< (let ()
                                  (declare (not safe))
                                  (_%max-fixnum10457%_ _%datums11081%_))
                                '1024))
                        (let* ((_%indexes11085%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10446%_
                                   _%datums11081%_)))
                               (_%tab11088%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-fixnum-dispatch-table10458%_
                                   _%indexes11085%_)))
                               (_%dense?11091%_
                                (andmap values (##vector->list _%tab11088%_)))
                               (_%$%g1109611140%_
                                (lambda (_%$%g1109711136%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g1109711136%_)))
                               (_%$%g1109511339%_
                                (lambda (_%$%g1109711144%_)
                                  (if (gx#stx-pair? _%$%g1109711144%_)
                                      (let ((_%$%e1110511147%_
                                             (gx#syntax-e _%$%g1109711144%_)))
                                        (let ((_%$%hd1110611151%_
                                               (##car _%$%e1110511147%_))
                                              (_%$%tl1110711154%_
                                               (##cdr _%$%e1110511147%_)))
                                          (if (gx#stx-pair? _%$%tl1110711154%_)
                                              (let ((_%$%e1110811157%_
                                                     (gx#syntax-e
                                                      _%$%tl1110711154%_)))
                                                (let ((_%$%hd1110911161%_
                                                       (##car _%$%e1110811157%_))
                                                      (_%$%tl1111011164%_
                                                       (##cdr _%$%e1110811157%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1111011164%_)
                                                      (let ((_%$%e1111111167%_
                                                             (gx#syntax-e
                                                              _%$%tl1111011164%_)))
                                                        (let ((_%$%hd1111211171%_
                                                               (##car _%$%e1111111167%_))
                                                              (_%$%tl1111311174%_
                                                               (##cdr _%$%e1111111167%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1111311174%_)
                                                              (let ((_%$%e1111411177%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1111311174%_)))
                        (let ((_%$%hd1111511181%_ (##car _%$%e1111411177%_))
                              (_%$%tl1111611184%_ (##cdr _%$%e1111411177%_)))
                          (if (gx#stx-pair/null? _%$%hd1111511181%_)
                              (let ((_g23981_
                                     (gx#syntax-split-splice
                                      _%$%hd1111511181%_
                                      '0)))
                                (begin
                                  (let ((_g23982_
                                         (if (##values? _g23981_)
                                             (##values-length _g23981_)
                                             1)))
                                    (if (not (##fx= _g23982_ 2))
                                        (error "Context expects 2 values"
                                               _g23982_)))
                                  (let ((_%$%target1111711187%_
                                         (##values-ref _g23981_ 0))
                                        (_%$%tl1111911190%_
                                         (##values-ref _g23981_ 1)))
                                    (if (gx#stx-null? _%$%tl1111911190%_)
                                        (letrec ((_%$%loop1112011193%_
                                                  (lambda (_%$%hd1111811197%_
                                                           _%$%dispatch1112411200%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1111811197%_)
                                                        (let ((_%$%e1112111202%_
                                                               (gx#syntax-e
                                                                _%$%hd1111811197%_)))
                                                          (let ((_%$%lp-hd1112211206%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1112111202%_))
                        (_%$%lp-tl1112311209%_ (##cdr _%$%e1112111202%_)))
                    (let ((__tmp23983
                           (cons _%$%lp-hd1112211206%_
                                 _%$%dispatch1112411200%_)))
                      (declare (not safe))
                      (_%$%loop1112011193%_
                       _%$%lp-tl1112311209%_
                       __tmp23983))))
                (let ((_%$%dispatch1112511212%_
                       (reverse _%$%dispatch1112411200%_)))
                  (if (gx#stx-pair? _%$%tl1111611184%_)
                      (let ((_%$%e1112611215%_
                             (gx#syntax-e _%$%tl1111611184%_)))
                        (let ((_%$%hd1112711219%_ (##car _%$%e1112611215%_))
                              (_%$%tl1112811222%_ (##cdr _%$%e1112611215%_)))
                          (if (gx#stx-pair? _%$%tl1112811222%_)
                              (let ((_%$%e1112911225%_
                                     (gx#syntax-e _%$%tl1112811222%_)))
                                (let ((_%$%hd1113011229%_
                                       (##car _%$%e1112911225%_))
                                      (_%$%tl1113111232%_
                                       (##cdr _%$%e1112911225%_)))
                                  (if (gx#stx-pair? _%$%tl1113111232%_)
                                      (let ((_%$%e1113211235%_
                                             (gx#syntax-e _%$%tl1113111232%_)))
                                        (let ((_%$%hd1113311239%_
                                               (##car _%$%e1113211235%_))
                                              (_%$%tl1113411242%_
                                               (##cdr _%$%e1113211235%_)))
                                          (if (gx#stx-null? _%$%tl1113411242%_)
                                              (let* ((_%$%g1129111299%_
                                                      (lambda (_%$%g1129211295%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g1129211295%_)))
                                                     (_%$%g1129011319%_
                                                      (lambda (_%$%g1129211303%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons _%$%hd1110911161%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd1112711219%_
                                                                '())))
                                              '()))
                                  (cons (cons _%$%hd1111211171%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%hd1113011229%_
                                                                '()))
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'fixnum?)
                                                    (cons _%$%hd1110611151%_
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'and)
                              (cons (cons (gx#datum->syntax '#f '##fx>=)
                                          (cons _%$%hd1110611151%_
                                                (cons '0 '())))
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1110611151%_
                                                      (cons _%$%hd1113311239%_
                                                            '())))
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (cons (gx#datum->syntax '#f 'x)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-ref)
                                                            (cons _%$%hd1111211171%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1110611151%_ '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons _%$%g1129211303%_ '())))
                              (cons (cons _%$%hd1110911161%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1110911161%_
                                                                '())
                                                          '()))))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp23984
                                                      (if _%dense?11091%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '~case-dispatch)
                        (cons (gx#datum->syntax '#f 'x)
                              (foldr (lambda (_%$%g1132211325%_
                                              _%$%g1132311328%_)
                                       (cons _%$%g1132211325%_
                                             _%$%g1132311328%_))
                                     '()
                                     _%$%dispatch1112511212%_)))
                  (cons (gx#datum->syntax '#f 'if)
                        (cons (gx#datum->syntax '#f 'x)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '~case-dispatch)
                                          (cons (gx#datum->syntax '#f 'x)
                                                (foldr (lambda (_%$%g1133011333%_
                                                                _%$%g1133111336%_)
                                                         (cons _%$%g1133011333%_
                                                               _%$%g1133111336%_))
                                                       '()
                                                       _%$%dispatch1112511212%_)))
                                    (cons (cons _%$%hd1110911161%_ '())
                                          '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g1129011319%_ __tmp23984))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1109611140%_
                                                 _%$%g1109711144%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1109611140%_
                                         _%$%g1109711144%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1109611140%_ _%$%g1109711144%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1109611140%_ _%$%g1109711144%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1112011193%_
                                             _%$%target1111711187%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1109611140%_
                                           _%$%g1109711144%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1109611140%_ _%$%g1109711144%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1109611140%_ _%$%g1109711144%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1109611140%_ _%$%g1109711144%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1109611140%_
                                                 _%$%g1109711144%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1109611140%_
                                         _%$%g1109711144%_)))))
                               (__tmp23985
                                (list _%e11079%_
                                      (gx#genident 'default)
                                      (gx#genident 'table)
                                      _%dispatch11082%_
                                      _%default11083%_
                                      _%tab11088%_
                                      (##vector-length _%tab11088%_))))
                          (declare (not safe))
                          (_%$%g1109511339%_ __tmp23985))
                        (let ()
                          (declare (not safe))
                          (_%generate-fixnum-dispatch/hash10460%_
                           _%e11079%_
                           _%datums11081%_
                           _%dispatch11082%_
                           _%default11083%_)))))
                 (_%generate-fixnum-dispatch/hash10460%_
                  (lambda (_%e10859%_
                           _%datums10861%_
                           _%dispatch10862%_
                           _%default10863%_)
                    (let* ((_%indexes10865%_
                            (let ()
                              (declare (not safe))
                              (_%datum-dispatch-index10446%_ _%datums10861%_)))
                           (_%tab10868%_
                            (let ()
                              (declare (not safe))
                              (_%generate-hash-dispatch-table10448%_
                               _%indexes10865%_
                               values)))
                           (_%$%g1087310917%_
                            (lambda (_%$%g1087410913%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1087410913%_)))
                           (_%$%g1087211075%_
                            (lambda (_%$%g1087410921%_)
                              (if (gx#stx-pair? _%$%g1087410921%_)
                                  (let ((_%$%e1088210924%_
                                         (gx#syntax-e _%$%g1087410921%_)))
                                    (let ((_%$%hd1088310928%_
                                           (##car _%$%e1088210924%_))
                                          (_%$%tl1088410931%_
                                           (##cdr _%$%e1088210924%_)))
                                      (if (gx#stx-pair? _%$%tl1088410931%_)
                                          (let ((_%$%e1088510934%_
                                                 (gx#syntax-e
                                                  _%$%tl1088410931%_)))
                                            (let ((_%$%hd1088610938%_
                                                   (##car _%$%e1088510934%_))
                                                  (_%$%tl1088710941%_
                                                   (##cdr _%$%e1088510934%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1088710941%_)
                                                  (let ((_%$%e1088810944%_
                                                         (gx#syntax-e
                                                          _%$%tl1088710941%_)))
                                                    (let ((_%$%hd1088910948%_
                                                           (##car _%$%e1088810944%_))
                                                          (_%$%tl1089010951%_
                                                           (##cdr _%$%e1088810944%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1089010951%_)
                                                          (let ((_%$%e1089110954%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1089010951%_)))
                    (let ((_%$%hd1089210958%_ (##car _%$%e1089110954%_))
                          (_%$%tl1089310961%_ (##cdr _%$%e1089110954%_)))
                      (if (gx#stx-pair/null? _%$%hd1089210958%_)
                          (let ((_g23986_
                                 (gx#syntax-split-splice
                                  _%$%hd1089210958%_
                                  '0)))
                            (begin
                              (let ((_g23987_
                                     (if (##values? _g23986_)
                                         (##values-length _g23986_)
                                         1)))
                                (if (not (##fx= _g23987_ 2))
                                    (error "Context expects 2 values"
                                           _g23987_)))
                              (let ((_%$%target1089410964%_
                                     (##values-ref _g23986_ 0))
                                    (_%$%tl1089610967%_
                                     (##values-ref _g23986_ 1)))
                                (if (gx#stx-null? _%$%tl1089610967%_)
                                    (letrec ((_%$%loop1089710970%_
                                              (lambda (_%$%hd1089510974%_
                                                       _%$%dispatch1090110977%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd1089510974%_)
                                                    (let ((_%$%e1089810979%_
                                                           (gx#syntax-e
                                                            _%$%hd1089510974%_)))
                                                      (let ((_%$%lp-hd1089910983%_
                                                             (##car _%$%e1089810979%_))
                                                            (_%$%lp-tl1090010986%_
                                                             (##cdr _%$%e1089810979%_)))
                                                        (let ((__tmp23988
                                                               (cons _%$%lp-hd1089910983%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%dispatch1090110977%_)))
                  (declare (not safe))
                  (_%$%loop1089710970%_ _%$%lp-tl1090010986%_ __tmp23988))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%dispatch1090210989%_
                                                           (reverse _%$%dispatch1090110977%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1089310961%_)
                                                          (let ((_%$%e1090310992%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1089310961%_)))
                    (let ((_%$%hd1090410996%_ (##car _%$%e1090310992%_))
                          (_%$%tl1090510999%_ (##cdr _%$%e1090310992%_)))
                      (if (gx#stx-pair? _%$%tl1090510999%_)
                          (let ((_%$%e1090611002%_
                                 (gx#syntax-e _%$%tl1090510999%_)))
                            (let ((_%$%hd1090711006%_
                                   (##car _%$%e1090611002%_))
                                  (_%$%tl1090811009%_
                                   (##cdr _%$%e1090611002%_)))
                              (if (gx#stx-pair? _%$%tl1090811009%_)
                                  (let ((_%$%e1090911012%_
                                         (gx#syntax-e _%$%tl1090811009%_)))
                                    (let ((_%$%hd1091011016%_
                                           (##car _%$%e1090911012%_))
                                          (_%$%tl1091111019%_
                                           (##cdr _%$%e1090911012%_)))
                                      (if (gx#stx-null? _%$%tl1091111019%_)
                                          (cons (gx#datum->syntax '#f 'let)
                                                (cons (cons (cons _%$%hd1088610938%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '() (cons _%$%hd1090410996%_ '())))
                                '()))
                    (cons (cons _%$%hd1088910948%_
                                (cons (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd1090711006%_ '()))
                                      '()))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'if)
                          (cons (cons (gx#datum->syntax '#f 'fixnum?)
                                      (cons _%$%hd1088310928%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let*)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'ix)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##fxmodulo)
                                  (cons _%$%hd1088310928%_
                                        (cons _%$%hd1091011016%_ '())))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'q)
                            (cons (cons (gx#datum->syntax '#f '##vector-ref)
                                        (cons _%$%hd1088910948%_
                                              (cons (gx#datum->syntax '#f 'ix)
                                                    '())))
                                  '()))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'q)
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax '#f 'eq?)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '##car)
                        (cons (gx#datum->syntax '#f 'q) '()))
                  (cons _%$%hd1088310928%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'x)
                              (cons (cons (gx#datum->syntax '#f '##cdr)
                                          (cons (gx#datum->syntax '#f 'q) '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f '~case-dispatch)
                                    (cons (gx#datum->syntax '#f 'x)
                                          (foldr (lambda (_%$%g1106611069%_
                                                          _%$%g1106711072%_)
                                                   (cons _%$%g1106611069%_
                                                         _%$%g1106711072%_))
                                                 '()
                                                 _%$%dispatch1090210989%_)))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1088610938%_
                                                                '())
                                                          '()))))
                                  (cons (cons _%$%hd1088610938%_ '()) '()))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons _%$%hd1088610938%_ '())
                                            '()))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1087310917%_
                                             _%$%g1087410921%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1087310917%_ _%$%g1087410921%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1087310917%_ _%$%g1087410921%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1087310917%_ _%$%g1087410921%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop1089710970%_
                                         _%$%target1089410964%_
                                         '())))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1087310917%_
                                       _%$%g1087410921%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1087310917%_ _%$%g1087410921%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1087310917%_ _%$%g1087410921%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1087310917%_
                                                     _%$%g1087410921%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1087310917%_
                                             _%$%g1087410921%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1087310917%_ _%$%g1087410921%_)))))
                           (__tmp23989
                            (list _%e10859%_
                                  (gx#genident 'default)
                                  (gx#genident 'table)
                                  _%dispatch10862%_
                                  _%default10863%_
                                  _%tab10868%_
                                  (vector-length _%tab10868%_))))
                      (declare (not safe))
                      (_%$%g1087211075%_ __tmp23989))))
                 (_%generate-generic-dispatch10461%_
                  (lambda (_%e10597%_
                           _%datums10599%_
                           _%dispatch10600%_
                           _%default10601%_)
                    (let ((_g23990_
                           (if (let ()
                                 (declare (not safe))
                                 (_%eq-datums?10444%_ _%datums10599%_))
                               (values eq?-hash 'eq?-hash 'eq?)
                               (values equal?-hash 'equal?-hash 'equal?))))
                      (begin
                        #!void
                        (let ((_%hash-e10603%_ (##values-ref _g23990_ 0))
                              (_%hashf10605%_ (##values-ref _g23990_ 1))
                              (_%eqf10606%_ (##values-ref _g23990_ 2)))
                          (let* ((_%indexes10608%_
                                  (let ()
                                    (declare (not safe))
                                    (_%datum-dispatch-index10446%_
                                     _%datums10599%_)))
                                 (_%tab10611%_
                                  (let ()
                                    (declare (not safe))
                                    (_%generate-hash-dispatch-table10448%_
                                     _%indexes10608%_
                                     _%hash-e10603%_)))
                                 (_%$%g1061610668%_
                                  (lambda (_%$%g1061710664%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g1061710664%_)))
                                 (_%$%g1061510855%_
                                  (lambda (_%$%g1061710672%_)
                                    (if (gx#stx-pair? _%$%g1061710672%_)
                                        (let ((_%$%e1062710675%_
                                               (gx#syntax-e
                                                _%$%g1061710672%_)))
                                          (let ((_%$%hd1062810679%_
                                                 (##car _%$%e1062710675%_))
                                                (_%$%tl1062910682%_
                                                 (##cdr _%$%e1062710675%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl1062910682%_)
                                                (let ((_%$%e1063010685%_
                                                       (gx#syntax-e
                                                        _%$%tl1062910682%_)))
                                                  (let ((_%$%hd1063110689%_
                                                         (##car _%$%e1063010685%_))
                                                        (_%$%tl1063210692%_
                                                         (##cdr _%$%e1063010685%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl1063210692%_)
                                                        (let ((_%$%e1063310695%_
                                                               (gx#syntax-e
                                                                _%$%tl1063210692%_)))
                                                          (let ((_%$%hd1063410699%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1063310695%_))
                        (_%$%tl1063510702%_ (##cdr _%$%e1063310695%_)))
                    (if (gx#stx-pair? _%$%tl1063510702%_)
                        (let ((_%$%e1063610705%_
                               (gx#syntax-e _%$%tl1063510702%_)))
                          (let ((_%$%hd1063710709%_ (##car _%$%e1063610705%_))
                                (_%$%tl1063810712%_ (##cdr _%$%e1063610705%_)))
                            (if (gx#stx-pair/null? _%$%hd1063710709%_)
                                (let ((_g23991_
                                       (gx#syntax-split-splice
                                        _%$%hd1063710709%_
                                        '0)))
                                  (begin
                                    (let ((_g23992_
                                           (if (##values? _g23991_)
                                               (##values-length _g23991_)
                                               1)))
                                      (if (not (##fx= _g23992_ 2))
                                          (error "Context expects 2 values"
                                                 _g23992_)))
                                    (let ((_%$%target1063910715%_
                                           (##values-ref _g23991_ 0))
                                          (_%$%tl1064110718%_
                                           (##values-ref _g23991_ 1)))
                                      (if (gx#stx-null? _%$%tl1064110718%_)
                                          (letrec ((_%$%loop1064210721%_
                                                    (lambda (_%$%hd1064010725%_
                                                             _%$%dispatch1064610728%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd1064010725%_)
                                                          (let ((_%$%e1064310730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd1064010725%_)))
                    (let ((_%$%lp-hd1064410734%_ (##car _%$%e1064310730%_))
                          (_%$%lp-tl1064510737%_ (##cdr _%$%e1064310730%_)))
                      (let ((__tmp23993
                             (cons _%$%lp-hd1064410734%_
                                   _%$%dispatch1064610728%_)))
                        (declare (not safe))
                        (_%$%loop1064210721%_
                         _%$%lp-tl1064510737%_
                         __tmp23993))))
                  (let ((_%$%dispatch1064710740%_
                         (reverse _%$%dispatch1064610728%_)))
                    (if (gx#stx-pair? _%$%tl1063810712%_)
                        (let ((_%$%e1064810743%_
                               (gx#syntax-e _%$%tl1063810712%_)))
                          (let ((_%$%hd1064910747%_ (##car _%$%e1064810743%_))
                                (_%$%tl1065010750%_ (##cdr _%$%e1064810743%_)))
                            (if (gx#stx-pair? _%$%tl1065010750%_)
                                (let ((_%$%e1065110753%_
                                       (gx#syntax-e _%$%tl1065010750%_)))
                                  (let ((_%$%hd1065210757%_
                                         (##car _%$%e1065110753%_))
                                        (_%$%tl1065310760%_
                                         (##cdr _%$%e1065110753%_)))
                                    (if (gx#stx-pair? _%$%tl1065310760%_)
                                        (let ((_%$%e1065410763%_
                                               (gx#syntax-e
                                                _%$%tl1065310760%_)))
                                          (let ((_%$%hd1065510767%_
                                                 (##car _%$%e1065410763%_))
                                                (_%$%tl1065610770%_
                                                 (##cdr _%$%e1065410763%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl1065610770%_)
                                                (let ((_%$%e1065710773%_
                                                       (gx#syntax-e
                                                        _%$%tl1065610770%_)))
                                                  (let ((_%$%hd1065810777%_
                                                         (##car _%$%e1065710773%_))
                                                        (_%$%tl1065910780%_
                                                         (##cdr _%$%e1065710773%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl1065910780%_)
                                                        (let ((_%$%e1066010783%_
                                                               (gx#syntax-e
                                                                _%$%tl1065910780%_)))
                                                          (let ((_%$%hd1066110787%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1066010783%_))
                        (_%$%tl1066210790%_ (##cdr _%$%e1066010783%_)))
                    (if (gx#stx-null? _%$%tl1066210790%_)
                        (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (cons _%$%hd1063110689%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'lambda)
                                                            (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1064910747%_ '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons _%$%hd1063410699%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'quote)
                          (cons _%$%hd1065210757%_ '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons (gx#datum->syntax '#f 'let*)
                                                (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'h)
                          (cons (cons _%$%hd1065810777%_
                                      (cons _%$%hd1062810679%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'ix)
                                (cons (cons (gx#datum->syntax '#f '##fxmodulo)
                                            (cons (gx#datum->syntax '#f 'h)
                                                  (cons _%$%hd1065510767%_
                                                        '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'q)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   '##vector-ref)
                                                  (cons _%$%hd1063410699%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'ix)
                                                              '())))
                                            '()))
                                '())))
              (cons (cons (gx#datum->syntax '#f 'if)
                          (cons (gx#datum->syntax '#f 'q)
                                (cons (cons (gx#datum->syntax '#f 'if)
                                            (cons (cons _%$%hd1066110787%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '##car)
                            (cons (gx#datum->syntax '#f 'q) '()))
                      (cons _%$%hd1062810679%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'x)
                                  (cons (cons (gx#datum->syntax '#f '##cdr)
                                              (cons (gx#datum->syntax '#f 'q)
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f '~case-dispatch)
                                        (cons (gx#datum->syntax '#f 'x)
                                              (foldr (lambda (_%$%g1084610849%_
                                                              _%$%g1084710852%_)
                                                       (cons _%$%g1084610849%_
                                                             _%$%g1084710852%_))
                                                     '()
                                                     _%$%dispatch1064710740%_)))
                                  '())))
                (cons (cons _%$%hd1063110689%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons _%$%hd1063110689%_ '())
                                            '()))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g1061610668%_ _%$%g1061710672%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g1061610668%_ _%$%g1061710672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1061610668%_
                                                   _%$%g1061710672%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1061610668%_
                                           _%$%g1061710672%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1061610668%_ _%$%g1061710672%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1061610668%_ _%$%g1061710672%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop1064210721%_
                                               _%$%target1063910715%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1061610668%_
                                             _%$%g1061710672%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1061610668%_ _%$%g1061710672%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1061610668%_ _%$%g1061710672%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g1061610668%_ _%$%g1061710672%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1061610668%_
                                                   _%$%g1061710672%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1061610668%_
                                           _%$%g1061710672%_)))))
                                 (__tmp23994
                                  (list _%e10597%_
                                        (gx#genident 'default)
                                        (gx#genident 'table)
                                        _%dispatch10600%_
                                        _%default10601%_
                                        _%tab10611%_
                                        (vector-length _%tab10611%_)
                                        _%hashf10605%_
                                        _%eqf10606%_)))
                            (declare (not safe))
                            (_%$%g1061510855%_ __tmp23994))))))))
          (let* ((_%$%g1046310487%_
                  (lambda (_%$%g1046410483%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1046410483%_)))
                 (_%$%g1046210593%_
                  (lambda (_%$%g1046410491%_)
                    (if (gx#stx-pair? _%$%g1046410491%_)
                        (let ((_%$%e1046710494%_
                               (gx#syntax-e _%$%g1046410491%_)))
                          (let ((_%$%hd1046810498%_ (##car _%$%e1046710494%_))
                                (_%$%tl1046910501%_ (##cdr _%$%e1046710494%_)))
                            (if (gx#stx-pair? _%$%tl1046910501%_)
                                (let ((_%$%e1047010504%_
                                       (gx#syntax-e _%$%tl1046910501%_)))
                                  (let ((_%$%hd1047110508%_
                                         (##car _%$%e1047010504%_))
                                        (_%$%tl1047210511%_
                                         (##cdr _%$%e1047010504%_)))
                                    (if (gx#stx-pair/null? _%$%tl1047210511%_)
                                        (let ((_g23995_
                                               (gx#syntax-split-splice
                                                _%$%tl1047210511%_
                                                '0)))
                                          (begin
                                            (let ((_g23996_
                                                   (if (##values? _g23995_)
                                                       (##values-length
                                                        _g23995_)
                                                       1)))
                                              (if (not (##fx= _g23996_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23996_)))
                                            (let ((_%$%target1047310514%_
                                                   (##values-ref _g23995_ 0))
                                                  (_%$%tl1047510517%_
                                                   (##values-ref _g23995_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl1047510517%_)
                                                  (letrec ((_%$%loop1047610520%_
                                                            (lambda (_%$%hd1047410524%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%clause1048010527%_)
                      (if (gx#stx-pair? _%$%hd1047410524%_)
                          (let ((_%$%e1047710529%_
                                 (gx#syntax-e _%$%hd1047410524%_)))
                            (let ((_%$%lp-hd1047810533%_
                                   (##car _%$%e1047710529%_))
                                  (_%$%lp-tl1047910536%_
                                   (##cdr _%$%e1047710529%_)))
                              (let ((__tmp23997
                                     (cons _%$%lp-hd1047810533%_
                                           _%$%clause1048010527%_)))
                                (declare (not safe))
                                (_%$%loop1047610520%_
                                 _%$%lp-tl1047910536%_
                                 __tmp23997))))
                          (let* ((_%$%clause1048110539%_
                                  (reverse _%$%clause1048010527%_))
                                 (_g23998_
                                  (let ((__tmp24000
                                         (foldr (lambda (_%$%g1056210565%_
                                                         _%$%g1056310568%_)
                                                  (cons _%$%g1056210565%_
                                                        _%$%g1056310568%_))
                                                '()
                                                _%$%clause1048110539%_)))
                                    (declare (not safe))
                                    (_%parse-clauses10437%_
                                     _%$%hd1047110508%_
                                     __tmp24000))))
                            (begin
                              (let ((_g23999_
                                     (if (##values? _g23998_)
                                         (##values-length _g23998_)
                                         1)))
                                (if (not (##fx= _g23999_ 3))
                                    (error "Context expects 3 values"
                                           _g23999_)))
                              (let ((_%datums10571%_ (##values-ref _g23998_ 0))
                                    (_%dispatch10573%_
                                     (##values-ref _g23998_ 1))
                                    (_%default10574%_
                                     (##values-ref _g23998_ 2)))
                                (let ((_%datum-count10576%_
                                       (let ()
                                         (declare (not safe))
                                         (_%count-datums10440%_
                                          _%datums10571%_))))
                                  (if (< _%datum-count10576%_ '6)
                                      (let ()
                                        (declare (not safe))
                                        (_%generate-simple-case10445%_
                                         _%$%hd1047110508%_
                                         _%datums10571%_
                                         _%dispatch10573%_
                                         _%default10574%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%char-datums?10442%_
                                             _%datums10571%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%generate-char-dispatch10454%_
                                             _%$%hd1047110508%_
                                             _%datums10571%_
                                             _%dispatch10573%_
                                             _%default10574%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%fixnum-datums?10443%_
                                                 _%datums10571%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-fixnum-dispatch10459%_
                                                 _%$%hd1047110508%_
                                                 _%datums10571%_
                                                 _%dispatch10573%_
                                                 _%default10574%_))
                                              (if (< _%datum-count10576%_ '12)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%generate-simple-case10445%_
                                                     _%$%hd1047110508%_
                                                     _%datums10571%_
                                                     _%dispatch10573%_
                                                     _%default10574%_))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (_%symbolic-datums?10441%_
                                                         _%datums10571%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate-symbolic-dispatch10449%_
                                                         _%$%hd1047110508%_
                                                         _%datums10571%_
                                                         _%dispatch10573%_
                                                         _%default10574%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate-generic-dispatch10461%_
                                                         _%$%hd1047110508%_
                                                         _%datums10571%_
                                                         _%dispatch10573%_
                                                         _%default10574%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1047610520%_
                                                       _%$%target1047310514%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1046310487%_
                                                     _%$%g1046410491%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1046310487%_
                                           _%$%g1046410491%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1046310487%_ _%$%g1046410491%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1046310487%_ _%$%g1046410491%_))))))
            (declare (not safe))
            (_%$%g1046210593%_ _%stx10434%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-test|
      (lambda (_%stx13471%_)
        (let* ((_%$%g1347413492%_
                (lambda (_%$%g1347513488%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1347513488%_)))
               (_%$%g1347313564%_
                (lambda (_%$%g1347513496%_)
                  (if (gx#stx-pair? _%$%g1347513496%_)
                      (let ((_%$%e1347813499%_
                             (gx#syntax-e _%$%g1347513496%_)))
                        (let ((_%$%hd1347913503%_ (##car _%$%e1347813499%_))
                              (_%$%tl1348013506%_ (##cdr _%$%e1347813499%_)))
                          (if (gx#stx-pair? _%$%tl1348013506%_)
                              (let ((_%$%e1348113509%_
                                     (gx#syntax-e _%$%tl1348013506%_)))
                                (let ((_%$%hd1348213513%_
                                       (##car _%$%e1348113509%_))
                                      (_%$%tl1348313516%_
                                       (##cdr _%$%e1348113509%_)))
                                  (if (gx#stx-pair? _%$%tl1348313516%_)
                                      (let ((_%$%e1348413519%_
                                             (gx#syntax-e _%$%tl1348313516%_)))
                                        (let ((_%$%hd1348513523%_
                                               (##car _%$%e1348413519%_))
                                              (_%$%tl1348613526%_
                                               (##cdr _%$%e1348413519%_)))
                                          (if (gx#stx-null? _%$%tl1348613526%_)
                                              (let ((_%datum-e13547%_
                                                     (gx#stx-e
                                                      _%$%hd1348213513%_)))
                                                (if (or (symbol? _%datum-e13547%_)
                                                        (keyword?
                                                         _%datum-e13547%_)
                                                        (immediate?
                                                         _%datum-e13547%_))
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'eq?)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%hd1348213513%_ '()))
                        (cons _%$%hd1348513523%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (number? _%datum-e13547%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'eqv?)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd1348213513%_ '()))
                            (cons _%$%hd1348513523%_ '())))
                (cons (gx#datum->syntax '#f 'equal?)
                      (cons (cons (gx#datum->syntax '#f 'quote)
                                  (cons _%$%hd1348213513%_ '()))
                            (cons _%$%hd1348513523%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1347413492%_
                                                 _%$%g1347513496%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1347413492%_
                                         _%$%g1347513496%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1347413492%_ _%$%g1347513496%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1347413492%_ _%$%g1347513496%_))))))
          (declare (not safe))
          (_%$%g1347313564%_ _%stx13471%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch|
      (lambda (_%$stx13568%_)
        (let* ((_%$%g1357213596%_
                (lambda (_%$%g1357313592%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1357313592%_)))
               (_%$%g1357113679%_
                (lambda (_%$%g1357313600%_)
                  (if (gx#stx-pair? _%$%g1357313600%_)
                      (let ((_%$%e1357613603%_
                             (gx#syntax-e _%$%g1357313600%_)))
                        (let ((_%$%hd1357713607%_ (##car _%$%e1357613603%_))
                              (_%$%tl1357813610%_ (##cdr _%$%e1357613603%_)))
                          (if (gx#stx-pair? _%$%tl1357813610%_)
                              (let ((_%$%e1357913613%_
                                     (gx#syntax-e _%$%tl1357813610%_)))
                                (let ((_%$%hd1358013617%_
                                       (##car _%$%e1357913613%_))
                                      (_%$%tl1358113620%_
                                       (##cdr _%$%e1357913613%_)))
                                  (if (gx#stx-pair/null? _%$%tl1358113620%_)
                                      (let ((_g24001_
                                             (gx#syntax-split-splice
                                              _%$%tl1358113620%_
                                              '0)))
                                        (begin
                                          (let ((_g24002_
                                                 (if (##values? _g24001_)
                                                     (##values-length _g24001_)
                                                     1)))
                                            (if (not (##fx= _g24002_ 2))
                                                (error "Context expects 2 values"
                                                       _g24002_)))
                                          (let ((_%$%target1358213623%_
                                                 (##values-ref _g24001_ 0))
                                                (_%$%tl1358413626%_
                                                 (##values-ref _g24001_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1358413626%_)
                                                (letrec ((_%$%loop1358513629%_
                                                          (lambda (_%$%hd1358313633%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%K1358913636%_)
                    (if (gx#stx-pair? _%$%hd1358313633%_)
                        (let ((_%$%e1358613638%_
                               (gx#syntax-e _%$%hd1358313633%_)))
                          (let ((_%$%lp-hd1358713642%_
                                 (##car _%$%e1358613638%_))
                                (_%$%lp-tl1358813645%_
                                 (##cdr _%$%e1358613638%_)))
                            (let ((__tmp24003
                                   (cons _%$%lp-hd1358713642%_
                                         _%$%K1358913636%_)))
                              (declare (not safe))
                              (_%$%loop1358513629%_
                               _%$%lp-tl1358813645%_
                               __tmp24003))))
                        (let ((_%$%K1359013648%_ (reverse _%$%K1358913636%_)))
                          (cons (gx#datum->syntax '#f '~case-dispatch*)
                                (cons '0
                                      (cons _%$%hd1358013617%_
                                            (foldr (lambda (_%$%g1367013673%_
                                                            _%$%g1367113676%_)
                                                     (cons _%$%g1367013673%_
                                                           _%$%g1367113676%_))
                                                   '()
                                                   _%$%K1359013648%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1358513629%_
                                                     _%$%target1358213623%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1357213596%_
                                                   _%$%g1357313600%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1357213596%_
                                         _%$%g1357313600%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1357213596%_ _%$%g1357313600%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1357213596%_ _%$%g1357313600%_))))))
          (declare (not safe))
          (_%$%g1357113679%_ _%$stx13568%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch*|
      (lambda (_%stx13684%_)
        (let* ((_%__stx2214122143%_ _%stx13684%_)
               (_%$%g1369113787%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2214122143%_))))
          (let ((_%__kont2214422145%_
                 (lambda (_%$%g1369314262%_ _%$%g1369414264%_)
                   (cons (gx#datum->syntax '#f 'quote) (cons '#!void '()))))
                (_%__kont2214622147%_
                 (lambda (_%$%g1370414204%_
                          _%$%g1370514206%_
                          _%$%g1370614207%_)
                   _%$%g1370414204%_))
                (_%__kont2214822149%_
                 (lambda (_%$%g1371914101%_
                          _%$%g1372014103%_
                          _%$%g1372114104%_
                          _%$%g1372214105%_)
                   (let* ((_%$%g1412614134%_
                           (lambda (_%$%g1412714130%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1412714130%_)))
                          (_%$%g1412514153%_
                           (lambda (_%$%g1412714138%_)
                             (cons (gx#datum->syntax '#f 'if)
                                   (cons (cons (gx#datum->syntax '#f '##fx=)
                                               (cons _%$%g1372114104%_
                                                     (cons _%$%g1412714138%_
                                                           '())))
                                         (cons _%$%g1372014103%_
                                               (cons _%$%g1371914101%_
                                                     '()))))))
                          (__tmp24004 (gx#stx-e _%$%g1372214105%_)))
                     (declare (not safe))
                     (_%$%g1412514153%_ __tmp24004))))
                (_%__kont2215022151%_
                 (lambda (_%$%g1373813951%_
                          _%$%g1373913953%_
                          _%$%g1374013954%_
                          _%$%g1374113955%_
                          _%$%g1374213956%_)
                   (let* ((_%$%g1398013995%_
                           (lambda (_%$%g1398113991%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1398113991%_)))
                          (_%$%g1397914040%_
                           (lambda (_%$%g1398113999%_)
                             (if (gx#stx-pair? _%$%g1398113999%_)
                                 (let ((_%$%e1398414002%_
                                        (gx#syntax-e _%$%g1398113999%_)))
                                   (let ((_%$%hd1398514006%_
                                          (##car _%$%e1398414002%_))
                                         (_%$%tl1398614009%_
                                          (##cdr _%$%e1398414002%_)))
                                     (if (gx#stx-pair? _%$%tl1398614009%_)
                                         (let ((_%$%e1398714012%_
                                                (gx#syntax-e
                                                 _%$%tl1398614009%_)))
                                           (let ((_%$%hd1398814016%_
                                                  (##car _%$%e1398714012%_))
                                                 (_%$%tl1398914019%_
                                                  (##cdr _%$%e1398714012%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl1398914019%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'if)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##fx=)
                           (cons _%$%g1374113955%_
                                 (cons _%$%hd1398514006%_ '())))
                     (cons _%$%g1374013954%_
                           (cons (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fx=)
                                                   (cons _%$%g1374113955%_
                                                         (cons _%$%hd1398814016%_
                                                               '())))
                                             (cons _%$%g1373913953%_
                                                   (cons _%$%g1373813951%_
                                                         '()))))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1398013995%_
                                                    _%$%g1398113999%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g1398013995%_
                                            _%$%g1398113999%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g1398013995%_ _%$%g1398113999%_)))))
                          (__tmp24005
                           (list (gx#stx-e _%$%g1374213956%_)
                                 (fx1+ (gx#stx-e _%$%g1374213956%_)))))
                     (declare (not safe))
                     (_%$%g1397914040%_ __tmp24005))))
                (_%__kont2215222153%_
                 (lambda (_%$%g1376113852%_
                          _%$%g1376213854%_
                          _%$%g1376313855%_)
                   (cons (gx#datum->syntax '#f '~case-dispatch-bsearch)
                         (cons _%$%g1376313855%_
                               (cons _%$%g1376213854%_
                                     (foldr (lambda (_%$%g1387513878%_
                                                     _%$%g1387613881%_)
                                              (cons _%$%g1387513878%_
                                                    _%$%g1387613881%_))
                                            '()
                                            _%$%g1376113852%_)))))))
            (let* ((_%__match2229822299%_
                    (lambda (_%$%e1376413794%_
                             _%$%hd1376513798%_
                             _%$%tl1376613801%_
                             _%$%e1376713804%_
                             _%$%hd1376813808%_
                             _%$%tl1376913811%_
                             _%$%e1377013814%_
                             _%$%hd1377113818%_
                             _%$%tl1377213821%_
                             _%__splice2215422155%_
                             _%$%target1377313824%_
                             _%$%tl1377513827%_)
                      (letrec ((_%$%loop1377613830%_
                                (lambda (_%$%hd1377413834%_ _%$%K1378013837%_)
                                  (if (gx#stx-pair? _%$%hd1377413834%_)
                                      (let ((_%$%e1377713839%_
                                             (gx#syntax-e _%$%hd1377413834%_)))
                                        (let ((_%$%lp-tl1377913846%_
                                               (##cdr _%$%e1377713839%_))
                                              (_%$%lp-hd1377813843%_
                                               (##car _%$%e1377713839%_)))
                                          (let ((__tmp24006
                                                 (cons _%$%lp-hd1377813843%_
                                                       _%$%K1378013837%_)))
                                            (declare (not safe))
                                            (_%$%loop1377613830%_
                                             _%$%lp-tl1377913846%_
                                             __tmp24006))))
                                      (let ((_%$%K1378113849%_
                                             (reverse _%$%K1378013837%_)))
                                        (_%__kont2215222153%_
                                         _%$%K1378113849%_
                                         _%$%hd1377113818%_
                                         _%$%hd1376813808%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1377613830%_ _%$%target1377313824%_ '())))))
                   (_%__match2229022291%_
                    (lambda (_%$%e1376413794%_
                             _%$%hd1376513798%_
                             _%$%tl1376613801%_
                             _%$%e1376713804%_
                             _%$%hd1376813808%_
                             _%$%tl1376913811%_
                             _%$%e1377013814%_
                             _%$%hd1377113818%_
                             _%$%tl1377213821%_)
                      (if (gx#stx-pair/null? _%$%tl1377213821%_)
                          (let ((_%__splice2215422155%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1377213821%_
                                  '0)))
                            (let ((_%$%tl1377513827%_
                                   (##vector-ref _%__splice2215422155%_ '1))
                                  (_%$%target1377313824%_
                                   (##vector-ref _%__splice2215422155%_ '0)))
                              (if (gx#stx-null? _%$%tl1377513827%_)
                                  (_%__match2229822299%_
                                   _%$%e1376413794%_
                                   _%$%hd1376513798%_
                                   _%$%tl1376613801%_
                                   _%$%e1376713804%_
                                   _%$%hd1376813808%_
                                   _%$%tl1376913811%_
                                   _%$%e1377013814%_
                                   _%$%hd1377113818%_
                                   _%$%tl1377213821%_
                                   _%__splice2215422155%_
                                   _%$%target1377313824%_
                                   _%$%tl1377513827%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1369113787%_)))))
                          (let () (declare (not safe)) (_%$%g1369113787%_)))))
                   (_%__match2226422265%_
                    (lambda (_%$%e1374313891%_
                             _%$%hd1374413895%_
                             _%$%tl1374513898%_
                             _%$%e1374613901%_
                             _%$%hd1374713905%_
                             _%$%tl1374813908%_
                             _%$%e1374913911%_
                             _%$%hd1375013915%_
                             _%$%tl1375113918%_
                             _%$%e1375213921%_
                             _%$%hd1375313925%_
                             _%$%tl1375413928%_
                             _%$%e1375513931%_
                             _%$%hd1375613935%_
                             _%$%tl1375713938%_)
                      (if (gx#stx-pair? _%$%tl1375713938%_)
                          (let ((_%$%e1375813941%_
                                 (gx#syntax-e _%$%tl1375713938%_)))
                            (let ((_%$%tl1376013948%_
                                   (##cdr _%$%e1375813941%_))
                                  (_%$%hd1375913945%_
                                   (##car _%$%e1375813941%_)))
                              (if (gx#stx-null? _%$%tl1376013948%_)
                                  (_%__kont2215022151%_
                                   _%$%hd1375913945%_
                                   _%$%hd1375613935%_
                                   _%$%hd1375313925%_
                                   _%$%hd1375013915%_
                                   _%$%hd1374713905%_)
                                  (_%__match2229022291%_
                                   _%$%e1374313891%_
                                   _%$%hd1374413895%_
                                   _%$%tl1374513898%_
                                   _%$%e1374613901%_
                                   _%$%hd1374713905%_
                                   _%$%tl1374813908%_
                                   _%$%e1374913911%_
                                   _%$%hd1375013915%_
                                   _%$%tl1375113918%_))))
                          (_%__match2229022291%_
                           _%$%e1374313891%_
                           _%$%hd1374413895%_
                           _%$%tl1374513898%_
                           _%$%e1374613901%_
                           _%$%hd1374713905%_
                           _%$%tl1374813908%_
                           _%$%e1374913911%_
                           _%$%hd1375013915%_
                           _%$%tl1375113918%_))))
                   (_%__match2222622227%_
                    (lambda (_%$%e1372314051%_
                             _%$%hd1372414055%_
                             _%$%tl1372514058%_
                             _%$%e1372614061%_
                             _%$%hd1372714065%_
                             _%$%tl1372814068%_
                             _%$%e1372914071%_
                             _%$%hd1373014075%_
                             _%$%tl1373114078%_
                             _%$%e1373214081%_
                             _%$%hd1373314085%_
                             _%$%tl1373414088%_)
                      (if (gx#stx-pair? _%$%tl1373414088%_)
                          (let ((_%$%e1373514091%_
                                 (gx#syntax-e _%$%tl1373414088%_)))
                            (let ((_%$%tl1373714098%_
                                   (##cdr _%$%e1373514091%_))
                                  (_%$%hd1373614095%_
                                   (##car _%$%e1373514091%_)))
                              (if (gx#stx-null? _%$%tl1373714098%_)
                                  (_%__kont2214822149%_
                                   _%$%hd1373614095%_
                                   _%$%hd1373314085%_
                                   _%$%hd1373014075%_
                                   _%$%hd1372714065%_)
                                  (_%__match2226422265%_
                                   _%$%e1372314051%_
                                   _%$%hd1372414055%_
                                   _%$%tl1372514058%_
                                   _%$%e1372614061%_
                                   _%$%hd1372714065%_
                                   _%$%tl1372814068%_
                                   _%$%e1372914071%_
                                   _%$%hd1373014075%_
                                   _%$%tl1373114078%_
                                   _%$%e1373214081%_
                                   _%$%hd1373314085%_
                                   _%$%tl1373414088%_
                                   _%$%e1373514091%_
                                   _%$%hd1373614095%_
                                   _%$%tl1373714098%_))))
                          (_%__match2229022291%_
                           _%$%e1372314051%_
                           _%$%hd1372414055%_
                           _%$%tl1372514058%_
                           _%$%e1372614061%_
                           _%$%hd1372714065%_
                           _%$%tl1372814068%_
                           _%$%e1372914071%_
                           _%$%hd1373014075%_
                           _%$%tl1373114078%_))))
                   (_%__match2219422195%_
                    (lambda (_%$%e1370714164%_
                             _%$%hd1370814168%_
                             _%$%tl1370914171%_
                             _%$%e1371014174%_
                             _%$%hd1371114178%_
                             _%$%tl1371214181%_
                             _%$%e1371314184%_
                             _%$%hd1371414188%_
                             _%$%tl1371514191%_)
                      (if (gx#stx-pair? _%$%tl1371514191%_)
                          (let ((_%$%e1371614194%_
                                 (gx#syntax-e _%$%tl1371514191%_)))
                            (let ((_%$%tl1371814201%_
                                   (##cdr _%$%e1371614194%_))
                                  (_%$%hd1371714198%_
                                   (##car _%$%e1371614194%_)))
                              (if (gx#stx-null? _%$%tl1371814201%_)
                                  (_%__kont2214622147%_
                                   _%$%hd1371714198%_
                                   _%$%hd1371414188%_
                                   _%$%hd1371114178%_)
                                  (_%__match2222622227%_
                                   _%$%e1370714164%_
                                   _%$%hd1370814168%_
                                   _%$%tl1370914171%_
                                   _%$%e1371014174%_
                                   _%$%hd1371114178%_
                                   _%$%tl1371214181%_
                                   _%$%e1371314184%_
                                   _%$%hd1371414188%_
                                   _%$%tl1371514191%_
                                   _%$%e1371614194%_
                                   _%$%hd1371714198%_
                                   _%$%tl1371814201%_))))
                          (_%__match2229022291%_
                           _%$%e1370714164%_
                           _%$%hd1370814168%_
                           _%$%tl1370914171%_
                           _%$%e1371014174%_
                           _%$%hd1371114178%_
                           _%$%tl1371214181%_
                           _%$%e1371314184%_
                           _%$%hd1371414188%_
                           _%$%tl1371514191%_)))))
              (if (gx#stx-pair? _%__stx2214122143%_)
                  (let ((_%$%e1369514232%_ (gx#syntax-e _%__stx2214122143%_)))
                    (let ((_%$%tl1369714239%_ (##cdr _%$%e1369514232%_))
                          (_%$%hd1369614236%_ (##car _%$%e1369514232%_)))
                      (if (gx#stx-pair? _%$%tl1369714239%_)
                          (let ((_%$%e1369814242%_
                                 (gx#syntax-e _%$%tl1369714239%_)))
                            (let ((_%$%tl1370014249%_
                                   (##cdr _%$%e1369814242%_))
                                  (_%$%hd1369914246%_
                                   (##car _%$%e1369814242%_)))
                              (if (gx#stx-pair? _%$%tl1370014249%_)
                                  (let ((_%$%e1370114252%_
                                         (gx#syntax-e _%$%tl1370014249%_)))
                                    (let ((_%$%tl1370314259%_
                                           (##cdr _%$%e1370114252%_))
                                          (_%$%hd1370214256%_
                                           (##car _%$%e1370114252%_)))
                                      (if (gx#stx-null? _%$%tl1370314259%_)
                                          (_%__kont2214422145%_
                                           _%$%hd1370214256%_
                                           _%$%hd1369914246%_)
                                          (_%__match2219422195%_
                                           _%$%e1369514232%_
                                           _%$%hd1369614236%_
                                           _%$%tl1369714239%_
                                           _%$%e1369814242%_
                                           _%$%hd1369914246%_
                                           _%$%tl1370014249%_
                                           _%$%e1370114252%_
                                           _%$%hd1370214256%_
                                           _%$%tl1370314259%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1369113787%_)))))
                          (let () (declare (not safe)) (_%$%g1369113787%_)))))
                  (let () (declare (not safe)) (_%$%g1369113787%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch-bsearch|
      (lambda (_%stx14284%_)
        (letrec ((_%split14287%_
                  (lambda (_%lst14642%_ _%mid14644%_)
                    (let _%lp14646%_ ((_%i14649%_ '0)
                                      (_%rest14651%_ _%lst14642%_)
                                      (_%left14652%_ '()))
                      (if (fx< _%i14649%_ _%mid14644%_)
                          (let ((__tmp24009 (fx1+ _%i14649%_))
                                (__tmp24008 (cdr _%rest14651%_))
                                (__tmp24007
                                 (cons (car _%rest14651%_) _%left14652%_)))
                            (declare (not safe))
                            (_%lp14646%_ __tmp24009 __tmp24008 __tmp24007))
                          (values (reverse _%left14652%_) _%rest14651%_))))))
          (let* ((_%$%g1429014318%_
                  (lambda (_%$%g1429114314%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1429114314%_)))
                 (_%$%g1428914638%_
                  (lambda (_%$%g1429114322%_)
                    (if (gx#stx-pair? _%$%g1429114322%_)
                        (let ((_%$%e1429514325%_
                               (gx#syntax-e _%$%g1429114322%_)))
                          (let ((_%$%hd1429614329%_ (##car _%$%e1429514325%_))
                                (_%$%tl1429714332%_ (##cdr _%$%e1429514325%_)))
                            (if (gx#stx-pair? _%$%tl1429714332%_)
                                (let ((_%$%e1429814335%_
                                       (gx#syntax-e _%$%tl1429714332%_)))
                                  (let ((_%$%hd1429914339%_
                                         (##car _%$%e1429814335%_))
                                        (_%$%tl1430014342%_
                                         (##cdr _%$%e1429814335%_)))
                                    (if (gx#stx-pair? _%$%tl1430014342%_)
                                        (let ((_%$%e1430114345%_
                                               (gx#syntax-e
                                                _%$%tl1430014342%_)))
                                          (let ((_%$%hd1430214349%_
                                                 (##car _%$%e1430114345%_))
                                                (_%$%tl1430314352%_
                                                 (##cdr _%$%e1430114345%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl1430314352%_)
                                                (let ((_g24010_
                                                       (gx#syntax-split-splice
                                                        _%$%tl1430314352%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g24011_
                                                           (if (##values?
                                                                _g24010_)
                                                               (##values-length
                                                                _g24010_)
                                                               1)))
                                                      (if (not (##fx= _g24011_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g24011_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target1430414355%_
                                                           (##values-ref
                                                            _g24010_
                                                            0))
                                                          (_%$%tl1430614358%_
                                                           (##values-ref
                                                            _g24010_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1430614358%_)
                                                          (letrec ((_%$%loop1430714361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd1430514365%_ _%$%K1431114368%_)
                              (if (gx#stx-pair? _%$%hd1430514365%_)
                                  (let ((_%$%e1430814370%_
                                         (gx#syntax-e _%$%hd1430514365%_)))
                                    (let ((_%$%lp-hd1430914374%_
                                           (##car _%$%e1430814370%_))
                                          (_%$%lp-tl1431014377%_
                                           (##cdr _%$%e1430814370%_)))
                                      (let ((__tmp24012
                                             (cons _%$%lp-hd1430914374%_
                                                   _%$%K1431114368%_)))
                                        (declare (not safe))
                                        (_%$%loop1430714361%_
                                         _%$%lp-tl1431014377%_
                                         __tmp24012))))
                                  (let* ((_%$%K1431214380%_
                                          (reverse _%$%K1431114368%_))
                                         (_%len14416%_
                                          (length (foldr (lambda (_%$%g1440714410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g1440814413%_)
                   (cons _%$%g1440714410%_ _%$%g1440814413%_))
                 '()
                 _%$%K1431214380%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%mid14419%_
                                          (##fxquotient _%len14416%_ '2))
                                         (_g24013_
                                          (let ((__tmp24015
                                                 (foldr (lambda (_%$%g1442114424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1442214427%_)
                  (cons _%$%g1442114424%_ _%$%g1442214427%_))
                '()
                _%$%K1431214380%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%split14287%_
                                             __tmp24015
                                             _%mid14419%_))))
                                    (begin
                                      (let ((_g24014_
                                             (if (##values? _g24013_)
                                                 (##values-length _g24013_)
                                                 1)))
                                        (if (not (##fx= _g24014_ 2))
                                            (error "Context expects 2 values"
                                                   _g24014_)))
                                      (let ((_%left14430%_
                                             (##values-ref _g24013_ 0))
                                            (_%right14432%_
                                             (##values-ref _g24013_ 1)))
                                        (let* ((_%$%g1443614477%_
                                                (lambda (_%$%g1443714473%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g1443714473%_)))
                                               (_%$%g1443514634%_
                                                (lambda (_%$%g1443714481%_)
                                                  (if (gx#stx-pair?
                                                       _%$%g1443714481%_)
                                                      (let ((_%$%e1444214484%_
                                                             (gx#syntax-e
                                                              _%$%g1443714481%_)))
                                                        (let ((_%$%hd1444314488%_
                                                               (##car _%$%e1444214484%_))
                                                              (_%$%tl1444414491%_
                                                               (##cdr _%$%e1444214484%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1444414491%_)
                                                              (let ((_%$%e1444514494%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1444414491%_)))
                        (let ((_%$%hd1444614498%_ (##car _%$%e1444514494%_))
                              (_%$%tl1444714501%_ (##cdr _%$%e1444514494%_)))
                          (if (gx#stx-pair/null? _%$%hd1444614498%_)
                              (let ((_g24016_
                                     (gx#syntax-split-splice
                                      _%$%hd1444614498%_
                                      '0)))
                                (begin
                                  (let ((_g24017_
                                         (if (##values? _g24016_)
                                             (##values-length _g24016_)
                                             1)))
                                    (if (not (##fx= _g24017_ 2))
                                        (error "Context expects 2 values"
                                               _g24017_)))
                                  (let ((_%$%target1444814504%_
                                         (##values-ref _g24016_ 0))
                                        (_%$%tl1445014507%_
                                         (##values-ref _g24016_ 1)))
                                    (if (gx#stx-null? _%$%tl1445014507%_)
                                        (letrec ((_%$%loop1445114510%_
                                                  (lambda (_%$%hd1444914514%_
                                                           _%$%K-left1445514517%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1444914514%_)
                                                        (let ((_%$%e1445214519%_
                                                               (gx#syntax-e
                                                                _%$%hd1444914514%_)))
                                                          (let ((_%$%lp-hd1445314523%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1445214519%_))
                        (_%$%lp-tl1445414526%_ (##cdr _%$%e1445214519%_)))
                    (let ((__tmp24018
                           (cons _%$%lp-hd1445314523%_
                                 _%$%K-left1445514517%_)))
                      (declare (not safe))
                      (_%$%loop1445114510%_
                       _%$%lp-tl1445414526%_
                       __tmp24018))))
                (let ((_%$%K-left1445614529%_
                       (reverse _%$%K-left1445514517%_)))
                  (if (gx#stx-pair? _%$%tl1444714501%_)
                      (let ((_%$%e1445714532%_
                             (gx#syntax-e _%$%tl1444714501%_)))
                        (let ((_%$%hd1445814536%_ (##car _%$%e1445714532%_))
                              (_%$%tl1445914539%_ (##cdr _%$%e1445714532%_)))
                          (if (gx#stx-pair/null? _%$%hd1445814536%_)
                              (let ((_g24019_
                                     (gx#syntax-split-splice
                                      _%$%hd1445814536%_
                                      '0)))
                                (begin
                                  (let ((_g24020_
                                         (if (##values? _g24019_)
                                             (##values-length _g24019_)
                                             1)))
                                    (if (not (##fx= _g24020_ 2))
                                        (error "Context expects 2 values"
                                               _g24020_)))
                                  (let ((_%$%target1446014542%_
                                         (##values-ref _g24019_ 0))
                                        (_%$%tl1446214545%_
                                         (##values-ref _g24019_ 1)))
                                    (if (gx#stx-null? _%$%tl1446214545%_)
                                        (letrec ((_%$%loop1446314548%_
                                                  (lambda (_%$%hd1446114552%_
                                                           _%$%K-right1446714555%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1446114552%_)
                                                        (let ((_%$%e1446414557%_
                                                               (gx#syntax-e
                                                                _%$%hd1446114552%_)))
                                                          (let ((_%$%lp-hd1446514561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1446414557%_))
                        (_%$%lp-tl1446614564%_ (##cdr _%$%e1446414557%_)))
                    (let ((__tmp24021
                           (cons _%$%lp-hd1446514561%_
                                 _%$%K-right1446714555%_)))
                      (declare (not safe))
                      (_%$%loop1446314548%_
                       _%$%lp-tl1446614564%_
                       __tmp24021))))
                (let ((_%$%K-right1446814567%_
                       (reverse _%$%K-right1446714555%_)))
                  (if (gx#stx-pair? _%$%tl1445914539%_)
                      (let ((_%$%e1446914570%_
                             (gx#syntax-e _%$%tl1445914539%_)))
                        (let ((_%$%hd1447014574%_ (##car _%$%e1446914570%_))
                              (_%$%tl1447114577%_ (##cdr _%$%e1446914570%_)))
                          (if (gx#stx-null? _%$%tl1447114577%_)
                              (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1430214349%_
                                                      (cons _%$%hd1447014574%_
                                                            '())))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '~case-dispatch*)
                                                      (cons _%$%hd1429914339%_
                                                            (cons _%$%hd1430214349%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1461714622%_ _%$%g1461814625%_)
                                   (cons _%$%g1461714622%_ _%$%g1461814625%_))
                                 '()
                                 _%$%K-left1445614529%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '~case-dispatch*)
                                                            (cons _%$%hd1447014574%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1430214349%_
                                (foldr (lambda (_%$%g1461914628%_
                                                _%$%g1462014631%_)
                                         (cons _%$%g1461914628%_
                                               _%$%g1462014631%_))
                                       '()
                                       _%$%K-right1446814567%_))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g1443614477%_ _%$%g1443714481%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443614477%_ _%$%g1443714481%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1446314548%_
                                             _%$%target1446014542%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1443614477%_
                                           _%$%g1443714481%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1443614477%_ _%$%g1443714481%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443614477%_ _%$%g1443714481%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1445114510%_
                                             _%$%target1444814504%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1443614477%_
                                           _%$%g1443714481%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1443614477%_ _%$%g1443714481%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1443614477%_ _%$%g1443714481%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1443614477%_ _%$%g1443714481%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp24022
                                                (list _%mid14419%_
                                                      _%left14430%_
                                                      _%right14432%_
                                                      (fx+ _%mid14419%_
                                                           (gx#stx-e
                                                            _%$%hd1429914339%_)))))
                                          (declare (not safe))
                                          (_%$%g1443514634%_
                                           __tmp24022)))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop1430714361%_ _%$%target1430414355%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1429014318%_ _%$%g1429114322%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1429014318%_
                                                   _%$%g1429114322%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1429014318%_
                                           _%$%g1429114322%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1429014318%_ _%$%g1429114322%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1429014318%_ _%$%g1429114322%_))))))
            (declare (not safe))
            (_%$%g1428914638%_ _%stx14284%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#begin0|
      (lambda (_%$stx14658%_)
        (let* ((_%__stx2230122303%_ _%$stx14658%_)
               (_%$%g1466314694%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2230122303%_))))
          (let ((_%__kont2230422305%_
                 (lambda (_%$%g1466514804%_) _%$%g1466514804%_))
                (_%__kont2230622307%_
                 (lambda (_%$%g1467214749%_ _%$%g1467314751%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons (gx#datum->syntax '#f '$r)
                                     (cons _%$%g1467314751%_ '()))
                               (cons (cons (gx#datum->syntax '#f '%#expression)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'begin)
                                                       (foldr (lambda (_%$%g1476814771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1476914774%_)
                        (cons _%$%g1476814771%_ _%$%g1476914774%_))
                      '()
                      _%$%g1467214749%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     (cons (gx#datum->syntax '#f '$r)
                                           '())))))))
            (let* ((_%__match2234422345%_
                    (lambda (_%$%e1467414701%_
                             _%$%hd1467514705%_
                             _%$%tl1467614708%_
                             _%$%e1467714711%_
                             _%$%hd1467814715%_
                             _%$%tl1467914718%_
                             _%__splice2230822309%_
                             _%$%target1468014721%_
                             _%$%tl1468214724%_)
                      (letrec ((_%$%loop1468314727%_
                                (lambda (_%$%hd1468114731%_
                                         _%$%rest1468714734%_)
                                  (if (gx#stx-pair? _%$%hd1468114731%_)
                                      (let ((_%$%e1468414736%_
                                             (gx#syntax-e _%$%hd1468114731%_)))
                                        (let ((_%$%lp-tl1468614743%_
                                               (##cdr _%$%e1468414736%_))
                                              (_%$%lp-hd1468514740%_
                                               (##car _%$%e1468414736%_)))
                                          (let ((__tmp24023
                                                 (cons _%$%lp-hd1468514740%_
                                                       _%$%rest1468714734%_)))
                                            (declare (not safe))
                                            (_%$%loop1468314727%_
                                             _%$%lp-tl1468614743%_
                                             __tmp24023))))
                                      (let ((_%$%rest1468814746%_
                                             (reverse _%$%rest1468714734%_)))
                                        (_%__kont2230622307%_
                                         _%$%rest1468814746%_
                                         _%$%hd1467814715%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1468314727%_ _%$%target1468014721%_ '())))))
                   (_%__match2233622337%_
                    (lambda (_%$%e1467414701%_
                             _%$%hd1467514705%_
                             _%$%tl1467614708%_
                             _%$%e1467714711%_
                             _%$%hd1467814715%_
                             _%$%tl1467914718%_)
                      (if (gx#stx-pair/null? _%$%tl1467914718%_)
                          (let ((_%__splice2230822309%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1467914718%_
                                  '0)))
                            (let ((_%$%tl1468214724%_
                                   (##vector-ref _%__splice2230822309%_ '1))
                                  (_%$%target1468014721%_
                                   (##vector-ref _%__splice2230822309%_ '0)))
                              (if (gx#stx-null? _%$%tl1468214724%_)
                                  (_%__match2234422345%_
                                   _%$%e1467414701%_
                                   _%$%hd1467514705%_
                                   _%$%tl1467614708%_
                                   _%$%e1467714711%_
                                   _%$%hd1467814715%_
                                   _%$%tl1467914718%_
                                   _%__splice2230822309%_
                                   _%$%target1468014721%_
                                   _%$%tl1468214724%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1466314694%_)))))
                          (let () (declare (not safe)) (_%$%g1466314694%_))))))
              (if (gx#stx-pair? _%__stx2230122303%_)
                  (let ((_%$%e1466614784%_ (gx#syntax-e _%__stx2230122303%_)))
                    (let ((_%$%tl1466814791%_ (##cdr _%$%e1466614784%_))
                          (_%$%hd1466714788%_ (##car _%$%e1466614784%_)))
                      (if (gx#stx-pair? _%$%tl1466814791%_)
                          (let ((_%$%e1466914794%_
                                 (gx#syntax-e _%$%tl1466814791%_)))
                            (let ((_%$%tl1467114801%_
                                   (##cdr _%$%e1466914794%_))
                                  (_%$%hd1467014798%_
                                   (##car _%$%e1466914794%_)))
                              (if (gx#stx-null? _%$%tl1467114801%_)
                                  (_%__kont2230422305%_ _%$%hd1467014798%_)
                                  (_%__match2233622337%_
                                   _%$%e1466614784%_
                                   _%$%hd1466714788%_
                                   _%$%tl1466814791%_
                                   _%$%e1466914794%_
                                   _%$%hd1467014798%_
                                   _%$%tl1467114801%_))))
                          (let () (declare (not safe)) (_%$%g1466314694%_)))))
                  (let () (declare (not safe)) (_%$%g1466314694%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#rec|
      (lambda (_%$stx14822%_)
        (let* ((_%__stx2234722349%_ _%$stx14822%_)
               (_%$%g1482814881%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2234722349%_))))
          (let ((_%__kont2235022351%_
                 (lambda (_%$%g1483015081%_ _%$%g1483115083%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1483115083%_
                                           (cons _%$%g1483015081%_ '()))
                                     '())
                               (cons _%$%g1483115083%_ '())))))
                (_%__kont2235222353%_
                 (lambda (_%$%g1484115025%_ _%$%g1484215027%_)
                   (cons (gx#datum->syntax '#f 'letrec-values)
                         (cons (cons (cons _%$%g1484215027%_
                                           (cons _%$%g1484115025%_ '()))
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'values)
                                           _%$%g1484215027%_)
                                     '())))))
                (_%__kont2235422355%_
                 (lambda (_%$%g1485514946%_
                          _%$%g1485614948%_
                          _%$%g1485714949%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1485714949%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda)
                                                       (cons _%$%g1485614948%_
                                                             (foldr (lambda (_%$%g1496914972%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1497014975%_)
                              (cons _%$%g1496914972%_ _%$%g1497014975%_))
                            '()
                            _%$%g1485514946%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     '())
                               (cons _%$%g1485714949%_ '()))))))
            (let* ((_%__match2243422435%_
                    (lambda (_%$%e1485814888%_
                             _%$%hd1485914892%_
                             _%$%tl1486014895%_
                             _%$%e1486114898%_
                             _%$%hd1486214902%_
                             _%$%tl1486314905%_
                             _%$%e1486414908%_
                             _%$%hd1486514912%_
                             _%$%tl1486614915%_
                             _%__splice2235622357%_
                             _%$%target1486714918%_
                             _%$%tl1486914921%_)
                      (letrec ((_%$%loop1487014924%_
                                (lambda (_%$%hd1486814928%_
                                         _%$%body1487414931%_)
                                  (if (gx#stx-pair? _%$%hd1486814928%_)
                                      (let ((_%$%e1487114933%_
                                             (gx#syntax-e _%$%hd1486814928%_)))
                                        (let ((_%$%lp-tl1487314940%_
                                               (##cdr _%$%e1487114933%_))
                                              (_%$%lp-hd1487214937%_
                                               (##car _%$%e1487114933%_)))
                                          (let ((__tmp24024
                                                 (cons _%$%lp-hd1487214937%_
                                                       _%$%body1487414931%_)))
                                            (declare (not safe))
                                            (_%$%loop1487014924%_
                                             _%$%lp-tl1487314940%_
                                             __tmp24024))))
                                      (let ((_%$%body1487514943%_
                                             (reverse _%$%body1487414931%_)))
                                        (let ((_%$%g1485514946%_
                                               _%$%body1487514943%_)
                                              (_%$%g1485614948%_
                                               _%$%tl1486614915%_)
                                              (_%$%g1485714949%_
                                               _%$%hd1486514912%_))
                                          (if (gx#identifier?
                                               _%$%g1485714949%_)
                                              (_%__kont2235422355%_
                                               _%$%g1485514946%_
                                               _%$%g1485614948%_
                                               _%$%g1485714949%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1482814881%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1487014924%_ _%$%target1486714918%_ '())))))
                   (_%__match2242622427%_
                    (lambda (_%$%e1485814888%_
                             _%$%hd1485914892%_
                             _%$%tl1486014895%_
                             _%$%e1486114898%_
                             _%$%hd1486214902%_
                             _%$%tl1486314905%_
                             _%$%e1486414908%_
                             _%$%hd1486514912%_
                             _%$%tl1486614915%_)
                      (if (gx#stx-pair/null? _%$%tl1486314905%_)
                          (let ((_%__splice2235622357%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1486314905%_
                                  '0)))
                            (let ((_%$%tl1486914921%_
                                   (##vector-ref _%__splice2235622357%_ '1))
                                  (_%$%target1486714918%_
                                   (##vector-ref _%__splice2235622357%_ '0)))
                              (if (gx#stx-null? _%$%tl1486914921%_)
                                  (_%__match2243422435%_
                                   _%$%e1485814888%_
                                   _%$%hd1485914892%_
                                   _%$%tl1486014895%_
                                   _%$%e1486114898%_
                                   _%$%hd1486214902%_
                                   _%$%tl1486314905%_
                                   _%$%e1486414908%_
                                   _%$%hd1486514912%_
                                   _%$%tl1486614915%_
                                   _%__splice2235622357%_
                                   _%$%target1486714918%_
                                   _%$%tl1486914921%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1482814881%_)))))
                          (let () (declare (not safe)) (_%$%g1482814881%_)))))
                   (_%__match2240822409%_
                    (lambda (_%$%e1484314985%_
                             _%$%hd1484414989%_
                             _%$%tl1484514992%_
                             _%$%e1484614995%_
                             _%$%hd1484714999%_
                             _%$%tl1484815002%_
                             _%$%e1484915005%_
                             _%$%hd1485015009%_
                             _%$%tl1485115012%_
                             _%$%e1485215015%_
                             _%$%hd1485315019%_
                             _%$%tl1485415022%_)
                      (let ((_%$%g1484115025%_ _%$%hd1485315019%_)
                            (_%$%g1484215027%_ _%$%tl1485115012%_))
                        (if (gx#identifier-list? _%$%g1484215027%_)
                            (_%__kont2235222353%_
                             _%$%g1484115025%_
                             _%$%g1484215027%_)
                            (_%__match2242622427%_
                             _%$%e1484314985%_
                             _%$%hd1484414989%_
                             _%$%tl1484514992%_
                             _%$%e1484614995%_
                             _%$%hd1484714999%_
                             _%$%tl1484815002%_
                             _%$%e1484915005%_
                             _%$%hd1485015009%_
                             _%$%tl1485115012%_)))))
                   (_%__match2239022391%_
                    (lambda (_%$%e1484314985%_
                             _%$%hd1484414989%_
                             _%$%tl1484514992%_
                             _%$%e1484614995%_
                             _%$%hd1484714999%_
                             _%$%tl1484815002%_)
                      (if (gx#stx-pair? _%$%hd1484714999%_)
                          (let ((_%$%e1484915005%_
                                 (gx#syntax-e _%$%hd1484714999%_)))
                            (let ((_%$%tl1485115012%_
                                   (##cdr _%$%e1484915005%_))
                                  (_%$%hd1485015009%_
                                   (##car _%$%e1484915005%_)))
                              (if (gx#identifier? _%$%hd1485015009%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24025_|
                                       _%$%hd1485015009%_)
                                      (if (gx#stx-pair? _%$%tl1484815002%_)
                                          (let ((_%$%e1485215015%_
                                                 (gx#syntax-e
                                                  _%$%tl1484815002%_)))
                                            (let ((_%$%tl1485415022%_
                                                   (##cdr _%$%e1485215015%_))
                                                  (_%$%hd1485315019%_
                                                   (##car _%$%e1485215015%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1485415022%_)
                                                  (_%__match2240822409%_
                                                   _%$%e1484314985%_
                                                   _%$%hd1484414989%_
                                                   _%$%tl1484514992%_
                                                   _%$%e1484614995%_
                                                   _%$%hd1484714999%_
                                                   _%$%tl1484815002%_
                                                   _%$%e1484915005%_
                                                   _%$%hd1485015009%_
                                                   _%$%tl1485115012%_
                                                   _%$%e1485215015%_
                                                   _%$%hd1485315019%_
                                                   _%$%tl1485415022%_)
                                                  (_%__match2242622427%_
                                                   _%$%e1484314985%_
                                                   _%$%hd1484414989%_
                                                   _%$%tl1484514992%_
                                                   _%$%e1484614995%_
                                                   _%$%hd1484714999%_
                                                   _%$%tl1484815002%_
                                                   _%$%e1484915005%_
                                                   _%$%hd1485015009%_
                                                   _%$%tl1485115012%_))))
                                          (_%__match2242622427%_
                                           _%$%e1484314985%_
                                           _%$%hd1484414989%_
                                           _%$%tl1484514992%_
                                           _%$%e1484614995%_
                                           _%$%hd1484714999%_
                                           _%$%tl1484815002%_
                                           _%$%e1484915005%_
                                           _%$%hd1485015009%_
                                           _%$%tl1485115012%_))
                                      (_%__match2242622427%_
                                       _%$%e1484314985%_
                                       _%$%hd1484414989%_
                                       _%$%tl1484514992%_
                                       _%$%e1484614995%_
                                       _%$%hd1484714999%_
                                       _%$%tl1484815002%_
                                       _%$%e1484915005%_
                                       _%$%hd1485015009%_
                                       _%$%tl1485115012%_))
                                  (_%__match2242622427%_
                                   _%$%e1484314985%_
                                   _%$%hd1484414989%_
                                   _%$%tl1484514992%_
                                   _%$%e1484614995%_
                                   _%$%hd1484714999%_
                                   _%$%tl1484815002%_
                                   _%$%e1484915005%_
                                   _%$%hd1485015009%_
                                   _%$%tl1485115012%_))))
                          (let () (declare (not safe)) (_%$%g1482814881%_)))))
                   (_%__match2237822379%_
                    (lambda (_%$%e1483215051%_
                             _%$%hd1483315055%_
                             _%$%tl1483415058%_
                             _%$%e1483515061%_
                             _%$%hd1483615065%_
                             _%$%tl1483715068%_
                             _%$%e1483815071%_
                             _%$%hd1483915075%_
                             _%$%tl1484015078%_)
                      (let ((_%$%g1483015081%_ _%$%hd1483915075%_)
                            (_%$%g1483115083%_ _%$%hd1483615065%_))
                        (if (gx#identifier? _%$%g1483115083%_)
                            (_%__kont2235022351%_
                             _%$%g1483015081%_
                             _%$%g1483115083%_)
                            (_%__match2239022391%_
                             _%$%e1483215051%_
                             _%$%hd1483315055%_
                             _%$%tl1483415058%_
                             _%$%e1483515061%_
                             _%$%hd1483615065%_
                             _%$%tl1483715068%_))))))
              (if (gx#stx-pair? _%__stx2234722349%_)
                  (let ((_%$%e1483215051%_ (gx#syntax-e _%__stx2234722349%_)))
                    (let ((_%$%tl1483415058%_ (##cdr _%$%e1483215051%_))
                          (_%$%hd1483315055%_ (##car _%$%e1483215051%_)))
                      (if (gx#stx-pair? _%$%tl1483415058%_)
                          (let ((_%$%e1483515061%_
                                 (gx#syntax-e _%$%tl1483415058%_)))
                            (let ((_%$%tl1483715068%_
                                   (##cdr _%$%e1483515061%_))
                                  (_%$%hd1483615065%_
                                   (##car _%$%e1483515061%_)))
                              (if (gx#stx-pair? _%$%tl1483715068%_)
                                  (let ((_%$%e1483815071%_
                                         (gx#syntax-e _%$%tl1483715068%_)))
                                    (let ((_%$%tl1484015078%_
                                           (##cdr _%$%e1483815071%_))
                                          (_%$%hd1483915075%_
                                           (##car _%$%e1483815071%_)))
                                      (if (gx#stx-null? _%$%tl1484015078%_)
                                          (_%__match2237822379%_
                                           _%$%e1483215051%_
                                           _%$%hd1483315055%_
                                           _%$%tl1483415058%_
                                           _%$%e1483515061%_
                                           _%$%hd1483615065%_
                                           _%$%tl1483715068%_
                                           _%$%e1483815071%_
                                           _%$%hd1483915075%_
                                           _%$%tl1484015078%_)
                                          (_%__match2239022391%_
                                           _%$%e1483215051%_
                                           _%$%hd1483315055%_
                                           _%$%tl1483415058%_
                                           _%$%e1483515061%_
                                           _%$%hd1483615065%_
                                           _%$%tl1483715068%_))))
                                  (_%__match2239022391%_
                                   _%$%e1483215051%_
                                   _%$%hd1483315055%_
                                   _%$%tl1483415058%_
                                   _%$%e1483515061%_
                                   _%$%hd1483615065%_
                                   _%$%tl1483715068%_))))
                          (let () (declare (not safe)) (_%$%g1482814881%_)))))
                  (let () (declare (not safe)) (_%$%g1482814881%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet|
      (lambda (_%$stx15103%_)
        (let* ((_%$%g1510715118%_
                (lambda (_%$%g1510815114%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1510815114%_)))
               (_%$%g1510615147%_
                (lambda (_%$%g1510815122%_)
                  (if (gx#stx-pair? _%$%g1510815122%_)
                      (let ((_%$%e1511015125%_
                             (gx#syntax-e _%$%g1510815122%_)))
                        (let ((_%$%hd1511115129%_ (##car _%$%e1511015125%_))
                              (_%$%tl1511215132%_ (##cdr _%$%e1511015125%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let)
                                      _%$%tl1511215132%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1510715118%_ _%$%g1510815122%_))))))
          (declare (not safe))
          (_%$%g1510615147%_ _%$stx15103%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet|
      (lambda (_%stx15151%_)
        (letrec ((_%let-bind?15154%_
                  (lambda (_%x15975%_)
                    (let* ((_%__stx2243722439%_ _%x15975%_)
                           (_%$%g1598015999%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2243722439%_))))
                      (let ((_%__kont2244022441%_
                             (lambda (_%$%g1598216067%_ _%$%g1598316069%_)
                               (let ()
                                 (declare (not safe))
                                 (_%let-head?15157%_ _%$%g1598316069%_))))
                            (_%__kont2244222443%_
                             (lambda (_%$%g1599016027%_) '#t))
                            (_%__kont2244422445%_ (lambda () '#f)))
                        (let ((_%__match2246622467%_
                               (lambda (_%$%e1599116017%_
                                        _%$%hd1599216021%_
                                        _%$%tl1599316024%_)
                                 (if (gx#stx-null? _%$%tl1599316024%_)
                                     (_%__kont2244222443%_ _%$%hd1599216021%_)
                                     (_%__kont2244422445%_)))))
                          (if (gx#stx-pair? _%__stx2243722439%_)
                              (let ((_%$%e1598416047%_
                                     (gx#syntax-e _%__stx2243722439%_)))
                                (let ((_%$%tl1598616054%_
                                       (##cdr _%$%e1598416047%_))
                                      (_%$%hd1598516051%_
                                       (##car _%$%e1598416047%_)))
                                  (if (gx#stx-pair? _%$%tl1598616054%_)
                                      (let ((_%$%e1598716057%_
                                             (gx#syntax-e _%$%tl1598616054%_)))
                                        (let ((_%$%tl1598916064%_
                                               (##cdr _%$%e1598716057%_))
                                              (_%$%hd1598816061%_
                                               (##car _%$%e1598716057%_)))
                                          (if (gx#stx-null? _%$%tl1598916064%_)
                                              (_%__kont2244022441%_
                                               _%$%hd1598816061%_
                                               _%$%hd1598516051%_)
                                              (_%__kont2244422445%_))))
                                      (_%__match2246622467%_
                                       _%$%e1598416047%_
                                       _%$%hd1598516051%_
                                       _%$%tl1598616054%_))))
                              (_%__kont2244422445%_)))))))
                 (_%let-bind15156%_
                  (lambda (_%x15877%_)
                    (let* ((_%__stx2247122473%_ _%x15877%_)
                           (_%$%g1588115900%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2247122473%_))))
                      (let ((_%__kont2247422475%_
                             (lambda (_%$%g1588315956%_ _%$%g1588415958%_)
                               _%x15877%_))
                            (_%__kont2247622477%_
                             (lambda (_%$%g1589115917%_)
                               (cons (gx#datum->syntax '#f '_)
                                     (cons _%$%g1589115917%_ '())))))
                        (let ((_%__match2249822499%_
                               (lambda (_%$%e1589215907%_
                                        _%$%hd1589315911%_
                                        _%$%tl1589415914%_)
                                 (if (gx#stx-null? _%$%tl1589415914%_)
                                     (_%__kont2247622477%_ _%$%hd1589315911%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1588115900%_))))))
                          (if (gx#stx-pair? _%__stx2247122473%_)
                              (let ((_%$%e1588515936%_
                                     (gx#syntax-e _%__stx2247122473%_)))
                                (let ((_%$%tl1588715943%_
                                       (##cdr _%$%e1588515936%_))
                                      (_%$%hd1588615940%_
                                       (##car _%$%e1588515936%_)))
                                  (if (gx#stx-pair? _%$%tl1588715943%_)
                                      (let ((_%$%e1588815946%_
                                             (gx#syntax-e _%$%tl1588715943%_)))
                                        (let ((_%$%tl1589015953%_
                                               (##cdr _%$%e1588815946%_))
                                              (_%$%hd1588915950%_
                                               (##car _%$%e1588815946%_)))
                                          (if (gx#stx-null? _%$%tl1589015953%_)
                                              (_%__kont2247422475%_
                                               _%$%hd1588915950%_
                                               _%$%hd1588615940%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1588115900%_)))))
                                      (_%__match2249822499%_
                                       _%$%e1588515936%_
                                       _%$%hd1588615940%_
                                       _%$%tl1588715943%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1588115900%_))))))))
                 (_%let-head?15157%_
                  (lambda (_%x15817%_)
                    (let* ((_%__stx2250322505%_ _%x15817%_)
                           (_%$%g1582115832%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2250322505%_))))
                      (let ((_%__kont2250622507%_
                             (lambda (_%$%g1582315860%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g1582315860%_)))
                            (_%__kont2250822509%_
                             (lambda () (gx#identifier? _%x15817%_))))
                        (if (gx#stx-pair? _%__stx2250322505%_)
                            (let ((_%$%e1582415850%_
                                   (gx#syntax-e _%__stx2250322505%_)))
                              (let ((_%$%tl1582615857%_
                                     (##cdr _%$%e1582415850%_))
                                    (_%$%hd1582515854%_
                                     (##car _%$%e1582415850%_)))
                                (if (gx#identifier? _%$%hd1582515854%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/sugar~Sugar-2[1]#_g24026_|
                                         _%$%hd1582515854%_)
                                        (_%__kont2250622507%_
                                         _%$%tl1582615857%_)
                                        (_%__kont2250822509%_))
                                    (_%__kont2250822509%_))))
                            (_%__kont2250822509%_)))))))
          (let* ((_%__stx2252322525%_ _%stx15151%_)
                 (_%$%g1516115245%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2252322525%_))))
            (let ((_%__kont2252622527%_
                   (lambda (_%$%g1516315786%_
                            _%$%g1516415788%_
                            _%$%g1516515789%_
                            _%$%g1516615790%_
                            _%$%g1516715791%_)
                     (cons _%$%g1516715791%_
                           (cons _%$%g1516615790%_
                                 (cons (cons (cons _%$%g1516515789%_
                                                   (cons _%$%g1516415788%_
                                                         '()))
                                             '())
                                       _%$%g1516315786%_)))))
                  (_%__kont2252822529%_
                   (lambda (_%$%g1518315694%_
                            _%$%g1518415696%_
                            _%$%g1518515697%_)
                     (cons (gx#datum->syntax '#f 'and)
                           (cons _%$%g1518415696%_
                                 (cons (cons (gx#datum->syntax '#f 'let)
                                             (cons '()
                                                   (foldr (lambda (_%$%g1572015723%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g1572115726%_)
                    (cons _%$%g1572015723%_ _%$%g1572115726%_))
                  '()
                  _%$%g1518315694%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))))
                  (_%__kont2253222533%_
                   (lambda (_%$%g1521015338%_
                            _%$%g1521115340%_
                            _%$%g1521215341%_)
                     (let* ((_%$%g1537515401%_
                             (lambda (_%$%g1537615397%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1537615397%_)))
                            (_%$%g1537415597%_
                             (lambda (_%$%g1537615405%_)
                               (if (gx#stx-pair/null? _%$%g1537615405%_)
                                   (let ((_g24027_
                                          (gx#syntax-split-splice
                                           _%$%g1537615405%_
                                           '0)))
                                     (begin
                                       (let ((_g24028_
                                              (if (##values? _g24027_)
                                                  (##values-length _g24027_)
                                                  1)))
                                         (if (not (##fx= _g24028_ 2))
                                             (error "Context expects 2 values"
                                                    _g24028_)))
                                       (let ((_%$%target1537915408%_
                                              (##values-ref _g24027_ 0))
                                             (_%$%tl1538115411%_
                                              (##values-ref _g24027_ 1)))
                                         (if (gx#stx-null? _%$%tl1538115411%_)
                                             (letrec ((_%$%loop1538215414%_
                                                       (lambda (_%$%hd1538015418%_
                                                                _%$%e1538615421%_
                                                                _%$%hd1538715422%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1538015418%_)
                                                             (let ((_%$%e1538315424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1538015418%_)))
                       (let ((_%$%lp-hd1538415428%_ (##car _%$%e1538315424%_))
                             (_%$%lp-tl1538515431%_ (##cdr _%$%e1538315424%_)))
                         (if (gx#stx-pair? _%$%lp-hd1538415428%_)
                             (let ((_%$%e1539015434%_
                                    (gx#syntax-e _%$%lp-hd1538415428%_)))
                               (let ((_%$%hd1539115438%_
                                      (##car _%$%e1539015434%_))
                                     (_%$%tl1539215441%_
                                      (##cdr _%$%e1539015434%_)))
                                 (if (gx#stx-pair? _%$%tl1539215441%_)
                                     (let ((_%$%e1539315444%_
                                            (gx#syntax-e _%$%tl1539215441%_)))
                                       (let ((_%$%hd1539415448%_
                                              (##car _%$%e1539315444%_))
                                             (_%$%tl1539515451%_
                                              (##cdr _%$%e1539315444%_)))
                                         (if (gx#stx-null? _%$%tl1539515451%_)
                                             (let ((__tmp24030
                                                    (cons _%$%hd1539415448%_
                                                          _%$%e1538615421%_))
                                                   (__tmp24029
                                                    (cons _%$%hd1539115438%_
                                                          _%$%hd1538715422%_)))
                                               (declare (not safe))
                                               (_%$%loop1538215414%_
                                                _%$%lp-tl1538515431%_
                                                __tmp24030
                                                __tmp24029))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1537515401%_
                                                _%$%g1537615405%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1537515401%_
                                        _%$%g1537615405%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1537515401%_ _%$%g1537615405%_)))))
                     (let ((_%$%e1538815454%_ (reverse _%$%e1538615421%_))
                           (_%$%hd1538915456%_ (reverse _%$%hd1538715422%_)))
                       (let* ((_%$%g1547615493%_
                               (lambda (_%$%g1547715489%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g1547715489%_)))
                              (_%$%g1547515585%_
                               (lambda (_%$%g1547715497%_)
                                 (if (gx#stx-pair/null? _%$%g1547715497%_)
                                     (let ((_g24031_
                                            (gx#syntax-split-splice
                                             _%$%g1547715497%_
                                             '0)))
                                       (begin
                                         (let ((_g24032_
                                                (if (##values? _g24031_)
                                                    (##values-length _g24031_)
                                                    1)))
                                           (if (not (##fx= _g24032_ 2))
                                               (error "Context expects 2 values"
                                                      _g24032_)))
                                         (let ((_%$%target1547915500%_
                                                (##values-ref _g24031_ 0))
                                               (_%$%tl1548115503%_
                                                (##values-ref _g24031_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl1548115503%_)
                                               (letrec ((_%$%loop1548215506%_
                                                         (lambda (_%$%hd1548015510%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%$e1548615513%_)
                   (if (gx#stx-pair? _%$%hd1548015510%_)
                       (let ((_%$%e1548315515%_
                              (gx#syntax-e _%$%hd1548015510%_)))
                         (let ((_%$%lp-hd1548415519%_
                                (##car _%$%e1548315515%_))
                               (_%$%lp-tl1548515522%_
                                (##cdr _%$%e1548315515%_)))
                           (let ((__tmp24033
                                  (cons _%$%lp-hd1548415519%_
                                        _%$%$e1548615513%_)))
                             (declare (not safe))
                             (_%$%loop1548215506%_
                              _%$%lp-tl1548515522%_
                              __tmp24033))))
                       (let ((_%$%$e1548715525%_ (reverse _%$%$e1548615513%_)))
                         (cons _%$%g1521215341%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%e1538815454%_
                                        _%$%$e1548715525%_)
                                       (foldr (lambda (_%$%g1554615557%_
                                                       _%$%g1554715560%_
                                                       _%$%g1554815562%_)
                                                (cons (cons _%$%g1554715560%_
                                                            (cons _%$%g1554615557%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g1554815562%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%e1538815454%_
                                              _%$%$e1548715525%_))
                                     (cons (cons (gx#datum->syntax '#f 'and)
                                                 (foldr (lambda (_%$%g1554915565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1555015568%_)
                  (cons _%$%g1554915565%_ _%$%g1555015568%_))
                (cons (cons _%$%g1521215341%_
                            (cons (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%$e1548715525%_
                                     _%$%hd1538915456%_)
                                    (foldr (lambda (_%$%g1555115571%_
                                                    _%$%g1555215574%_
                                                    _%$%g1555315576%_)
                                             (cons (cons _%$%g1555215574%_
                                                         (cons _%$%g1555115571%_
                                                               '()))
                                                   _%$%g1555315576%_))
                                           '()
                                           _%$%$e1548715525%_
                                           _%$%hd1538915456%_))
                                  (foldr (lambda (_%$%g1555415579%_
                                                  _%$%g1555515582%_)
                                           (cons _%$%g1555415579%_
                                                 _%$%g1555515582%_))
                                         '()
                                         _%$%g1521015338%_)))
                      '())
                _%$%$e1548715525%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1548215506%_
                                                    _%$%target1547915500%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1547615493%_
                                                  _%$%g1547715497%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1547615493%_
                                        _%$%g1547715497%_)))))
                              (__tmp24034
                               (gx#gentemps
                                (foldr (lambda (_%$%g1558815591%_
                                                _%$%g1558915594%_)
                                         (cons _%$%g1558815591%_
                                               _%$%g1558915594%_))
                                       '()
                                       _%$%hd1538915456%_))))
                         (declare (not safe))
                         (_%$%g1547515585%_ __tmp24034)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1538215414%_
                                                  _%$%target1537915408%_
                                                  '()
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1537515401%_
                                                _%$%g1537615405%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g1537515401%_ _%$%g1537615405%_)))))
                            (__tmp24035
                             (gx#stx-map
                              _%let-bind15156%_
                              (foldr (lambda (_%$%g1560015603%_
                                              _%$%g1560115606%_)
                                       (cons _%$%g1560015603%_
                                             _%$%g1560115606%_))
                                     '()
                                     _%$%g1521115340%_))))
                       (declare (not safe))
                       (_%$%g1537415597%_ __tmp24035)))))
              (let* ((_%__match2263822639%_
                      (lambda (_%$%e1521315252%_
                               _%$%hd1521415256%_
                               _%$%tl1521515259%_
                               _%$%e1521615262%_
                               _%$%hd1521715266%_
                               _%$%tl1521815269%_
                               _%$%e1521915272%_
                               _%$%hd1522015276%_
                               _%$%tl1522115279%_
                               _%__splice2253422535%_
                               _%$%target1522215282%_
                               _%$%tl1522415285%_)
                        (letrec ((_%$%loop1522515288%_
                                  (lambda (_%$%hd1522315292%_
                                           _%$%clause1522915295%_)
                                    (if (gx#stx-pair? _%$%hd1522315292%_)
                                        (let ((_%$%e1522615297%_
                                               (gx#syntax-e
                                                _%$%hd1522315292%_)))
                                          (let ((_%$%lp-tl1522815304%_
                                                 (##cdr _%$%e1522615297%_))
                                                (_%$%lp-hd1522715301%_
                                                 (##car _%$%e1522615297%_)))
                                            (let ((__tmp24036
                                                   (cons _%$%lp-hd1522715301%_
                                                         _%$%clause1522915295%_)))
                                              (declare (not safe))
                                              (_%$%loop1522515288%_
                                               _%$%lp-tl1522815304%_
                                               __tmp24036))))
                                        (let ((_%$%clause1523015307%_
                                               (reverse _%$%clause1522915295%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl1522115279%_)
                                              (let ((_%__splice2253622537%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl1522115279%_
                                                      '0)))
                                                (let ((_%$%tl1523315313%_
                                                       (##vector-ref
                                                        _%__splice2253622537%_
                                                        '1))
                                                      (_%$%target1523115310%_
                                                       (##vector-ref
                                                        _%__splice2253622537%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1523315313%_)
                                                      (letrec ((_%$%loop1523415316%_
                                                                (lambda (_%$%hd1523215320%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%body1523815323%_)
                          (if (gx#stx-pair? _%$%hd1523215320%_)
                              (let ((_%$%e1523515325%_
                                     (gx#syntax-e _%$%hd1523215320%_)))
                                (let ((_%$%lp-tl1523715332%_
                                       (##cdr _%$%e1523515325%_))
                                      (_%$%lp-hd1523615329%_
                                       (##car _%$%e1523515325%_)))
                                  (let ((__tmp24037
                                         (cons _%$%lp-hd1523615329%_
                                               _%$%body1523815323%_)))
                                    (declare (not safe))
                                    (_%$%loop1523415316%_
                                     _%$%lp-tl1523715332%_
                                     __tmp24037))))
                              (let ((_%$%body1523915335%_
                                     (reverse _%$%body1523815323%_)))
                                (let ((_%$%g1521015338%_ _%$%body1523915335%_)
                                      (_%$%g1521115340%_
                                       _%$%clause1523015307%_)
                                      (_%$%g1521215341%_ _%$%hd1521715266%_))
                                  (if (gx#stx-andmap
                                       _%let-bind?15154%_
                                       (foldr (lambda (_%$%g1536615369%_
                                                       _%$%g1536715372%_)
                                                (cons _%$%g1536615369%_
                                                      _%$%g1536715372%_))
                                              '()
                                              _%$%g1521115340%_))
                                      (_%__kont2253222533%_
                                       _%$%g1521015338%_
                                       _%$%g1521115340%_
                                       _%$%g1521215341%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1516115245%_)))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop1523415316%_ _%$%target1523115310%_ '())))
              (let () (declare (not safe)) (_%$%g1516115245%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1516115245%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1522515288%_
                             _%$%target1522215282%_
                             '())))))
                     (_%__match2263022631%_
                      (lambda (_%$%e1521315252%_
                               _%$%hd1521415256%_
                               _%$%tl1521515259%_
                               _%$%e1521615262%_
                               _%$%hd1521715266%_
                               _%$%tl1521815269%_
                               _%$%e1521915272%_
                               _%$%hd1522015276%_
                               _%$%tl1522115279%_)
                        (if (gx#stx-pair/null? _%$%hd1522015276%_)
                            (let ((_%__splice2253422535%_
                                   (gx#syntax-split-splice->vector
                                    _%$%hd1522015276%_
                                    '0)))
                              (let ((_%$%tl1522415285%_
                                     (##vector-ref _%__splice2253422535%_ '1))
                                    (_%$%target1522215282%_
                                     (##vector-ref _%__splice2253422535%_ '0)))
                                (if (gx#stx-null? _%$%tl1522415285%_)
                                    (_%__match2263822639%_
                                     _%$%e1521315252%_
                                     _%$%hd1521415256%_
                                     _%$%tl1521515259%_
                                     _%$%e1521615262%_
                                     _%$%hd1521715266%_
                                     _%$%tl1521815269%_
                                     _%$%e1521915272%_
                                     _%$%hd1522015276%_
                                     _%$%tl1522115279%_
                                     _%__splice2253422535%_
                                     _%$%target1522215282%_
                                     _%$%tl1522415285%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1516115245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1516115245%_)))))
                     (_%__match2261222613%_
                      (lambda (_%$%e1518615616%_
                               _%$%hd1518715620%_
                               _%$%tl1518815623%_
                               _%$%e1518915626%_
                               _%$%hd1519015630%_
                               _%$%tl1519115633%_
                               _%$%e1519215636%_
                               _%$%hd1519315640%_
                               _%$%tl1519415643%_
                               _%$%e1519515646%_
                               _%$%hd1519615650%_
                               _%$%tl1519715653%_
                               _%$%e1519815656%_
                               _%$%hd1519915660%_
                               _%$%tl1520015663%_
                               _%__splice2253022531%_
                               _%$%target1520115666%_
                               _%$%tl1520315669%_)
                        (letrec ((_%$%loop1520415672%_
                                  (lambda (_%$%hd1520215676%_
                                           _%$%body1520815679%_)
                                    (if (gx#stx-pair? _%$%hd1520215676%_)
                                        (let ((_%$%e1520515681%_
                                               (gx#syntax-e
                                                _%$%hd1520215676%_)))
                                          (let ((_%$%lp-tl1520715688%_
                                                 (##cdr _%$%e1520515681%_))
                                                (_%$%lp-hd1520615685%_
                                                 (##car _%$%e1520515681%_)))
                                            (let ((__tmp24038
                                                   (cons _%$%lp-hd1520615685%_
                                                         _%$%body1520815679%_)))
                                              (declare (not safe))
                                              (_%$%loop1520415672%_
                                               _%$%lp-tl1520715688%_
                                               __tmp24038))))
                                        (let ((_%$%body1520915691%_
                                               (reverse _%$%body1520815679%_)))
                                          (_%__kont2252822529%_
                                           _%$%body1520915691%_
                                           _%$%hd1519915660%_
                                           _%$%hd1519015630%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1520415672%_
                             _%$%target1520115666%_
                             '())))))
                     (_%__match2259422595%_
                      (lambda (_%$%e1518615616%_
                               _%$%hd1518715620%_
                               _%$%tl1518815623%_
                               _%$%e1518915626%_
                               _%$%hd1519015630%_
                               _%$%tl1519115633%_
                               _%$%e1519215636%_
                               _%$%hd1519315640%_
                               _%$%tl1519415643%_
                               _%$%e1519515646%_
                               _%$%hd1519615650%_
                               _%$%tl1519715653%_)
                        (if (gx#stx-pair? _%$%hd1519615650%_)
                            (let ((_%$%e1519815656%_
                                   (gx#syntax-e _%$%hd1519615650%_)))
                              (let ((_%$%tl1520015663%_
                                     (##cdr _%$%e1519815656%_))
                                    (_%$%hd1519915660%_
                                     (##car _%$%e1519815656%_)))
                                (if (gx#stx-null? _%$%tl1520015663%_)
                                    (if (gx#stx-null? _%$%tl1519715653%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl1519415643%_)
                                            (let ((_%__splice2253022531%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl1519415643%_
                                                    '0)))
                                              (let ((_%$%tl1520315669%_
                                                     (##vector-ref
                                                      _%__splice2253022531%_
                                                      '1))
                                                    (_%$%target1520115666%_
                                                     (##vector-ref
                                                      _%__splice2253022531%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl1520315669%_)
                                                    (_%__match2261222613%_
                                                     _%$%e1518615616%_
                                                     _%$%hd1518715620%_
                                                     _%$%tl1518815623%_
                                                     _%$%e1518915626%_
                                                     _%$%hd1519015630%_
                                                     _%$%tl1519115633%_
                                                     _%$%e1519215636%_
                                                     _%$%hd1519315640%_
                                                     _%$%tl1519415643%_
                                                     _%$%e1519515646%_
                                                     _%$%hd1519615650%_
                                                     _%$%tl1519715653%_
                                                     _%$%e1519815656%_
                                                     _%$%hd1519915660%_
                                                     _%$%tl1520015663%_
                                                     _%__splice2253022531%_
                                                     _%$%target1520115666%_
                                                     _%$%tl1520315669%_)
                                                    (_%__match2263022631%_
                                                     _%$%e1518615616%_
                                                     _%$%hd1518715620%_
                                                     _%$%tl1518815623%_
                                                     _%$%e1518915626%_
                                                     _%$%hd1519015630%_
                                                     _%$%tl1519115633%_
                                                     _%$%e1519215636%_
                                                     _%$%hd1519315640%_
                                                     _%$%tl1519415643%_))))
                                            (_%__match2263022631%_
                                             _%$%e1518615616%_
                                             _%$%hd1518715620%_
                                             _%$%tl1518815623%_
                                             _%$%e1518915626%_
                                             _%$%hd1519015630%_
                                             _%$%tl1519115633%_
                                             _%$%e1519215636%_
                                             _%$%hd1519315640%_
                                             _%$%tl1519415643%_))
                                        (_%__match2263022631%_
                                         _%$%e1518615616%_
                                         _%$%hd1518715620%_
                                         _%$%tl1518815623%_
                                         _%$%e1518915626%_
                                         _%$%hd1519015630%_
                                         _%$%tl1519115633%_
                                         _%$%e1519215636%_
                                         _%$%hd1519315640%_
                                         _%$%tl1519415643%_))
                                    (_%__match2263022631%_
                                     _%$%e1518615616%_
                                     _%$%hd1518715620%_
                                     _%$%tl1518815623%_
                                     _%$%e1518915626%_
                                     _%$%hd1519015630%_
                                     _%$%tl1519115633%_
                                     _%$%e1519215636%_
                                     _%$%hd1519315640%_
                                     _%$%tl1519415643%_))))
                            (_%__match2263022631%_
                             _%$%e1518615616%_
                             _%$%hd1518715620%_
                             _%$%tl1518815623%_
                             _%$%e1518915626%_
                             _%$%hd1519015630%_
                             _%$%tl1519115633%_
                             _%$%e1519215636%_
                             _%$%hd1519315640%_
                             _%$%tl1519415643%_))))
                     (_%__match2257022571%_
                      (lambda (_%$%e1516815736%_
                               _%$%hd1516915740%_
                               _%$%tl1517015743%_
                               _%$%e1517115746%_
                               _%$%hd1517215750%_
                               _%$%tl1517315753%_
                               _%$%e1517415756%_
                               _%$%hd1517515760%_
                               _%$%tl1517615763%_
                               _%$%e1517715766%_
                               _%$%hd1517815770%_
                               _%$%tl1517915773%_
                               _%$%e1518015776%_
                               _%$%hd1518115780%_
                               _%$%tl1518215783%_)
                        (let ((_%$%g1516315786%_ _%$%tl1517615763%_)
                              (_%$%g1516415788%_ _%$%hd1518115780%_)
                              (_%$%g1516515789%_ _%$%hd1517815770%_)
                              (_%$%g1516615790%_ _%$%hd1517215750%_)
                              (_%$%g1516715791%_ _%$%hd1516915740%_))
                          (if (let ()
                                (declare (not safe))
                                (_%let-head?15157%_ _%$%g1516515789%_))
                              (_%__kont2252622527%_
                               _%$%g1516315786%_
                               _%$%g1516415788%_
                               _%$%g1516515789%_
                               _%$%g1516615790%_
                               _%$%g1516715791%_)
                              (_%__match2259422595%_
                               _%$%e1516815736%_
                               _%$%hd1516915740%_
                               _%$%tl1517015743%_
                               _%$%e1517115746%_
                               _%$%hd1517215750%_
                               _%$%tl1517315753%_
                               _%$%e1517415756%_
                               _%$%hd1517515760%_
                               _%$%tl1517615763%_
                               _%$%e1517715766%_
                               _%$%hd1517815770%_
                               _%$%tl1517915773%_))))))
                (if (gx#stx-pair? _%__stx2252322525%_)
                    (let ((_%$%e1516815736%_
                           (gx#syntax-e _%__stx2252322525%_)))
                      (let ((_%$%tl1517015743%_ (##cdr _%$%e1516815736%_))
                            (_%$%hd1516915740%_ (##car _%$%e1516815736%_)))
                        (if (gx#stx-pair? _%$%tl1517015743%_)
                            (let ((_%$%e1517115746%_
                                   (gx#syntax-e _%$%tl1517015743%_)))
                              (let ((_%$%tl1517315753%_
                                     (##cdr _%$%e1517115746%_))
                                    (_%$%hd1517215750%_
                                     (##car _%$%e1517115746%_)))
                                (if (gx#stx-pair? _%$%tl1517315753%_)
                                    (let ((_%$%e1517415756%_
                                           (gx#syntax-e _%$%tl1517315753%_)))
                                      (let ((_%$%tl1517615763%_
                                             (##cdr _%$%e1517415756%_))
                                            (_%$%hd1517515760%_
                                             (##car _%$%e1517415756%_)))
                                        (if (gx#stx-pair? _%$%hd1517515760%_)
                                            (let ((_%$%e1517715766%_
                                                   (gx#syntax-e
                                                    _%$%hd1517515760%_)))
                                              (let ((_%$%tl1517915773%_
                                                     (##cdr _%$%e1517715766%_))
                                                    (_%$%hd1517815770%_
                                                     (##car _%$%e1517715766%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1517915773%_)
                                                    (let ((_%$%e1518015776%_
                                                           (gx#syntax-e
                                                            _%$%tl1517915773%_)))
                                                      (let ((_%$%tl1518215783%_
                                                             (##cdr _%$%e1518015776%_))
                                                            (_%$%hd1518115780%_
                                                             (##car _%$%e1518015776%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1518215783%_)
                                                            (_%__match2257022571%_
                                                             _%$%e1516815736%_
                                                             _%$%hd1516915740%_
                                                             _%$%tl1517015743%_
                                                             _%$%e1517115746%_
                                                             _%$%hd1517215750%_
                                                             _%$%tl1517315753%_
                                                             _%$%e1517415756%_
                                                             _%$%hd1517515760%_
                                                             _%$%tl1517615763%_
                                                             _%$%e1517715766%_
                                                             _%$%hd1517815770%_
                                                             _%$%tl1517915773%_
                                                             _%$%e1518015776%_
                                                             _%$%hd1518115780%_
                                                             _%$%tl1518215783%_)
                                                            (_%__match2259422595%_
                                                             _%$%e1516815736%_
                                                             _%$%hd1516915740%_
                                                             _%$%tl1517015743%_
                                                             _%$%e1517115746%_
                                                             _%$%hd1517215750%_
                                                             _%$%tl1517315753%_
                                                             _%$%e1517415756%_
                                                             _%$%hd1517515760%_
                                                             _%$%tl1517615763%_
                                                             _%$%e1517715766%_
                                                             _%$%hd1517815770%_
                                                             _%$%tl1517915773%_))))
                                                    (_%__match2259422595%_
                                                     _%$%e1516815736%_
                                                     _%$%hd1516915740%_
                                                     _%$%tl1517015743%_
                                                     _%$%e1517115746%_
                                                     _%$%hd1517215750%_
                                                     _%$%tl1517315753%_
                                                     _%$%e1517415756%_
                                                     _%$%hd1517515760%_
                                                     _%$%tl1517615763%_
                                                     _%$%e1517715766%_
                                                     _%$%hd1517815770%_
                                                     _%$%tl1517915773%_))))
                                            (_%__match2263022631%_
                                             _%$%e1516815736%_
                                             _%$%hd1516915740%_
                                             _%$%tl1517015743%_
                                             _%$%e1517115746%_
                                             _%$%hd1517215750%_
                                             _%$%tl1517315753%_
                                             _%$%e1517415756%_
                                             _%$%hd1517515760%_
                                             _%$%tl1517615763%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1516115245%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1516115245%_)))))
                    (let () (declare (not safe)) (_%$%g1516115245%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet*|
      (lambda (_%$stx16091%_)
        (let* ((_%$%g1609516106%_
                (lambda (_%$%g1609616102%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1609616102%_)))
               (_%$%g1609416135%_
                (lambda (_%$%g1609616110%_)
                  (if (gx#stx-pair? _%$%g1609616110%_)
                      (let ((_%$%e1609816113%_
                             (gx#syntax-e _%$%g1609616110%_)))
                        (let ((_%$%hd1609916117%_ (##car _%$%e1609816113%_))
                              (_%$%tl1610016120%_ (##cdr _%$%e1609816113%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet)
                                      _%$%tl1610016120%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1609516106%_ _%$%g1609616110%_))))))
          (declare (not safe))
          (_%$%g1609416135%_ _%$stx16091%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet*|
      (lambda (_%$stx16139%_)
        (let* ((_%__stx2264122643%_ _%$stx16139%_)
               (_%$%g1614516208%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2264122643%_))))
          (let ((_%__kont2264422645%_ (lambda (_%$%g1614716452%_) '#t))
                (_%__kont2264622647%_
                 (lambda (_%$%g1615716386%_ _%$%g1615816388%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g1640616409%_
                                               _%$%g1640716412%_)
                                        (cons _%$%g1640616409%_
                                              _%$%g1640716412%_))
                                      '()
                                      _%$%g1615716386%_)))))
                (_%__kont2265022651%_
                 (lambda (_%$%g1617716283%_
                          _%$%g1617816285%_
                          _%$%g1617916286%_
                          _%$%g1618016287%_
                          _%$%g1618116288%_)
                   (cons _%$%g1618016287%_
                         (cons (cons _%$%g1617916286%_ '())
                               (cons (cons _%$%g1618116288%_
                                           (cons _%$%g1618016287%_
                                                 (cons _%$%g1617816285%_
                                                       (foldr (lambda (_%$%g1631216315%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1631316318%_)
                        (cons _%$%g1631216315%_ _%$%g1631316318%_))
                      '()
                      _%$%g1617716283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match2273622737%_
                    (lambda (_%$%e1618216215%_
                             _%$%hd1618316219%_
                             _%$%tl1618416222%_
                             _%$%e1618516225%_
                             _%$%hd1618616229%_
                             _%$%tl1618716232%_
                             _%$%e1618816235%_
                             _%$%hd1618916239%_
                             _%$%tl1619016242%_
                             _%$%e1619116245%_
                             _%$%hd1619216249%_
                             _%$%tl1619316252%_
                             _%__splice2265222653%_
                             _%$%target1619416255%_
                             _%$%tl1619616258%_)
                      (letrec ((_%$%loop1619716261%_
                                (lambda (_%$%hd1619516265%_
                                         _%$%body1620116268%_)
                                  (if (gx#stx-pair? _%$%hd1619516265%_)
                                      (let ((_%$%e1619816270%_
                                             (gx#syntax-e _%$%hd1619516265%_)))
                                        (let ((_%$%lp-tl1620016277%_
                                               (##cdr _%$%e1619816270%_))
                                              (_%$%lp-hd1619916274%_
                                               (##car _%$%e1619816270%_)))
                                          (let ((__tmp24039
                                                 (cons _%$%lp-hd1619916274%_
                                                       _%$%body1620116268%_)))
                                            (declare (not safe))
                                            (_%$%loop1619716261%_
                                             _%$%lp-tl1620016277%_
                                             __tmp24039))))
                                      (let ((_%$%body1620216280%_
                                             (reverse _%$%body1620116268%_)))
                                        (_%__kont2265022651%_
                                         _%$%body1620216280%_
                                         _%$%tl1619316252%_
                                         _%$%hd1619216249%_
                                         _%$%hd1618616229%_
                                         _%$%hd1618316219%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1619716261%_ _%$%target1619416255%_ '())))))
                   (_%__match2272222723%_
                    (lambda (_%$%e1618216215%_
                             _%$%hd1618316219%_
                             _%$%tl1618416222%_
                             _%$%e1618516225%_
                             _%$%hd1618616229%_
                             _%$%tl1618716232%_
                             _%$%e1618816235%_
                             _%$%hd1618916239%_
                             _%$%tl1619016242%_)
                      (if (gx#stx-pair? _%$%hd1618916239%_)
                          (let ((_%$%e1619116245%_
                                 (gx#syntax-e _%$%hd1618916239%_)))
                            (let ((_%$%tl1619316252%_
                                   (##cdr _%$%e1619116245%_))
                                  (_%$%hd1619216249%_
                                   (##car _%$%e1619116245%_)))
                              (if (gx#stx-pair/null? _%$%tl1619016242%_)
                                  (let ((_%__splice2265222653%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1619016242%_
                                          '0)))
                                    (let ((_%$%tl1619616258%_
                                           (##vector-ref
                                            _%__splice2265222653%_
                                            '1))
                                          (_%$%target1619416255%_
                                           (##vector-ref
                                            _%__splice2265222653%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1619616258%_)
                                          (_%__match2273622737%_
                                           _%$%e1618216215%_
                                           _%$%hd1618316219%_
                                           _%$%tl1618416222%_
                                           _%$%e1618516225%_
                                           _%$%hd1618616229%_
                                           _%$%tl1618716232%_
                                           _%$%e1618816235%_
                                           _%$%hd1618916239%_
                                           _%$%tl1619016242%_
                                           _%$%e1619116245%_
                                           _%$%hd1619216249%_
                                           _%$%tl1619316252%_
                                           _%__splice2265222653%_
                                           _%$%target1619416255%_
                                           _%$%tl1619616258%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1614516208%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614516208%_)))))
                          (let () (declare (not safe)) (_%$%g1614516208%_)))))
                   (_%__match2270422705%_
                    (lambda (_%$%e1615916328%_
                             _%$%hd1616016332%_
                             _%$%tl1616116335%_
                             _%$%e1616216338%_
                             _%$%hd1616316342%_
                             _%$%tl1616416345%_
                             _%$%e1616516348%_
                             _%$%hd1616616352%_
                             _%$%tl1616716355%_
                             _%__splice2264822649%_
                             _%$%target1616816358%_
                             _%$%tl1617016361%_)
                      (letrec ((_%$%loop1617116364%_
                                (lambda (_%$%hd1616916368%_
                                         _%$%body1617516371%_)
                                  (if (gx#stx-pair? _%$%hd1616916368%_)
                                      (let ((_%$%e1617216373%_
                                             (gx#syntax-e _%$%hd1616916368%_)))
                                        (let ((_%$%lp-tl1617416380%_
                                               (##cdr _%$%e1617216373%_))
                                              (_%$%lp-hd1617316377%_
                                               (##car _%$%e1617216373%_)))
                                          (let ((__tmp24040
                                                 (cons _%$%lp-hd1617316377%_
                                                       _%$%body1617516371%_)))
                                            (declare (not safe))
                                            (_%$%loop1617116364%_
                                             _%$%lp-tl1617416380%_
                                             __tmp24040))))
                                      (let ((_%$%body1617616383%_
                                             (reverse _%$%body1617516371%_)))
                                        (_%__kont2264622647%_
                                         _%$%body1617616383%_
                                         _%$%hd1616316342%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1617116364%_ _%$%target1616816358%_ '())))))
                   (_%__match2269622697%_
                    (lambda (_%$%e1615916328%_
                             _%$%hd1616016332%_
                             _%$%tl1616116335%_
                             _%$%e1616216338%_
                             _%$%hd1616316342%_
                             _%$%tl1616416345%_
                             _%$%e1616516348%_
                             _%$%hd1616616352%_
                             _%$%tl1616716355%_)
                      (if (gx#stx-pair/null? _%$%tl1616716355%_)
                          (let ((_%__splice2264822649%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1616716355%_
                                  '0)))
                            (let ((_%$%tl1617016361%_
                                   (##vector-ref _%__splice2264822649%_ '1))
                                  (_%$%target1616816358%_
                                   (##vector-ref _%__splice2264822649%_ '0)))
                              (if (gx#stx-null? _%$%tl1617016361%_)
                                  (_%__match2270422705%_
                                   _%$%e1615916328%_
                                   _%$%hd1616016332%_
                                   _%$%tl1616116335%_
                                   _%$%e1616216338%_
                                   _%$%hd1616316342%_
                                   _%$%tl1616416345%_
                                   _%$%e1616516348%_
                                   _%$%hd1616616352%_
                                   _%$%tl1616716355%_
                                   _%__splice2264822649%_
                                   _%$%target1616816358%_
                                   _%$%tl1617016361%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614516208%_)))))
                          (let () (declare (not safe)) (_%$%g1614516208%_))))))
              (if (gx#stx-pair? _%__stx2264122643%_)
                  (let ((_%$%e1614816422%_ (gx#syntax-e _%__stx2264122643%_)))
                    (let ((_%$%tl1615016429%_ (##cdr _%$%e1614816422%_))
                          (_%$%hd1614916426%_ (##car _%$%e1614816422%_)))
                      (if (gx#stx-pair? _%$%tl1615016429%_)
                          (let ((_%$%e1615116432%_
                                 (gx#syntax-e _%$%tl1615016429%_)))
                            (let ((_%$%tl1615316439%_
                                   (##cdr _%$%e1615116432%_))
                                  (_%$%hd1615216436%_
                                   (##car _%$%e1615116432%_)))
                              (if (gx#stx-pair? _%$%tl1615316439%_)
                                  (let ((_%$%e1615416442%_
                                         (gx#syntax-e _%$%tl1615316439%_)))
                                    (let ((_%$%tl1615616449%_
                                           (##cdr _%$%e1615416442%_))
                                          (_%$%hd1615516446%_
                                           (##car _%$%e1615416442%_)))
                                      (if (gx#stx-null? _%$%hd1615516446%_)
                                          (if (gx#stx-null? _%$%tl1615616449%_)
                                              (_%__kont2264422645%_
                                               _%$%hd1615216436%_)
                                              (_%__match2269622697%_
                                               _%$%e1614816422%_
                                               _%$%hd1614916426%_
                                               _%$%tl1615016429%_
                                               _%$%e1615116432%_
                                               _%$%hd1615216436%_
                                               _%$%tl1615316439%_
                                               _%$%e1615416442%_
                                               _%$%hd1615516446%_
                                               _%$%tl1615616449%_))
                                          (_%__match2272222723%_
                                           _%$%e1614816422%_
                                           _%$%hd1614916426%_
                                           _%$%tl1615016429%_
                                           _%$%e1615116432%_
                                           _%$%hd1615216436%_
                                           _%$%tl1615316439%_
                                           _%$%e1615416442%_
                                           _%$%hd1615516446%_
                                           _%$%tl1615616449%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1614516208%_)))))
                          (let () (declare (not safe)) (_%$%g1614516208%_)))))
                  (let () (declare (not safe)) (_%$%g1614516208%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@list|
      (lambda (_%$stx16473%_)
        (let* ((_%__stx2273922741%_ _%$stx16473%_)
               (_%$%g1648416562%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2273922741%_))))
          (let ((_%__kont2274222743%_
                 (lambda ()
                   (cons (gx#datum->syntax '#f 'quote) (cons '() '()))))
                (_%__kont2274422745%_
                 (lambda (_%$%g1648916893%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1648916893%_ '()))))
                (_%__kont2274622747%_
                 (lambda (_%$%g1649916841%_)
                   (cons (gx#datum->syntax '#f 'quasiquote)
                         (cons _%$%g1649916841%_ '()))))
                (_%__kont2274822749%_
                 (lambda (_%$%g1650916788%_) _%$%g1650916788%_))
                (_%__kont2275022751%_
                 (lambda (_%$%g1652016730%_ _%$%g1652116732%_)
                   _%$%g1652116732%_))
                (_%__kont2275222753%_
                 (lambda (_%$%g1653116672%_
                          _%$%g1653216674%_
                          _%$%g1653316675%_
                          _%$%g1653416676%_)
                   (cons (gx#datum->syntax '#f 'append)
                         (cons _%$%g1653316675%_
                               (cons (cons _%$%g1653416676%_ _%$%g1653116672%_)
                                     '())))))
                (_%__kont2275422755%_
                 (lambda (_%$%g1654416618%_
                          _%$%g1654516620%_
                          _%$%g1654616621%_)
                   (cons (gx#datum->syntax '#f 'cons)
                         (cons _%$%g1654516620%_
                               (cons (cons _%$%g1654616621%_ _%$%g1654416618%_)
                                     '())))))
                (_%__kont2275622757%_
                 (lambda (_%$%g1655316579%_) _%$%g1655316579%_)))
            (let* ((_%__match2287822879%_
                    (lambda (_%$%e1653516642%_
                             _%$%hd1653616646%_
                             _%$%tl1653716649%_
                             _%$%e1653816652%_
                             _%$%hd1653916656%_
                             _%$%tl1654016659%_
                             _%$%e1654116662%_
                             _%$%hd1654216666%_
                             _%$%tl1654316669%_)
                      (let ((_%$%g1653116672%_ _%$%tl1654316669%_)
                            (_%$%g1653216674%_ _%$%hd1654216666%_)
                            (_%$%g1653316675%_ _%$%hd1653916656%_)
                            (_%$%g1653416676%_ _%$%hd1653616646%_))
                        (if (gx#ellipsis? _%$%g1653216674%_)
                            (_%__kont2275222753%_
                             _%$%g1653116672%_
                             _%$%g1653216674%_
                             _%$%g1653316675%_
                             _%$%g1653416676%_)
                            (_%__kont2275422755%_
                             _%$%tl1654016659%_
                             _%$%hd1653916656%_
                             _%$%hd1653616646%_)))))
                   (_%__match2286022861%_
                    (lambda (_%$%e1652216700%_
                             _%$%hd1652316704%_
                             _%$%tl1652416707%_
                             _%$%e1652516710%_
                             _%$%hd1652616714%_
                             _%$%tl1652716717%_
                             _%$%e1652816720%_
                             _%$%hd1652916724%_
                             _%$%tl1653016727%_)
                      (let ((_%$%g1652016730%_ _%$%hd1652916724%_)
                            (_%$%g1652116732%_ _%$%hd1652616714%_))
                        (if (gx#ellipsis? _%$%g1652016730%_)
                            (_%__kont2275022751%_
                             _%$%g1652016730%_
                             _%$%g1652116732%_)
                            (_%__match2287822879%_
                             _%$%e1652216700%_
                             _%$%hd1652316704%_
                             _%$%tl1652416707%_
                             _%$%e1652516710%_
                             _%$%hd1652616714%_
                             _%$%tl1652716717%_
                             _%$%e1652816720%_
                             _%$%hd1652916724%_
                             _%$%tl1653016727%_)))))
                   (_%__match2285222853%_
                    (lambda (_%$%e1652216700%_
                             _%$%hd1652316704%_
                             _%$%tl1652416707%_
                             _%$%e1652516710%_
                             _%$%hd1652616714%_
                             _%$%tl1652716717%_)
                      (if (gx#stx-pair? _%$%tl1652716717%_)
                          (let ((_%$%e1652816720%_
                                 (gx#syntax-e _%$%tl1652716717%_)))
                            (let ((_%$%tl1653016727%_
                                   (##cdr _%$%e1652816720%_))
                                  (_%$%hd1652916724%_
                                   (##car _%$%e1652816720%_)))
                              (if (gx#stx-null? _%$%tl1653016727%_)
                                  (_%__match2286022861%_
                                   _%$%e1652216700%_
                                   _%$%hd1652316704%_
                                   _%$%tl1652416707%_
                                   _%$%e1652516710%_
                                   _%$%hd1652616714%_
                                   _%$%tl1652716717%_
                                   _%$%e1652816720%_
                                   _%$%hd1652916724%_
                                   _%$%tl1653016727%_)
                                  (_%__match2287822879%_
                                   _%$%e1652216700%_
                                   _%$%hd1652316704%_
                                   _%$%tl1652416707%_
                                   _%$%e1652516710%_
                                   _%$%hd1652616714%_
                                   _%$%tl1652716717%_
                                   _%$%e1652816720%_
                                   _%$%hd1652916724%_
                                   _%$%tl1653016727%_))))
                          (_%__kont2275422755%_
                           _%$%tl1652716717%_
                           _%$%hd1652616714%_
                           _%$%hd1652316704%_))))
                   (_%__match2282622827%_
                    (lambda (_%$%e1651016754%_
                             _%$%hd1651116758%_
                             _%$%tl1651216761%_
                             _%$%e1651316764%_
                             _%$%hd1651416768%_
                             _%$%tl1651516771%_)
                      (if (gx#stx-datum? _%$%hd1651416768%_)
                          (let ((_%$%e1651616774%_
                                 (gx#stx-e _%$%hd1651416768%_)))
                            (if (equal? _%$%e1651616774%_ '::)
                                (if (gx#stx-pair? _%$%tl1651516771%_)
                                    (let ((_%$%e1651716778%_
                                           (gx#syntax-e _%$%tl1651516771%_)))
                                      (let ((_%$%tl1651916785%_
                                             (##cdr _%$%e1651716778%_))
                                            (_%$%hd1651816782%_
                                             (##car _%$%e1651716778%_)))
                                        (if (gx#stx-null? _%$%tl1651916785%_)
                                            (_%__kont2274822749%_
                                             _%$%hd1651816782%_)
                                            (_%__match2287822879%_
                                             _%$%e1651016754%_
                                             _%$%hd1651116758%_
                                             _%$%tl1651216761%_
                                             _%$%e1651316764%_
                                             _%$%hd1651416768%_
                                             _%$%tl1651516771%_
                                             _%$%e1651716778%_
                                             _%$%hd1651816782%_
                                             _%$%tl1651916785%_))))
                                    (_%__kont2275422755%_
                                     _%$%tl1651516771%_
                                     _%$%hd1651416768%_
                                     _%$%hd1651116758%_))
                                (_%__match2285222853%_
                                 _%$%e1651016754%_
                                 _%$%hd1651116758%_
                                 _%$%tl1651216761%_
                                 _%$%e1651316764%_
                                 _%$%hd1651416768%_
                                 _%$%tl1651516771%_)))
                          (_%__match2285222853%_
                           _%$%e1651016754%_
                           _%$%hd1651116758%_
                           _%$%tl1651216761%_
                           _%$%e1651316764%_
                           _%$%hd1651416768%_
                           _%$%tl1651516771%_))))
                   (_%__match2280422805%_
                    (lambda (_%$%e1650016811%_
                             _%$%hd1650116815%_
                             _%$%tl1650216818%_
                             _%$%e1650316821%_
                             _%$%hd1650416825%_
                             _%$%tl1650516828%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/sugar~Sugar-2[1]#_g24041_|
                           _%$%hd1650416825%_)
                          (if (gx#stx-pair? _%$%tl1650516828%_)
                              (let ((_%$%e1650616831%_
                                     (gx#syntax-e _%$%tl1650516828%_)))
                                (let ((_%$%tl1650816838%_
                                       (##cdr _%$%e1650616831%_))
                                      (_%$%hd1650716835%_
                                       (##car _%$%e1650616831%_)))
                                  (if (gx#stx-null? _%$%tl1650816838%_)
                                      (_%__kont2274622747%_ _%$%hd1650716835%_)
                                      (_%__match2282622827%_
                                       _%$%e1650016811%_
                                       _%$%hd1650116815%_
                                       _%$%tl1650216818%_
                                       _%$%e1650316821%_
                                       _%$%hd1650416825%_
                                       _%$%tl1650516828%_))))
                              (_%__match2282622827%_
                               _%$%e1650016811%_
                               _%$%hd1650116815%_
                               _%$%tl1650216818%_
                               _%$%e1650316821%_
                               _%$%hd1650416825%_
                               _%$%tl1650516828%_))
                          (_%__match2282622827%_
                           _%$%e1650016811%_
                           _%$%hd1650116815%_
                           _%$%tl1650216818%_
                           _%$%e1650316821%_
                           _%$%hd1650416825%_
                           _%$%tl1650516828%_))))
                   (_%__match2277222773%_
                    (lambda (_%$%e1649016863%_
                             _%$%hd1649116867%_
                             _%$%tl1649216870%_)
                      (if (gx#stx-pair? _%$%tl1649216870%_)
                          (let ((_%$%e1649316873%_
                                 (gx#syntax-e _%$%tl1649216870%_)))
                            (let ((_%$%tl1649516880%_
                                   (##cdr _%$%e1649316873%_))
                                  (_%$%hd1649416877%_
                                   (##car _%$%e1649316873%_)))
                              (if (gx#identifier? _%$%hd1649416877%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24042_|
                                       _%$%hd1649416877%_)
                                      (if (gx#stx-pair? _%$%tl1649516880%_)
                                          (let ((_%$%e1649616883%_
                                                 (gx#syntax-e
                                                  _%$%tl1649516880%_)))
                                            (let ((_%$%tl1649816890%_
                                                   (##cdr _%$%e1649616883%_))
                                                  (_%$%hd1649716887%_
                                                   (##car _%$%e1649616883%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1649816890%_)
                                                  (_%__kont2274422745%_
                                                   _%$%hd1649716887%_)
                                                  (_%__match2282622827%_
                                                   _%$%e1649016863%_
                                                   _%$%hd1649116867%_
                                                   _%$%tl1649216870%_
                                                   _%$%e1649316873%_
                                                   _%$%hd1649416877%_
                                                   _%$%tl1649516880%_))))
                                          (_%__match2282622827%_
                                           _%$%e1649016863%_
                                           _%$%hd1649116867%_
                                           _%$%tl1649216870%_
                                           _%$%e1649316873%_
                                           _%$%hd1649416877%_
                                           _%$%tl1649516880%_))
                                      (_%__match2280422805%_
                                       _%$%e1649016863%_
                                       _%$%hd1649116867%_
                                       _%$%tl1649216870%_
                                       _%$%e1649316873%_
                                       _%$%hd1649416877%_
                                       _%$%tl1649516880%_))
                                  (_%__match2282622827%_
                                   _%$%e1649016863%_
                                   _%$%hd1649116867%_
                                   _%$%tl1649216870%_
                                   _%$%e1649316873%_
                                   _%$%hd1649416877%_
                                   _%$%tl1649516880%_))))
                          (_%__kont2275622757%_ _%$%tl1649216870%_)))))
              (if (gx#stx-pair? _%__stx2273922741%_)
                  (let ((_%$%e1648616915%_ (gx#syntax-e _%__stx2273922741%_)))
                    (let ((_%$%tl1648816922%_ (##cdr _%$%e1648616915%_))
                          (_%$%hd1648716919%_ (##car _%$%e1648616915%_)))
                      (if (gx#stx-null? _%$%tl1648816922%_)
                          (_%__kont2274222743%_)
                          (_%__match2277222773%_
                           _%$%e1648616915%_
                           _%$%hd1648716919%_
                           _%$%tl1648816922%_))))
                  (let () (declare (not safe)) (_%$%g1648416562%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@template|
      (lambda (_%$stx16933%_)
        (let* ((_%__stx2289922901%_ _%$stx16933%_)
               (_%$%g1693816987%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2289922901%_))))
          (let ((_%__kont2290222903%_
                 (lambda (_%$%g1694017153%_ _%$%g1694117155%_)
                   (cons (gx#datum->syntax '#f '~template)
                         (cons '()
                               (cons _%$%g1694117155%_
                                     (foldr (lambda (_%$%g1717417177%_
                                                     _%$%g1717517180%_)
                                              (cons _%$%g1717417177%_
                                                    _%$%g1717517180%_))
                                            '()
                                            _%$%g1694017153%_))))))
                (_%__kont2290622907%_
                 (lambda (_%$%g1696117052%_
                          _%$%g1696217054%_
                          _%$%g1696317055%_)
                   (cons _%$%g1696317055%_
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g1696217054%_ '()))
                               (foldr (lambda (_%$%g1707517078%_
                                               _%$%g1707617081%_)
                                        (cons _%$%g1707517078%_
                                              _%$%g1707617081%_))
                                      '()
                                      _%$%g1696117052%_))))))
            (let* ((_%__match2296822969%_
                    (lambda (_%$%e1696416994%_
                             _%$%hd1696516998%_
                             _%$%tl1696617001%_
                             _%$%e1696717004%_
                             _%$%hd1696817008%_
                             _%$%tl1696917011%_
                             _%$%e1697017014%_
                             _%$%hd1697117018%_
                             _%$%tl1697217021%_
                             _%__splice2290822909%_
                             _%$%target1697317024%_
                             _%$%tl1697517027%_)
                      (letrec ((_%$%loop1697617030%_
                                (lambda (_%$%hd1697417034%_
                                         _%$%datum1698017037%_)
                                  (if (gx#stx-pair? _%$%hd1697417034%_)
                                      (let ((_%$%e1697717039%_
                                             (gx#syntax-e _%$%hd1697417034%_)))
                                        (let ((_%$%lp-tl1697917046%_
                                               (##cdr _%$%e1697717039%_))
                                              (_%$%lp-hd1697817043%_
                                               (##car _%$%e1697717039%_)))
                                          (let ((__tmp24043
                                                 (cons _%$%lp-hd1697817043%_
                                                       _%$%datum1698017037%_)))
                                            (declare (not safe))
                                            (_%$%loop1697617030%_
                                             _%$%lp-tl1697917046%_
                                             __tmp24043))))
                                      (let ((_%$%datum1698117049%_
                                             (reverse _%$%datum1698017037%_)))
                                        (_%__kont2290622907%_
                                         _%$%datum1698117049%_
                                         _%$%hd1697117018%_
                                         _%$%hd1696817008%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1697617030%_ _%$%target1697317024%_ '())))))
                   (_%__match2295422955%_
                    (lambda (_%$%e1696416994%_
                             _%$%hd1696516998%_
                             _%$%tl1696617001%_
                             _%$%e1696717004%_
                             _%$%hd1696817008%_
                             _%$%tl1696917011%_)
                      (if (gx#stx-pair? _%$%tl1696917011%_)
                          (let ((_%$%e1697017014%_
                                 (gx#syntax-e _%$%tl1696917011%_)))
                            (let ((_%$%tl1697217021%_
                                   (##cdr _%$%e1697017014%_))
                                  (_%$%hd1697117018%_
                                   (##car _%$%e1697017014%_)))
                              (if (gx#stx-pair/null? _%$%tl1697217021%_)
                                  (let ((_%__splice2290822909%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1697217021%_
                                          '0)))
                                    (let ((_%$%tl1697517027%_
                                           (##vector-ref
                                            _%__splice2290822909%_
                                            '1))
                                          (_%$%target1697317024%_
                                           (##vector-ref
                                            _%__splice2290822909%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1697517027%_)
                                          (_%__match2296822969%_
                                           _%$%e1696416994%_
                                           _%$%hd1696516998%_
                                           _%$%tl1696617001%_
                                           _%$%e1696717004%_
                                           _%$%hd1696817008%_
                                           _%$%tl1696917011%_
                                           _%$%e1697017014%_
                                           _%$%hd1697117018%_
                                           _%$%tl1697217021%_
                                           _%__splice2290822909%_
                                           _%$%target1697317024%_
                                           _%$%tl1697517027%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1693816987%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1693816987%_)))))
                          (let () (declare (not safe)) (_%$%g1693816987%_)))))
                   (_%__match2294222943%_
                    (lambda (_%$%e1694217091%_
                             _%$%hd1694317095%_
                             _%$%tl1694417098%_
                             _%$%e1694517101%_
                             _%$%hd1694617105%_
                             _%$%tl1694717108%_
                             _%$%e1694817111%_
                             _%$%e1694917115%_
                             _%$%hd1695017119%_
                             _%$%tl1695117122%_
                             _%__splice2290422905%_
                             _%$%target1695217125%_
                             _%$%tl1695417128%_)
                      (letrec ((_%$%loop1695517131%_
                                (lambda (_%$%hd1695317135%_
                                         _%$%datum1695917138%_)
                                  (if (gx#stx-pair? _%$%hd1695317135%_)
                                      (let ((_%$%e1695617140%_
                                             (gx#syntax-e _%$%hd1695317135%_)))
                                        (let ((_%$%lp-tl1695817147%_
                                               (##cdr _%$%e1695617140%_))
                                              (_%$%lp-hd1695717144%_
                                               (##car _%$%e1695617140%_)))
                                          (let ((__tmp24044
                                                 (cons _%$%lp-hd1695717144%_
                                                       _%$%datum1695917138%_)))
                                            (declare (not safe))
                                            (_%$%loop1695517131%_
                                             _%$%lp-tl1695817147%_
                                             __tmp24044))))
                                      (let ((_%$%datum1696017150%_
                                             (reverse _%$%datum1695917138%_)))
                                        (_%__kont2290222903%_
                                         _%$%datum1696017150%_
                                         _%$%hd1695017119%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1695517131%_
                           _%$%target1695217125%_
                           '()))))))
              (if (gx#stx-pair? _%__stx2289922901%_)
                  (let ((_%$%e1694217091%_ (gx#syntax-e _%__stx2289922901%_)))
                    (let ((_%$%tl1694417098%_ (##cdr _%$%e1694217091%_))
                          (_%$%hd1694317095%_ (##car _%$%e1694217091%_)))
                      (if (gx#stx-pair? _%$%tl1694417098%_)
                          (let ((_%$%e1694517101%_
                                 (gx#syntax-e _%$%tl1694417098%_)))
                            (let ((_%$%tl1694717108%_
                                   (##cdr _%$%e1694517101%_))
                                  (_%$%hd1694617105%_
                                   (##car _%$%e1694517101%_)))
                              (if (gx#stx-datum? _%$%hd1694617105%_)
                                  (let ((_%$%e1694817111%_
                                         (gx#stx-e _%$%hd1694617105%_)))
                                    (if (equal? _%$%e1694817111%_ '#f)
                                        (if (gx#stx-pair? _%$%tl1694717108%_)
                                            (let ((_%$%e1694917115%_
                                                   (gx#syntax-e
                                                    _%$%tl1694717108%_)))
                                              (let ((_%$%tl1695117122%_
                                                     (##cdr _%$%e1694917115%_))
                                                    (_%$%hd1695017119%_
                                                     (##car _%$%e1694917115%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl1695117122%_)
                                                    (let ((_%__splice2290422905%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl1695117122%_
                                                            '0)))
                                                      (let ((_%$%tl1695417128%_
                                                             (##vector-ref
                                                              _%__splice2290422905%_
                                                              '1))
                                                            (_%$%target1695217125%_
                                                             (##vector-ref
                                                              _%__splice2290422905%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1695417128%_)
                                                            (_%__match2294222943%_
                                                             _%$%e1694217091%_
                                                             _%$%hd1694317095%_
                                                             _%$%tl1694417098%_
                                                             _%$%e1694517101%_
                                                             _%$%hd1694617105%_
                                                             _%$%tl1694717108%_
                                                             _%$%e1694817111%_
                                                             _%$%e1694917115%_
                                                             _%$%hd1695017119%_
                                                             _%$%tl1695117122%_
                                                             _%__splice2290422905%_
                                                             _%$%target1695217125%_
                                                             _%$%tl1695417128%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g1693816987%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1693816987%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1693816987%_)))
                                        (_%__match2295422955%_
                                         _%$%e1694217091%_
                                         _%$%hd1694317095%_
                                         _%$%tl1694417098%_
                                         _%$%e1694517101%_
                                         _%$%hd1694617105%_
                                         _%$%tl1694717108%_)))
                                  (_%__match2295422955%_
                                   _%$%e1694217091%_
                                   _%$%hd1694317095%_
                                   _%$%tl1694417098%_
                                   _%$%e1694517101%_
                                   _%$%hd1694617105%_
                                   _%$%tl1694717108%_))))
                          (let () (declare (not safe)) (_%$%g1693816987%_)))))
                  (let () (declare (not safe)) (_%$%g1693816987%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~template|
      (lambda (_%$stx17189%_)
        (let* ((_%__stx2297122973%_ _%$stx17189%_)
               (_%$%g1719717314%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2297122973%_))))
          (let ((_%__kont2297422975%_
                 (lambda (_%$%g1719917792%_) _%$%g1719917792%_))
                (_%__kont2297622977%_
                 (lambda (_%$%g1721217727%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         _%$%g1721217727%_)))
                (_%__kont2297822979%_
                 (lambda (_%$%g1722617645%_ _%$%g1722717647%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         (foldr (lambda (_%$%g1766717670%_ _%$%g1766817673%_)
                                  (cons _%$%g1766717670%_ _%$%g1766817673%_))
                                (cons _%$%g1722617645%_ '())
                                _%$%g1722717647%_))))
                (_%__kont2298222983%_
                 (lambda (_%$%g1724917530%_
                          _%$%g1725017532%_
                          _%$%g1725117533%_
                          _%$%g1725217534%_
                          _%$%g1725317535%_)
                   (cons _%$%g1725317535%_
                         (cons (foldr (lambda (_%$%g1756117564%_
                                               _%$%g1756217567%_)
                                        (cons _%$%g1756117564%_
                                              _%$%g1756217567%_))
                                      (cons _%$%g1725017532%_ '())
                                      _%$%g1725217534%_)
                               (cons _%$%g1725117533%_ _%$%g1724917530%_)))))
                (_%__kont2298622987%_
                 (lambda (_%$%g1727917399%_
                          _%$%g1728017401%_
                          _%$%g1728117402%_
                          _%$%g1728217403%_
                          _%$%g1728317404%_
                          _%$%g1728417405%_)
                   (cons _%$%g1728417405%_
                         (cons (foldr (lambda (_%$%g1743217435%_
                                               _%$%g1743317438%_)
                                        (cons _%$%g1743217435%_
                                              _%$%g1743317438%_))
                                      (cons _%$%g1728217403%_
                                            (cons _%$%g1728017401%_ '()))
                                      _%$%g1728317404%_)
                               (cons _%$%g1728117402%_ _%$%g1727917399%_))))))
            (let* ((_%__match2311423115%_
                    (lambda (_%$%e1728517321%_
                             _%$%hd1728617325%_
                             _%$%tl1728717328%_
                             _%$%e1728817331%_
                             _%$%hd1728917335%_
                             _%$%tl1729017338%_
                             _%__splice2298822989%_
                             _%$%target1729117341%_
                             _%$%tl1729317344%_)
                      (letrec ((_%$%loop1729417347%_
                                (lambda (_%$%hd1729217351%_
                                         _%$%part1729817354%_)
                                  (if (gx#stx-pair? _%$%hd1729217351%_)
                                      (let ((_%$%e1729517356%_
                                             (gx#syntax-e _%$%hd1729217351%_)))
                                        (let ((_%$%lp-tl1729717363%_
                                               (##cdr _%$%e1729517356%_))
                                              (_%$%lp-hd1729617360%_
                                               (##car _%$%e1729517356%_)))
                                          (let ((__tmp24045
                                                 (cons _%$%lp-hd1729617360%_
                                                       _%$%part1729817354%_)))
                                            (declare (not safe))
                                            (_%$%loop1729417347%_
                                             _%$%lp-tl1729717363%_
                                             __tmp24045))))
                                      (let ((_%$%part1729917366%_
                                             (reverse _%$%part1729817354%_)))
                                        (if (gx#stx-pair? _%$%tl1729017338%_)
                                            (let ((_%$%e1730017369%_
                                                   (gx#syntax-e
                                                    _%$%tl1729017338%_)))
                                              (let ((_%$%tl1730217376%_
                                                     (##cdr _%$%e1730017369%_))
                                                    (_%$%hd1730117373%_
                                                     (##car _%$%e1730017369%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1730117373%_)
                                                    (let ((_%$%e1730317379%_
                                                           (gx#syntax-e
                                                            _%$%hd1730117373%_)))
                                                      (let ((_%$%tl1730517386%_
                                                             (##cdr _%$%e1730317379%_))
                                                            (_%$%hd1730417383%_
                                                             (##car _%$%e1730317379%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1730217376%_)
                                                            (let ((_%$%e1730617389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1730217376%_)))
                      (let ((_%$%tl1730817396%_ (##cdr _%$%e1730617389%_))
                            (_%$%hd1730717393%_ (##car _%$%e1730617389%_)))
                        (_%__kont2298622987%_
                         _%$%tl1730817396%_
                         _%$%hd1730717393%_
                         _%$%tl1730517386%_
                         _%$%hd1730417383%_
                         _%$%part1729917366%_
                         _%$%hd1728617325%_)))
                    (let () (declare (not safe)) (_%$%g1719717314%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1719717314%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1719717314%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1729417347%_ _%$%target1729117341%_ '())))))
                   (_%__match2309423095%_
                    (lambda (_%$%e1725417448%_
                             _%$%hd1725517452%_
                             _%$%tl1725617455%_
                             _%$%e1725717458%_
                             _%$%hd1725817462%_
                             _%$%tl1725917465%_
                             _%__splice2298422985%_
                             _%$%target1726017468%_
                             _%$%tl1726217471%_)
                      (letrec ((_%$%loop1726317474%_
                                (lambda (_%$%hd1726117478%_
                                         _%$%part1726717481%_)
                                  (if (gx#stx-pair? _%$%hd1726117478%_)
                                      (let ((_%$%e1726417483%_
                                             (gx#syntax-e _%$%hd1726117478%_)))
                                        (let ((_%$%lp-tl1726617490%_
                                               (##cdr _%$%e1726417483%_))
                                              (_%$%lp-hd1726517487%_
                                               (##car _%$%e1726417483%_)))
                                          (let ((__tmp24046
                                                 (cons _%$%lp-hd1726517487%_
                                                       _%$%part1726717481%_)))
                                            (declare (not safe))
                                            (_%$%loop1726317474%_
                                             _%$%lp-tl1726617490%_
                                             __tmp24046))))
                                      (let ((_%$%part1726817493%_
                                             (reverse _%$%part1726717481%_)))
                                        (if (gx#stx-pair? _%$%tl1725917465%_)
                                            (let ((_%$%e1726917496%_
                                                   (gx#syntax-e
                                                    _%$%tl1725917465%_)))
                                              (let ((_%$%tl1727117503%_
                                                     (##cdr _%$%e1726917496%_))
                                                    (_%$%hd1727017500%_
                                                     (##car _%$%e1726917496%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1727017500%_)
                                                    (let ((_%$%e1727217506%_
                                                           (gx#syntax-e
                                                            _%$%hd1727017500%_)))
                                                      (let ((_%$%tl1727417513%_
                                                             (##cdr _%$%e1727217506%_))
                                                            (_%$%hd1727317510%_
                                                             (##car _%$%e1727217506%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd1727317510%_)
                                                            (let ((_%$%e1727517516%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd1727317510%_)))
                      (if (equal? _%$%e1727517516%_ '"")
                          (if (gx#stx-pair? _%$%tl1727117503%_)
                              (let ((_%$%e1727617520%_
                                     (gx#syntax-e _%$%tl1727117503%_)))
                                (let ((_%$%tl1727817527%_
                                       (##cdr _%$%e1727617520%_))
                                      (_%$%hd1727717524%_
                                       (##car _%$%e1727617520%_)))
                                  (_%__kont2298222983%_
                                   _%$%tl1727817527%_
                                   _%$%hd1727717524%_
                                   _%$%tl1727417513%_
                                   _%$%part1726817493%_
                                   _%$%hd1725517452%_)))
                              (_%__match2311423115%_
                               _%$%e1725417448%_
                               _%$%hd1725517452%_
                               _%$%tl1725617455%_
                               _%$%e1725717458%_
                               _%$%hd1725817462%_
                               _%$%tl1725917465%_
                               _%__splice2298422985%_
                               _%$%target1726017468%_
                               _%$%tl1726217471%_))
                          (_%__match2311423115%_
                           _%$%e1725417448%_
                           _%$%hd1725517452%_
                           _%$%tl1725617455%_
                           _%$%e1725717458%_
                           _%$%hd1725817462%_
                           _%$%tl1725917465%_
                           _%__splice2298422985%_
                           _%$%target1726017468%_
                           _%$%tl1726217471%_)))
                    (_%__match2311423115%_
                     _%$%e1725417448%_
                     _%$%hd1725517452%_
                     _%$%tl1725617455%_
                     _%$%e1725717458%_
                     _%$%hd1725817462%_
                     _%$%tl1725917465%_
                     _%__splice2298422985%_
                     _%$%target1726017468%_
                     _%$%tl1726217471%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2311423115%_
                                                     _%$%e1725417448%_
                                                     _%$%hd1725517452%_
                                                     _%$%tl1725617455%_
                                                     _%$%e1725717458%_
                                                     _%$%hd1725817462%_
                                                     _%$%tl1725917465%_
                                                     _%__splice2298422985%_
                                                     _%$%target1726017468%_
                                                     _%$%tl1726217471%_))))
                                            (_%__match2311423115%_
                                             _%$%e1725417448%_
                                             _%$%hd1725517452%_
                                             _%$%tl1725617455%_
                                             _%$%e1725717458%_
                                             _%$%hd1725817462%_
                                             _%$%tl1725917465%_
                                             _%__splice2298422985%_
                                             _%$%target1726017468%_
                                             _%$%tl1726217471%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1726317474%_ _%$%target1726017468%_ '())))))
                   (_%__match2307423075%_
                    (lambda (_%$%e1722817577%_
                             _%$%hd1722917581%_
                             _%$%tl1723017584%_
                             _%$%e1723117587%_
                             _%$%hd1723217591%_
                             _%$%tl1723317594%_
                             _%__splice2298022981%_
                             _%$%target1723417597%_
                             _%$%tl1723617600%_)
                      (letrec ((_%$%loop1723717603%_
                                (lambda (_%$%hd1723517607%_
                                         _%$%part1724117610%_)
                                  (if (gx#stx-pair? _%$%hd1723517607%_)
                                      (let ((_%$%e1723817612%_
                                             (gx#syntax-e _%$%hd1723517607%_)))
                                        (let ((_%$%lp-tl1724017619%_
                                               (##cdr _%$%e1723817612%_))
                                              (_%$%lp-hd1723917616%_
                                               (##car _%$%e1723817612%_)))
                                          (let ((__tmp24047
                                                 (cons _%$%lp-hd1723917616%_
                                                       _%$%part1724117610%_)))
                                            (declare (not safe))
                                            (_%$%loop1723717603%_
                                             _%$%lp-tl1724017619%_
                                             __tmp24047))))
                                      (let ((_%$%part1724217622%_
                                             (reverse _%$%part1724117610%_)))
                                        (if (gx#stx-pair? _%$%tl1723317594%_)
                                            (let ((_%$%e1724317625%_
                                                   (gx#syntax-e
                                                    _%$%tl1723317594%_)))
                                              (let ((_%$%tl1724517632%_
                                                     (##cdr _%$%e1724317625%_))
                                                    (_%$%hd1724417629%_
                                                     (##car _%$%e1724317625%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1724417629%_)
                                                    (let ((_%$%e1724617635%_
                                                           (gx#syntax-e
                                                            _%$%hd1724417629%_)))
                                                      (let ((_%$%tl1724817642%_
                                                             (##cdr _%$%e1724617635%_))
                                                            (_%$%hd1724717639%_
                                                             (##car _%$%e1724617635%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1724817642%_)
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl1724517632%_)
                        (_%__kont2297822979%_
                         _%$%hd1724717639%_
                         _%$%part1724217622%_)
                        (_%__match2309423095%_
                         _%$%e1722817577%_
                         _%$%hd1722917581%_
                         _%$%tl1723017584%_
                         _%$%e1723117587%_
                         _%$%hd1723217591%_
                         _%$%tl1723317594%_
                         _%__splice2298022981%_
                         _%$%target1723417597%_
                         _%$%tl1723617600%_))
                    (_%__match2309423095%_
                     _%$%e1722817577%_
                     _%$%hd1722917581%_
                     _%$%tl1723017584%_
                     _%$%e1723117587%_
                     _%$%hd1723217591%_
                     _%$%tl1723317594%_
                     _%__splice2298022981%_
                     _%$%target1723417597%_
                     _%$%tl1723617600%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2309423095%_
                                                     _%$%e1722817577%_
                                                     _%$%hd1722917581%_
                                                     _%$%tl1723017584%_
                                                     _%$%e1723117587%_
                                                     _%$%hd1723217591%_
                                                     _%$%tl1723317594%_
                                                     _%__splice2298022981%_
                                                     _%$%target1723417597%_
                                                     _%$%tl1723617600%_))))
                                            (_%__match2309423095%_
                                             _%$%e1722817577%_
                                             _%$%hd1722917581%_
                                             _%$%tl1723017584%_
                                             _%$%e1723117587%_
                                             _%$%hd1723217591%_
                                             _%$%tl1723317594%_
                                             _%__splice2298022981%_
                                             _%$%target1723417597%_
                                             _%$%tl1723617600%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1723717603%_ _%$%target1723417597%_ '())))))
                   (_%__match2306623067%_
                    (lambda (_%$%e1722817577%_
                             _%$%hd1722917581%_
                             _%$%tl1723017584%_
                             _%$%e1723117587%_
                             _%$%hd1723217591%_
                             _%$%tl1723317594%_)
                      (if (gx#stx-pair/null? _%$%hd1723217591%_)
                          (let ((_%__splice2298022981%_
                                 (gx#syntax-split-splice->vector
                                  _%$%hd1723217591%_
                                  '0)))
                            (let ((_%$%tl1723617600%_
                                   (##vector-ref _%__splice2298022981%_ '1))
                                  (_%$%target1723417597%_
                                   (##vector-ref _%__splice2298022981%_ '0)))
                              (if (gx#stx-null? _%$%tl1723617600%_)
                                  (_%__match2307423075%_
                                   _%$%e1722817577%_
                                   _%$%hd1722917581%_
                                   _%$%tl1723017584%_
                                   _%$%e1723117587%_
                                   _%$%hd1723217591%_
                                   _%$%tl1723317594%_
                                   _%__splice2298022981%_
                                   _%$%target1723417597%_
                                   _%$%tl1723617600%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1719717314%_)))))
                          (let () (declare (not safe)) (_%$%g1719717314%_)))))
                   (_%__match2304423045%_
                    (lambda (_%$%e1721317683%_
                             _%$%hd1721417687%_
                             _%$%tl1721517690%_
                             _%$%e1721617693%_
                             _%$%hd1721717697%_
                             _%$%tl1721817700%_
                             _%$%e1721917703%_
                             _%$%hd1722017707%_
                             _%$%tl1722117710%_
                             _%$%e1722217713%_
                             _%$%hd1722317717%_
                             _%$%tl1722417720%_)
                      (if (gx#stx-datum? _%$%hd1722317717%_)
                          (let ((_%$%e1722517723%_
                                 (gx#stx-e _%$%hd1722317717%_)))
                            (if (equal? _%$%e1722517723%_ '"")
                                (if (gx#stx-null? _%$%tl1722417720%_)
                                    (if (gx#stx-null? _%$%tl1722117710%_)
                                        (_%__kont2297622977%_
                                         _%$%hd1721717697%_)
                                        (_%__match2306623067%_
                                         _%$%e1721317683%_
                                         _%$%hd1721417687%_
                                         _%$%tl1721517690%_
                                         _%$%e1721617693%_
                                         _%$%hd1721717697%_
                                         _%$%tl1721817700%_))
                                    (_%__match2306623067%_
                                     _%$%e1721317683%_
                                     _%$%hd1721417687%_
                                     _%$%tl1721517690%_
                                     _%$%e1721617693%_
                                     _%$%hd1721717697%_
                                     _%$%tl1721817700%_))
                                (_%__match2306623067%_
                                 _%$%e1721317683%_
                                 _%$%hd1721417687%_
                                 _%$%tl1721517690%_
                                 _%$%e1721617693%_
                                 _%$%hd1721717697%_
                                 _%$%tl1721817700%_)))
                          (_%__match2306623067%_
                           _%$%e1721317683%_
                           _%$%hd1721417687%_
                           _%$%tl1721517690%_
                           _%$%e1721617693%_
                           _%$%hd1721717697%_
                           _%$%tl1721817700%_))))
                   (_%__match2303223033%_
                    (lambda (_%$%e1721317683%_
                             _%$%hd1721417687%_
                             _%$%tl1721517690%_
                             _%$%e1721617693%_
                             _%$%hd1721717697%_
                             _%$%tl1721817700%_)
                      (if (gx#stx-pair? _%$%tl1721817700%_)
                          (let ((_%$%e1721917703%_
                                 (gx#syntax-e _%$%tl1721817700%_)))
                            (let ((_%$%tl1722117710%_
                                   (##cdr _%$%e1721917703%_))
                                  (_%$%hd1722017707%_
                                   (##car _%$%e1721917703%_)))
                              (if (gx#stx-pair? _%$%hd1722017707%_)
                                  (let ((_%$%e1722217713%_
                                         (gx#syntax-e _%$%hd1722017707%_)))
                                    (let ((_%$%tl1722417720%_
                                           (##cdr _%$%e1722217713%_))
                                          (_%$%hd1722317717%_
                                           (##car _%$%e1722217713%_)))
                                      (if (gx#stx-datum? _%$%hd1722317717%_)
                                          (let ((_%$%e1722517723%_
                                                 (gx#stx-e
                                                  _%$%hd1722317717%_)))
                                            (if (equal? _%$%e1722517723%_ '"")
                                                (if (gx#stx-null?
                                                     _%$%tl1722417720%_)
                                                    (if (gx#stx-null?
                                                         _%$%tl1722117710%_)
                                                        (_%__kont2297622977%_
                                                         _%$%hd1721717697%_)
                                                        (_%__match2306623067%_
                                                         _%$%e1721317683%_
                                                         _%$%hd1721417687%_
                                                         _%$%tl1721517690%_
                                                         _%$%e1721617693%_
                                                         _%$%hd1721717697%_
                                                         _%$%tl1721817700%_))
                                                    (_%__match2306623067%_
                                                     _%$%e1721317683%_
                                                     _%$%hd1721417687%_
                                                     _%$%tl1721517690%_
                                                     _%$%e1721617693%_
                                                     _%$%hd1721717697%_
                                                     _%$%tl1721817700%_))
                                                (_%__match2306623067%_
                                                 _%$%e1721317683%_
                                                 _%$%hd1721417687%_
                                                 _%$%tl1721517690%_
                                                 _%$%e1721617693%_
                                                 _%$%hd1721717697%_
                                                 _%$%tl1721817700%_)))
                                          (_%__match2306623067%_
                                           _%$%e1721317683%_
                                           _%$%hd1721417687%_
                                           _%$%tl1721517690%_
                                           _%$%e1721617693%_
                                           _%$%hd1721717697%_
                                           _%$%tl1721817700%_))))
                                  (_%__match2306623067%_
                                   _%$%e1721317683%_
                                   _%$%hd1721417687%_
                                   _%$%tl1721517690%_
                                   _%$%e1721617693%_
                                   _%$%hd1721717697%_
                                   _%$%tl1721817700%_))))
                          (_%__match2306623067%_
                           _%$%e1721317683%_
                           _%$%hd1721417687%_
                           _%$%tl1721517690%_
                           _%$%e1721617693%_
                           _%$%hd1721717697%_
                           _%$%tl1721817700%_)))))
              (if (gx#stx-pair? _%__stx2297122973%_)
                  (let ((_%$%e1720017752%_ (gx#syntax-e _%__stx2297122973%_)))
                    (let ((_%$%tl1720217759%_ (##cdr _%$%e1720017752%_))
                          (_%$%hd1720117756%_ (##car _%$%e1720017752%_)))
                      (if (gx#stx-pair? _%$%tl1720217759%_)
                          (let ((_%$%e1720317762%_
                                 (gx#syntax-e _%$%tl1720217759%_)))
                            (let ((_%$%tl1720517769%_
                                   (##cdr _%$%e1720317762%_))
                                  (_%$%hd1720417766%_
                                   (##car _%$%e1720317762%_)))
                              (if (gx#stx-null? _%$%hd1720417766%_)
                                  (if (gx#stx-pair? _%$%tl1720517769%_)
                                      (let ((_%$%e1720617772%_
                                             (gx#syntax-e _%$%tl1720517769%_)))
                                        (let ((_%$%tl1720817779%_
                                               (##cdr _%$%e1720617772%_))
                                              (_%$%hd1720717776%_
                                               (##car _%$%e1720617772%_)))
                                          (if (gx#stx-pair? _%$%hd1720717776%_)
                                              (let ((_%$%e1720917782%_
                                                     (gx#syntax-e
                                                      _%$%hd1720717776%_)))
                                                (let ((_%$%tl1721117789%_
                                                       (##cdr _%$%e1720917782%_))
                                                      (_%$%hd1721017786%_
                                                       (##car _%$%e1720917782%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1721117789%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl1720817779%_)
                                                          (_%__kont2297422975%_
                                                           _%$%hd1721017786%_)
                                                          (_%__match2304423045%_
                                                           _%$%e1720017752%_
                                                           _%$%hd1720117756%_
                                                           _%$%tl1720217759%_
                                                           _%$%e1720317762%_
                                                           _%$%hd1720417766%_
                                                           _%$%tl1720517769%_
                                                           _%$%e1720617772%_
                                                           _%$%hd1720717776%_
                                                           _%$%tl1720817779%_
                                                           _%$%e1720917782%_
                                                           _%$%hd1721017786%_
                                                           _%$%tl1721117789%_))
                                                      (_%__match2304423045%_
                                                       _%$%e1720017752%_
                                                       _%$%hd1720117756%_
                                                       _%$%tl1720217759%_
                                                       _%$%e1720317762%_
                                                       _%$%hd1720417766%_
                                                       _%$%tl1720517769%_
                                                       _%$%e1720617772%_
                                                       _%$%hd1720717776%_
                                                       _%$%tl1720817779%_
                                                       _%$%e1720917782%_
                                                       _%$%hd1721017786%_
                                                       _%$%tl1721117789%_))))
                                              (_%__match2306623067%_
                                               _%$%e1720017752%_
                                               _%$%hd1720117756%_
                                               _%$%tl1720217759%_
                                               _%$%e1720317762%_
                                               _%$%hd1720417766%_
                                               _%$%tl1720517769%_))))
                                      (_%__match2306623067%_
                                       _%$%e1720017752%_
                                       _%$%hd1720117756%_
                                       _%$%tl1720217759%_
                                       _%$%e1720317762%_
                                       _%$%hd1720417766%_
                                       _%$%tl1720517769%_))
                                  (_%__match2303223033%_
                                   _%$%e1720017752%_
                                   _%$%hd1720117756%_
                                   _%$%tl1720217759%_
                                   _%$%e1720317762%_
                                   _%$%hd1720417766%_
                                   _%$%tl1720517769%_))))
                          (let () (declare (not safe)) (_%$%g1719717314%_)))))
                  (let () (declare (not safe)) (_%$%g1719717314%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay|
      (lambda (_%$stx17816%_)
        (let* ((_%__stx2311723119%_ _%$stx17816%_)
               (_%$%g1782217856%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2311723119%_))))
          (let ((_%__kont2312023121%_
                 (lambda (_%$%g1782417988%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1782417988%_ '()))))
                (_%__kont2312223123%_
                 (lambda (_%$%g1783117944%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1783117944%_ '()))))
                (_%__kont2312423125%_
                 (lambda (_%$%g1784417883%_)
                   (cons (gx#datum->syntax '#f 'make-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1784417883%_ '())))
                               '())))))
            (let* ((_%__match2318423185%_
                    (lambda (_%$%e1784517863%_
                             _%$%hd1784617867%_
                             _%$%tl1784717870%_
                             _%$%e1784817873%_
                             _%$%hd1784917877%_
                             _%$%tl1785017880%_)
                      (if (gx#stx-null? _%$%tl1785017880%_)
                          (_%__kont2312423125%_ _%$%hd1784917877%_)
                          (let () (declare (not safe)) (_%$%g1782217856%_)))))
                   (_%__match2315223153%_
                    (lambda (_%$%e1783217904%_
                             _%$%hd1783317908%_
                             _%$%tl1783417911%_
                             _%$%e1783517914%_
                             _%$%hd1783617918%_
                             _%$%tl1783717921%_)
                      (if (gx#stx-pair? _%$%hd1783617918%_)
                          (let ((_%$%e1783817924%_
                                 (gx#syntax-e _%$%hd1783617918%_)))
                            (let ((_%$%tl1784017931%_
                                   (##cdr _%$%e1783817924%_))
                                  (_%$%hd1783917928%_
                                   (##car _%$%e1783817924%_)))
                              (if (gx#identifier? _%$%hd1783917928%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24048_|
                                       _%$%hd1783917928%_)
                                      (if (gx#stx-pair? _%$%tl1784017931%_)
                                          (let ((_%$%e1784117934%_
                                                 (gx#syntax-e
                                                  _%$%tl1784017931%_)))
                                            (let ((_%$%tl1784317941%_
                                                   (##cdr _%$%e1784117934%_))
                                                  (_%$%hd1784217938%_
                                                   (##car _%$%e1784117934%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1784317941%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1783717921%_)
                                                      (_%__kont2312223123%_
                                                       _%$%hd1784217938%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1782217856%_)))
                                                  (_%__match2318423185%_
                                                   _%$%e1783217904%_
                                                   _%$%hd1783317908%_
                                                   _%$%tl1783417911%_
                                                   _%$%e1783517914%_
                                                   _%$%hd1783617918%_
                                                   _%$%tl1783717921%_))))
                                          (_%__match2318423185%_
                                           _%$%e1783217904%_
                                           _%$%hd1783317908%_
                                           _%$%tl1783417911%_
                                           _%$%e1783517914%_
                                           _%$%hd1783617918%_
                                           _%$%tl1783717921%_))
                                      (_%__match2318423185%_
                                       _%$%e1783217904%_
                                       _%$%hd1783317908%_
                                       _%$%tl1783417911%_
                                       _%$%e1783517914%_
                                       _%$%hd1783617918%_
                                       _%$%tl1783717921%_))
                                  (_%__match2318423185%_
                                   _%$%e1783217904%_
                                   _%$%hd1783317908%_
                                   _%$%tl1783417911%_
                                   _%$%e1783517914%_
                                   _%$%hd1783617918%_
                                   _%$%tl1783717921%_))))
                          (_%__match2318423185%_
                           _%$%e1783217904%_
                           _%$%hd1783317908%_
                           _%$%tl1783417911%_
                           _%$%e1783517914%_
                           _%$%hd1783617918%_
                           _%$%tl1783717921%_))))
                   (_%__match2314023141%_
                    (lambda (_%$%e1782517968%_
                             _%$%hd1782617972%_
                             _%$%tl1782717975%_
                             _%$%e1782817978%_
                             _%$%hd1782917982%_
                             _%$%tl1783017985%_)
                      (let ((_%$%g1782417988%_ _%$%hd1782917982%_))
                        (if (gx#stx-datum? _%$%g1782417988%_)
                            (_%__kont2312023121%_ _%$%g1782417988%_)
                            (_%__match2315223153%_
                             _%$%e1782517968%_
                             _%$%hd1782617972%_
                             _%$%tl1782717975%_
                             _%$%e1782817978%_
                             _%$%hd1782917982%_
                             _%$%tl1783017985%_))))))
              (if (gx#stx-pair? _%__stx2311723119%_)
                  (let ((_%$%e1782517968%_ (gx#syntax-e _%__stx2311723119%_)))
                    (let ((_%$%tl1782717975%_ (##cdr _%$%e1782517968%_))
                          (_%$%hd1782617972%_ (##car _%$%e1782517968%_)))
                      (if (gx#stx-pair? _%$%tl1782717975%_)
                          (let ((_%$%e1782817978%_
                                 (gx#syntax-e _%$%tl1782717975%_)))
                            (let ((_%$%tl1783017985%_
                                   (##cdr _%$%e1782817978%_))
                                  (_%$%hd1782917982%_
                                   (##car _%$%e1782817978%_)))
                              (if (gx#stx-null? _%$%tl1783017985%_)
                                  (_%__match2314023141%_
                                   _%$%e1782517968%_
                                   _%$%hd1782617972%_
                                   _%$%tl1782717975%_
                                   _%$%e1782817978%_
                                   _%$%hd1782917982%_
                                   _%$%tl1783017985%_)
                                  (_%__match2315223153%_
                                   _%$%e1782517968%_
                                   _%$%hd1782617972%_
                                   _%$%tl1782717975%_
                                   _%$%e1782817978%_
                                   _%$%hd1782917982%_
                                   _%$%tl1783017985%_))))
                          (let () (declare (not safe)) (_%$%g1782217856%_)))))
                  (let () (declare (not safe)) (_%$%g1782217856%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay-atomic|
      (lambda (_%$stx18005%_)
        (let* ((_%__stx2318923191%_ _%$stx18005%_)
               (_%$%g1801118045%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2318923191%_))))
          (let ((_%__kont2319223193%_
                 (lambda (_%$%g1801318177%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1801318177%_ '()))))
                (_%__kont2319423195%_
                 (lambda (_%$%g1802018133%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1802018133%_ '()))))
                (_%__kont2319623197%_
                 (lambda (_%$%g1803318072%_)
                   (cons (gx#datum->syntax '#f 'make-atomic-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1803318072%_ '())))
                               '())))))
            (let* ((_%__match2325623257%_
                    (lambda (_%$%e1803418052%_
                             _%$%hd1803518056%_
                             _%$%tl1803618059%_
                             _%$%e1803718062%_
                             _%$%hd1803818066%_
                             _%$%tl1803918069%_)
                      (if (gx#stx-null? _%$%tl1803918069%_)
                          (_%__kont2319623197%_ _%$%hd1803818066%_)
                          (let () (declare (not safe)) (_%$%g1801118045%_)))))
                   (_%__match2322423225%_
                    (lambda (_%$%e1802118093%_
                             _%$%hd1802218097%_
                             _%$%tl1802318100%_
                             _%$%e1802418103%_
                             _%$%hd1802518107%_
                             _%$%tl1802618110%_)
                      (if (gx#stx-pair? _%$%hd1802518107%_)
                          (let ((_%$%e1802718113%_
                                 (gx#syntax-e _%$%hd1802518107%_)))
                            (let ((_%$%tl1802918120%_
                                   (##cdr _%$%e1802718113%_))
                                  (_%$%hd1802818117%_
                                   (##car _%$%e1802718113%_)))
                              (if (gx#identifier? _%$%hd1802818117%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24049_|
                                       _%$%hd1802818117%_)
                                      (if (gx#stx-pair? _%$%tl1802918120%_)
                                          (let ((_%$%e1803018123%_
                                                 (gx#syntax-e
                                                  _%$%tl1802918120%_)))
                                            (let ((_%$%tl1803218130%_
                                                   (##cdr _%$%e1803018123%_))
                                                  (_%$%hd1803118127%_
                                                   (##car _%$%e1803018123%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1803218130%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1802618110%_)
                                                      (_%__kont2319423195%_
                                                       _%$%hd1803118127%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1801118045%_)))
                                                  (_%__match2325623257%_
                                                   _%$%e1802118093%_
                                                   _%$%hd1802218097%_
                                                   _%$%tl1802318100%_
                                                   _%$%e1802418103%_
                                                   _%$%hd1802518107%_
                                                   _%$%tl1802618110%_))))
                                          (_%__match2325623257%_
                                           _%$%e1802118093%_
                                           _%$%hd1802218097%_
                                           _%$%tl1802318100%_
                                           _%$%e1802418103%_
                                           _%$%hd1802518107%_
                                           _%$%tl1802618110%_))
                                      (_%__match2325623257%_
                                       _%$%e1802118093%_
                                       _%$%hd1802218097%_
                                       _%$%tl1802318100%_
                                       _%$%e1802418103%_
                                       _%$%hd1802518107%_
                                       _%$%tl1802618110%_))
                                  (_%__match2325623257%_
                                   _%$%e1802118093%_
                                   _%$%hd1802218097%_
                                   _%$%tl1802318100%_
                                   _%$%e1802418103%_
                                   _%$%hd1802518107%_
                                   _%$%tl1802618110%_))))
                          (_%__match2325623257%_
                           _%$%e1802118093%_
                           _%$%hd1802218097%_
                           _%$%tl1802318100%_
                           _%$%e1802418103%_
                           _%$%hd1802518107%_
                           _%$%tl1802618110%_))))
                   (_%__match2321223213%_
                    (lambda (_%$%e1801418157%_
                             _%$%hd1801518161%_
                             _%$%tl1801618164%_
                             _%$%e1801718167%_
                             _%$%hd1801818171%_
                             _%$%tl1801918174%_)
                      (let ((_%$%g1801318177%_ _%$%hd1801818171%_))
                        (if (gx#stx-datum? _%$%g1801318177%_)
                            (_%__kont2319223193%_ _%$%g1801318177%_)
                            (_%__match2322423225%_
                             _%$%e1801418157%_
                             _%$%hd1801518161%_
                             _%$%tl1801618164%_
                             _%$%e1801718167%_
                             _%$%hd1801818171%_
                             _%$%tl1801918174%_))))))
              (if (gx#stx-pair? _%__stx2318923191%_)
                  (let ((_%$%e1801418157%_ (gx#syntax-e _%__stx2318923191%_)))
                    (let ((_%$%tl1801618164%_ (##cdr _%$%e1801418157%_))
                          (_%$%hd1801518161%_ (##car _%$%e1801418157%_)))
                      (if (gx#stx-pair? _%$%tl1801618164%_)
                          (let ((_%$%e1801718167%_
                                 (gx#syntax-e _%$%tl1801618164%_)))
                            (let ((_%$%tl1801918174%_
                                   (##cdr _%$%e1801718167%_))
                                  (_%$%hd1801818171%_
                                   (##car _%$%e1801718167%_)))
                              (if (gx#stx-null? _%$%tl1801918174%_)
                                  (_%__match2321223213%_
                                   _%$%e1801418157%_
                                   _%$%hd1801518161%_
                                   _%$%tl1801618164%_
                                   _%$%e1801718167%_
                                   _%$%hd1801818171%_
                                   _%$%tl1801918174%_)
                                  (_%__match2322423225%_
                                   _%$%e1801418157%_
                                   _%$%hd1801518161%_
                                   _%$%tl1801618164%_
                                   _%$%e1801718167%_
                                   _%$%hd1801818171%_
                                   _%$%tl1801918174%_))))
                          (let () (declare (not safe)) (_%$%g1801118045%_)))))
                  (let () (declare (not safe)) (_%$%g1801118045%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#cut|
      (lambda (_%stx18194%_)
        (letrec ((_%generate18197%_
                  (lambda (_%rest18316%_)
                    (let _%lp18319%_ ((_%rest18322%_ _%rest18316%_)
                                      (_%hd18324%_ '())
                                      (_%body18325%_ '()))
                      (let* ((_%__stx2328123283%_ _%rest18322%_)
                             (_%$%g1832818340%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2328123283%_))))
                        (let ((_%__kont2328423285%_
                               (lambda (_%$%g1833018368%_ _%$%g1833118370%_)
                                 (let* ((_%__stx2326123263%_ _%$%g1833118370%_)
                                        (_%$%g1838718394%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2326123263%_))))
                                   (let ((_%__kont2326423265%_
                                          (lambda ()
                                            (let ((_%arg18430%_ (gx#genident)))
                                              (let ((__tmp24051
                                                     (cons _%arg18430%_
                                                           _%hd18324%_))
                                                    (__tmp24050
                                                     (cons _%arg18430%_
                                                           _%body18325%_)))
                                                (declare (not safe))
                                                (_%lp18319%_
                                                 _%$%g1833018368%_
                                                 __tmp24051
                                                 __tmp24050)))))
                                         (_%__kont2326623267%_
                                          (lambda ()
                                            (if (gx#stx-null?
                                                 _%$%g1833018368%_)
                                                (let ((_%tail18416%_
                                                       (gx#genident)))
                                                  (values (foldl cons
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%tail18416%_
                         _%hd18324%_)
                  (foldl cons (list _%tail18416%_) _%body18325%_)
                  '#t))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; cut ellipsis <...> not in tail position"
                                                 _%stx18194%_
                                                 _%$%g1833118370%_))))
                                         (_%__kont2326823269%_
                                          (lambda ()
                                            (let ((__tmp24052
                                                   (cons _%$%g1833118370%_
                                                         _%body18325%_)))
                                              (declare (not safe))
                                              (_%lp18319%_
                                               _%$%g1833018368%_
                                               _%hd18324%_
                                               __tmp24052)))))
                                     (let ((_%__match2327623277%_
                                            (lambda ()
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/sugar~Sugar-2[1]#_g24053_|
                                                   _%__stx2326123263%_)
                                                  (_%__kont2326623267%_)
                                                  (_%__kont2326823269%_)))))
                                       (if (gx#identifier? _%__stx2326123263%_)
                                           (if (gx#free-identifier=?
                                                |gerbil/core/sugar~Sugar-2[1]#_g24054_|
                                                _%__stx2326123263%_)
                                               (_%__kont2326423265%_)
                                               (_%__match2327623277%_))
                                           (_%__kont2326823269%_)))))))
                              (_%__kont2328623287%_
                               (lambda ()
                                 (values (reverse _%hd18324%_)
                                         (reverse _%body18325%_)
                                         '#f))))
                          (if (gx#stx-pair? _%__stx2328123283%_)
                              (let ((_%$%e1833218358%_
                                     (gx#syntax-e _%__stx2328123283%_)))
                                (let ((_%$%tl1833418365%_
                                       (##cdr _%$%e1833218358%_))
                                      (_%$%hd1833318362%_
                                       (##car _%$%e1833218358%_)))
                                  (_%__kont2328423285%_
                                   _%$%tl1833418365%_
                                   _%$%hd1833318362%_)))
                              (_%__kont2328623287%_))))))))
          (let* ((_%$%g1820018211%_
                  (lambda (_%$%g1820118207%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1820118207%_)))
                 (_%$%g1819918312%_
                  (lambda (_%$%g1820118215%_)
                    (if (gx#stx-pair? _%$%g1820118215%_)
                        (let ((_%$%e1820318218%_
                               (gx#syntax-e _%$%g1820118215%_)))
                          (let ((_%$%hd1820418222%_ (##car _%$%e1820318218%_))
                                (_%$%tl1820518225%_ (##cdr _%$%e1820318218%_)))
                            (if (and (gx#stx-list? _%$%tl1820518225%_)
                                     (not (gx#stx-null? _%$%tl1820518225%_)))
                                (let ((_g24055_
                                       (let ()
                                         (declare (not safe))
                                         (_%generate18197%_
                                          _%$%tl1820518225%_))))
                                  (begin
                                    (let ((_g24056_
                                           (if (##values? _g24055_)
                                               (##values-length _g24055_)
                                               1)))
                                      (if (not (##fx= _g24056_ 3))
                                          (error "Context expects 3 values"
                                                 _g24056_)))
                                    (let ((_%hd18241%_
                                           (##values-ref _g24055_ 0))
                                          (_%body18243%_
                                           (##values-ref _g24055_ 1))
                                          (_%tail?18244%_
                                           (##values-ref _g24055_ 2)))
                                      (let* ((_%$%g1824618254%_
                                              (lambda (_%$%g1824718250%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g1824718250%_)))
                                             (_%$%g1824518308%_
                                              (lambda (_%$%g1824718258%_)
                                                (let* ((_%$%g1827418282%_
                                                        (lambda (_%$%g1827518278%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1827518278%_)))
                                                       (_%$%g1827318304%_
                                                        (lambda (_%$%g1827518286%_)
                                                          (if _%tail?18244%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'lambda%)
                            (cons _%$%g1824718258%_
                                  (cons (cons (gx#datum->syntax '#f 'apply)
                                              _%$%g1827518286%_)
                                        '())))
                      (cons (gx#datum->syntax '#f 'lambda%)
                            (cons _%$%g1824718258%_
                                  (cons _%$%g1827518286%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1827318304%_
                                                   _%body18243%_)))))
                                        (declare (not safe))
                                        (_%$%g1824518308%_ _%hd18241%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1820018211%_ _%$%g1820118215%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1820018211%_ _%$%g1820118215%_))))))
            (declare (not safe))
            (_%$%g1819918312%_ _%stx18194%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<>|
      (lambda (_%$stx18442%_)
        (let ((_%$%g1844518452%_
               (lambda (_%$%g1844618448%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1844618448%_))))
          (declare (not safe))
          (_%$%g1844518452%_ _%$stx18442%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<...>|
      (lambda (_%$stx18456%_)
        (let ((_%$%g1845918466%_
               (lambda (_%$%g1846018462%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1846018462%_))))
          (declare (not safe))
          (_%$%g1845918466%_ _%$stx18456%_))))))
