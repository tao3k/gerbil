(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(define |gerbil/core/sugar~Quasiquote[:0:]#quasiquote|
  (lambda (_%stx20666%_)
    (let* ((_%$%g2066920683%_
            (lambda (_%$%g2067020679%_)
              (gx#raise-syntax-error
               '#f
               '"Bad syntax; invalid match target"
               _%$%g2067020679%_)))
           (_%$%g2066820725%_
            (lambda (_%$%g2067020687%_)
              (if (gx#stx-pair? _%$%g2067020687%_)
                  (let ((_%$%e2067220690%_ (gx#syntax-e _%$%g2067020687%_)))
                    (let ((_%$%hd2067320694%_ (##car _%$%e2067220690%_))
                          (_%$%tl2067420697%_ (##cdr _%$%e2067220690%_)))
                      (if (gx#stx-pair? _%$%tl2067420697%_)
                          (let ((_%$%e2067520700%_
                                 (gx#syntax-e _%$%tl2067420697%_)))
                            (let ((_%$%hd2067620704%_
                                   (##car _%$%e2067520700%_))
                                  (_%$%tl2067720707%_
                                   (##cdr _%$%e2067520700%_)))
                              (if (gx#stx-null? _%$%tl2067720707%_)
                                  (let ()
                                    (declare (not safe))
                                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                                     _%$%hd2067620704%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2066920683%_ _%$%g2067020687%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g2066920683%_ _%$%g2067020687%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g2066920683%_ _%$%g2067020687%_))))))
      (declare (not safe))
      (_%$%g2066820725%_ _%stx20666%_))))
