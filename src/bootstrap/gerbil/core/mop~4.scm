(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
    (lambda (_%stx30163%_ _%klass30165%_)
      (|gerbil/core/mop~MOP-5[1]#emit-system-class|
       _%stx30163%_
       _%klass30165%_
       '()
       '())))
  (define |gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
    (lambda (_%stx30120%_ _%klass30122%_ _%fields30123%_)
      (let* ((_%fields30155%_
              (let _%loop30125%_ ((_%rest30128%_ _%fields30123%_)
                                  (_%normalized30130%_ '()))
                (if (pair? _%rest30128%_)
                    (let ((_%field30132%_ (##car _%rest30128%_))
                          (_%rest30134%_ (##cdr _%rest30128%_)))
                      (if (memq _%field30132%_ _%rest30134%_)
                          (let ((_%$e30136%_
                                 (agetq _%field30132%_ _%normalized30130%_)))
                            (if _%$e30136%_
                                (let* ((_%normalized-field30143%_
                                        (make-symbol '"super-" _%$e30136%_))
                                       (__tmp31037
                                        (cons (cons _%field30132%_
                                                    _%normalized-field30143%_)
                                              _%normalized30130%_)))
                                  (declare (not safe))
                                  (_%loop30125%_ _%rest30134%_ __tmp31037))
                                (let* ((_%normalized-field30148%_
                                        (make-symbol '"super-" _%field30132%_))
                                       (__tmp31038
                                        (cons (cons _%field30132%_
                                                    _%normalized-field30148%_)
                                              _%normalized30130%_)))
                                  (declare (not safe))
                                  (_%loop30125%_ _%rest30134%_ __tmp31038))))
                          (let ((__tmp31039
                                 (cons (cons _%field30132%_ _%field30132%_)
                                       _%normalized30130%_)))
                            (declare (not safe))
                            (_%loop30125%_ _%rest30134%_ __tmp31039))))
                    (foldl (lambda (_%n30151%_ _%r30153%_)
                             (cons (cdr _%n30151%_) _%r30153%_))
                           '()
                           _%normalized30130%_))))
             (_%field-offsets30158%_ (##iota (length _%fields30155%_) '1)))
        (|gerbil/core/mop~MOP-5[1]#emit-system-class|
         _%stx30120%_
         _%klass30122%_
         _%fields30155%_
         _%field-offsets30158%_))))
  (define |gerbil/core/mop~MOP-5[1]#emit-system-class|
    (lambda (_%stx29769%_
             _%klass29771%_
             _%fields29772%_
             _%field-offsets29773%_)
      (let* ((_%$%g2977529847%_
              (lambda (_%$%g2977629843%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g2977629843%_)))
             (_%$%g2977430116%_
              (lambda (_%$%g2977629851%_)
                (if (gx#stx-pair? _%$%g2977629851%_)
                    (let ((_%$%e2978529854%_ (gx#syntax-e _%$%g2977629851%_)))
                      (let ((_%$%hd2978629858%_ (##car _%$%e2978529854%_))
                            (_%$%tl2978729861%_ (##cdr _%$%e2978529854%_)))
                        (if (gx#stx-pair? _%$%tl2978729861%_)
                            (let ((_%$%e2978829864%_
                                   (gx#syntax-e _%$%tl2978729861%_)))
                              (let ((_%$%hd2978929868%_
                                     (##car _%$%e2978829864%_))
                                    (_%$%tl2979029871%_
                                     (##cdr _%$%e2978829864%_)))
                                (if (gx#stx-pair? _%$%tl2979029871%_)
                                    (let ((_%$%e2979129874%_
                                           (gx#syntax-e _%$%tl2979029871%_)))
                                      (let ((_%$%hd2979229878%_
                                             (##car _%$%e2979129874%_))
                                            (_%$%tl2979329881%_
                                             (##cdr _%$%e2979129874%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2979229878%_)
                                            (let ((_g31040_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2979229878%_
                                                    '0)))
                                              (begin
                                                (let ((_g31041_
                                                       (if (##values? _g31040_)
                                                           (##values-length
                                                            _g31040_)
                                                           1)))
                                                  (if (not (##fx= _g31041_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31041_)))
                                                (let ((_%$%target2979429884%_
                                                       (##values-ref
                                                        _g31040_
                                                        0))
                                                      (_%$%tl2979629887%_
                                                       (##values-ref
                                                        _g31040_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2979629887%_)
                                                      (letrec ((_%$%loop2979729890%_
                                                                (lambda (_%$%hd2979529894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field2980129897%_)
                          (if (gx#stx-pair? _%$%hd2979529894%_)
                              (let ((_%$%e2979829899%_
                                     (gx#syntax-e _%$%hd2979529894%_)))
                                (let ((_%$%lp-hd2979929903%_
                                       (##car _%$%e2979829899%_))
                                      (_%$%lp-tl2980029906%_
                                       (##cdr _%$%e2979829899%_)))
                                  (let ((__tmp31042
                                         (cons _%$%lp-hd2979929903%_
                                               _%$%field2980129897%_)))
                                    (declare (not safe))
                                    (_%$%loop2979729890%_
                                     _%$%lp-tl2980029906%_
                                     __tmp31042))))
                              (let ((_%$%field2980229909%_
                                     (reverse _%$%field2980129897%_)))
                                (if (gx#stx-pair? _%$%tl2979329881%_)
                                    (let ((_%$%e2980329912%_
                                           (gx#syntax-e _%$%tl2979329881%_)))
                                      (let ((_%$%hd2980429916%_
                                             (##car _%$%e2980329912%_))
                                            (_%$%tl2980529919%_
                                             (##cdr _%$%e2980329912%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2980429916%_)
                                            (let ((_g31043_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2980429916%_
                                                    '0)))
                                              (begin
                                                (let ((_g31044_
                                                       (if (##values? _g31043_)
                                                           (##values-length
                                                            _g31043_)
                                                           1)))
                                                  (if (not (##fx= _g31044_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31044_)))
                                                (let ((_%$%target2980629922%_
                                                       (##values-ref
                                                        _g31043_
                                                        0))
                                                      (_%$%tl2980829925%_
                                                       (##values-ref
                                                        _g31043_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2980829925%_)
                                                      (letrec ((_%$%loop2980929928%_
                                                                (lambda (_%$%hd2980729932%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field-offset2981329935%_)
                          (if (gx#stx-pair? _%$%hd2980729932%_)
                              (let ((_%$%e2981029937%_
                                     (gx#syntax-e _%$%hd2980729932%_)))
                                (let ((_%$%lp-hd2981129941%_
                                       (##car _%$%e2981029937%_))
                                      (_%$%lp-tl2981229944%_
                                       (##cdr _%$%e2981029937%_)))
                                  (let ((__tmp31045
                                         (cons _%$%lp-hd2981129941%_
                                               _%$%field-offset2981329935%_)))
                                    (declare (not safe))
                                    (_%$%loop2980929928%_
                                     _%$%lp-tl2981229944%_
                                     __tmp31045))))
                              (let ((_%$%field-offset2981429947%_
                                     (reverse _%$%field-offset2981329935%_)))
                                (if (gx#stx-pair? _%$%tl2980529919%_)
                                    (let ((_%$%e2981529950%_
                                           (gx#syntax-e _%$%tl2980529919%_)))
                                      (let ((_%$%hd2981629954%_
                                             (##car _%$%e2981529950%_))
                                            (_%$%tl2981729957%_
                                             (##cdr _%$%e2981529950%_)))
                                        (if (gx#stx-pair? _%$%hd2981629954%_)
                                            (let ((_%$%e2981829960%_
                                                   (gx#syntax-e
                                                    _%$%hd2981629954%_)))
                                              (let ((_%$%hd2981929964%_
                                                     (##car _%$%e2981829960%_))
                                                    (_%$%tl2982029967%_
                                                     (##cdr _%$%e2981829960%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl2982029967%_)
                                                    (let ((_%$%e2982129970%_
                                                           (gx#syntax-e
                                                            _%$%tl2982029967%_)))
                                                      (let ((_%$%hd2982229974%_
                                                             (##car _%$%e2982129970%_))
                                                            (_%$%tl2982329977%_
                                                             (##cdr _%$%e2982129970%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl2982329977%_)
                                                            (let ((_%$%e2982429980%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl2982329977%_)))
                      (let ((_%$%hd2982529984%_ (##car _%$%e2982429980%_))
                            (_%$%tl2982629987%_ (##cdr _%$%e2982429980%_)))
                        (if (gx#stx-pair? _%$%tl2982629987%_)
                            (let ((_%$%e2982729990%_
                                   (gx#syntax-e _%$%tl2982629987%_)))
                              (let ((_%$%hd2982829994%_
                                     (##car _%$%e2982729990%_))
                                    (_%$%tl2982929997%_
                                     (##cdr _%$%e2982729990%_)))
                                (if (gx#stx-pair/null? _%$%hd2982829994%_)
                                    (let ((_g31046_
                                           (gx#syntax-split-splice
                                            _%$%hd2982829994%_
                                            '0)))
                                      (begin
                                        (let ((_g31047_
                                               (if (##values? _g31046_)
                                                   (##values-length _g31046_)
                                                   1)))
                                          (if (not (##fx= _g31047_ 2))
                                              (error "Context expects 2 values"
                                                     _g31047_)))
                                        (let ((_%$%target2983030000%_
                                               (##values-ref _g31046_ 0))
                                              (_%$%tl2983230003%_
                                               (##values-ref _g31046_ 1)))
                                          (if (gx#stx-null? _%$%tl2983230003%_)
                                              (letrec ((_%$%loop2983330006%_
                                                        (lambda (_%$%hd2983130010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%super2983730013%_)
                  (if (gx#stx-pair? _%$%hd2983130010%_)
                      (let ((_%$%e2983430015%_
                             (gx#syntax-e _%$%hd2983130010%_)))
                        (let ((_%$%lp-hd2983530019%_ (##car _%$%e2983430015%_))
                              (_%$%lp-tl2983630022%_
                               (##cdr _%$%e2983430015%_)))
                          (let ((__tmp31048
                                 (cons _%$%lp-hd2983530019%_
                                       _%$%super2983730013%_)))
                            (declare (not safe))
                            (_%$%loop2983330006%_
                             _%$%lp-tl2983630022%_
                             __tmp31048))))
                      (let ((_%$%super2983830025%_
                             (reverse _%$%super2983730013%_)))
                        (if (gx#stx-pair? _%$%tl2982929997%_)
                            (let ((_%$%e2983930028%_
                                   (gx#syntax-e _%$%tl2982929997%_)))
                              (let ((_%$%hd2984030032%_
                                     (##car _%$%e2983930028%_))
                                    (_%$%tl2984130035%_
                                     (##cdr _%$%e2983930028%_)))
                                (if (gx#stx-null? _%$%tl2984130035%_)
                                    (if (gx#stx-null? _%$%tl2981729957%_)
                                        (gx#stx-wrap-source
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defsyntax)
                                               (cons _%$%hd2982229974%_
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'make-class-type-info)
                         (cons 'id:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%hd2978629858%_ '()))
                                     (cons 'name:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'quote)
                                                       (cons _%$%hd2978929868%_
                                                             '()))
                                                 (cons 'type-identifier:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%hd2982229974%_ '()))
                     (cons 'super:
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (foldr (lambda (_%$%g3009630102%_
                                                       _%$%g3009730105%_)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g3009630102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g3009730105%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%super2983830025%_))
                                 (cons 'slots:
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '@list)
                                                   '())
                                             (cons 'system?:
                                                   (cons '#t
                                                         (cons 'type-descriptor:
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote-syntax)
                                   (cons _%$%hd2982529984%_ '()))
                             (cons 'predicate:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%hd2984030032%_ '()))
                                         (cons 'accessors:
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            '@list)
                                                           '())
                                                     (cons 'mutators:
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                '@list)
                               '())
                         (cons 'unchecked-accessors:
                               (cons (cons (gx#datum->syntax '#f '@list) '())
                                     (cons 'unchecked-mutators:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       '())
                                                 (cons 'slot-offsets:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (begin
                             (gx#syntax-check-splice-targets
                              _%$%field-offset2981429947%_
                              _%$%field2980229909%_)
                             (foldr (lambda (_%$%g3009830108%_
                                             _%$%g3009930111%_
                                             _%$%g3010030113%_)
                                      (cons (cons (gx#datum->syntax '#f '@list)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%g3009930111%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons ':: (cons _%$%g3009830108%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%$%g3010030113%_))
                                    '()
                                    _%$%field-offset2981429947%_
                                    _%$%field2980229909%_)))
                     '())))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gx#stx-source _%stx29769%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2977529847%_
                                           _%$%g2977629851%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977529847%_ _%$%g2977629851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977529847%_ _%$%g2977629851%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop2983330006%_
                                                   _%$%target2983030000%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2977529847%_
                                                 _%$%g2977629851%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977529847%_ _%$%g2977629851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977529847%_ _%$%g2977629851%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2977529847%_ _%$%g2977629851%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2977529847%_
                                                       _%$%g2977629851%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977529847%_
                                               _%$%g2977629851%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977529847%_
                                       _%$%g2977629851%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2980929928%_ _%$%target2980629922%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2977529847%_ _%$%g2977629851%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977529847%_
                                               _%$%g2977629851%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977529847%_
                                       _%$%g2977629851%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2979729890%_ _%$%target2979429884%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2977529847%_ _%$%g2977629851%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977529847%_
                                               _%$%g2977629851%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977529847%_ _%$%g2977629851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977529847%_ _%$%g2977629851%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2977529847%_ _%$%g2977629851%_)))))
             (__tmp31049
              (list (class-type-id _%klass29771%_)
                    (class-type-name _%klass29771%_)
                    _%fields29772%_
                    _%field-offsets29773%_
                    _%stx29769%_)))
        (declare (not safe))
        (_%$%g2977430116%_ __tmp31049))))
  (define |gerbil/core/mop~MOP-5[:0:]#defsystem-class-info|
    (lambda (_%stx30170%_)
      (let* ((_%$%g3017330208%_
              (lambda (_%$%g3017430204%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g3017430204%_)))
             (_%$%g3017230351%_
              (lambda (_%$%g3017430212%_)
                (if (gx#stx-pair? _%$%g3017430212%_)
                    (let ((_%$%e3017930215%_ (gx#syntax-e _%$%g3017430212%_)))
                      (let ((_%$%hd3018030219%_ (##car _%$%e3017930215%_))
                            (_%$%tl3018130222%_ (##cdr _%$%e3017930215%_)))
                        (if (gx#stx-pair? _%$%tl3018130222%_)
                            (let ((_%$%e3018230225%_
                                   (gx#syntax-e _%$%tl3018130222%_)))
                              (let ((_%$%hd3018330229%_
                                     (##car _%$%e3018230225%_))
                                    (_%$%tl3018430232%_
                                     (##cdr _%$%e3018230225%_)))
                                (if (gx#stx-pair? _%$%tl3018430232%_)
                                    (let ((_%$%e3018530235%_
                                           (gx#syntax-e _%$%tl3018430232%_)))
                                      (let ((_%$%hd3018630239%_
                                             (##car _%$%e3018530235%_))
                                            (_%$%tl3018730242%_
                                             (##cdr _%$%e3018530235%_)))
                                        (if (gx#stx-pair? _%$%tl3018730242%_)
                                            (let ((_%$%e3018830245%_
                                                   (gx#syntax-e
                                                    _%$%tl3018730242%_)))
                                              (let ((_%$%hd3018930249%_
                                                     (##car _%$%e3018830245%_))
                                                    (_%$%tl3019030252%_
                                                     (##cdr _%$%e3018830245%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd3018930249%_)
                                                    (let ((_g31050_
                                                           (gx#syntax-split-splice
                                                            _%$%hd3018930249%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g31051_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g31050_)
                           (##values-length _g31050_)
                           1)))
                  (if (not (##fx= _g31051_ 2))
                      (error "Context expects 2 values" _g31051_)))
                (let ((_%$%target3019130255%_ (##values-ref _g31050_ 0))
                      (_%$%tl3019330258%_ (##values-ref _g31050_ 1)))
                  (if (gx#stx-null? _%$%tl3019330258%_)
                      (letrec ((_%$%loop3019430261%_
                                (lambda (_%$%hd3019230265%_
                                         _%$%super3019830268%_)
                                  (if (gx#stx-pair? _%$%hd3019230265%_)
                                      (let ((_%$%e3019530270%_
                                             (gx#syntax-e _%$%hd3019230265%_)))
                                        (let ((_%$%lp-hd3019630274%_
                                               (##car _%$%e3019530270%_))
                                              (_%$%lp-tl3019730277%_
                                               (##cdr _%$%e3019530270%_)))
                                          (let ((__tmp31052
                                                 (cons _%$%lp-hd3019630274%_
                                                       _%$%super3019830268%_)))
                                            (declare (not safe))
                                            (_%$%loop3019430261%_
                                             _%$%lp-tl3019730277%_
                                             __tmp31052))))
                                      (let ((_%$%super3019930280%_
                                             (reverse _%$%super3019830268%_)))
                                        (if (gx#stx-pair? _%$%tl3019030252%_)
                                            (let ((_%$%e3020030283%_
                                                   (gx#syntax-e
                                                    _%$%tl3019030252%_)))
                                              (let ((_%$%hd3020130287%_
                                                     (##car _%$%e3020030283%_))
                                                    (_%$%tl3020230290%_
                                                     (##cdr _%$%e3020030283%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl3020230290%_)
                                                    (if (and (gx#identifier?
                                                              _%$%hd3018330229%_)
                                                             (gx#identifier?
                                                              _%$%hd3018630239%_)
                                                             (andmap gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (foldr (lambda (_%$%g3032230325%_
                                             _%$%g3032330328%_)
                                      (cons _%$%g3032230325%_
                                            _%$%g3032330328%_))
                                    '()
                                    _%$%super3019930280%_))
                     (gx#identifier? _%$%hd3020130287%_))
                (let* ((_%klass30331%_ (gx#eval-syntax _%$%hd3018630239%_))
                       (_%props30334%_ (class-type-properties _%klass30331%_))
                       (_%$e30339%_ (agetq 'system-type: _%props30334%_)))
                  (if _%$e30339%_
                      (let ((_%fields30346%_ (type-field-list _%$e30339%_)))
                        (|gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
                         _%stx30170%_
                         _%klass30331%_
                         _%fields30346%_))
                      (|gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
                       _%stx30170%_
                       _%klass30331%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g3017330208%_ _%$%g3017430212%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3017330208%_
                                                       _%$%g3017430212%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3017330208%_
                                               _%$%g3017430212%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop3019430261%_ _%$%target3019130255%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g3017330208%_ _%$%g3017430212%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3017330208%_
                                                       _%$%g3017430212%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3017330208%_
                                               _%$%g3017430212%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g3017330208%_ _%$%g3017430212%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g3017330208%_ _%$%g3017430212%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g3017330208%_ _%$%g3017430212%_))))))
        (declare (not safe))
        (_%$%g3017230351%_ _%stx30170%_)))))
