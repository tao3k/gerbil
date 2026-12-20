(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ClassMeta[1]#meta-object-methods!|
    (lambda (_%meta83971%_)
      (let ((_%$e83974%_
             (let ((__obj157574 _%meta83971%_))
               (if (##structure-direct-instance-of?
                    __obj157574
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj157574 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj157574
                    'methods)))))
        (if _%$e83974%_
            _%$e83974%_
            (let ((_%tab83980%_ (make-hash-table-eq)))
              (let ((__obj157575 _%meta83971%_))
                (if (##structure-direct-instance-of?
                     __obj157575
                     'gerbil/core#meta-object::t)
                    (##unchecked-structure-set!
                     __obj157575
                     _%tab83980%_
                     '1
                     '#f
                     '#f)
                    (class-slot-set!
                     gerbil/core/mop~MOP-2#meta-object::t
                     __obj157575
                     'methods
                     _%tab83980%_)))
              _%tab83980%_)))))
  (define |gerbil/core/contract~ClassMeta[:0:]#@call-meta-object|
    (lambda (_%stx83983%_)
      (let* ((_%$%g8398684017%_
              (lambda (_%$%g8398784013%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8398784013%_)))
             (_%$%g8398584129%_
              (lambda (_%$%g8398784021%_)
                (if (gx#stx-pair? _%$%g8398784021%_)
                    (let ((_%$%e8399184024%_ (gx#syntax-e _%$%g8398784021%_)))
                      (let ((_%$%hd8399284028%_ (##car _%$%e8399184024%_))
                            (_%$%tl8399384031%_ (##cdr _%$%e8399184024%_)))
                        (if (gx#stx-pair? _%$%tl8399384031%_)
                            (let ((_%$%e8399484034%_
                                   (gx#syntax-e _%$%tl8399384031%_)))
                              (let ((_%$%hd8399584038%_
                                     (##car _%$%e8399484034%_))
                                    (_%$%tl8399684041%_
                                     (##cdr _%$%e8399484034%_)))
                                (if (gx#stx-pair? _%$%tl8399684041%_)
                                    (let ((_%$%e8399784044%_
                                           (gx#syntax-e _%$%tl8399684041%_)))
                                      (let ((_%$%hd8399884048%_
                                             (##car _%$%e8399784044%_))
                                            (_%$%tl8399984051%_
                                             (##cdr _%$%e8399784044%_)))
                                        (if (gx#stx-pair? _%$%hd8399884048%_)
                                            (let ((_%$%e8400084054%_
                                                   (gx#syntax-e
                                                    _%$%hd8399884048%_)))
                                              (let ((_%$%hd8400184058%_
                                                     (##car _%$%e8400084054%_))
                                                    (_%$%tl8400284061%_
                                                     (##cdr _%$%e8400084054%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8400284061%_)
                                                    (let ((_g158904_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8400284061%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g158905_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g158904_)
                           (##values-length _g158904_)
                           1)))
                  (if (not (##fx= _g158905_ 2))
                      (error "Context expects 2 values" _g158905_)))
                (let ((_%$%target8400384064%_ (##values-ref _g158904_ 0))
                      (_%$%tl8400584067%_ (##values-ref _g158904_ 1)))
                  (if (gx#stx-null? _%$%tl8400584067%_)
                      (letrec ((_%$%loop8400684070%_
                                (lambda (_%$%hd8400484074%_
                                         _%$%arg8401084077%_)
                                  (if (gx#stx-pair? _%$%hd8400484074%_)
                                      (let ((_%$%e8400784079%_
                                             (gx#syntax-e _%$%hd8400484074%_)))
                                        (let ((_%$%lp-hd8400884083%_
                                               (##car _%$%e8400784079%_))
                                              (_%$%lp-tl8400984086%_
                                               (##cdr _%$%e8400784079%_)))
                                          (let ((__tmp158906
                                                 (cons _%$%lp-hd8400884083%_
                                                       _%$%arg8401084077%_)))
                                            (declare (not safe))
                                            (_%$%loop8400684070%_
                                             _%$%lp-tl8400984086%_
                                             __tmp158906))))
                                      (let ((_%$%arg8401184089%_
                                             (reverse _%$%arg8401084077%_)))
                                        (if (gx#stx-null? _%$%tl8399984051%_)
                                            (if (gx#identifier?
                                                 _%$%hd8400184058%_)
                                                (let ((_%meta84118%_
                                                       (gx#syntax-local-value
                                                        _%$%hd8399584038%_
                                                        false)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (class-instance?
                                                         gerbil/core/mop~MOP-2#meta-object::t
                                                         _%meta84118%_))
                                                      '#!void
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"not a meta-object"
                                                       _%stx83983%_
                                                       _%$%hd8399584038%_
                                                       _%meta84118%_))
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
                                                    (cons _%$%hd8399584038%_
                                                          '()))
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'call-meta-object)
                                  (cons (gx#datum->syntax '#f 'meta)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%hd8400184058%_
                                                          '()))
                                              (foldr (lambda (_%$%g8412084123%_
                                                              _%$%g8412184126%_)
                                                       (cons _%$%g8412084123%_
                                                             _%$%g8412184126%_))
                                                     '()
                                                     _%$%arg8401184089%_))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g8398684017%_
                                                   _%$%g8398784021%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8398684017%_
                                               _%$%g8398784021%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8400684070%_ _%$%target8400384064%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8398684017%_ _%$%g8398784021%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8398684017%_
                                                       _%$%g8398784021%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8398684017%_
                                               _%$%g8398784021%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8398684017%_ _%$%g8398784021%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8398684017%_ _%$%g8398784021%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8398684017%_ _%$%g8398784021%_))))))
        (declare (not safe))
        (_%$%g8398584129%_ _%stx83983%_))))
  (define |gerbil/core/contract~ClassMeta[:0:]#defmethod-for-meta|
    (lambda (_%stx84134%_)
      (let* ((_%$%g8413784182%_
              (lambda (_%$%g8413884178%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8413884178%_)))
             (_%$%g8413684350%_
              (lambda (_%$%g8413884186%_)
                (if (gx#stx-pair? _%$%g8413884186%_)
                    (let ((_%$%e8414484189%_ (gx#syntax-e _%$%g8413884186%_)))
                      (let ((_%$%hd8414584193%_ (##car _%$%e8414484189%_))
                            (_%$%tl8414684196%_ (##cdr _%$%e8414484189%_)))
                        (if (gx#stx-pair? _%$%tl8414684196%_)
                            (let ((_%$%e8414784199%_
                                   (gx#syntax-e _%$%tl8414684196%_)))
                              (let ((_%$%hd8414884203%_
                                     (##car _%$%e8414784199%_))
                                    (_%$%tl8414984206%_
                                     (##cdr _%$%e8414784199%_)))
                                (if (gx#stx-pair? _%$%tl8414984206%_)
                                    (let ((_%$%e8415084209%_
                                           (gx#syntax-e _%$%tl8414984206%_)))
                                      (let ((_%$%hd8415184213%_
                                             (##car _%$%e8415084209%_))
                                            (_%$%tl8415284216%_
                                             (##cdr _%$%e8415084209%_)))
                                        (if (gx#stx-pair? _%$%hd8415184213%_)
                                            (let ((_%$%e8415384219%_
                                                   (gx#syntax-e
                                                    _%$%hd8415184213%_)))
                                              (let ((_%$%hd8415484223%_
                                                     (##car _%$%e8415384219%_))
                                                    (_%$%tl8415584226%_
                                                     (##cdr _%$%e8415384219%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8415584226%_)
                                                    (let ((_g158907_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8415584226%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g158908_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g158907_)
                           (##values-length _g158907_)
                           1)))
                  (if (not (##fx= _g158908_ 2))
                      (error "Context expects 2 values" _g158908_)))
                (let ((_%$%target8415684229%_ (##values-ref _g158907_ 0))
                      (_%$%tl8415884232%_ (##values-ref _g158907_ 1)))
                  (if (gx#stx-null? _%$%tl8415884232%_)
                      (letrec ((_%$%loop8415984235%_
                                (lambda (_%$%hd8415784239%_
                                         _%$%arg8416384242%_)
                                  (if (gx#stx-pair? _%$%hd8415784239%_)
                                      (let ((_%$%e8416084244%_
                                             (gx#syntax-e _%$%hd8415784239%_)))
                                        (let ((_%$%lp-hd8416184248%_
                                               (##car _%$%e8416084244%_))
                                              (_%$%lp-tl8416284251%_
                                               (##cdr _%$%e8416084244%_)))
                                          (let ((__tmp158909
                                                 (cons _%$%lp-hd8416184248%_
                                                       _%$%arg8416384242%_)))
                                            (declare (not safe))
                                            (_%$%loop8415984235%_
                                             _%$%lp-tl8416284251%_
                                             __tmp158909))))
                                      (let ((_%$%arg8416484254%_
                                             (reverse _%$%arg8416384242%_)))
                                        (if (gx#stx-pair? _%$%tl8415284216%_)
                                            (let ((_%$%e8416584257%_
                                                   (gx#syntax-e
                                                    _%$%tl8415284216%_)))
                                              (let ((_%$%hd8416684261%_
                                                     (##car _%$%e8416584257%_))
                                                    (_%$%tl8416784264%_
                                                     (##cdr _%$%e8416584257%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8416784264%_)
                                                    (let ((_g158910_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8416784264%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g158911_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g158910_)
                           (##values-length _g158910_)
                           1)))
                  (if (not (##fx= _g158911_ 2))
                      (error "Context expects 2 values" _g158911_)))
                (let ((_%$%target8416884267%_ (##values-ref _g158910_ 0))
                      (_%$%tl8417084270%_ (##values-ref _g158910_ 1)))
                  (if (gx#stx-null? _%$%tl8417084270%_)
                      (letrec ((_%$%loop8417184273%_
                                (lambda (_%$%hd8416984277%_
                                         _%$%rest8417584280%_)
                                  (if (gx#stx-pair? _%$%hd8416984277%_)
                                      (let ((_%$%e8417284282%_
                                             (gx#syntax-e _%$%hd8416984277%_)))
                                        (let ((_%$%lp-hd8417384286%_
                                               (##car _%$%e8417284282%_))
                                              (_%$%lp-tl8417484289%_
                                               (##cdr _%$%e8417284282%_)))
                                          (let ((__tmp158912
                                                 (cons _%$%lp-hd8417384286%_
                                                       _%$%rest8417584280%_)))
                                            (declare (not safe))
                                            (_%$%loop8417184273%_
                                             _%$%lp-tl8417484289%_
                                             __tmp158912))))
                                      (let ((_%$%rest8417684292%_
                                             (reverse _%$%rest8417584280%_)))
                                        (if (gx#identifier? _%$%hd8415484223%_)
                                            (let ((_%meta84331%_
                                                   (gx#syntax-local-value
                                                    _%$%hd8414884203%_
                                                    false)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (class-instance?
                                                     gerbil/core/mop~MOP-2#meta-object::t
                                                     _%meta84331%_))
                                                  '#!void
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"not a meta-object"
                                                   _%stx84134%_
                                                   _%$%hd8414884203%_
                                                   _%meta84331%_))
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
                                (cons _%$%hd8414884203%_ '()))
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'hash-put!)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd8415484223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons (gx#datum->syntax '#f 'lambda)
                          (cons (foldr (lambda (_%$%g8433384338%_
                                                _%$%g8433484341%_)
                                         (cons _%$%g8433384338%_
                                               _%$%g8433484341%_))
                                       '()
                                       _%$%arg8416484254%_)
                                (cons _%$%hd8416684261%_
                                      (foldr (lambda (_%$%g8433584344%_
                                                      _%$%g8433684347%_)
                                               (cons _%$%g8433584344%_
                                                     _%$%g8433684347%_))
                                             '()
                                             _%$%rest8417684292%_))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8413784182%_
                                               _%$%g8413884186%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8417184273%_ _%$%target8416884267%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8413784182%_ _%$%g8413884186%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8413784182%_
                                                       _%$%g8413884186%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8413784182%_
                                               _%$%g8413884186%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8415984235%_ _%$%target8415684229%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8413784182%_ _%$%g8413884186%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8413784182%_
                                                       _%$%g8413884186%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8413784182%_
                                               _%$%g8413884186%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8413784182%_ _%$%g8413884186%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8413784182%_ _%$%g8413884186%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8413784182%_ _%$%g8413884186%_))))))
        (declare (not safe))
        (_%$%g8413684350%_ _%stx84134%_)))))
