(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(define |gerbil/core/sugar~Quasiquote[:0:]#quasiquote|
  (lambda (_%stx20669%_)
    (let* ((_%$%g2067220686%_
            (lambda (_%$%g2067320682%_)
              (gx#raise-syntax-error
               '#f
               '"Bad syntax; invalid match target"
               _%$%g2067320682%_)))
           (_%$%g2067120728%_
            (lambda (_%$%g2067320690%_)
              (if (gx#stx-pair? _%$%g2067320690%_)
                  (let ((_%$%e2067520693%_ (gx#syntax-e _%$%g2067320690%_)))
                    (let ((_%$%hd2067620697%_ (##car _%$%e2067520693%_))
                          (_%$%tl2067720700%_ (##cdr _%$%e2067520693%_)))
                      (if (gx#stx-pair? _%$%tl2067720700%_)
                          (let ((_%$%e2067820703%_
                                 (gx#syntax-e _%$%tl2067720700%_)))
                            (let ((_%$%hd2067920707%_
                                   (##car _%$%e2067820703%_))
                                  (_%$%tl2068020710%_
                                   (##cdr _%$%e2067820703%_)))
                              (if (gx#stx-null? _%$%tl2068020710%_)
                                  (let ()
                                    (declare (not safe))
                                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                                     _%$%hd2067920707%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2067220686%_ _%$%g2067320690%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g2067220686%_ _%$%g2067320690%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g2067220686%_ _%$%g2067320690%_))))))
      (declare (not safe))
      (_%$%g2067120728%_ _%stx20669%_))))
