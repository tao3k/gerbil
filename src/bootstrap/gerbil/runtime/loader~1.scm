(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#__load-linked-module|
    (lambda (_%$stx227378%_)
      (let* ((_%$%g227382227396%_
              (lambda (_%$%g227383227392%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g227383227392%_)))
             (_%$%g227381227438%_
              (lambda (_%$%g227383227400%_)
                (if (gx#stx-pair? _%$%g227383227400%_)
                    (let ((_%$%e227385227403%_
                           (gx#syntax-e _%$%g227383227400%_)))
                      (let ((_%$%hd227386227407%_ (##car _%$%e227385227403%_))
                            (_%$%tl227387227410%_ (##cdr _%$%e227385227403%_)))
                        (if (gx#stx-pair? _%$%tl227387227410%_)
                            (let ((_%$%e227388227413%_
                                   (gx#syntax-e _%$%tl227387227410%_)))
                              (let ((_%$%hd227389227417%_
                                     (##car _%$%e227388227413%_))
                                    (_%$%tl227390227420%_
                                     (##cdr _%$%e227388227413%_)))
                                (if (gx#stx-null? _%$%tl227390227420%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g227382227396%_
                                       _%$%g227383227400%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g227382227396%_ _%$%g227383227400%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g227382227396%_ _%$%g227383227400%_))))))
        (declare (not safe))
        (_%$%g227381227438%_ _%$stx227378%_))))
  (define |[:0:]#@set-load-path!|
    (let ((__tmp228730 (gx#datum->syntax '#f 'set-load-path!))
          (__tmp228729 (gx#datum->syntax '#f '__set-load-path!))
          (__tmp228728
           (cons (cons (gx#datum->syntax '#f 'paths)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (cons (gx#datum->syntax '#f 'List)
                                         (cons (gx#datum->syntax '#f ':string)
                                               '()))
                                   '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228730
       __tmp228729
       __tmp228728)))
  (define |[:0:]#@load-module|
    (let ((__tmp228733 (gx#datum->syntax '#f 'load-module))
          (__tmp228732 (gx#datum->syntax '#f '__load-module))
          (__tmp228731
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228733
       __tmp228732
       __tmp228731)))
  (define |[:0:]#@load-module-from-file|
    (let ((__tmp228736 (gx#datum->syntax '#f 'load-module-from-file))
          (__tmp228735 (gx#datum->syntax '#f '__load-module-from-file))
          (__tmp228734
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228736
       __tmp228735
       __tmp228734)))
  (define |[:0:]#@reload-module-from-file|
    (let ((__tmp228739 (gx#datum->syntax '#f 'reload-module-from-file))
          (__tmp228738 (gx#datum->syntax '#f '__reload-module-from-file))
          (__tmp228737
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228739
       __tmp228738
       __tmp228737)))
  (define |[:0:]#@reload-module!|
    (let ((__tmp228742 (gx#datum->syntax '#f 'reload-module!))
          (__tmp228741 (gx#datum->syntax '#f '__reload-module!))
          (__tmp228740
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228742
       __tmp228741
       __tmp228740)))
  (define |[:0:]#@module-load-order|
    (let ((__tmp228745 (gx#datum->syntax '#f 'module-load-order))
          (__tmp228744 (gx#datum->syntax '#f '__module-load-order))
          (__tmp228743
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp228745
       __tmp228744
       __tmp228743))))
