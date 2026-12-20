(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g200333_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |[:0:]#defpred|
      (lambda (_%stx199852%_)
        (let* ((_%$%g199855199893%_
                (lambda (_%$%g199856199889%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g199856199889%_)))
               (_%$%g199854200060%_
                (lambda (_%$%g199856199897%_)
                  (if (gx#stx-pair? _%$%g199856199897%_)
                      (let ((_%$%e199861199900%_
                             (gx#syntax-e _%$%g199856199897%_)))
                        (let ((_%$%hd199862199904%_
                               (##car _%$%e199861199900%_))
                              (_%$%tl199863199907%_
                               (##cdr _%$%e199861199900%_)))
                          (if (gx#stx-pair? _%$%tl199863199907%_)
                              (let ((_%$%e199864199910%_
                                     (gx#syntax-e _%$%tl199863199907%_)))
                                (let ((_%$%hd199865199914%_
                                       (##car _%$%e199864199910%_))
                                      (_%$%tl199866199917%_
                                       (##cdr _%$%e199864199910%_)))
                                  (if (gx#stx-pair? _%$%hd199865199914%_)
                                      (let ((_%$%e199867199920%_
                                             (gx#syntax-e
                                              _%$%hd199865199914%_)))
                                        (let ((_%$%hd199868199924%_
                                               (##car _%$%e199867199920%_))
                                              (_%$%tl199869199927%_
                                               (##cdr _%$%e199867199920%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl199869199927%_)
                                              (let ((_%$%e199870199930%_
                                                     (gx#syntax-e
                                                      _%$%tl199869199927%_)))
                                                (let ((_%$%hd199871199934%_
                                                       (##car _%$%e199870199930%_))
                                                      (_%$%tl199872199937%_
                                                       (##cdr _%$%e199870199930%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl199872199937%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl199866199917%_)
                                                          (let ((_%$%e199873199940%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl199866199917%_)))
                    (let ((_%$%hd199874199944%_ (##car _%$%e199873199940%_))
                          (_%$%tl199875199947%_ (##cdr _%$%e199873199940%_)))
                      (if (gx#identifier? _%$%hd199874199944%_)
                          (if (gx#free-identifier=?
                               |[1]#_g200333_|
                               _%$%hd199874199944%_)
                              (if (gx#stx-pair? _%$%tl199875199947%_)
                                  (let ((_%$%e199876199950%_
                                         (gx#syntax-e _%$%tl199875199947%_)))
                                    (let ((_%$%hd199877199954%_
                                           (##car _%$%e199876199950%_))
                                          (_%$%tl199878199957%_
                                           (##cdr _%$%e199876199950%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%tl199878199957%_)
                                          (let ((_g200334_
                                                 (gx#syntax-split-splice
                                                  _%$%tl199878199957%_
                                                  '0)))
                                            (begin
                                              (let ((_g200335_
                                                     (if (##values? _g200334_)
                                                         (##values-length
                                                          _g200334_)
                                                         1)))
                                                (if (not (##fx= _g200335_ 2))
                                                    (error "Context expects 2 values"
                                                           _g200335_)))
                                              (let ((_%$%target199879199960%_
                                                     (##values-ref
                                                      _g200334_
                                                      0))
                                                    (_%$%tl199881199963%_
                                                     (##values-ref
                                                      _g200334_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl199881199963%_)
                                                    (letrec ((_%$%loop199882199966%_
                                                              (lambda (_%$%hd199880199970%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body199886199973%_)
                        (if (gx#stx-pair? _%$%hd199880199970%_)
                            (let ((_%$%e199883199975%_
                                   (gx#syntax-e _%$%hd199880199970%_)))
                              (let ((_%$%lp-hd199884199979%_
                                     (##car _%$%e199883199975%_))
                                    (_%$%lp-tl199885199982%_
                                     (##cdr _%$%e199883199975%_)))
                                (let ((__tmp200336
                                       (cons _%$%lp-hd199884199979%_
                                             _%$%body199886199973%_)))
                                  (declare (not safe))
                                  (_%$%loop199882199966%_
                                   _%$%lp-tl199885199982%_
                                   __tmp200336))))
                            (let* ((_%$%body199887199985%_
                                    (reverse _%$%body199886199973%_))
                                   (_%$%g200021200029%_
                                    (lambda (_%$%g200022200025%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g200022200025%_)))
                                   (_%$%g200020200056%_
                                    (lambda (_%$%g200022200033%_)
                                      (cons (gx#datum->syntax '#f 'def)
                                            (cons _%$%hd199868199924%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'begin-annotation)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@predicate)
                                  (cons _%$%g200022200033%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'lambda)
                                        (cons (cons _%$%hd199871199934%_ '())
                                              (let ((__tmp200337
                                                     (lambda (_%$%g200047200050%_
                                                              _%$%g200048200053%_)
                                                       (cons _%$%g200047200050%_
                                                             _%$%g200048200053%_))))
                                                (declare (not safe))
                                                (foldr__0
                                                 __tmp200337
                                                 '()
                                                 _%$%body199887199985%_))))
                                  '())))
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (__tmp200338
                                    (let ()
                                      (declare (not safe))
                                      (|gerbil/core/contract~TypeReference[1]#resolve-type->type-descriptor|
                                       _%stx199852%_
                                       _%$%hd199877199954%_))))
                              (declare (not safe))
                              (_%$%g200020200056%_ __tmp200338))))))
              (let ()
                (declare (not safe))
                (_%$%loop199882199966%_ _%$%target199879199960%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g199855199893%_
                                                       _%$%g199856199897%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g199855199893%_
                                             _%$%g199856199897%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g199855199893%_ _%$%g199856199897%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g199855199893%_ _%$%g199856199897%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g199855199893%_ _%$%g199856199897%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g199855199893%_ _%$%g199856199897%_)))
              (let ()
                (declare (not safe))
                (_%$%g199855199893%_ _%$%g199856199897%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g199855199893%_
                                                 _%$%g199856199897%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g199855199893%_
                                         _%$%g199856199897%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g199855199893%_ _%$%g199856199897%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g199855199893%_ _%$%g199856199897%_))))))
          (declare (not safe))
          (_%$%g199854200060%_ _%stx199852%_))))
    (define |[:0:]#subtype-property-vector|
      (lambda (_%$stx200065%_)
        (let* ((_%$%g200069200089%_
                (lambda (_%$%g200070200085%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g200070200085%_)))
               (_%$%g200068200158%_
                (lambda (_%$%g200070200093%_)
                  (if (gx#stx-pair? _%$%g200070200093%_)
                      (let ((_%$%e200072200096%_
                             (gx#syntax-e _%$%g200070200093%_)))
                        (let ((_%$%hd200073200100%_
                               (##car _%$%e200072200096%_))
                              (_%$%tl200074200103%_
                               (##cdr _%$%e200072200096%_)))
                          (if (gx#stx-pair/null? _%$%tl200074200103%_)
                              (let ((_g200339_
                                     (gx#syntax-split-splice
                                      _%$%tl200074200103%_
                                      '0)))
                                (begin
                                  (let ((_g200340_
                                         (if (##values? _g200339_)
                                             (##values-length _g200339_)
                                             1)))
                                    (if (not (##fx= _g200340_ 2))
                                        (error "Context expects 2 values"
                                               _g200340_)))
                                  (let ((_%$%target200075200106%_
                                         (##values-ref _g200339_ 0))
                                        (_%$%tl200077200109%_
                                         (##values-ref _g200339_ 1)))
                                    (if (gx#stx-null? _%$%tl200077200109%_)
                                        (letrec ((_%$%loop200078200112%_
                                                  (lambda (_%$%hd200076200116%_
                                                           _%$%t200082200119%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd200076200116%_)
                                                        (let ((_%$%e200079200121%_
                                                               (gx#syntax-e
                                                                _%$%hd200076200116%_)))
                                                          (let ((_%$%lp-hd200080200125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e200079200121%_))
                        (_%$%lp-tl200081200128%_ (##cdr _%$%e200079200121%_)))
                    (let ((__tmp200341
                           (cons _%$%lp-hd200080200125%_ _%$%t200082200119%_)))
                      (declare (not safe))
                      (_%$%loop200078200112%_
                       _%$%lp-tl200081200128%_
                       __tmp200341))))
                (let ((_%$%t200083200131%_ (reverse _%$%t200082200119%_)))
                  (cons (gx#datum->syntax '#f 'let)
                        (cons (cons (gx#datum->syntax '#f 'vec)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-vector)
                                                (cons '32 (cons '#f '())))
                                          '()))
                              (let ((__tmp200343
                                     (lambda (_%$%g200149200152%_
                                              _%$%g200150200155%_)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'vector-set!)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'vec)
                                                         (cons _%$%g200149200152%_
                                                               (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%$%g200150200155%_)))
                                    (__tmp200342
                                     (cons (gx#datum->syntax '#f 'vec) '())))
                                (declare (not safe))
                                (foldr__0
                                 __tmp200343
                                 __tmp200342
                                 _%$%t200083200131%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop200078200112%_
                                             _%$%target200075200106%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g200069200089%_
                                           _%$%g200070200093%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g200069200089%_ _%$%g200070200093%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g200069200089%_ _%$%g200070200093%_))))))
          (declare (not safe))
          (_%$%g200068200158%_ _%$stx200065%_))))))
