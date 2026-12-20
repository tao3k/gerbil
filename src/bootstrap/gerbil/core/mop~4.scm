(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
    (lambda (_%stx30165%_ _%klass30167%_)
      (|gerbil/core/mop~MOP-5[1]#emit-system-class|
       _%stx30165%_
       _%klass30167%_
       '()
       '())))
  (define |gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
    (lambda (_%stx30122%_ _%klass30124%_ _%fields30125%_)
      (let* ((_%fields30157%_
              (let _%loop30127%_ ((_%rest30130%_ _%fields30125%_)
                                  (_%normalized30132%_ '()))
                (if (pair? _%rest30130%_)
                    (let ((_%field30134%_ (##car _%rest30130%_))
                          (_%rest30136%_ (##cdr _%rest30130%_)))
                      (if (memq _%field30134%_ _%rest30136%_)
                          (let ((_%$e30138%_
                                 (agetq _%field30134%_ _%normalized30132%_)))
                            (if _%$e30138%_
                                (let* ((_%normalized-field30145%_
                                        (make-symbol '"super-" _%$e30138%_))
                                       (__tmp31039
                                        (cons (cons _%field30134%_
                                                    _%normalized-field30145%_)
                                              _%normalized30132%_)))
                                  (declare (not safe))
                                  (_%loop30127%_ _%rest30136%_ __tmp31039))
                                (let* ((_%normalized-field30150%_
                                        (make-symbol '"super-" _%field30134%_))
                                       (__tmp31040
                                        (cons (cons _%field30134%_
                                                    _%normalized-field30150%_)
                                              _%normalized30132%_)))
                                  (declare (not safe))
                                  (_%loop30127%_ _%rest30136%_ __tmp31040))))
                          (let ((__tmp31041
                                 (cons (cons _%field30134%_ _%field30134%_)
                                       _%normalized30132%_)))
                            (declare (not safe))
                            (_%loop30127%_ _%rest30136%_ __tmp31041))))
                    (foldl (lambda (_%n30153%_ _%r30155%_)
                             (cons (cdr _%n30153%_) _%r30155%_))
                           '()
                           _%normalized30132%_))))
             (_%field-offsets30160%_ (##iota (length _%fields30157%_) '1)))
        (|gerbil/core/mop~MOP-5[1]#emit-system-class|
         _%stx30122%_
         _%klass30124%_
         _%fields30157%_
         _%field-offsets30160%_))))
  (define |gerbil/core/mop~MOP-5[1]#emit-system-class|
    (lambda (_%stx29771%_
             _%klass29773%_
             _%fields29774%_
             _%field-offsets29775%_)
      (let* ((_%$%g2977729849%_
              (lambda (_%$%g2977829845%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g2977829845%_)))
             (_%$%g2977630118%_
              (lambda (_%$%g2977829853%_)
                (if (gx#stx-pair? _%$%g2977829853%_)
                    (let ((_%$%e2978729856%_ (gx#syntax-e _%$%g2977829853%_)))
                      (let ((_%$%hd2978829860%_ (##car _%$%e2978729856%_))
                            (_%$%tl2978929863%_ (##cdr _%$%e2978729856%_)))
                        (if (gx#stx-pair? _%$%tl2978929863%_)
                            (let ((_%$%e2979029866%_
                                   (gx#syntax-e _%$%tl2978929863%_)))
                              (let ((_%$%hd2979129870%_
                                     (##car _%$%e2979029866%_))
                                    (_%$%tl2979229873%_
                                     (##cdr _%$%e2979029866%_)))
                                (if (gx#stx-pair? _%$%tl2979229873%_)
                                    (let ((_%$%e2979329876%_
                                           (gx#syntax-e _%$%tl2979229873%_)))
                                      (let ((_%$%hd2979429880%_
                                             (##car _%$%e2979329876%_))
                                            (_%$%tl2979529883%_
                                             (##cdr _%$%e2979329876%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2979429880%_)
                                            (let ((_g31042_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2979429880%_
                                                    '0)))
                                              (begin
                                                (let ((_g31043_
                                                       (if (##values? _g31042_)
                                                           (##values-length
                                                            _g31042_)
                                                           1)))
                                                  (if (not (##fx= _g31043_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31043_)))
                                                (let ((_%$%target2979629886%_
                                                       (##values-ref
                                                        _g31042_
                                                        0))
                                                      (_%$%tl2979829889%_
                                                       (##values-ref
                                                        _g31042_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2979829889%_)
                                                      (letrec ((_%$%loop2979929892%_
                                                                (lambda (_%$%hd2979729896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field2980329899%_)
                          (if (gx#stx-pair? _%$%hd2979729896%_)
                              (let ((_%$%e2980029901%_
                                     (gx#syntax-e _%$%hd2979729896%_)))
                                (let ((_%$%lp-hd2980129905%_
                                       (##car _%$%e2980029901%_))
                                      (_%$%lp-tl2980229908%_
                                       (##cdr _%$%e2980029901%_)))
                                  (let ((__tmp31044
                                         (cons _%$%lp-hd2980129905%_
                                               _%$%field2980329899%_)))
                                    (declare (not safe))
                                    (_%$%loop2979929892%_
                                     _%$%lp-tl2980229908%_
                                     __tmp31044))))
                              (let ((_%$%field2980429911%_
                                     (reverse _%$%field2980329899%_)))
                                (if (gx#stx-pair? _%$%tl2979529883%_)
                                    (let ((_%$%e2980529914%_
                                           (gx#syntax-e _%$%tl2979529883%_)))
                                      (let ((_%$%hd2980629918%_
                                             (##car _%$%e2980529914%_))
                                            (_%$%tl2980729921%_
                                             (##cdr _%$%e2980529914%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2980629918%_)
                                            (let ((_g31045_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2980629918%_
                                                    '0)))
                                              (begin
                                                (let ((_g31046_
                                                       (if (##values? _g31045_)
                                                           (##values-length
                                                            _g31045_)
                                                           1)))
                                                  (if (not (##fx= _g31046_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31046_)))
                                                (let ((_%$%target2980829924%_
                                                       (##values-ref
                                                        _g31045_
                                                        0))
                                                      (_%$%tl2981029927%_
                                                       (##values-ref
                                                        _g31045_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2981029927%_)
                                                      (letrec ((_%$%loop2981129930%_
                                                                (lambda (_%$%hd2980929934%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field-offset2981529937%_)
                          (if (gx#stx-pair? _%$%hd2980929934%_)
                              (let ((_%$%e2981229939%_
                                     (gx#syntax-e _%$%hd2980929934%_)))
                                (let ((_%$%lp-hd2981329943%_
                                       (##car _%$%e2981229939%_))
                                      (_%$%lp-tl2981429946%_
                                       (##cdr _%$%e2981229939%_)))
                                  (let ((__tmp31047
                                         (cons _%$%lp-hd2981329943%_
                                               _%$%field-offset2981529937%_)))
                                    (declare (not safe))
                                    (_%$%loop2981129930%_
                                     _%$%lp-tl2981429946%_
                                     __tmp31047))))
                              (let ((_%$%field-offset2981629949%_
                                     (reverse _%$%field-offset2981529937%_)))
                                (if (gx#stx-pair? _%$%tl2980729921%_)
                                    (let ((_%$%e2981729952%_
                                           (gx#syntax-e _%$%tl2980729921%_)))
                                      (let ((_%$%hd2981829956%_
                                             (##car _%$%e2981729952%_))
                                            (_%$%tl2981929959%_
                                             (##cdr _%$%e2981729952%_)))
                                        (if (gx#stx-pair? _%$%hd2981829956%_)
                                            (let ((_%$%e2982029962%_
                                                   (gx#syntax-e
                                                    _%$%hd2981829956%_)))
                                              (let ((_%$%hd2982129966%_
                                                     (##car _%$%e2982029962%_))
                                                    (_%$%tl2982229969%_
                                                     (##cdr _%$%e2982029962%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl2982229969%_)
                                                    (let ((_%$%e2982329972%_
                                                           (gx#syntax-e
                                                            _%$%tl2982229969%_)))
                                                      (let ((_%$%hd2982429976%_
                                                             (##car _%$%e2982329972%_))
                                                            (_%$%tl2982529979%_
                                                             (##cdr _%$%e2982329972%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl2982529979%_)
                                                            (let ((_%$%e2982629982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl2982529979%_)))
                      (let ((_%$%hd2982729986%_ (##car _%$%e2982629982%_))
                            (_%$%tl2982829989%_ (##cdr _%$%e2982629982%_)))
                        (if (gx#stx-pair? _%$%tl2982829989%_)
                            (let ((_%$%e2982929992%_
                                   (gx#syntax-e _%$%tl2982829989%_)))
                              (let ((_%$%hd2983029996%_
                                     (##car _%$%e2982929992%_))
                                    (_%$%tl2983129999%_
                                     (##cdr _%$%e2982929992%_)))
                                (if (gx#stx-pair/null? _%$%hd2983029996%_)
                                    (let ((_g31048_
                                           (gx#syntax-split-splice
                                            _%$%hd2983029996%_
                                            '0)))
                                      (begin
                                        (let ((_g31049_
                                               (if (##values? _g31048_)
                                                   (##values-length _g31048_)
                                                   1)))
                                          (if (not (##fx= _g31049_ 2))
                                              (error "Context expects 2 values"
                                                     _g31049_)))
                                        (let ((_%$%target2983230002%_
                                               (##values-ref _g31048_ 0))
                                              (_%$%tl2983430005%_
                                               (##values-ref _g31048_ 1)))
                                          (if (gx#stx-null? _%$%tl2983430005%_)
                                              (letrec ((_%$%loop2983530008%_
                                                        (lambda (_%$%hd2983330012%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%super2983930015%_)
                  (if (gx#stx-pair? _%$%hd2983330012%_)
                      (let ((_%$%e2983630017%_
                             (gx#syntax-e _%$%hd2983330012%_)))
                        (let ((_%$%lp-hd2983730021%_ (##car _%$%e2983630017%_))
                              (_%$%lp-tl2983830024%_
                               (##cdr _%$%e2983630017%_)))
                          (let ((__tmp31050
                                 (cons _%$%lp-hd2983730021%_
                                       _%$%super2983930015%_)))
                            (declare (not safe))
                            (_%$%loop2983530008%_
                             _%$%lp-tl2983830024%_
                             __tmp31050))))
                      (let ((_%$%super2984030027%_
                             (reverse _%$%super2983930015%_)))
                        (if (gx#stx-pair? _%$%tl2983129999%_)
                            (let ((_%$%e2984130030%_
                                   (gx#syntax-e _%$%tl2983129999%_)))
                              (let ((_%$%hd2984230034%_
                                     (##car _%$%e2984130030%_))
                                    (_%$%tl2984330037%_
                                     (##cdr _%$%e2984130030%_)))
                                (if (gx#stx-null? _%$%tl2984330037%_)
                                    (if (gx#stx-null? _%$%tl2981929959%_)
                                        (gx#stx-wrap-source
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defsyntax)
                                               (cons _%$%hd2982429976%_
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'make-class-type-info)
                         (cons 'id:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%hd2978829860%_ '()))
                                     (cons 'name:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'quote)
                                                       (cons _%$%hd2979129870%_
                                                             '()))
                                                 (cons 'type-identifier:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%hd2982429976%_ '()))
                     (cons 'super:
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (foldr (lambda (_%$%g3009830104%_
                                                       _%$%g3009930107%_)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g3009830104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g3009930107%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%super2984030027%_))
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
                                   (cons _%$%hd2982729986%_ '()))
                             (cons 'predicate:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%hd2984230034%_ '()))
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
                              _%$%field-offset2981629949%_
                              _%$%field2980429911%_)
                             (foldr (lambda (_%$%g3010030110%_
                                             _%$%g3010130113%_
                                             _%$%g3010230115%_)
                                      (cons (cons (gx#datum->syntax '#f '@list)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%g3010130113%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons ':: (cons _%$%g3010030110%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%$%g3010230115%_))
                                    '()
                                    _%$%field-offset2981629949%_
                                    _%$%field2980429911%_)))
                     '())))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gx#stx-source _%stx29771%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2977729849%_
                                           _%$%g2977829853%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977729849%_ _%$%g2977829853%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977729849%_ _%$%g2977829853%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop2983530008%_
                                                   _%$%target2983230002%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2977729849%_
                                                 _%$%g2977829853%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977729849%_ _%$%g2977829853%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977729849%_ _%$%g2977829853%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2977729849%_ _%$%g2977829853%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2977729849%_
                                                       _%$%g2977829853%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977729849%_
                                               _%$%g2977829853%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977729849%_
                                       _%$%g2977829853%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2981129930%_ _%$%target2980829924%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2977729849%_ _%$%g2977829853%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977729849%_
                                               _%$%g2977829853%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977729849%_
                                       _%$%g2977829853%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2979929892%_ _%$%target2979629886%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2977729849%_ _%$%g2977829853%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2977729849%_
                                               _%$%g2977829853%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2977729849%_ _%$%g2977829853%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2977729849%_ _%$%g2977829853%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2977729849%_ _%$%g2977829853%_)))))
             (__tmp31051
              (list (class-type-id _%klass29773%_)
                    (class-type-name _%klass29773%_)
                    _%fields29774%_
                    _%field-offsets29775%_
                    _%stx29771%_)))
        (declare (not safe))
        (_%$%g2977630118%_ __tmp31051))))
  (define |gerbil/core/mop~MOP-5[:0:]#defsystem-class-info|
    (lambda (_%stx30172%_)
      (let* ((_%$%g3017530210%_
              (lambda (_%$%g3017630206%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g3017630206%_)))
             (_%$%g3017430353%_
              (lambda (_%$%g3017630214%_)
                (if (gx#stx-pair? _%$%g3017630214%_)
                    (let ((_%$%e3018130217%_ (gx#syntax-e _%$%g3017630214%_)))
                      (let ((_%$%hd3018230221%_ (##car _%$%e3018130217%_))
                            (_%$%tl3018330224%_ (##cdr _%$%e3018130217%_)))
                        (if (gx#stx-pair? _%$%tl3018330224%_)
                            (let ((_%$%e3018430227%_
                                   (gx#syntax-e _%$%tl3018330224%_)))
                              (let ((_%$%hd3018530231%_
                                     (##car _%$%e3018430227%_))
                                    (_%$%tl3018630234%_
                                     (##cdr _%$%e3018430227%_)))
                                (if (gx#stx-pair? _%$%tl3018630234%_)
                                    (let ((_%$%e3018730237%_
                                           (gx#syntax-e _%$%tl3018630234%_)))
                                      (let ((_%$%hd3018830241%_
                                             (##car _%$%e3018730237%_))
                                            (_%$%tl3018930244%_
                                             (##cdr _%$%e3018730237%_)))
                                        (if (gx#stx-pair? _%$%tl3018930244%_)
                                            (let ((_%$%e3019030247%_
                                                   (gx#syntax-e
                                                    _%$%tl3018930244%_)))
                                              (let ((_%$%hd3019130251%_
                                                     (##car _%$%e3019030247%_))
                                                    (_%$%tl3019230254%_
                                                     (##cdr _%$%e3019030247%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd3019130251%_)
                                                    (let ((_g31052_
                                                           (gx#syntax-split-splice
                                                            _%$%hd3019130251%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g31053_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g31052_)
                           (##values-length _g31052_)
                           1)))
                  (if (not (##fx= _g31053_ 2))
                      (error "Context expects 2 values" _g31053_)))
                (let ((_%$%target3019330257%_ (##values-ref _g31052_ 0))
                      (_%$%tl3019530260%_ (##values-ref _g31052_ 1)))
                  (if (gx#stx-null? _%$%tl3019530260%_)
                      (letrec ((_%$%loop3019630263%_
                                (lambda (_%$%hd3019430267%_
                                         _%$%super3020030270%_)
                                  (if (gx#stx-pair? _%$%hd3019430267%_)
                                      (let ((_%$%e3019730272%_
                                             (gx#syntax-e _%$%hd3019430267%_)))
                                        (let ((_%$%lp-hd3019830276%_
                                               (##car _%$%e3019730272%_))
                                              (_%$%lp-tl3019930279%_
                                               (##cdr _%$%e3019730272%_)))
                                          (let ((__tmp31054
                                                 (cons _%$%lp-hd3019830276%_
                                                       _%$%super3020030270%_)))
                                            (declare (not safe))
                                            (_%$%loop3019630263%_
                                             _%$%lp-tl3019930279%_
                                             __tmp31054))))
                                      (let ((_%$%super3020130282%_
                                             (reverse _%$%super3020030270%_)))
                                        (if (gx#stx-pair? _%$%tl3019230254%_)
                                            (let ((_%$%e3020230285%_
                                                   (gx#syntax-e
                                                    _%$%tl3019230254%_)))
                                              (let ((_%$%hd3020330289%_
                                                     (##car _%$%e3020230285%_))
                                                    (_%$%tl3020430292%_
                                                     (##cdr _%$%e3020230285%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl3020430292%_)
                                                    (if (and (gx#identifier?
                                                              _%$%hd3018530231%_)
                                                             (gx#identifier?
                                                              _%$%hd3018830241%_)
                                                             (andmap gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (foldr (lambda (_%$%g3032430327%_
                                             _%$%g3032530330%_)
                                      (cons _%$%g3032430327%_
                                            _%$%g3032530330%_))
                                    '()
                                    _%$%super3020130282%_))
                     (gx#identifier? _%$%hd3020330289%_))
                (let* ((_%klass30333%_ (gx#eval-syntax _%$%hd3018830241%_))
                       (_%props30336%_ (class-type-properties _%klass30333%_))
                       (_%$e30341%_ (agetq 'system-type: _%props30336%_)))
                  (if _%$e30341%_
                      (let ((_%fields30348%_ (type-field-list _%$e30341%_)))
                        (|gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
                         _%stx30172%_
                         _%klass30333%_
                         _%fields30348%_))
                      (|gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
                       _%stx30172%_
                       _%klass30333%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g3017530210%_ _%$%g3017630214%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3017530210%_
                                                       _%$%g3017630214%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3017530210%_
                                               _%$%g3017630214%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop3019630263%_ _%$%target3019330257%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g3017530210%_ _%$%g3017630214%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3017530210%_
                                                       _%$%g3017630214%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3017530210%_
                                               _%$%g3017630214%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g3017530210%_ _%$%g3017630214%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g3017530210%_ _%$%g3017630214%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g3017530210%_ _%$%g3017630214%_))))))
        (declare (not safe))
        (_%$%g3017430353%_ _%stx30172%_)))))
