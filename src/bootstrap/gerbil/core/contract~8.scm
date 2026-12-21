(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ClassMeta[1]#meta-object-methods!|
    (lambda (_%meta84200%_)
      (let ((_%$e84203%_
             (let ((__obj157803 _%meta84200%_))
               (if (##structure-direct-instance-of?
                    __obj157803
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj157803 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj157803
                    'methods)))))
        (if _%$e84203%_
            _%$e84203%_
            (let ((_%tab84209%_ (make-hash-table-eq)))
              (let ((__obj157804 _%meta84200%_))
                (if (##structure-direct-instance-of?
                     __obj157804
                     'gerbil/core#meta-object::t)
                    (##unchecked-structure-set!
                     __obj157804
                     _%tab84209%_
                     '1
                     '#f
                     '#f)
                    (class-slot-set!
                     gerbil/core/mop~MOP-2#meta-object::t
                     __obj157804
                     'methods
                     _%tab84209%_)))
              _%tab84209%_)))))
  (define |gerbil/core/contract~ClassMeta[:0:]#@call-meta-object|
    (lambda (_%stx84212%_)
      (let* ((_%$%g8421584246%_
              (lambda (_%$%g8421684242%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8421684242%_)))
             (_%$%g8421484358%_
              (lambda (_%$%g8421684250%_)
                (if (gx#stx-pair? _%$%g8421684250%_)
                    (let ((_%$%e8422084253%_ (gx#syntax-e _%$%g8421684250%_)))
                      (let ((_%$%hd8422184257%_ (##car _%$%e8422084253%_))
                            (_%$%tl8422284260%_ (##cdr _%$%e8422084253%_)))
                        (if (gx#stx-pair? _%$%tl8422284260%_)
                            (let ((_%$%e8422384263%_
                                   (gx#syntax-e _%$%tl8422284260%_)))
                              (let ((_%$%hd8422484267%_
                                     (##car _%$%e8422384263%_))
                                    (_%$%tl8422584270%_
                                     (##cdr _%$%e8422384263%_)))
                                (if (gx#stx-pair? _%$%tl8422584270%_)
                                    (let ((_%$%e8422684273%_
                                           (gx#syntax-e _%$%tl8422584270%_)))
                                      (let ((_%$%hd8422784277%_
                                             (##car _%$%e8422684273%_))
                                            (_%$%tl8422884280%_
                                             (##cdr _%$%e8422684273%_)))
                                        (if (gx#stx-pair? _%$%hd8422784277%_)
                                            (let ((_%$%e8422984283%_
                                                   (gx#syntax-e
                                                    _%$%hd8422784277%_)))
                                              (let ((_%$%hd8423084287%_
                                                     (##car _%$%e8422984283%_))
                                                    (_%$%tl8423184290%_
                                                     (##cdr _%$%e8422984283%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8423184290%_)
                                                    (let ((_g159133_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8423184290%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g159134_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g159133_)
                           (##values-length _g159133_)
                           1)))
                  (if (not (##fx= _g159134_ 2))
                      (error "Context expects 2 values" _g159134_)))
                (let ((_%$%target8423284293%_ (##values-ref _g159133_ 0))
                      (_%$%tl8423484296%_ (##values-ref _g159133_ 1)))
                  (if (gx#stx-null? _%$%tl8423484296%_)
                      (letrec ((_%$%loop8423584299%_
                                (lambda (_%$%hd8423384303%_
                                         _%$%arg8423984306%_)
                                  (if (gx#stx-pair? _%$%hd8423384303%_)
                                      (let ((_%$%e8423684308%_
                                             (gx#syntax-e _%$%hd8423384303%_)))
                                        (let ((_%$%lp-hd8423784312%_
                                               (##car _%$%e8423684308%_))
                                              (_%$%lp-tl8423884315%_
                                               (##cdr _%$%e8423684308%_)))
                                          (let ((__tmp159135
                                                 (cons _%$%lp-hd8423784312%_
                                                       _%$%arg8423984306%_)))
                                            (declare (not safe))
                                            (_%$%loop8423584299%_
                                             _%$%lp-tl8423884315%_
                                             __tmp159135))))
                                      (let ((_%$%arg8424084318%_
                                             (reverse _%$%arg8423984306%_)))
                                        (if (gx#stx-null? _%$%tl8422884280%_)
                                            (if (gx#identifier?
                                                 _%$%hd8423084287%_)
                                                (let ((_%meta84347%_
                                                       (gx#syntax-local-value
                                                        _%$%hd8422484267%_
                                                        false)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (class-instance?
                                                         gerbil/core/mop~MOP-2#meta-object::t
                                                         _%meta84347%_))
                                                      '#!void
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"not a meta-object"
                                                       _%stx84212%_
                                                       _%$%hd8422484267%_
                                                       _%meta84347%_))
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'let)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'meta)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'syntax-local-value)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'syntax)
                                                    (cons _%$%hd8422484267%_
                                                          '()))
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'call-meta-object)
                                  (cons (gx#datum->syntax '#f 'meta)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%hd8423084287%_
                                                          '()))
                                              (foldr (lambda (_%$%g8434984352%_
                                                              _%$%g8435084355%_)
                                                       (cons _%$%g8434984352%_
                                                             _%$%g8435084355%_))
                                                     '()
                                                     _%$%arg8424084318%_))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g8421584246%_
                                                   _%$%g8421684250%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8421584246%_
                                               _%$%g8421684250%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8423584299%_ _%$%target8423284293%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8421584246%_ _%$%g8421684250%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8421584246%_
                                                       _%$%g8421684250%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8421584246%_
                                               _%$%g8421684250%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8421584246%_ _%$%g8421684250%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8421584246%_ _%$%g8421684250%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8421584246%_ _%$%g8421684250%_))))))
        (declare (not safe))
        (_%$%g8421484358%_ _%stx84212%_))))
  (define |gerbil/core/contract~ClassMeta[:0:]#defmethod-for-meta|
    (lambda (_%stx84363%_)
      (let* ((_%$%g8436684411%_
              (lambda (_%$%g8436784407%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8436784407%_)))
             (_%$%g8436584579%_
              (lambda (_%$%g8436784415%_)
                (if (gx#stx-pair? _%$%g8436784415%_)
                    (let ((_%$%e8437384418%_ (gx#syntax-e _%$%g8436784415%_)))
                      (let ((_%$%hd8437484422%_ (##car _%$%e8437384418%_))
                            (_%$%tl8437584425%_ (##cdr _%$%e8437384418%_)))
                        (if (gx#stx-pair? _%$%tl8437584425%_)
                            (let ((_%$%e8437684428%_
                                   (gx#syntax-e _%$%tl8437584425%_)))
                              (let ((_%$%hd8437784432%_
                                     (##car _%$%e8437684428%_))
                                    (_%$%tl8437884435%_
                                     (##cdr _%$%e8437684428%_)))
                                (if (gx#stx-pair? _%$%tl8437884435%_)
                                    (let ((_%$%e8437984438%_
                                           (gx#syntax-e _%$%tl8437884435%_)))
                                      (let ((_%$%hd8438084442%_
                                             (##car _%$%e8437984438%_))
                                            (_%$%tl8438184445%_
                                             (##cdr _%$%e8437984438%_)))
                                        (if (gx#stx-pair? _%$%hd8438084442%_)
                                            (let ((_%$%e8438284448%_
                                                   (gx#syntax-e
                                                    _%$%hd8438084442%_)))
                                              (let ((_%$%hd8438384452%_
                                                     (##car _%$%e8438284448%_))
                                                    (_%$%tl8438484455%_
                                                     (##cdr _%$%e8438284448%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8438484455%_)
                                                    (let ((_g159136_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8438484455%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g159137_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g159136_)
                           (##values-length _g159136_)
                           1)))
                  (if (not (##fx= _g159137_ 2))
                      (error "Context expects 2 values" _g159137_)))
                (let ((_%$%target8438584458%_ (##values-ref _g159136_ 0))
                      (_%$%tl8438784461%_ (##values-ref _g159136_ 1)))
                  (if (gx#stx-null? _%$%tl8438784461%_)
                      (letrec ((_%$%loop8438884464%_
                                (lambda (_%$%hd8438684468%_
                                         _%$%arg8439284471%_)
                                  (if (gx#stx-pair? _%$%hd8438684468%_)
                                      (let ((_%$%e8438984473%_
                                             (gx#syntax-e _%$%hd8438684468%_)))
                                        (let ((_%$%lp-hd8439084477%_
                                               (##car _%$%e8438984473%_))
                                              (_%$%lp-tl8439184480%_
                                               (##cdr _%$%e8438984473%_)))
                                          (let ((__tmp159138
                                                 (cons _%$%lp-hd8439084477%_
                                                       _%$%arg8439284471%_)))
                                            (declare (not safe))
                                            (_%$%loop8438884464%_
                                             _%$%lp-tl8439184480%_
                                             __tmp159138))))
                                      (let ((_%$%arg8439384483%_
                                             (reverse _%$%arg8439284471%_)))
                                        (if (gx#stx-pair? _%$%tl8438184445%_)
                                            (let ((_%$%e8439484486%_
                                                   (gx#syntax-e
                                                    _%$%tl8438184445%_)))
                                              (let ((_%$%hd8439584490%_
                                                     (##car _%$%e8439484486%_))
                                                    (_%$%tl8439684493%_
                                                     (##cdr _%$%e8439484486%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8439684493%_)
                                                    (let ((_g159139_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8439684493%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g159140_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g159139_)
                           (##values-length _g159139_)
                           1)))
                  (if (not (##fx= _g159140_ 2))
                      (error "Context expects 2 values" _g159140_)))
                (let ((_%$%target8439784496%_ (##values-ref _g159139_ 0))
                      (_%$%tl8439984499%_ (##values-ref _g159139_ 1)))
                  (if (gx#stx-null? _%$%tl8439984499%_)
                      (letrec ((_%$%loop8440084502%_
                                (lambda (_%$%hd8439884506%_
                                         _%$%rest8440484509%_)
                                  (if (gx#stx-pair? _%$%hd8439884506%_)
                                      (let ((_%$%e8440184511%_
                                             (gx#syntax-e _%$%hd8439884506%_)))
                                        (let ((_%$%lp-hd8440284515%_
                                               (##car _%$%e8440184511%_))
                                              (_%$%lp-tl8440384518%_
                                               (##cdr _%$%e8440184511%_)))
                                          (let ((__tmp159141
                                                 (cons _%$%lp-hd8440284515%_
                                                       _%$%rest8440484509%_)))
                                            (declare (not safe))
                                            (_%$%loop8440084502%_
                                             _%$%lp-tl8440384518%_
                                             __tmp159141))))
                                      (let ((_%$%rest8440584521%_
                                             (reverse _%$%rest8440484509%_)))
                                        (if (gx#identifier? _%$%hd8438384452%_)
                                            (let ((_%meta84560%_
                                                   (gx#syntax-local-value
                                                    _%$%hd8437784432%_
                                                    false)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (class-instance?
                                                     gerbil/core/mop~MOP-2#meta-object::t
                                                     _%meta84560%_))
                                                  '#!void
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"not a meta-object"
                                                   _%stx84363%_
                                                   _%$%hd8437784432%_
                                                   _%meta84560%_))
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-syntax)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (gx#datum->syntax '#f 'tab)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'meta-object-methods!)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'syntax-local-value)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'syntax)
                                (cons _%$%hd8437784432%_ '()))
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'hash-put!)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd8438384452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons (gx#datum->syntax '#f 'lambda)
                          (cons (foldr (lambda (_%$%g8456284567%_
                                                _%$%g8456384570%_)
                                         (cons _%$%g8456284567%_
                                               _%$%g8456384570%_))
                                       '()
                                       _%$%arg8439384483%_)
                                (cons _%$%hd8439584490%_
                                      (foldr (lambda (_%$%g8456484573%_
                                                      _%$%g8456584576%_)
                                               (cons _%$%g8456484573%_
                                                     _%$%g8456584576%_))
                                             '()
                                             _%$%rest8440584521%_))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8436684411%_
                                               _%$%g8436784415%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8440084502%_ _%$%target8439784496%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8436684411%_ _%$%g8436784415%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8436684411%_
                                                       _%$%g8436784415%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8436684411%_
                                               _%$%g8436784415%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8438884464%_ _%$%target8438584458%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8436684411%_ _%$%g8436784415%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8436684411%_
                                                       _%$%g8436784415%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8436684411%_
                                               _%$%g8436784415%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8436684411%_ _%$%g8436784415%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8436684411%_ _%$%g8436784415%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8436684411%_ _%$%g8436784415%_))))))
        (declare (not safe))
        (_%$%g8436584579%_ _%stx84363%_)))))
