(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/more-sugar[1]#_g51775_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51789_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51791_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51794_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51796_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51830_|
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51831_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51832_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/more-sugar[1]#setq-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setq-macro::t|
       'setq-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setq-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setq-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setq-macro|
      (lambda _%$args45921%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setq-macro::t|
               _%$args45921%_)))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setf-macro::t|
       'setf-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setf-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setf-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setf-macro|
      (lambda _%$args45917%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setf-macro::t|
               _%$args45917%_)))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
      (lambda (_%stx45914%_)
        (if (gx#identifier? _%stx45914%_)
            (let ((__tmp51692 (gx#syntax-local-value _%stx45914%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setf-macro::t|
               __tmp51692))
            '#f)))
    (define |gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
      (lambda (_%stx45911%_)
        (if (gx#identifier? _%stx45911%_)
            (let ((__tmp51693 (gx#syntax-local-value _%stx45911%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setq-macro::t|
               __tmp51693))
            '#f)))
    (define |gerbil/core/more-sugar[1]#expand-set!|
      (lambda (_%stx45538%_)
        (let* ((_%__stx5108551087%_ _%stx45538%_)
               (_%$%g4554445607%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5108551087%_))))
          (let ((_%__kont5108851089%_
                 (lambda (_%$%g4554645888%_ _%$%g4554745890%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4554745890%_)
                    _%stx45538%_)))
                (_%__kont5109051091%_
                 (lambda (_%$%g4556045777%_
                          _%$%g4556145779%_
                          _%$%g4556245780%_)
                   (let* ((_%$%g4580245810%_
                           (lambda (_%$%g4580345806%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g4580345806%_)))
                          (_%$%g4580145837%_
                           (lambda (_%$%g4580345814%_)
                             (cons _%$%g4580345814%_
                                   (foldr (lambda (_%$%g4582845831%_
                                                   _%$%g4582945834%_)
                                            (cons _%$%g4582845831%_
                                                  _%$%g4582945834%_))
                                          (cons _%$%g4556045777%_ '())
                                          _%$%g4556145779%_))))
                          (__tmp51694
                           (gx#stx-identifier
                            _%$%g4556245780%_
                            _%$%g4556245780%_
                            '"-set!")))
                     (declare (not safe))
                     (_%$%g4580145837%_ __tmp51694))))
                (_%__kont5109451095%_
                 (lambda (_%$%g4558445689%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4558445689%_)
                    _%stx45538%_)))
                (_%__kont5109651097%_
                 (lambda (_%$%g4559145644%_ _%$%g4559245646%_)
                   (cons (gx#datum->syntax '#f '%#set!)
                         (cons _%$%g4559245646%_
                               (cons _%$%g4559145644%_ '()))))))
            (let* ((_%__match5118251183%_
                    (lambda (_%$%e4559345614%_
                             _%$%hd4559445618%_
                             _%$%tl4559545621%_
                             _%$%e4559645624%_
                             _%$%hd4559745628%_
                             _%$%tl4559845631%_
                             _%$%e4559945634%_
                             _%$%hd4560045638%_
                             _%$%tl4560145641%_)
                      (let ((_%$%g4559145644%_ _%$%hd4560045638%_)
                            (_%$%g4559245646%_ _%$%hd4559745628%_))
                        (if (gx#identifier? _%$%g4559245646%_)
                            (_%__kont5109651097%_
                             _%$%g4559145644%_
                             _%$%g4559245646%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g4554445607%_))))))
                   (_%__match5117451175%_
                    (lambda (_%$%e4559345614%_
                             _%$%hd4559445618%_
                             _%$%tl4559545621%_
                             _%$%e4559645624%_
                             _%$%hd4559745628%_
                             _%$%tl4559845631%_)
                      (if (gx#stx-pair? _%$%tl4559845631%_)
                          (let ((_%$%e4559945634%_
                                 (gx#syntax-e _%$%tl4559845631%_)))
                            (let ((_%$%tl4560145641%_
                                   (##cdr _%$%e4559945634%_))
                                  (_%$%hd4560045638%_
                                   (##car _%$%e4559945634%_)))
                              (if (gx#stx-null? _%$%tl4560145641%_)
                                  (_%__match5118251183%_
                                   _%$%e4559345614%_
                                   _%$%hd4559445618%_
                                   _%$%tl4559545621%_
                                   _%$%e4559645624%_
                                   _%$%hd4559745628%_
                                   _%$%tl4559845631%_
                                   _%$%e4559945634%_
                                   _%$%hd4560045638%_
                                   _%$%tl4560145641%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4554445607%_)))))
                          (let () (declare (not safe)) (_%$%g4554445607%_)))))
                   (_%__match5116251163%_
                    (lambda (_%$%e4558545669%_
                             _%$%hd4558645673%_
                             _%$%tl4558745676%_
                             _%$%e4558845679%_
                             _%$%hd4558945683%_
                             _%$%tl4559045686%_)
                      (let ((_%$%g4558445689%_ _%$%hd4558945683%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
                             _%$%g4558445689%_)
                            (_%__kont5109451095%_ _%$%g4558445689%_)
                            (_%__match5117451175%_
                             _%$%e4558545669%_
                             _%$%hd4558645673%_
                             _%$%tl4558745676%_
                             _%$%e4558845679%_
                             _%$%hd4558945683%_
                             _%$%tl4559045686%_)))))
                   (_%__match5115051151%_
                    (lambda (_%$%e4556345709%_
                             _%$%hd4556445713%_
                             _%$%tl4556545716%_
                             _%$%e4556645719%_
                             _%$%hd4556745723%_
                             _%$%tl4556845726%_
                             _%$%e4556945729%_
                             _%$%hd4557045733%_
                             _%$%tl4557145736%_
                             _%__splice5109251093%_
                             _%$%target4557245739%_
                             _%$%tl4557445742%_)
                      (letrec ((_%$%loop4557545745%_
                                (lambda (_%$%hd4557345749%_
                                         _%$%arg4557945752%_)
                                  (if (gx#stx-pair? _%$%hd4557345749%_)
                                      (let ((_%$%e4557645754%_
                                             (gx#syntax-e _%$%hd4557345749%_)))
                                        (let ((_%$%lp-tl4557845761%_
                                               (##cdr _%$%e4557645754%_))
                                              (_%$%lp-hd4557745758%_
                                               (##car _%$%e4557645754%_)))
                                          (let ((__tmp51695
                                                 (cons _%$%lp-hd4557745758%_
                                                       _%$%arg4557945752%_)))
                                            (declare (not safe))
                                            (_%$%loop4557545745%_
                                             _%$%lp-tl4557845761%_
                                             __tmp51695))))
                                      (let ((_%$%arg4558045764%_
                                             (reverse _%$%arg4557945752%_)))
                                        (if (gx#stx-pair? _%$%tl4556845726%_)
                                            (let ((_%$%e4558145767%_
                                                   (gx#syntax-e
                                                    _%$%tl4556845726%_)))
                                              (let ((_%$%tl4558345774%_
                                                     (##cdr _%$%e4558145767%_))
                                                    (_%$%hd4558245771%_
                                                     (##car _%$%e4558145767%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4558345774%_)
                                                    (let ((_%$%g4556045777%_
                                                           _%$%hd4558245771%_)
                                                          (_%$%g4556145779%_
                                                           _%$%arg4558045764%_)
                                                          (_%$%g4556245780%_
                                                           _%$%hd4557045733%_))
                                                      (if (gx#identifier?
                                                           _%$%g4556245780%_)
                                                          (_%__kont5109051091%_
                                                           _%$%g4556045777%_
                                                           _%$%g4556145779%_
                                                           _%$%g4556245780%_)
                                                          (_%__match5116251163%_
                                                           _%$%e4556345709%_
                                                           _%$%hd4556445713%_
                                                           _%$%tl4556545716%_
                                                           _%$%e4556645719%_
                                                           _%$%hd4556745723%_
                                                           _%$%tl4556845726%_)))
                                                    (_%__match5116251163%_
                                                     _%$%e4556345709%_
                                                     _%$%hd4556445713%_
                                                     _%$%tl4556545716%_
                                                     _%$%e4556645719%_
                                                     _%$%hd4556745723%_
                                                     _%$%tl4556845726%_))))
                                            (_%__match5116251163%_
                                             _%$%e4556345709%_
                                             _%$%hd4556445713%_
                                             _%$%tl4556545716%_
                                             _%$%e4556645719%_
                                             _%$%hd4556745723%_
                                             _%$%tl4556845726%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4557545745%_ _%$%target4557245739%_ '())))))
                   (_%__match5114251143%_
                    (lambda (_%$%e4556345709%_
                             _%$%hd4556445713%_
                             _%$%tl4556545716%_
                             _%$%e4556645719%_
                             _%$%hd4556745723%_
                             _%$%tl4556845726%_
                             _%$%e4556945729%_
                             _%$%hd4557045733%_
                             _%$%tl4557145736%_)
                      (if (gx#stx-pair/null? _%$%tl4557145736%_)
                          (let ((_%__splice5109251093%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4557145736%_
                                  '0)))
                            (let ((_%$%tl4557445742%_
                                   (##vector-ref _%__splice5109251093%_ '1))
                                  (_%$%target4557245739%_
                                   (##vector-ref _%__splice5109251093%_ '0)))
                              (if (gx#stx-null? _%$%tl4557445742%_)
                                  (_%__match5115051151%_
                                   _%$%e4556345709%_
                                   _%$%hd4556445713%_
                                   _%$%tl4556545716%_
                                   _%$%e4556645719%_
                                   _%$%hd4556745723%_
                                   _%$%tl4556845726%_
                                   _%$%e4556945729%_
                                   _%$%hd4557045733%_
                                   _%$%tl4557145736%_
                                   _%__splice5109251093%_
                                   _%$%target4557245739%_
                                   _%$%tl4557445742%_)
                                  (_%__match5116251163%_
                                   _%$%e4556345709%_
                                   _%$%hd4556445713%_
                                   _%$%tl4556545716%_
                                   _%$%e4556645719%_
                                   _%$%hd4556745723%_
                                   _%$%tl4556845726%_))))
                          (_%__match5116251163%_
                           _%$%e4556345709%_
                           _%$%hd4556445713%_
                           _%$%tl4556545716%_
                           _%$%e4556645719%_
                           _%$%hd4556745723%_
                           _%$%tl4556845726%_))))
                   (_%__match5112451125%_
                    (lambda (_%$%e4554845848%_
                             _%$%hd4554945852%_
                             _%$%tl4555045855%_
                             _%$%e4555145858%_
                             _%$%hd4555245862%_
                             _%$%tl4555345865%_
                             _%$%e4555445868%_
                             _%$%hd4555545872%_
                             _%$%tl4555645875%_
                             _%$%e4555745878%_
                             _%$%hd4555845882%_
                             _%$%tl4555945885%_)
                      (let ((_%$%g4554645888%_ _%$%hd4555845882%_)
                            (_%$%g4554745890%_ _%$%hd4555545872%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
                             _%$%g4554745890%_)
                            (_%__kont5108851089%_
                             _%$%g4554645888%_
                             _%$%g4554745890%_)
                            (_%__match5114251143%_
                             _%$%e4554845848%_
                             _%$%hd4554945852%_
                             _%$%tl4555045855%_
                             _%$%e4555145858%_
                             _%$%hd4555245862%_
                             _%$%tl4555345865%_
                             _%$%e4555445868%_
                             _%$%hd4555545872%_
                             _%$%tl4555645875%_))))))
              (if (gx#stx-pair? _%__stx5108551087%_)
                  (let ((_%$%e4554845848%_ (gx#syntax-e _%__stx5108551087%_)))
                    (let ((_%$%tl4555045855%_ (##cdr _%$%e4554845848%_))
                          (_%$%hd4554945852%_ (##car _%$%e4554845848%_)))
                      (if (gx#stx-pair? _%$%tl4555045855%_)
                          (let ((_%$%e4555145858%_
                                 (gx#syntax-e _%$%tl4555045855%_)))
                            (let ((_%$%tl4555345865%_
                                   (##cdr _%$%e4555145858%_))
                                  (_%$%hd4555245862%_
                                   (##car _%$%e4555145858%_)))
                              (if (gx#stx-pair? _%$%hd4555245862%_)
                                  (let ((_%$%e4555445868%_
                                         (gx#syntax-e _%$%hd4555245862%_)))
                                    (let ((_%$%tl4555645875%_
                                           (##cdr _%$%e4555445868%_))
                                          (_%$%hd4555545872%_
                                           (##car _%$%e4555445868%_)))
                                      (if (gx#stx-pair? _%$%tl4555345865%_)
                                          (let ((_%$%e4555745878%_
                                                 (gx#syntax-e
                                                  _%$%tl4555345865%_)))
                                            (let ((_%$%tl4555945885%_
                                                   (##cdr _%$%e4555745878%_))
                                                  (_%$%hd4555845882%_
                                                   (##car _%$%e4555745878%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4555945885%_)
                                                  (_%__match5112451125%_
                                                   _%$%e4554845848%_
                                                   _%$%hd4554945852%_
                                                   _%$%tl4555045855%_
                                                   _%$%e4555145858%_
                                                   _%$%hd4555245862%_
                                                   _%$%tl4555345865%_
                                                   _%$%e4555445868%_
                                                   _%$%hd4555545872%_
                                                   _%$%tl4555645875%_
                                                   _%$%e4555745878%_
                                                   _%$%hd4555845882%_
                                                   _%$%tl4555945885%_)
                                                  (_%__match5114251143%_
                                                   _%$%e4554845848%_
                                                   _%$%hd4554945852%_
                                                   _%$%tl4555045855%_
                                                   _%$%e4555145858%_
                                                   _%$%hd4555245862%_
                                                   _%$%tl4555345865%_
                                                   _%$%e4555445868%_
                                                   _%$%hd4555545872%_
                                                   _%$%tl4555645875%_))))
                                          (_%__match5114251143%_
                                           _%$%e4554845848%_
                                           _%$%hd4554945852%_
                                           _%$%tl4555045855%_
                                           _%$%e4555145858%_
                                           _%$%hd4555245862%_
                                           _%$%tl4555345865%_
                                           _%$%e4555445868%_
                                           _%$%hd4555545872%_
                                           _%$%tl4555645875%_))))
                                  (_%__match5116251163%_
                                   _%$%e4554845848%_
                                   _%$%hd4554945852%_
                                   _%$%tl4555045855%_
                                   _%$%e4555145858%_
                                   _%$%hd4555245862%_
                                   _%$%tl4555345865%_))))
                          (let () (declare (not safe)) (_%$%g4554445607%_)))))
                  (let () (declare (not safe)) (_%$%g4554445607%_))))))))
    (define |gerbil/core/more-sugar[1]#stx-re-source|
      (lambda (_%stx45534%_ _%src45536%_)
        (if (gx#identifier? _%stx45534%_)
            _%stx45534%_
            (gx#stx-wrap-source
             (gx#syntax-e _%stx45534%_)
             (gx#stx-source _%src45536%_)))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__%|
      (lambda (_%subs45491%_ _%stx45493%_ _%id=?45494%_)
        (let _%recur45496%_ ((_%stx45499%_ _%stx45493%_))
          (if (gx#identifier? _%stx45499%_)
              (let ((_%$e45504%_
                     (assoc _%stx45499%_ _%subs45491%_ _%id=?45494%_)))
                (if _%$e45504%_ (##cdr _%$e45504%_) _%stx45499%_))
              (if (gx#stx-pair? _%stx45499%_)
                  (|gerbil/core/more-sugar[1]#stx-re-source|
                   (cons (let ((__tmp51696 (gx#stx-car _%stx45499%_)))
                           (declare (not safe))
                           (_%recur45496%_ __tmp51696))
                         (let ((__tmp51697 (gx#stx-cdr _%stx45499%_)))
                           (declare (not safe))
                           (_%recur45496%_ __tmp51697)))
                   _%stx45499%_)
                  (if (gx#stx-vector? _%stx45499%_)
                      (|gerbil/core/more-sugar[1]#stx-re-source|
                       (vector-map _%recur45496%_ (gx#syntax-e _%stx45499%_))
                       _%stx45499%_)
                      (if (gx#stx-box? _%stx45499%_)
                          (|gerbil/core/more-sugar[1]#stx-re-source|
                           (box (let ((__tmp51698
                                       (unbox (gx#syntax-e _%stx45499%_))))
                                  (declare (not safe))
                                  (_%recur45496%_ __tmp51698)))
                           _%stx45499%_)
                          _%stx45499%_)))))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__0|
      (lambda (_%subs45522%_ _%stx45524%_)
        (let ((_%id=?45526%_ gx#bound-identifier=?))
          (|gerbil/core/more-sugar[1]#stx-substitute__%|
           _%subs45522%_
           _%stx45524%_
           _%id=?45526%_))))
    (define |gerbil/core/more-sugar[1]#stx-substitute|
      (lambda (_g51699_ _g51700_ #!optional (_g51701_ '#!missing-argument))
        (cond ((##eq? _g51701_ '#!missing-argument)
               (|gerbil/core/more-sugar[1]#stx-substitute__0|
                _g51699_
                _g51700_))
              (else
               (|gerbil/core/more-sugar[1]#stx-substitute__%|
                _g51699_
                _g51700_
                _g51701_)))))
    (define |gerbil/core/more-sugar[:0:]#set!|
      (lambda (_%stx45928%_)
        (|gerbil/core/more-sugar[1]#expand-set!| _%stx45928%_)))
    (define |gerbil/core/more-sugar[:0:]#values-set!|
      (lambda (_%stx45931%_)
        (let* ((_%$%g4593445958%_
                (lambda (_%$%g4593545954%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4593545954%_)))
               (_%$%g4593346132%_
                (lambda (_%$%g4593545962%_)
                  (if (gx#stx-pair? _%$%g4593545962%_)
                      (let ((_%$%e4593845965%_
                             (gx#syntax-e _%$%g4593545962%_)))
                        (let ((_%$%hd4593945969%_ (##car _%$%e4593845965%_))
                              (_%$%tl4594045972%_ (##cdr _%$%e4593845965%_)))
                          (if (gx#stx-pair/null? _%$%tl4594045972%_)
                              (if (fx>= (gx#stx-length _%$%tl4594045972%_) '1)
                                  (let ((_g51702_
                                         (gx#syntax-split-splice
                                          _%$%tl4594045972%_
                                          '1)))
                                    (begin
                                      (let ((_g51703_
                                             (if (##values? _g51702_)
                                                 (##values-length _g51702_)
                                                 1)))
                                        (if (not (##fx= _g51703_ 2))
                                            (error "Context expects 2 values"
                                                   _g51703_)))
                                      (let ((_%$%target4594145975%_
                                             (##values-ref _g51702_ 0))
                                            (_%$%tl4594345978%_
                                             (##values-ref _g51702_ 1)))
                                        (if (gx#stx-pair? _%$%tl4594345978%_)
                                            (let ((_%$%e4595045981%_
                                                   (gx#syntax-e
                                                    _%$%tl4594345978%_)))
                                              (let ((_%$%hd4595145985%_
                                                     (##car _%$%e4595045981%_))
                                                    (_%$%tl4595245988%_
                                                     (##cdr _%$%e4595045981%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4595245988%_)
                                                    (letrec ((_%$%loop4594445991%_
                                                              (lambda (_%$%hd4594245995%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tgt4594845998%_)
                        (if (gx#stx-pair? _%$%hd4594245995%_)
                            (let ((_%$%e4594546000%_
                                   (gx#syntax-e _%$%hd4594245995%_)))
                              (let ((_%$%lp-hd4594646004%_
                                     (##car _%$%e4594546000%_))
                                    (_%$%lp-tl4594746007%_
                                     (##cdr _%$%e4594546000%_)))
                                (let ((__tmp51704
                                       (cons _%$%lp-hd4594646004%_
                                             _%$%tgt4594845998%_)))
                                  (declare (not safe))
                                  (_%$%loop4594445991%_
                                   _%$%lp-tl4594746007%_
                                   __tmp51704))))
                            (let* ((_%$%tgt4594946010%_
                                    (reverse _%$%tgt4594845998%_))
                                   (_%$%g4603346050%_
                                    (lambda (_%$%g4603446046%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g4603446046%_)))
                                   (_%$%g4603246120%_
                                    (lambda (_%$%g4603446054%_)
                                      (if (gx#stx-pair/null? _%$%g4603446054%_)
                                          (let ((_g51705_
                                                 (gx#syntax-split-splice
                                                  _%$%g4603446054%_
                                                  '0)))
                                            (begin
                                              (let ((_g51706_
                                                     (if (##values? _g51705_)
                                                         (##values-length
                                                          _g51705_)
                                                         1)))
                                                (if (not (##fx= _g51706_ 2))
                                                    (error "Context expects 2 values"
                                                           _g51706_)))
                                              (let ((_%$%target4603646057%_
                                                     (##values-ref _g51705_ 0))
                                                    (_%$%tl4603846060%_
                                                     (##values-ref
                                                      _g51705_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl4603846060%_)
                                                    (letrec ((_%$%loop4603946063%_
                                                              (lambda (_%$%hd4603746067%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%$e4604346070%_)
                        (if (gx#stx-pair? _%$%hd4603746067%_)
                            (let ((_%$%e4604046072%_
                                   (gx#syntax-e _%$%hd4603746067%_)))
                              (let ((_%$%lp-hd4604146076%_
                                     (##car _%$%e4604046072%_))
                                    (_%$%lp-tl4604246079%_
                                     (##cdr _%$%e4604046072%_)))
                                (let ((__tmp51707
                                       (cons _%$%lp-hd4604146076%_
                                             _%$%$e4604346070%_)))
                                  (declare (not safe))
                                  (_%$%loop4603946063%_
                                   _%$%lp-tl4604246079%_
                                   __tmp51707))))
                            (let ((_%$%$e4604446082%_
                                   (reverse _%$%$e4604346070%_)))
                              (cons (gx#datum->syntax '#f 'let-values)
                                    (cons (cons (cons (foldr (lambda (_%$%g4610046106%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4610146109%_)
                       (cons _%$%g4610046106%_ _%$%g4610146109%_))
                     '()
                     _%$%$e4604446082%_)
              (cons _%$%hd4595145985%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%$e4604446082%_
                                             _%$%tgt4594946010%_)
                                            (foldr (lambda (_%$%g4610246112%_
                                                            _%$%g4610346115%_
                                                            _%$%g4610446117%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'set!)
                         (cons _%$%g4610346115%_ (cons _%$%g4610246112%_ '())))
                   _%$%g4610446117%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%$e4604446082%_
                                                   _%$%tgt4594946010%_)))))))))
              (let ()
                (declare (not safe))
                (_%$%loop4603946063%_ _%$%target4603646057%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4603346050%_
                                                       _%$%g4603446054%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4603346050%_
                                             _%$%g4603446054%_)))))
                                   (__tmp51708
                                    (gx#gentemps
                                     (foldr (lambda (_%$%g4612346126%_
                                                     _%$%g4612446129%_)
                                              (cons _%$%g4612346126%_
                                                    _%$%g4612446129%_))
                                            '()
                                            _%$%tgt4594946010%_))))
                              (declare (not safe))
                              (_%$%g4603246120%_ __tmp51708))))))
              (let ()
                (declare (not safe))
                (_%$%loop4594445991%_ _%$%target4594145975%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4593445958%_
                                                       _%$%g4593545962%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4593445958%_
                                               _%$%g4593545962%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4593445958%_ _%$%g4593545962%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g4593445958%_ _%$%g4593545962%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4593445958%_ _%$%g4593545962%_))))))
          (declare (not safe))
          (_%$%g4593346132%_ _%stx45931%_))))
    (define |gerbil/core/more-sugar[:0:]#parameterize|
      (lambda (_%$stx46138%_)
        (let* ((_%__stx5118551187%_ _%$stx46138%_)
               (_%$%g4614446232%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5118551187%_))))
          (let ((_%__kont5118851189%_
                 (lambda (_%$%g4614646572%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g4658846591%_
                                               _%$%g4658946594%_)
                                        (cons _%$%g4658846591%_
                                              _%$%g4658946594%_))
                                      '()
                                      _%$%g4614646572%_)))))
                (_%__kont5119251193%_
                 (lambda (_%$%g4616246482%_
                          _%$%g4616346484%_
                          _%$%g4616446485%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (foldr (lambda (_%$%g4650846511%_
                                                           _%$%g4650946514%_)
                                                    (cons _%$%g4650846511%_
                                                          _%$%g4650946514%_))
                                                  '()
                                                  _%$%g4616246482%_)))
                               (cons _%$%g4616446485%_
                                     (cons _%$%g4616346484%_ '()))))))
                (_%__kont5119651197%_
                 (lambda (_%$%g4618946345%_
                          _%$%g4619046347%_
                          _%$%g4619146348%_
                          _%$%g4619246349%_
                          _%$%g4619346350%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (cons (cons _%$%g4619346350%_
                                                       (cons (foldr (lambda (_%$%g4638046385%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g4638146388%_)
                              (cons _%$%g4638046385%_ _%$%g4638146388%_))
                            '()
                            _%$%g4619046347%_)
                     (foldr (lambda (_%$%g4638246391%_ _%$%g4638346394%_)
                              (cons _%$%g4638246391%_ _%$%g4638346394%_))
                            '()
                            _%$%g4618946345%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons _%$%g4619246349%_
                                     (cons _%$%g4619146348%_ '())))))))
            (let* ((_%__match5130651307%_
                    (lambda (_%$%e4619446239%_
                             _%$%hd4619546243%_
                             _%$%tl4619646246%_
                             _%$%e4619746249%_
                             _%$%hd4619846253%_
                             _%$%tl4619946256%_
                             _%$%e4620046259%_
                             _%$%hd4620146263%_
                             _%$%tl4620246266%_
                             _%$%e4620346269%_
                             _%$%hd4620446273%_
                             _%$%tl4620546276%_
                             _%$%e4620646279%_
                             _%$%hd4620746283%_
                             _%$%tl4620846286%_
                             _%__splice5119851199%_
                             _%$%target4620946289%_
                             _%$%tl4621146292%_)
                      (letrec ((_%$%loop4621246295%_
                                (lambda (_%$%hd4621046299%_
                                         _%$%rest4621646302%_)
                                  (if (gx#stx-pair? _%$%hd4621046299%_)
                                      (let ((_%$%e4621346304%_
                                             (gx#syntax-e _%$%hd4621046299%_)))
                                        (let ((_%$%lp-tl4621546311%_
                                               (##cdr _%$%e4621346304%_))
                                              (_%$%lp-hd4621446308%_
                                               (##car _%$%e4621346304%_)))
                                          (let ((__tmp51709
                                                 (cons _%$%lp-hd4621446308%_
                                                       _%$%rest4621646302%_)))
                                            (declare (not safe))
                                            (_%$%loop4621246295%_
                                             _%$%lp-tl4621546311%_
                                             __tmp51709))))
                                      (let ((_%$%rest4621746314%_
                                             (reverse _%$%rest4621646302%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl4619946256%_)
                                            (let ((_%__splice5120051201%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl4619946256%_
                                                    '0)))
                                              (let ((_%$%tl4622046320%_
                                                     (##vector-ref
                                                      _%__splice5120051201%_
                                                      '1))
                                                    (_%$%target4621846317%_
                                                     (##vector-ref
                                                      _%__splice5120051201%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl4622046320%_)
                                                    (letrec ((_%$%loop4622146323%_
                                                              (lambda (_%$%hd4621946327%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body4622546330%_)
                        (if (gx#stx-pair? _%$%hd4621946327%_)
                            (let ((_%$%e4622246332%_
                                   (gx#syntax-e _%$%hd4621946327%_)))
                              (let ((_%$%lp-tl4622446339%_
                                     (##cdr _%$%e4622246332%_))
                                    (_%$%lp-hd4622346336%_
                                     (##car _%$%e4622246332%_)))
                                (let ((__tmp51710
                                       (cons _%$%lp-hd4622346336%_
                                             _%$%body4622546330%_)))
                                  (declare (not safe))
                                  (_%$%loop4622146323%_
                                   _%$%lp-tl4622446339%_
                                   __tmp51710))))
                            (let ((_%$%body4622646342%_
                                   (reverse _%$%body4622546330%_)))
                              (_%__kont5119651197%_
                               _%$%body4622646342%_
                               _%$%rest4621746314%_
                               _%$%hd4620746283%_
                               _%$%hd4620446273%_
                               _%$%hd4619546243%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop4622146323%_ _%$%target4621846317%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4614446232%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4614446232%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4621246295%_ _%$%target4620946289%_ '())))))
                   (_%__match5129851299%_
                    (lambda (_%$%e4619446239%_
                             _%$%hd4619546243%_
                             _%$%tl4619646246%_
                             _%$%e4619746249%_
                             _%$%hd4619846253%_
                             _%$%tl4619946256%_
                             _%$%e4620046259%_
                             _%$%hd4620146263%_
                             _%$%tl4620246266%_
                             _%$%e4620346269%_
                             _%$%hd4620446273%_
                             _%$%tl4620546276%_
                             _%$%e4620646279%_
                             _%$%hd4620746283%_
                             _%$%tl4620846286%_)
                      (if (gx#stx-pair/null? _%$%tl4620246266%_)
                          (let ((_%__splice5119851199%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4620246266%_
                                  '0)))
                            (let ((_%$%tl4621146292%_
                                   (##vector-ref _%__splice5119851199%_ '1))
                                  (_%$%target4620946289%_
                                   (##vector-ref _%__splice5119851199%_ '0)))
                              (if (gx#stx-null? _%$%tl4621146292%_)
                                  (_%__match5130651307%_
                                   _%$%e4619446239%_
                                   _%$%hd4619546243%_
                                   _%$%tl4619646246%_
                                   _%$%e4619746249%_
                                   _%$%hd4619846253%_
                                   _%$%tl4619946256%_
                                   _%$%e4620046259%_
                                   _%$%hd4620146263%_
                                   _%$%tl4620246266%_
                                   _%$%e4620346269%_
                                   _%$%hd4620446273%_
                                   _%$%tl4620546276%_
                                   _%$%e4620646279%_
                                   _%$%hd4620746283%_
                                   _%$%tl4620846286%_
                                   _%__splice5119851199%_
                                   _%$%target4620946289%_
                                   _%$%tl4621146292%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4614446232%_)))))
                          (let () (declare (not safe)) (_%$%g4614446232%_)))))
                   (_%__match5126651267%_
                    (lambda (_%$%e4616546404%_
                             _%$%hd4616646408%_
                             _%$%tl4616746411%_
                             _%$%e4616846414%_
                             _%$%hd4616946418%_
                             _%$%tl4617046421%_
                             _%$%e4617146424%_
                             _%$%hd4617246428%_
                             _%$%tl4617346431%_
                             _%$%e4617446434%_
                             _%$%hd4617546438%_
                             _%$%tl4617646441%_
                             _%$%e4617746444%_
                             _%$%hd4617846448%_
                             _%$%tl4617946451%_
                             _%__splice5119451195%_
                             _%$%target4618046454%_
                             _%$%tl4618246457%_)
                      (letrec ((_%$%loop4618346460%_
                                (lambda (_%$%hd4618146464%_
                                         _%$%body4618746467%_)
                                  (if (gx#stx-pair? _%$%hd4618146464%_)
                                      (let ((_%$%e4618446469%_
                                             (gx#syntax-e _%$%hd4618146464%_)))
                                        (let ((_%$%lp-tl4618646476%_
                                               (##cdr _%$%e4618446469%_))
                                              (_%$%lp-hd4618546473%_
                                               (##car _%$%e4618446469%_)))
                                          (let ((__tmp51711
                                                 (cons _%$%lp-hd4618546473%_
                                                       _%$%body4618746467%_)))
                                            (declare (not safe))
                                            (_%$%loop4618346460%_
                                             _%$%lp-tl4618646476%_
                                             __tmp51711))))
                                      (let ((_%$%body4618846479%_
                                             (reverse _%$%body4618746467%_)))
                                        (_%__kont5119251193%_
                                         _%$%body4618846479%_
                                         _%$%hd4617846448%_
                                         _%$%hd4617546438%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4618346460%_ _%$%target4618046454%_ '())))))
                   (_%__match5123651237%_
                    (lambda (_%$%e4616546404%_
                             _%$%hd4616646408%_
                             _%$%tl4616746411%_
                             _%$%e4616846414%_
                             _%$%hd4616946418%_
                             _%$%tl4617046421%_)
                      (if (gx#stx-pair? _%$%hd4616946418%_)
                          (let ((_%$%e4617146424%_
                                 (gx#syntax-e _%$%hd4616946418%_)))
                            (let ((_%$%tl4617346431%_
                                   (##cdr _%$%e4617146424%_))
                                  (_%$%hd4617246428%_
                                   (##car _%$%e4617146424%_)))
                              (if (gx#stx-pair? _%$%hd4617246428%_)
                                  (let ((_%$%e4617446434%_
                                         (gx#syntax-e _%$%hd4617246428%_)))
                                    (let ((_%$%tl4617646441%_
                                           (##cdr _%$%e4617446434%_))
                                          (_%$%hd4617546438%_
                                           (##car _%$%e4617446434%_)))
                                      (if (gx#stx-pair? _%$%tl4617646441%_)
                                          (let ((_%$%e4617746444%_
                                                 (gx#syntax-e
                                                  _%$%tl4617646441%_)))
                                            (let ((_%$%tl4617946451%_
                                                   (##cdr _%$%e4617746444%_))
                                                  (_%$%hd4617846448%_
                                                   (##car _%$%e4617746444%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4617946451%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl4617346431%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl4617046421%_)
                                                          (let ((_%__splice5119451195%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl4617046421%_
                          '0)))
                    (let ((_%$%tl4618246457%_
                           (##vector-ref _%__splice5119451195%_ '1))
                          (_%$%target4618046454%_
                           (##vector-ref _%__splice5119451195%_ '0)))
                      (if (gx#stx-null? _%$%tl4618246457%_)
                          (_%__match5126651267%_
                           _%$%e4616546404%_
                           _%$%hd4616646408%_
                           _%$%tl4616746411%_
                           _%$%e4616846414%_
                           _%$%hd4616946418%_
                           _%$%tl4617046421%_
                           _%$%e4617146424%_
                           _%$%hd4617246428%_
                           _%$%tl4617346431%_
                           _%$%e4617446434%_
                           _%$%hd4617546438%_
                           _%$%tl4617646441%_
                           _%$%e4617746444%_
                           _%$%hd4617846448%_
                           _%$%tl4617946451%_
                           _%__splice5119451195%_
                           _%$%target4618046454%_
                           _%$%tl4618246457%_)
                          (_%__match5129851299%_
                           _%$%e4616546404%_
                           _%$%hd4616646408%_
                           _%$%tl4616746411%_
                           _%$%e4616846414%_
                           _%$%hd4616946418%_
                           _%$%tl4617046421%_
                           _%$%e4617146424%_
                           _%$%hd4617246428%_
                           _%$%tl4617346431%_
                           _%$%e4617446434%_
                           _%$%hd4617546438%_
                           _%$%tl4617646441%_
                           _%$%e4617746444%_
                           _%$%hd4617846448%_
                           _%$%tl4617946451%_))))
                  (_%__match5129851299%_
                   _%$%e4616546404%_
                   _%$%hd4616646408%_
                   _%$%tl4616746411%_
                   _%$%e4616846414%_
                   _%$%hd4616946418%_
                   _%$%tl4617046421%_
                   _%$%e4617146424%_
                   _%$%hd4617246428%_
                   _%$%tl4617346431%_
                   _%$%e4617446434%_
                   _%$%hd4617546438%_
                   _%$%tl4617646441%_
                   _%$%e4617746444%_
                   _%$%hd4617846448%_
                   _%$%tl4617946451%_))
              (_%__match5129851299%_
               _%$%e4616546404%_
               _%$%hd4616646408%_
               _%$%tl4616746411%_
               _%$%e4616846414%_
               _%$%hd4616946418%_
               _%$%tl4617046421%_
               _%$%e4617146424%_
               _%$%hd4617246428%_
               _%$%tl4617346431%_
               _%$%e4617446434%_
               _%$%hd4617546438%_
               _%$%tl4617646441%_
               _%$%e4617746444%_
               _%$%hd4617846448%_
               _%$%tl4617946451%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4614446232%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4614446232%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4614446232%_)))))
                          (let () (declare (not safe)) (_%$%g4614446232%_)))))
                   (_%__match5122451225%_
                    (lambda (_%$%e4614746524%_
                             _%$%hd4614846528%_
                             _%$%tl4614946531%_
                             _%$%e4615046534%_
                             _%$%hd4615146538%_
                             _%$%tl4615246541%_
                             _%__splice5119051191%_
                             _%$%target4615346544%_
                             _%$%tl4615546547%_)
                      (letrec ((_%$%loop4615646550%_
                                (lambda (_%$%hd4615446554%_
                                         _%$%body4616046557%_)
                                  (if (gx#stx-pair? _%$%hd4615446554%_)
                                      (let ((_%$%e4615746559%_
                                             (gx#syntax-e _%$%hd4615446554%_)))
                                        (let ((_%$%lp-tl4615946566%_
                                               (##cdr _%$%e4615746559%_))
                                              (_%$%lp-hd4615846563%_
                                               (##car _%$%e4615746559%_)))
                                          (let ((__tmp51712
                                                 (cons _%$%lp-hd4615846563%_
                                                       _%$%body4616046557%_)))
                                            (declare (not safe))
                                            (_%$%loop4615646550%_
                                             _%$%lp-tl4615946566%_
                                             __tmp51712))))
                                      (let ((_%$%body4616146569%_
                                             (reverse _%$%body4616046557%_)))
                                        (_%__kont5118851189%_
                                         _%$%body4616146569%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4615646550%_
                           _%$%target4615346544%_
                           '()))))))
              (if (gx#stx-pair? _%__stx5118551187%_)
                  (let ((_%$%e4614746524%_ (gx#syntax-e _%__stx5118551187%_)))
                    (let ((_%$%tl4614946531%_ (##cdr _%$%e4614746524%_))
                          (_%$%hd4614846528%_ (##car _%$%e4614746524%_)))
                      (if (gx#stx-pair? _%$%tl4614946531%_)
                          (let ((_%$%e4615046534%_
                                 (gx#syntax-e _%$%tl4614946531%_)))
                            (let ((_%$%tl4615246541%_
                                   (##cdr _%$%e4615046534%_))
                                  (_%$%hd4615146538%_
                                   (##car _%$%e4615046534%_)))
                              (if (gx#stx-null? _%$%hd4615146538%_)
                                  (if (gx#stx-pair/null? _%$%tl4615246541%_)
                                      (let ((_%__splice5119051191%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl4615246541%_
                                              '0)))
                                        (let ((_%$%tl4615546547%_
                                               (##vector-ref
                                                _%__splice5119051191%_
                                                '1))
                                              (_%$%target4615346544%_
                                               (##vector-ref
                                                _%__splice5119051191%_
                                                '0)))
                                          (if (gx#stx-null? _%$%tl4615546547%_)
                                              (_%__match5122451225%_
                                               _%$%e4614746524%_
                                               _%$%hd4614846528%_
                                               _%$%tl4614946531%_
                                               _%$%e4615046534%_
                                               _%$%hd4615146538%_
                                               _%$%tl4615246541%_
                                               _%__splice5119051191%_
                                               _%$%target4615346544%_
                                               _%$%tl4615546547%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4614446232%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4614446232%_)))
                                  (_%__match5123651237%_
                                   _%$%e4614746524%_
                                   _%$%hd4614846528%_
                                   _%$%tl4614946531%_
                                   _%$%e4615046534%_
                                   _%$%hd4615146538%_
                                   _%$%tl4615246541%_))))
                          (let () (declare (not safe)) (_%$%g4614446232%_)))))
                  (let () (declare (not safe)) (_%$%g4614446232%_))))))))
    (define |gerbil/core/more-sugar[:0:]#let/cc|
      (lambda (_%$stx46605%_)
        (let* ((_%$%g4660946633%_
                (lambda (_%$%g4661046629%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4661046629%_)))
               (_%$%g4660846716%_
                (lambda (_%$%g4661046637%_)
                  (if (gx#stx-pair? _%$%g4661046637%_)
                      (let ((_%$%e4661346640%_
                             (gx#syntax-e _%$%g4661046637%_)))
                        (let ((_%$%hd4661446644%_ (##car _%$%e4661346640%_))
                              (_%$%tl4661546647%_ (##cdr _%$%e4661346640%_)))
                          (if (gx#stx-pair? _%$%tl4661546647%_)
                              (let ((_%$%e4661646650%_
                                     (gx#syntax-e _%$%tl4661546647%_)))
                                (let ((_%$%hd4661746654%_
                                       (##car _%$%e4661646650%_))
                                      (_%$%tl4661846657%_
                                       (##cdr _%$%e4661646650%_)))
                                  (if (gx#stx-pair/null? _%$%tl4661846657%_)
                                      (let ((_g51713_
                                             (gx#syntax-split-splice
                                              _%$%tl4661846657%_
                                              '0)))
                                        (begin
                                          (let ((_g51714_
                                                 (if (##values? _g51713_)
                                                     (##values-length _g51713_)
                                                     1)))
                                            (if (not (##fx= _g51714_ 2))
                                                (error "Context expects 2 values"
                                                       _g51714_)))
                                          (let ((_%$%target4661946660%_
                                                 (##values-ref _g51713_ 0))
                                                (_%$%tl4662146663%_
                                                 (##values-ref _g51713_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4662146663%_)
                                                (letrec ((_%$%loop4662246666%_
                                                          (lambda (_%$%hd4662046670%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4662646673%_)
                    (if (gx#stx-pair? _%$%hd4662046670%_)
                        (let ((_%$%e4662346675%_
                               (gx#syntax-e _%$%hd4662046670%_)))
                          (let ((_%$%lp-hd4662446679%_
                                 (##car _%$%e4662346675%_))
                                (_%$%lp-tl4662546682%_
                                 (##cdr _%$%e4662346675%_)))
                            (let ((__tmp51715
                                   (cons _%$%lp-hd4662446679%_
                                         _%$%body4662646673%_)))
                              (declare (not safe))
                              (_%$%loop4662246666%_
                               _%$%lp-tl4662546682%_
                               __tmp51715))))
                        (let ((_%$%body4662746685%_
                               (reverse _%$%body4662646673%_)))
                          (if (gx#identifier? _%$%hd4661746654%_)
                              (cons (gx#datum->syntax '#f 'call/cc)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons _%$%hd4661746654%_
                                                            '())
                                                      (foldr (lambda (_%$%g4670746710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4670846713%_)
                       (cons _%$%g4670746710%_ _%$%g4670846713%_))
                     '()
                     _%$%body4662746685%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (let ()
                                (declare (not safe))
                                (_%$%g4660946633%_ _%$%g4661046637%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4662246666%_
                                                     _%$%target4661946660%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4660946633%_
                                                   _%$%g4661046637%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4660946633%_
                                         _%$%g4661046637%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4660946633%_ _%$%g4661046637%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4660946633%_ _%$%g4661046637%_))))))
          (declare (not safe))
          (_%$%g4660846716%_ _%$stx46605%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect|
      (lambda (_%$stx46721%_)
        (let* ((_%$%g4672546753%_
                (lambda (_%$%g4672646749%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4672646749%_)))
               (_%$%g4672446850%_
                (lambda (_%$%g4672646757%_)
                  (if (gx#stx-pair? _%$%g4672646757%_)
                      (let ((_%$%e4673046760%_
                             (gx#syntax-e _%$%g4672646757%_)))
                        (let ((_%$%hd4673146764%_ (##car _%$%e4673046760%_))
                              (_%$%tl4673246767%_ (##cdr _%$%e4673046760%_)))
                          (if (gx#stx-pair? _%$%tl4673246767%_)
                              (let ((_%$%e4673346770%_
                                     (gx#syntax-e _%$%tl4673246767%_)))
                                (let ((_%$%hd4673446774%_
                                       (##car _%$%e4673346770%_))
                                      (_%$%tl4673546777%_
                                       (##cdr _%$%e4673346770%_)))
                                  (if (gx#stx-pair? _%$%tl4673546777%_)
                                      (let ((_%$%e4673646780%_
                                             (gx#syntax-e _%$%tl4673546777%_)))
                                        (let ((_%$%hd4673746784%_
                                               (##car _%$%e4673646780%_))
                                              (_%$%tl4673846787%_
                                               (##cdr _%$%e4673646780%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4673846787%_)
                                              (let ((_g51716_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4673846787%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51717_
                                                         (if (##values?
                                                              _g51716_)
                                                             (##values-length
                                                              _g51716_)
                                                             1)))
                                                    (if (not (##fx= _g51717_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51717_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4673946790%_
                                                         (##values-ref
                                                          _g51716_
                                                          0))
                                                        (_%$%tl4674146793%_
                                                         (##values-ref
                                                          _g51716_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4674146793%_)
                                                        (letrec ((_%$%loop4674246796%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4674046800%_ _%$%rest4674646803%_)
                            (if (gx#stx-pair? _%$%hd4674046800%_)
                                (let ((_%$%e4674346805%_
                                       (gx#syntax-e _%$%hd4674046800%_)))
                                  (let ((_%$%lp-hd4674446809%_
                                         (##car _%$%e4674346805%_))
                                        (_%$%lp-tl4674546812%_
                                         (##cdr _%$%e4674346805%_)))
                                    (let ((__tmp51718
                                           (cons _%$%lp-hd4674446809%_
                                                 _%$%rest4674646803%_)))
                                      (declare (not safe))
                                      (_%$%loop4674246796%_
                                       _%$%lp-tl4674546812%_
                                       __tmp51718))))
                                (let ((_%$%rest4674746815%_
                                       (reverse _%$%rest4674646803%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4673446774%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4673746784%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4684146844%_
                                              _%$%g4684246847%_)
                                       (cons _%$%g4684146844%_
                                             _%$%g4684246847%_))
                                     '()
                                     _%$%rest4674746815%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4674246796%_ _%$%target4673946790%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4672546753%_ _%$%g4672646757%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4672546753%_
                                                 _%$%g4672646757%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4672546753%_
                                         _%$%g4672646757%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4672546753%_ _%$%g4672646757%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4672546753%_ _%$%g4672646757%_))))))
          (declare (not safe))
          (_%$%g4672446850%_ _%$stx46721%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect!|
      (lambda (_%$stx46855%_)
        (let* ((_%$%g4685946887%_
                (lambda (_%$%g4686046883%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4686046883%_)))
               (_%$%g4685846984%_
                (lambda (_%$%g4686046891%_)
                  (if (gx#stx-pair? _%$%g4686046891%_)
                      (let ((_%$%e4686446894%_
                             (gx#syntax-e _%$%g4686046891%_)))
                        (let ((_%$%hd4686546898%_ (##car _%$%e4686446894%_))
                              (_%$%tl4686646901%_ (##cdr _%$%e4686446894%_)))
                          (if (gx#stx-pair? _%$%tl4686646901%_)
                              (let ((_%$%e4686746904%_
                                     (gx#syntax-e _%$%tl4686646901%_)))
                                (let ((_%$%hd4686846908%_
                                       (##car _%$%e4686746904%_))
                                      (_%$%tl4686946911%_
                                       (##cdr _%$%e4686746904%_)))
                                  (if (gx#stx-pair? _%$%tl4686946911%_)
                                      (let ((_%$%e4687046914%_
                                             (gx#syntax-e _%$%tl4686946911%_)))
                                        (let ((_%$%hd4687146918%_
                                               (##car _%$%e4687046914%_))
                                              (_%$%tl4687246921%_
                                               (##cdr _%$%e4687046914%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4687246921%_)
                                              (let ((_g51719_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4687246921%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51720_
                                                         (if (##values?
                                                              _g51719_)
                                                             (##values-length
                                                              _g51719_)
                                                             1)))
                                                    (if (not (##fx= _g51720_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51720_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4687346924%_
                                                         (##values-ref
                                                          _g51719_
                                                          0))
                                                        (_%$%tl4687546927%_
                                                         (##values-ref
                                                          _g51719_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4687546927%_)
                                                        (letrec ((_%$%loop4687646930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4687446934%_ _%$%rest4688046937%_)
                            (if (gx#stx-pair? _%$%hd4687446934%_)
                                (let ((_%$%e4687746939%_
                                       (gx#syntax-e _%$%hd4687446934%_)))
                                  (let ((_%$%lp-hd4687846943%_
                                         (##car _%$%e4687746939%_))
                                        (_%$%lp-tl4687946946%_
                                         (##cdr _%$%e4687746939%_)))
                                    (let ((__tmp51721
                                           (cons _%$%lp-hd4687846943%_
                                                 _%$%rest4688046937%_)))
                                      (declare (not safe))
                                      (_%$%loop4687646930%_
                                       _%$%lp-tl4687946946%_
                                       __tmp51721))))
                                (let ((_%$%rest4688146949%_
                                       (reverse _%$%rest4688046937%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect!)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4686846908%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4687146918%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4697546978%_
                                              _%$%g4697646981%_)
                                       (cons _%$%g4697546978%_
                                             _%$%g4697646981%_))
                                     '()
                                     _%$%rest4688146949%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4687646930%_ _%$%target4687346924%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4685946887%_ _%$%g4686046891%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4685946887%_
                                                 _%$%g4686046891%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4685946887%_
                                         _%$%g4686046891%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4685946887%_ _%$%g4686046891%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4685946887%_ _%$%g4686046891%_))))))
          (declare (not safe))
          (_%$%g4685846984%_ _%$stx46855%_))))
    (define |gerbil/core/more-sugar[:0:]#do|
      (lambda (_%$stx46989%_)
        (let* ((_%$%g4699347064%_
                (lambda (_%$%g4699447060%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4699447060%_)))
               (_%$%g4699247341%_
                (lambda (_%$%g4699447068%_)
                  (if (gx#stx-pair? _%$%g4699447068%_)
                      (let ((_%$%e4700147071%_
                             (gx#syntax-e _%$%g4699447068%_)))
                        (let ((_%$%hd4700247075%_ (##car _%$%e4700147071%_))
                              (_%$%tl4700347078%_ (##cdr _%$%e4700147071%_)))
                          (if (gx#stx-pair? _%$%tl4700347078%_)
                              (let ((_%$%e4700447081%_
                                     (gx#syntax-e _%$%tl4700347078%_)))
                                (let ((_%$%hd4700547085%_
                                       (##car _%$%e4700447081%_))
                                      (_%$%tl4700647088%_
                                       (##cdr _%$%e4700447081%_)))
                                  (if (gx#stx-pair/null? _%$%hd4700547085%_)
                                      (let ((_g51722_
                                             (gx#syntax-split-splice
                                              _%$%hd4700547085%_
                                              '0)))
                                        (begin
                                          (let ((_g51723_
                                                 (if (##values? _g51722_)
                                                     (##values-length _g51722_)
                                                     1)))
                                            (if (not (##fx= _g51723_ 2))
                                                (error "Context expects 2 values"
                                                       _g51723_)))
                                          (let ((_%$%target4700747091%_
                                                 (##values-ref _g51722_ 0))
                                                (_%$%tl4700947094%_
                                                 (##values-ref _g51722_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4700947094%_)
                                                (letrec ((_%$%loop4701047097%_
                                                          (lambda (_%$%hd4700847101%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4701447104%_
                           _%$%init4701547105%_
                           _%$%var4701647106%_)
                    (if (gx#stx-pair? _%$%hd4700847101%_)
                        (let ((_%$%e4701147108%_
                               (gx#syntax-e _%$%hd4700847101%_)))
                          (let ((_%$%lp-hd4701247112%_
                                 (##car _%$%e4701147108%_))
                                (_%$%lp-tl4701347115%_
                                 (##cdr _%$%e4701147108%_)))
                            (if (gx#stx-pair? _%$%lp-hd4701247112%_)
                                (let ((_%$%e4702047118%_
                                       (gx#syntax-e _%$%lp-hd4701247112%_)))
                                  (let ((_%$%hd4702147122%_
                                         (##car _%$%e4702047118%_))
                                        (_%$%tl4702247125%_
                                         (##cdr _%$%e4702047118%_)))
                                    (if (gx#stx-pair? _%$%tl4702247125%_)
                                        (let ((_%$%e4702347128%_
                                               (gx#syntax-e
                                                _%$%tl4702247125%_)))
                                          (let ((_%$%hd4702447132%_
                                                 (##car _%$%e4702347128%_))
                                                (_%$%tl4702547135%_
                                                 (##cdr _%$%e4702347128%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4702547135%_)
                                                (let ((_g51724_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4702547135%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51725_
                                                           (if (##values?
                                                                _g51724_)
                                                               (##values-length
                                                                _g51724_)
                                                               1)))
                                                      (if (not (##fx= _g51725_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51725_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4702647138%_
                                                           (##values-ref
                                                            _g51724_
                                                            0))
                                                          (_%$%tl4702847141%_
                                                           (##values-ref
                                                            _g51724_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4702847141%_)
                                                          (letrec ((_%$%loop4702947144%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4702747148%_ _%$%step4703347151%_)
                              (if (gx#stx-pair? _%$%hd4702747148%_)
                                  (let ((_%$%e4703047153%_
                                         (gx#syntax-e _%$%hd4702747148%_)))
                                    (let ((_%$%lp-hd4703147157%_
                                           (##car _%$%e4703047153%_))
                                          (_%$%lp-tl4703247160%_
                                           (##cdr _%$%e4703047153%_)))
                                      (let ((__tmp51726
                                             (cons _%$%lp-hd4703147157%_
                                                   _%$%step4703347151%_)))
                                        (declare (not safe))
                                        (_%$%loop4702947144%_
                                         _%$%lp-tl4703247160%_
                                         __tmp51726))))
                                  (let ((_%$%step4703447163%_
                                         (reverse _%$%step4703347151%_)))
                                    (let ((__tmp51729
                                           (cons _%$%step4703447163%_
                                                 _%$%step4701447104%_))
                                          (__tmp51728
                                           (cons _%$%hd4702447132%_
                                                 _%$%init4701547105%_))
                                          (__tmp51727
                                           (cons _%$%hd4702147122%_
                                                 _%$%var4701647106%_)))
                                      (declare (not safe))
                                      (_%$%loop4701047097%_
                                       _%$%lp-tl4701347115%_
                                       __tmp51729
                                       __tmp51728
                                       __tmp51727)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4702947144%_ _%$%target4702647138%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4699347064%_ _%$%g4699447068%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699347064%_
                                                   _%$%g4699447068%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4699347064%_
                                           _%$%g4699447068%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4699347064%_ _%$%g4699447068%_)))))
                        (let ((_%$%step4701747166%_
                               (reverse _%$%step4701447104%_))
                              (_%$%init4701847168%_
                               (reverse _%$%init4701547105%_))
                              (_%$%var4701947169%_
                               (reverse _%$%var4701647106%_)))
                          (if (gx#stx-pair? _%$%tl4700647088%_)
                              (let ((_%$%e4703547171%_
                                     (gx#syntax-e _%$%tl4700647088%_)))
                                (let ((_%$%hd4703647175%_
                                       (##car _%$%e4703547171%_))
                                      (_%$%tl4703747178%_
                                       (##cdr _%$%e4703547171%_)))
                                  (if (gx#stx-pair? _%$%hd4703647175%_)
                                      (let ((_%$%e4703847181%_
                                             (gx#syntax-e _%$%hd4703647175%_)))
                                        (let ((_%$%hd4703947185%_
                                               (##car _%$%e4703847181%_))
                                              (_%$%tl4704047188%_
                                               (##cdr _%$%e4703847181%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4704047188%_)
                                              (let ((_g51730_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4704047188%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51731_
                                                         (if (##values?
                                                              _g51730_)
                                                             (##values-length
                                                              _g51730_)
                                                             1)))
                                                    (if (not (##fx= _g51731_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51731_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4704147191%_
                                                         (##values-ref
                                                          _g51730_
                                                          0))
                                                        (_%$%tl4704347194%_
                                                         (##values-ref
                                                          _g51730_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4704347194%_)
                                                        (letrec ((_%$%loop4704447197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4704247201%_ _%$%fini4704847204%_)
                            (if (gx#stx-pair? _%$%hd4704247201%_)
                                (let ((_%$%e4704547206%_
                                       (gx#syntax-e _%$%hd4704247201%_)))
                                  (let ((_%$%lp-hd4704647210%_
                                         (##car _%$%e4704547206%_))
                                        (_%$%lp-tl4704747213%_
                                         (##cdr _%$%e4704547206%_)))
                                    (let ((__tmp51732
                                           (cons _%$%lp-hd4704647210%_
                                                 _%$%fini4704847204%_)))
                                      (declare (not safe))
                                      (_%$%loop4704447197%_
                                       _%$%lp-tl4704747213%_
                                       __tmp51732))))
                                (let ((_%$%fini4704947216%_
                                       (reverse _%$%fini4704847204%_)))
                                  (if (gx#stx-pair/null? _%$%tl4703747178%_)
                                      (let ((_g51733_
                                             (gx#syntax-split-splice
                                              _%$%tl4703747178%_
                                              '0)))
                                        (begin
                                          (let ((_g51734_
                                                 (if (##values? _g51733_)
                                                     (##values-length _g51733_)
                                                     1)))
                                            (if (not (##fx= _g51734_ 2))
                                                (error "Context expects 2 values"
                                                       _g51734_)))
                                          (let ((_%$%target4705047219%_
                                                 (##values-ref _g51733_ 0))
                                                (_%$%tl4705247222%_
                                                 (##values-ref _g51733_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4705247222%_)
                                                (letrec ((_%$%loop4705347225%_
                                                          (lambda (_%$%hd4705147229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4705747232%_)
                    (if (gx#stx-pair? _%$%hd4705147229%_)
                        (let ((_%$%e4705447234%_
                               (gx#syntax-e _%$%hd4705147229%_)))
                          (let ((_%$%lp-hd4705547238%_
                                 (##car _%$%e4705447234%_))
                                (_%$%lp-tl4705647241%_
                                 (##cdr _%$%e4705447234%_)))
                            (let ((__tmp51735
                                   (cons _%$%lp-hd4705547238%_
                                         _%$%body4705747232%_)))
                              (declare (not safe))
                              (_%$%loop4705347225%_
                               _%$%lp-tl4705647241%_
                               __tmp51735))))
                        (let ((_%$%body4705847244%_
                               (reverse _%$%body4705747232%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4728647289%_
                                               _%$%g4728747292%_)
                                        (cons _%$%g4728647289%_
                                              _%$%g4728747292%_))
                                      '()
                                      _%$%var4701947169%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4701847168%_
                                                   _%$%var4701947169%_)
                                                  (foldr (lambda (_%$%g4729447307%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4729547310%_
                          _%$%g4729647312%_)
                   (cons (cons _%$%g4729547310%_ (cons _%$%g4729447307%_ '()))
                         _%$%g4729647312%_))
                 '()
                 _%$%init4701847168%_
                 _%$%var4701947169%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons _%$%hd4703947185%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'begin)
                                      (cons '#!void
                                            (foldr (lambda (_%$%g4729747315%_
                                                            _%$%g4729847318%_)
                                                     (cons _%$%g4729747315%_
                                                           _%$%g4729847318%_))
                                                   '()
                                                   _%$%fini4704947216%_)))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons '()
                                                  (foldr (lambda (_%$%g4729947321%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4730047324%_)
                   (cons _%$%g4729947321%_ _%$%g4730047324%_))
                 (cons (cons (gx#datum->syntax '#f '$loop)
                             (begin
                               (gx#syntax-check-splice-targets
                                _%$%step4701747166%_
                                _%$%var4701947169%_)
                               (foldr (lambda (_%$%g4730147327%_
                                               _%$%g4730247330%_
                                               _%$%g4730347332%_)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    (cons _%$%g4730247330%_
                                                          (foldr (lambda (_%$%g4730447335%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g4730547338%_)
                           (cons _%$%g4730447335%_ _%$%g4730547338%_))
                         '()
                         _%$%g4730147327%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%$%g4730347332%_))
                                      '()
                                      _%$%step4701747166%_
                                      _%$%var4701947169%_)))
                       '())
                 _%$%body4705847244%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4699347064%_ _%$%g4699447068%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4705347225%_
                                                     _%$%target4705047219%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699347064%_
                                                   _%$%g4699447068%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699347064%_
                                         _%$%g4699447068%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4704447197%_ _%$%target4704147191%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4699347064%_ _%$%g4699447068%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4699347064%_
                                                 _%$%g4699447068%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699347064%_
                                         _%$%g4699447068%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4699347064%_ _%$%g4699447068%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4701047097%_
                                                     _%$%target4700747091%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699347064%_
                                                   _%$%g4699447068%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699347064%_
                                         _%$%g4699447068%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4699347064%_ _%$%g4699447068%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4699347064%_ _%$%g4699447068%_))))))
          (declare (not safe))
          (_%$%g4699247341%_ _%$stx46989%_))))
    (define |gerbil/core/more-sugar[:0:]#do-while|
      (lambda (_%$stx47349%_)
        (let* ((_%$%g4735347424%_
                (lambda (_%$%g4735447420%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4735447420%_)))
               (_%$%g4735247701%_
                (lambda (_%$%g4735447428%_)
                  (if (gx#stx-pair? _%$%g4735447428%_)
                      (let ((_%$%e4736147431%_
                             (gx#syntax-e _%$%g4735447428%_)))
                        (let ((_%$%hd4736247435%_ (##car _%$%e4736147431%_))
                              (_%$%tl4736347438%_ (##cdr _%$%e4736147431%_)))
                          (if (gx#stx-pair? _%$%tl4736347438%_)
                              (let ((_%$%e4736447441%_
                                     (gx#syntax-e _%$%tl4736347438%_)))
                                (let ((_%$%hd4736547445%_
                                       (##car _%$%e4736447441%_))
                                      (_%$%tl4736647448%_
                                       (##cdr _%$%e4736447441%_)))
                                  (if (gx#stx-pair/null? _%$%hd4736547445%_)
                                      (let ((_g51736_
                                             (gx#syntax-split-splice
                                              _%$%hd4736547445%_
                                              '0)))
                                        (begin
                                          (let ((_g51737_
                                                 (if (##values? _g51736_)
                                                     (##values-length _g51736_)
                                                     1)))
                                            (if (not (##fx= _g51737_ 2))
                                                (error "Context expects 2 values"
                                                       _g51737_)))
                                          (let ((_%$%target4736747451%_
                                                 (##values-ref _g51736_ 0))
                                                (_%$%tl4736947454%_
                                                 (##values-ref _g51736_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4736947454%_)
                                                (letrec ((_%$%loop4737047457%_
                                                          (lambda (_%$%hd4736847461%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4737447464%_
                           _%$%init4737547465%_
                           _%$%var4737647466%_)
                    (if (gx#stx-pair? _%$%hd4736847461%_)
                        (let ((_%$%e4737147468%_
                               (gx#syntax-e _%$%hd4736847461%_)))
                          (let ((_%$%lp-hd4737247472%_
                                 (##car _%$%e4737147468%_))
                                (_%$%lp-tl4737347475%_
                                 (##cdr _%$%e4737147468%_)))
                            (if (gx#stx-pair? _%$%lp-hd4737247472%_)
                                (let ((_%$%e4738047478%_
                                       (gx#syntax-e _%$%lp-hd4737247472%_)))
                                  (let ((_%$%hd4738147482%_
                                         (##car _%$%e4738047478%_))
                                        (_%$%tl4738247485%_
                                         (##cdr _%$%e4738047478%_)))
                                    (if (gx#stx-pair? _%$%tl4738247485%_)
                                        (let ((_%$%e4738347488%_
                                               (gx#syntax-e
                                                _%$%tl4738247485%_)))
                                          (let ((_%$%hd4738447492%_
                                                 (##car _%$%e4738347488%_))
                                                (_%$%tl4738547495%_
                                                 (##cdr _%$%e4738347488%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4738547495%_)
                                                (let ((_g51738_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4738547495%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51739_
                                                           (if (##values?
                                                                _g51738_)
                                                               (##values-length
                                                                _g51738_)
                                                               1)))
                                                      (if (not (##fx= _g51739_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51739_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4738647498%_
                                                           (##values-ref
                                                            _g51738_
                                                            0))
                                                          (_%$%tl4738847501%_
                                                           (##values-ref
                                                            _g51738_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4738847501%_)
                                                          (letrec ((_%$%loop4738947504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4738747508%_ _%$%step4739347511%_)
                              (if (gx#stx-pair? _%$%hd4738747508%_)
                                  (let ((_%$%e4739047513%_
                                         (gx#syntax-e _%$%hd4738747508%_)))
                                    (let ((_%$%lp-hd4739147517%_
                                           (##car _%$%e4739047513%_))
                                          (_%$%lp-tl4739247520%_
                                           (##cdr _%$%e4739047513%_)))
                                      (let ((__tmp51740
                                             (cons _%$%lp-hd4739147517%_
                                                   _%$%step4739347511%_)))
                                        (declare (not safe))
                                        (_%$%loop4738947504%_
                                         _%$%lp-tl4739247520%_
                                         __tmp51740))))
                                  (let ((_%$%step4739447523%_
                                         (reverse _%$%step4739347511%_)))
                                    (let ((__tmp51743
                                           (cons _%$%step4739447523%_
                                                 _%$%step4737447464%_))
                                          (__tmp51742
                                           (cons _%$%hd4738447492%_
                                                 _%$%init4737547465%_))
                                          (__tmp51741
                                           (cons _%$%hd4738147482%_
                                                 _%$%var4737647466%_)))
                                      (declare (not safe))
                                      (_%$%loop4737047457%_
                                       _%$%lp-tl4737347475%_
                                       __tmp51743
                                       __tmp51742
                                       __tmp51741)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4738947504%_ _%$%target4738647498%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4735347424%_ _%$%g4735447428%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735347424%_
                                                   _%$%g4735447428%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4735347424%_
                                           _%$%g4735447428%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4735347424%_ _%$%g4735447428%_)))))
                        (let ((_%$%step4737747526%_
                               (reverse _%$%step4737447464%_))
                              (_%$%init4737847528%_
                               (reverse _%$%init4737547465%_))
                              (_%$%var4737947529%_
                               (reverse _%$%var4737647466%_)))
                          (if (gx#stx-pair? _%$%tl4736647448%_)
                              (let ((_%$%e4739547531%_
                                     (gx#syntax-e _%$%tl4736647448%_)))
                                (let ((_%$%hd4739647535%_
                                       (##car _%$%e4739547531%_))
                                      (_%$%tl4739747538%_
                                       (##cdr _%$%e4739547531%_)))
                                  (if (gx#stx-pair? _%$%hd4739647535%_)
                                      (let ((_%$%e4739847541%_
                                             (gx#syntax-e _%$%hd4739647535%_)))
                                        (let ((_%$%hd4739947545%_
                                               (##car _%$%e4739847541%_))
                                              (_%$%tl4740047548%_
                                               (##cdr _%$%e4739847541%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4740047548%_)
                                              (let ((_g51744_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4740047548%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51745_
                                                         (if (##values?
                                                              _g51744_)
                                                             (##values-length
                                                              _g51744_)
                                                             1)))
                                                    (if (not (##fx= _g51745_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51745_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4740147551%_
                                                         (##values-ref
                                                          _g51744_
                                                          0))
                                                        (_%$%tl4740347554%_
                                                         (##values-ref
                                                          _g51744_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4740347554%_)
                                                        (letrec ((_%$%loop4740447557%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4740247561%_ _%$%fini4740847564%_)
                            (if (gx#stx-pair? _%$%hd4740247561%_)
                                (let ((_%$%e4740547566%_
                                       (gx#syntax-e _%$%hd4740247561%_)))
                                  (let ((_%$%lp-hd4740647570%_
                                         (##car _%$%e4740547566%_))
                                        (_%$%lp-tl4740747573%_
                                         (##cdr _%$%e4740547566%_)))
                                    (let ((__tmp51746
                                           (cons _%$%lp-hd4740647570%_
                                                 _%$%fini4740847564%_)))
                                      (declare (not safe))
                                      (_%$%loop4740447557%_
                                       _%$%lp-tl4740747573%_
                                       __tmp51746))))
                                (let ((_%$%fini4740947576%_
                                       (reverse _%$%fini4740847564%_)))
                                  (if (gx#stx-pair/null? _%$%tl4739747538%_)
                                      (let ((_g51747_
                                             (gx#syntax-split-splice
                                              _%$%tl4739747538%_
                                              '0)))
                                        (begin
                                          (let ((_g51748_
                                                 (if (##values? _g51747_)
                                                     (##values-length _g51747_)
                                                     1)))
                                            (if (not (##fx= _g51748_ 2))
                                                (error "Context expects 2 values"
                                                       _g51748_)))
                                          (let ((_%$%target4741047579%_
                                                 (##values-ref _g51747_ 0))
                                                (_%$%tl4741247582%_
                                                 (##values-ref _g51747_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4741247582%_)
                                                (letrec ((_%$%loop4741347585%_
                                                          (lambda (_%$%hd4741147589%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4741747592%_)
                    (if (gx#stx-pair? _%$%hd4741147589%_)
                        (let ((_%$%e4741447594%_
                               (gx#syntax-e _%$%hd4741147589%_)))
                          (let ((_%$%lp-hd4741547598%_
                                 (##car _%$%e4741447594%_))
                                (_%$%lp-tl4741647601%_
                                 (##cdr _%$%e4741447594%_)))
                            (let ((__tmp51749
                                   (cons _%$%lp-hd4741547598%_
                                         _%$%body4741747592%_)))
                              (declare (not safe))
                              (_%$%loop4741347585%_
                               _%$%lp-tl4741647601%_
                               __tmp51749))))
                        (let ((_%$%body4741847604%_
                               (reverse _%$%body4741747592%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4764647649%_
                                               _%$%g4764747652%_)
                                        (cons _%$%g4764647649%_
                                              _%$%g4764747652%_))
                                      '()
                                      _%$%var4737947529%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4737847528%_
                                                   _%$%var4737947529%_)
                                                  (foldr (lambda (_%$%g4765447667%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4765547670%_
                          _%$%g4765647672%_)
                   (cons (cons _%$%g4765547670%_ (cons _%$%g4765447667%_ '()))
                         _%$%g4765647672%_))
                 '()
                 _%$%init4737847528%_
                 _%$%var4737947529%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (foldr (lambda (_%$%g4765747675%_
                                                                _%$%g4765847678%_)
                                                         (cons _%$%g4765747675%_
                                                               _%$%g4765847678%_))
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'if)
                           (cons _%$%hd4739947545%_
                                 (cons (cons (gx#datum->syntax '#f '$loop)
                                             (begin
                                               (gx#syntax-check-splice-targets
                                                _%$%step4737747526%_
                                                _%$%var4737947529%_)
                                               (foldr (lambda (_%$%g4765947681%_
                                                               _%$%g4766047684%_
                                                               _%$%g4766147686%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin)
                            (cons _%$%g4766047684%_
                                  (foldr (lambda (_%$%g4766247689%_
                                                  _%$%g4766347692%_)
                                           (cons _%$%g4766247689%_
                                                 _%$%g4766347692%_))
                                         '()
                                         _%$%g4765947681%_)))
                      _%$%g4766147686%_))
              '()
              _%$%step4737747526%_
              _%$%var4737947529%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons '#!void
                                                         (foldr (lambda (_%$%g4766447695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g4766547698%_)
                          (cons _%$%g4766447695%_ _%$%g4766547698%_))
                        '()
                        _%$%fini4740947576%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))))
                     '())
               _%$%body4741847604%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4735347424%_ _%$%g4735447428%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4741347585%_
                                                     _%$%target4741047579%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735347424%_
                                                   _%$%g4735447428%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735347424%_
                                         _%$%g4735447428%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4740447557%_ _%$%target4740147551%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4735347424%_ _%$%g4735447428%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4735347424%_
                                                 _%$%g4735447428%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735347424%_
                                         _%$%g4735447428%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4735347424%_ _%$%g4735447428%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4737047457%_
                                                     _%$%target4736747451%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735347424%_
                                                   _%$%g4735447428%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735347424%_
                                         _%$%g4735447428%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4735347424%_ _%$%g4735447428%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4735347424%_ _%$%g4735447428%_))))))
          (declare (not safe))
          (_%$%g4735247701%_ _%$stx47349%_))))
    (define |gerbil/core/more-sugar[:0:]#while|
      (lambda (_%$stx47709%_)
        (let* ((_%$%g4771347737%_
                (lambda (_%$%g4771447733%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4771447733%_)))
               (_%$%g4771247820%_
                (lambda (_%$%g4771447741%_)
                  (if (gx#stx-pair? _%$%g4771447741%_)
                      (let ((_%$%e4771747744%_
                             (gx#syntax-e _%$%g4771447741%_)))
                        (let ((_%$%hd4771847748%_ (##car _%$%e4771747744%_))
                              (_%$%tl4771947751%_ (##cdr _%$%e4771747744%_)))
                          (if (gx#stx-pair? _%$%tl4771947751%_)
                              (let ((_%$%e4772047754%_
                                     (gx#syntax-e _%$%tl4771947751%_)))
                                (let ((_%$%hd4772147758%_
                                       (##car _%$%e4772047754%_))
                                      (_%$%tl4772247761%_
                                       (##cdr _%$%e4772047754%_)))
                                  (if (gx#stx-pair/null? _%$%tl4772247761%_)
                                      (let ((_g51750_
                                             (gx#syntax-split-splice
                                              _%$%tl4772247761%_
                                              '0)))
                                        (begin
                                          (let ((_g51751_
                                                 (if (##values? _g51750_)
                                                     (##values-length _g51750_)
                                                     1)))
                                            (if (not (##fx= _g51751_ 2))
                                                (error "Context expects 2 values"
                                                       _g51751_)))
                                          (let ((_%$%target4772347764%_
                                                 (##values-ref _g51750_ 0))
                                                (_%$%tl4772547767%_
                                                 (##values-ref _g51750_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4772547767%_)
                                                (letrec ((_%$%loop4772647770%_
                                                          (lambda (_%$%hd4772447774%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4773047777%_)
                    (if (gx#stx-pair? _%$%hd4772447774%_)
                        (let ((_%$%e4772747779%_
                               (gx#syntax-e _%$%hd4772447774%_)))
                          (let ((_%$%lp-hd4772847783%_
                                 (##car _%$%e4772747779%_))
                                (_%$%lp-tl4772947786%_
                                 (##cdr _%$%e4772747779%_)))
                            (let ((__tmp51752
                                   (cons _%$%lp-hd4772847783%_
                                         _%$%body4773047777%_)))
                              (declare (not safe))
                              (_%$%loop4772647770%_
                               _%$%lp-tl4772947786%_
                               __tmp51752))))
                        (let ((_%$%body4773147789%_
                               (reverse _%$%body4773047777%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'when)
                                                        (cons _%$%hd4772147758%_
                                                              (foldr (lambda (_%$%g4781147814%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4781247817%_)
                               (cons _%$%g4781147814%_ _%$%g4781247817%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4773147789%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4772647770%_
                                                     _%$%target4772347764%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4771347737%_
                                                   _%$%g4771447741%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4771347737%_
                                         _%$%g4771447741%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4771347737%_ _%$%g4771447741%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4771347737%_ _%$%g4771447741%_))))))
          (declare (not safe))
          (_%$%g4771247820%_ _%$stx47709%_))))
    (define |gerbil/core/more-sugar[:0:]#until|
      (lambda (_%$stx47825%_)
        (let* ((_%$%g4782947853%_
                (lambda (_%$%g4783047849%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4783047849%_)))
               (_%$%g4782847936%_
                (lambda (_%$%g4783047857%_)
                  (if (gx#stx-pair? _%$%g4783047857%_)
                      (let ((_%$%e4783347860%_
                             (gx#syntax-e _%$%g4783047857%_)))
                        (let ((_%$%hd4783447864%_ (##car _%$%e4783347860%_))
                              (_%$%tl4783547867%_ (##cdr _%$%e4783347860%_)))
                          (if (gx#stx-pair? _%$%tl4783547867%_)
                              (let ((_%$%e4783647870%_
                                     (gx#syntax-e _%$%tl4783547867%_)))
                                (let ((_%$%hd4783747874%_
                                       (##car _%$%e4783647870%_))
                                      (_%$%tl4783847877%_
                                       (##cdr _%$%e4783647870%_)))
                                  (if (gx#stx-pair/null? _%$%tl4783847877%_)
                                      (let ((_g51753_
                                             (gx#syntax-split-splice
                                              _%$%tl4783847877%_
                                              '0)))
                                        (begin
                                          (let ((_g51754_
                                                 (if (##values? _g51753_)
                                                     (##values-length _g51753_)
                                                     1)))
                                            (if (not (##fx= _g51754_ 2))
                                                (error "Context expects 2 values"
                                                       _g51754_)))
                                          (let ((_%$%target4783947880%_
                                                 (##values-ref _g51753_ 0))
                                                (_%$%tl4784147883%_
                                                 (##values-ref _g51753_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4784147883%_)
                                                (letrec ((_%$%loop4784247886%_
                                                          (lambda (_%$%hd4784047890%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4784647893%_)
                    (if (gx#stx-pair? _%$%hd4784047890%_)
                        (let ((_%$%e4784347895%_
                               (gx#syntax-e _%$%hd4784047890%_)))
                          (let ((_%$%lp-hd4784447899%_
                                 (##car _%$%e4784347895%_))
                                (_%$%lp-tl4784547902%_
                                 (##cdr _%$%e4784347895%_)))
                            (let ((__tmp51755
                                   (cons _%$%lp-hd4784447899%_
                                         _%$%body4784647893%_)))
                              (declare (not safe))
                              (_%$%loop4784247886%_
                               _%$%lp-tl4784547902%_
                               __tmp51755))))
                        (let ((_%$%body4784747905%_
                               (reverse _%$%body4784647893%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'unless)
                                                        (cons _%$%hd4783747874%_
                                                              (foldr (lambda (_%$%g4792747930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4792847933%_)
                               (cons _%$%g4792747930%_ _%$%g4792847933%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4784747905%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4784247886%_
                                                     _%$%target4783947880%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4782947853%_
                                                   _%$%g4783047857%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4782947853%_
                                         _%$%g4783047857%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4782947853%_ _%$%g4783047857%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4782947853%_ _%$%g4783047857%_))))))
          (declare (not safe))
          (_%$%g4782847936%_ _%$stx47825%_))))
    (define |gerbil/core/more-sugar[:0:]#catch|
      (lambda (_%$stx47941%_)
        (let ((_%$%g4794447951%_
               (lambda (_%$%g4794547947%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4794547947%_))))
          (declare (not safe))
          (_%$%g4794447951%_ _%$stx47941%_))))
    (define |gerbil/core/more-sugar[:0:]#finally|
      (lambda (_%$stx47955%_)
        (let ((_%$%g4795847965%_
               (lambda (_%$%g4795947961%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4795947961%_))))
          (declare (not safe))
          (_%$%g4795847965%_ _%$stx47955%_))))
    (define |gerbil/core/more-sugar[:0:]#try|
      (lambda (_%stx47969%_)
        (letrec ((_%generate-thunk47972%_
                  (lambda (_%body49291%_)
                    (if (null? _%body49291%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; missing body"
                         _%stx47969%_)
                        (let* ((_%$%g4929449311%_
                                (lambda (_%$%g4929549307%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g4929549307%_)))
                               (_%$%g4929349370%_
                                (lambda (_%$%g4929549315%_)
                                  (if (gx#stx-pair/null? _%$%g4929549315%_)
                                      (let ((_g51756_
                                             (gx#syntax-split-splice
                                              _%$%g4929549315%_
                                              '0)))
                                        (begin
                                          (let ((_g51757_
                                                 (if (##values? _g51756_)
                                                     (##values-length _g51756_)
                                                     1)))
                                            (if (not (##fx= _g51757_ 2))
                                                (error "Context expects 2 values"
                                                       _g51757_)))
                                          (let ((_%$%target4929749318%_
                                                 (##values-ref _g51756_ 0))
                                                (_%$%tl4929949321%_
                                                 (##values-ref _g51756_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4929949321%_)
                                                (letrec ((_%$%loop4930049324%_
                                                          (lambda (_%$%hd4929849328%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%e4930449331%_)
                    (if (gx#stx-pair? _%$%hd4929849328%_)
                        (let ((_%$%e4930149333%_
                               (gx#syntax-e _%$%hd4929849328%_)))
                          (let ((_%$%lp-hd4930249337%_
                                 (##car _%$%e4930149333%_))
                                (_%$%lp-tl4930349340%_
                                 (##cdr _%$%e4930149333%_)))
                            (let ((__tmp51758
                                   (cons _%$%lp-hd4930249337%_
                                         _%$%e4930449331%_)))
                              (declare (not safe))
                              (_%$%loop4930049324%_
                               _%$%lp-tl4930349340%_
                               __tmp51758))))
                        (let ((_%$%e4930549343%_ (reverse _%$%e4930449331%_)))
                          (cons (gx#datum->syntax '#f 'lambda)
                                (cons '()
                                      (foldr (lambda (_%$%g4936149364%_
                                                      _%$%g4936249367%_)
                                               (cons _%$%g4936149364%_
                                                     _%$%g4936249367%_))
                                             '()
                                             _%$%e4930549343%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4930049324%_
                                                     _%$%target4929749318%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4929449311%_
                                                   _%$%g4929549315%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4929449311%_
                                         _%$%g4929549315%_)))))
                               (__tmp51759 (reverse _%body49291%_)))
                          (declare (not safe))
                          (_%$%g4929349370%_ __tmp51759)))))
                 (_%generate-fini47974%_
                  (lambda (_%thunk49174%_ _%fini49176%_)
                    (let* ((_%$%g4917849202%_
                            (lambda (_%$%g4917949198%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4917949198%_)))
                           (_%$%g4917749287%_
                            (lambda (_%$%g4917949206%_)
                              (if (gx#stx-pair? _%$%g4917949206%_)
                                  (let ((_%$%e4918249209%_
                                         (gx#syntax-e _%$%g4917949206%_)))
                                    (let ((_%$%hd4918349213%_
                                           (##car _%$%e4918249209%_))
                                          (_%$%tl4918449216%_
                                           (##cdr _%$%e4918249209%_)))
                                      (if (gx#stx-pair? _%$%tl4918449216%_)
                                          (let ((_%$%e4918549219%_
                                                 (gx#syntax-e
                                                  _%$%tl4918449216%_)))
                                            (let ((_%$%hd4918649223%_
                                                   (##car _%$%e4918549219%_))
                                                  (_%$%tl4918749226%_
                                                   (##cdr _%$%e4918549219%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd4918649223%_)
                                                  (let ((_g51760_
                                                         (gx#syntax-split-splice
                                                          _%$%hd4918649223%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g51761_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g51760_)
                         (##values-length _g51760_)
                         1)))
                (if (not (##fx= _g51761_ 2))
                    (error "Context expects 2 values" _g51761_)))
              (let ((_%$%target4918849229%_ (##values-ref _g51760_ 0))
                    (_%$%tl4919049232%_ (##values-ref _g51760_ 1)))
                (if (gx#stx-null? _%$%tl4919049232%_)
                    (letrec ((_%$%loop4919149235%_
                              (lambda (_%$%hd4918949239%_ _%$%e4919549242%_)
                                (if (gx#stx-pair? _%$%hd4918949239%_)
                                    (let ((_%$%e4919249244%_
                                           (gx#syntax-e _%$%hd4918949239%_)))
                                      (let ((_%$%lp-hd4919349248%_
                                             (##car _%$%e4919249244%_))
                                            (_%$%lp-tl4919449251%_
                                             (##cdr _%$%e4919249244%_)))
                                        (let ((__tmp51762
                                               (cons _%$%lp-hd4919349248%_
                                                     _%$%e4919549242%_)))
                                          (declare (not safe))
                                          (_%$%loop4919149235%_
                                           _%$%lp-tl4919449251%_
                                           __tmp51762))))
                                    (let ((_%$%e4919649254%_
                                           (reverse _%$%e4919549242%_)))
                                      (if (gx#stx-null? _%$%tl4918749226%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'with-unwind-protect)
                                                (cons _%$%hd4918349213%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons '()
                                (foldr (lambda (_%$%g4927849281%_
                                                _%$%g4927949284%_)
                                         (cons _%$%g4927849281%_
                                               _%$%g4927949284%_))
                                       '()
                                       _%$%e4919649254%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4917849202%_
                                             _%$%g4917949206%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4919149235%_ _%$%target4918849229%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g4917849202%_ _%$%g4917949206%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4917849202%_
                                                     _%$%g4917949206%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4917849202%_
                                             _%$%g4917949206%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4917849202%_ _%$%g4917949206%_)))))
                           (__tmp51763 (list _%thunk49174%_ _%fini49176%_)))
                      (declare (not safe))
                      (_%$%g4917749287%_ __tmp51763))))
                 (_%generate-catch47975%_
                  (lambda (_%handlers48589%_ _%thunk48591%_)
                    (let* ((_%$%g4859348601%_
                            (lambda (_%$%g4859448597%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4859448597%_)))
                           (_%$%g4859249170%_
                            (lambda (_%$%g4859448605%_)
                              (let _%lp48620%_ ((_%rest48623%_
                                                 _%handlers48589%_)
                                                (_%clauses48625%_ '()))
                                (let* ((_%$%rest4862648634%_ _%rest48623%_)
                                       (_%$%else4862848765%_
                                        (lambda ()
                                          (let* ((_%$%g4864648670%_
                                                  (lambda (_%$%g4864748666%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g4864748666%_)))
                                                 (_%$%g4864548761%_
                                                  (lambda (_%$%g4864748674%_)
                                                    (if (gx#stx-pair?
                                                         _%$%g4864748674%_)
                                                        (let ((_%$%e4865048677%_
                                                               (gx#syntax-e
                                                                _%$%g4864748674%_)))
                                                          (let ((_%$%hd4865148681%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4865048677%_))
                        (_%$%tl4865248684%_ (##cdr _%$%e4865048677%_)))
                    (if (gx#stx-pair/null? _%$%hd4865148681%_)
                        (let ((_g51764_
                               (gx#syntax-split-splice _%$%hd4865148681%_ '0)))
                          (begin
                            (let ((_g51765_
                                   (if (##values? _g51764_)
                                       (##values-length _g51764_)
                                       1)))
                              (if (not (##fx= _g51765_ 2))
                                  (error "Context expects 2 values" _g51765_)))
                            (let ((_%$%target4865348687%_
                                   (##values-ref _g51764_ 0))
                                  (_%$%tl4865548690%_
                                   (##values-ref _g51764_ 1)))
                              (if (gx#stx-null? _%$%tl4865548690%_)
                                  (letrec ((_%$%loop4865648693%_
                                            (lambda (_%$%hd4865448697%_
                                                     _%$%clause4866048700%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd4865448697%_)
                                                  (let ((_%$%e4865748702%_
                                                         (gx#syntax-e
                                                          _%$%hd4865448697%_)))
                                                    (let ((_%$%lp-hd4865848706%_
                                                           (##car _%$%e4865748702%_))
                                                          (_%$%lp-tl4865948709%_
                                                           (##cdr _%$%e4865748702%_)))
                                                      (let ((__tmp51766
                                                             (cons _%$%lp-hd4865848706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause4866048700%_)))
                (declare (not safe))
                (_%$%loop4865648693%_ _%$%lp-tl4865948709%_ __tmp51766))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause4866148712%_
                                                         (reverse _%$%clause4866048700%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl4865248684%_)
                                                        (let ((_%$%e4866248715%_
                                                               (gx#syntax-e
                                                                _%$%tl4865248684%_)))
                                                          (let ((_%$%hd4866348719%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4866248715%_))
                        (_%$%tl4866448722%_ (##cdr _%$%e4866248715%_)))
                    (if (gx#stx-null? _%$%tl4866448722%_)
                        (cons (gx#datum->syntax '#f 'with-catch)
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons _%$%g4859448605%_ '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'cond)
                                                            (foldr (lambda (_%$%g4875248755%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g4875348758%_)
                             (cons _%$%g4875248755%_ _%$%g4875348758%_))
                           (cons (cons (gx#datum->syntax '#f 'else)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'raise)
                                                   (cons _%$%g4859448605%_
                                                         '()))
                                             '()))
                                 '())
                           _%$%clause4866148712%_))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (cons _%$%hd4866348719%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g4864648670%_ _%$%g4864748674%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4864648670%_ _%$%g4864748674%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop4865648693%_
                                       _%$%target4865348687%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4864648670%_ _%$%g4864748674%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4864648670%_ _%$%g4864748674%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4864648670%_ _%$%g4864748674%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp51767
                                                  (list _%clauses48625%_
                                                        _%thunk48591%_)))
                                            (declare (not safe))
                                            (_%$%g4864548761%_ __tmp51767))))
                                       (_%$%K4863049154%_
                                        (lambda (_%rest48769%_ _%hd48771%_)
                                          (let* ((_%__stx5130951311%_
                                                  _%hd48771%_)
                                                 (_%$%g4877648846%_
                                                  (lambda ()
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx5130951311%_))))
                                            (let ((_%__kont5131251313%_
                                                   (lambda (_%$%g4877849133%_
                                                            _%$%g4877949135%_)
                                                     (let ((__tmp51768
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4877949135%_ '()))
                                      (cons _%$%g4859448605%_ '()))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons _%$%g4877849133%_ '())))
                          _%clauses48625%_)))
               (declare (not safe))
               (_%lp48620%_ _%rest48769%_ __tmp51768))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5131451315%_
                                                   (lambda (_%$%g4878949065%_
                                                            _%$%g4879049067%_
                                                            _%$%g4879149068%_)
                                                     (let ((__tmp51769
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4879149068%_ '()))
                                      (cons _%$%g4859448605%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4879049067%_
                                                              (cons _%$%g4859448605%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4908749090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4908849093%_)
                   (cons _%$%g4908749090%_ _%$%g4908849093%_))
                 '()
                 _%$%g4878949065%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48625%_)))
               (declare (not safe))
               (_%lp48620%_ _%rest48769%_ __tmp51769))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5131851319%_
                                                   (lambda (_%$%g4881048973%_
                                                            _%$%g4881148975%_)
                                                     (let ((__tmp51770
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4881148975%_
                                                              (cons _%$%g4859448605%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4899148994%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4899248997%_)
                   (cons _%$%g4899148994%_ _%$%g4899248997%_))
                 '()
                 _%$%g4881048973%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48625%_)))
               (declare (not safe))
               (_%lp48620%_ _%rest48769%_ __tmp51770))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5132251323%_
                                                   (lambda (_%$%g4882748891%_
                                                            _%$%g4882848893%_)
                                                     (let ((__tmp51771
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'begin)
                                            (foldr (lambda (_%$%g4890948912%_
                                                            _%$%g4891048915%_)
                                                     (cons _%$%g4890948912%_
                                                           _%$%g4891048915%_))
                                                   '()
                                                   _%$%g4882748891%_))
                                      '()))
                          _%clauses48625%_)))
               (declare (not safe))
               (_%lp48620%_ _%rest48769%_ __tmp51771)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__match5141451415%_
                                                      (lambda (_%$%e4882948853%_
                                                               _%$%hd4883048857%_
                                                               _%$%tl4883148860%_
                                                               _%__splice5132451325%_
                                                               _%$%target4883248863%_
                                                               _%$%tl4883448866%_)
                                                        (letrec ((_%$%loop4883548869%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4883348873%_ _%$%body4883948876%_)
                            (if (gx#stx-pair? _%$%hd4883348873%_)
                                (let ((_%$%e4883648878%_
                                       (gx#syntax-e _%$%hd4883348873%_)))
                                  (let ((_%$%lp-tl4883848885%_
                                         (##cdr _%$%e4883648878%_))
                                        (_%$%lp-hd4883748882%_
                                         (##car _%$%e4883648878%_)))
                                    (let ((__tmp51772
                                           (cons _%$%lp-hd4883748882%_
                                                 _%$%body4883948876%_)))
                                      (declare (not safe))
                                      (_%$%loop4883548869%_
                                       _%$%lp-tl4883848885%_
                                       __tmp51772))))
                                (let ((_%$%body4884048888%_
                                       (reverse _%$%body4883948876%_)))
                                  (let ((_%$%g4882748891%_
                                         _%$%body4884048888%_)
                                        (_%$%g4882848893%_ _%$%hd4883048857%_))
                                    (if (gx#underscore? _%$%g4882848893%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5132251323%_
                                           _%$%g4882748891%_
                                           _%$%g4882848893%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4877648846%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4883548869%_ _%$%target4883248863%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5140651407%_
                                                      (lambda (_%$%e4882948853%_
                                                               _%$%hd4883048857%_
                                                               _%$%tl4883148860%_)
                                                        (if (gx#stx-pair/null?
                                                             _%$%tl4883148860%_)
                                                            (let ((_%__splice5132451325%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-split-splice->vector
                            _%$%tl4883148860%_
                            '0)))
                      (let ((_%$%tl4883448866%_
                             (##vector-ref _%__splice5132451325%_ '1))
                            (_%$%target4883248863%_
                             (##vector-ref _%__splice5132451325%_ '0)))
                        (if (gx#stx-null? _%$%tl4883448866%_)
                            (let ()
                              (declare (not safe))
                              (_%__match5141451415%_
                               _%$%e4882948853%_
                               _%$%hd4883048857%_
                               _%$%tl4883148860%_
                               _%__splice5132451325%_
                               _%$%target4883248863%_
                               _%$%tl4883448866%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g4877648846%_)))))
                    (let () (declare (not safe)) (_%$%g4877648846%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5140051401%_
                                                      (lambda (_%$%e4881248925%_
                                                               _%$%hd4881348929%_
                                                               _%$%tl4881448932%_
                                                               _%$%e4881548935%_
                                                               _%$%hd4881648939%_
                                                               _%$%tl4881748942%_
                                                               _%__splice5132051321%_
                                                               _%$%target4881848945%_
                                                               _%$%tl4882048948%_)
                                                        (letrec ((_%$%loop4882148951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4881948955%_ _%$%body4882548958%_)
                            (if (gx#stx-pair? _%$%hd4881948955%_)
                                (let ((_%$%e4882248960%_
                                       (gx#syntax-e _%$%hd4881948955%_)))
                                  (let ((_%$%lp-tl4882448967%_
                                         (##cdr _%$%e4882248960%_))
                                        (_%$%lp-hd4882348964%_
                                         (##car _%$%e4882248960%_)))
                                    (let ((__tmp51773
                                           (cons _%$%lp-hd4882348964%_
                                                 _%$%body4882548958%_)))
                                      (declare (not safe))
                                      (_%$%loop4882148951%_
                                       _%$%lp-tl4882448967%_
                                       __tmp51773))))
                                (let ((_%$%body4882648970%_
                                       (reverse _%$%body4882548958%_)))
                                  (let ((_%$%g4881048973%_
                                         _%$%body4882648970%_)
                                        (_%$%g4881148975%_ _%$%hd4881648939%_))
                                    (if (gx#identifier? _%$%g4881148975%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5131851319%_
                                           _%$%g4881048973%_
                                           _%$%g4881148975%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5141451415%_
                                           _%$%e4881248925%_
                                           _%$%hd4881348929%_
                                           _%$%tl4881448932%_
                                           _%__splice5132051321%_
                                           _%$%target4881848945%_
                                           _%$%tl4882048948%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4882148951%_ _%$%target4881848945%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5139051391%_
                                                      (lambda (_%$%e4881248925%_
                                                               _%$%hd4881348929%_
                                                               _%$%tl4881448932%_
                                                               _%$%e4881548935%_
                                                               _%$%hd4881648939%_
                                                               _%$%tl4881748942%_)
                                                        (if (gx#stx-null?
                                                             _%$%tl4881748942%_)
                                                            (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl4881448932%_)
                        (let ((_%__splice5132051321%_
                               (gx#syntax-split-splice->vector
                                _%$%tl4881448932%_
                                '0)))
                          (let ((_%$%tl4882048948%_
                                 (##vector-ref _%__splice5132051321%_ '1))
                                (_%$%target4881848945%_
                                 (##vector-ref _%__splice5132051321%_ '0)))
                            (if (gx#stx-null? _%$%tl4882048948%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match5140051401%_
                                   _%$%e4881248925%_
                                   _%$%hd4881348929%_
                                   _%$%tl4881448932%_
                                   _%$%e4881548935%_
                                   _%$%hd4881648939%_
                                   _%$%tl4881748942%_
                                   _%__splice5132051321%_
                                   _%$%target4881848945%_
                                   _%$%tl4882048948%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4877648846%_)))))
                        (let () (declare (not safe)) (_%$%g4877648846%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match5140651407%_
                       _%$%e4881248925%_
                       _%$%hd4881348929%_
                       _%$%tl4881448932%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5137851379%_
                                                      (lambda (_%$%e4879249007%_
                                                               _%$%hd4879349011%_
                                                               _%$%tl4879449014%_
                                                               _%$%e4879549017%_
                                                               _%$%hd4879649021%_
                                                               _%$%tl4879749024%_
                                                               _%$%e4879849027%_
                                                               _%$%hd4879949031%_
                                                               _%$%tl4880049034%_
                                                               _%__splice5131651317%_
                                                               _%$%target4880149037%_
                                                               _%$%tl4880349040%_)
                                                        (letrec ((_%$%loop4880449043%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4880249047%_ _%$%body4880849050%_)
                            (if (gx#stx-pair? _%$%hd4880249047%_)
                                (let ((_%$%e4880549052%_
                                       (gx#syntax-e _%$%hd4880249047%_)))
                                  (let ((_%$%lp-tl4880749059%_
                                         (##cdr _%$%e4880549052%_))
                                        (_%$%lp-hd4880649056%_
                                         (##car _%$%e4880549052%_)))
                                    (let ((__tmp51774
                                           (cons _%$%lp-hd4880649056%_
                                                 _%$%body4880849050%_)))
                                      (declare (not safe))
                                      (_%$%loop4880449043%_
                                       _%$%lp-tl4880749059%_
                                       __tmp51774))))
                                (let ((_%$%body4880949062%_
                                       (reverse _%$%body4880849050%_)))
                                  (let ((_%$%g4878949065%_
                                         _%$%body4880949062%_)
                                        (_%$%g4879049067%_ _%$%hd4879949031%_)
                                        (_%$%g4879149068%_ _%$%hd4879649021%_))
                                    (if (gx#identifier? _%$%g4879049067%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5131451315%_
                                           _%$%g4878949065%_
                                           _%$%g4879049067%_
                                           _%$%g4879149068%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5141451415%_
                                           _%$%e4879249007%_
                                           _%$%hd4879349011%_
                                           _%$%tl4879449014%_
                                           _%__splice5131651317%_
                                           _%$%target4880149037%_
                                           _%$%tl4880349040%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4880449043%_ _%$%target4880149037%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5135651357%_
                                                      (lambda (_%$%e4879249007%_
                                                               _%$%hd4879349011%_
                                                               _%$%tl4879449014%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd4879349011%_)
                                                            (let ((_%$%e4879549017%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd4879349011%_)))
                      (let ((_%$%tl4879749024%_ (##cdr _%$%e4879549017%_))
                            (_%$%hd4879649021%_ (##car _%$%e4879549017%_)))
                        (if (gx#stx-pair? _%$%tl4879749024%_)
                            (let ((_%$%e4879849027%_
                                   (gx#syntax-e _%$%tl4879749024%_)))
                              (let ((_%$%tl4880049034%_
                                     (##cdr _%$%e4879849027%_))
                                    (_%$%hd4879949031%_
                                     (##car _%$%e4879849027%_)))
                                (if (gx#stx-null? _%$%tl4880049034%_)
                                    (if (gx#stx-pair/null? _%$%tl4879449014%_)
                                        (let ((_%__splice5131651317%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4879449014%_
                                                '0)))
                                          (let ((_%$%tl4880349040%_
                                                 (##vector-ref
                                                  _%__splice5131651317%_
                                                  '1))
                                                (_%$%target4880149037%_
                                                 (##vector-ref
                                                  _%__splice5131651317%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4880349040%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5137851379%_
                                                   _%$%e4879249007%_
                                                   _%$%hd4879349011%_
                                                   _%$%tl4879449014%_
                                                   _%$%e4879549017%_
                                                   _%$%hd4879649021%_
                                                   _%$%tl4879749024%_
                                                   _%$%e4879849027%_
                                                   _%$%hd4879949031%_
                                                   _%$%tl4880049034%_
                                                   _%__splice5131651317%_
                                                   _%$%target4880149037%_
                                                   _%$%tl4880349040%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4877648846%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4877648846%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5140651407%_
                                       _%$%e4879249007%_
                                       _%$%hd4879349011%_
                                       _%$%tl4879449014%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__match5139051391%_
                               _%$%e4879249007%_
                               _%$%hd4879349011%_
                               _%$%tl4879449014%_
                               _%$%e4879549017%_
                               _%$%hd4879649021%_
                               _%$%tl4879749024%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5140651407%_
                       _%$%e4879249007%_
                       _%$%hd4879349011%_
                       _%$%tl4879449014%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx5130951311%_)
                                                    (let ((_%$%e4878049103%_
                                                           (gx#syntax-e
                                                            _%__stx5130951311%_)))
                                                      (let ((_%$%tl4878249110%_
                                                             (##cdr _%$%e4878049103%_))
                                                            (_%$%hd4878149107%_
                                                             (##car _%$%e4878049103%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl4878249110%_)
                                                            (let ((_%$%e4878349113%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl4878249110%_)))
                      (let ((_%$%tl4878549120%_ (##cdr _%$%e4878349113%_))
                            (_%$%hd4878449117%_ (##car _%$%e4878349113%_)))
                        (if (gx#identifier? _%$%hd4878449117%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/more-sugar[1]#_g51775_|
                                 _%$%hd4878449117%_)
                                (if (gx#stx-pair? _%$%tl4878549120%_)
                                    (let ((_%$%e4878649123%_
                                           (gx#syntax-e _%$%tl4878549120%_)))
                                      (let ((_%$%tl4878849130%_
                                             (##cdr _%$%e4878649123%_))
                                            (_%$%hd4878749127%_
                                             (##car _%$%e4878649123%_)))
                                        (if (gx#stx-null? _%$%tl4878849130%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont5131251313%_
                                               _%$%hd4878749127%_
                                               _%$%hd4878149107%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%__match5135651357%_
                                               _%$%e4878049103%_
                                               _%$%hd4878149107%_
                                               _%$%tl4878249110%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5135651357%_
                                       _%$%e4878049103%_
                                       _%$%hd4878149107%_
                                       _%$%tl4878249110%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%__match5135651357%_
                                   _%$%e4878049103%_
                                   _%$%hd4878149107%_
                                   _%$%tl4878249110%_)))
                            (let ()
                              (declare (not safe))
                              (_%__match5135651357%_
                               _%$%e4878049103%_
                               _%$%hd4878149107%_
                               _%$%tl4878249110%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5135651357%_
                       _%$%e4878049103%_
                       _%$%hd4878149107%_
                       _%$%tl4878249110%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4877648846%_)))))))))
                                  (if (pair? _%$%rest4862648634%_)
                                      (let ((_%$%hd4863149158%_
                                             (##car _%$%rest4862648634%_))
                                            (_%$%tl4863249161%_
                                             (##cdr _%$%rest4862648634%_)))
                                        (let* ((_%hd49164%_ _%$%hd4863149158%_)
                                               (_%rest49167%_
                                                _%$%tl4863249161%_))
                                          (declare (not safe))
                                          (_%$%K4863049154%_
                                           _%rest49167%_
                                           _%hd49164%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else4862848765%_)))))))
                           (__tmp51776 (gx#genident)))
                      (declare (not safe))
                      (_%$%g4859249170%_ __tmp51776)))))
          (let* ((_%$%g4797747997%_
                  (lambda (_%$%g4797847993%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g4797847993%_)))
                 (_%$%g4797648585%_
                  (lambda (_%$%g4797848001%_)
                    (if (gx#stx-pair? _%$%g4797848001%_)
                        (let ((_%$%e4798048004%_
                               (gx#syntax-e _%$%g4797848001%_)))
                          (let ((_%$%hd4798148008%_ (##car _%$%e4798048004%_))
                                (_%$%tl4798248011%_ (##cdr _%$%e4798048004%_)))
                            (if (gx#stx-pair/null? _%$%tl4798248011%_)
                                (let ((_g51777_
                                       (gx#syntax-split-splice
                                        _%$%tl4798248011%_
                                        '0)))
                                  (begin
                                    (let ((_g51778_
                                           (if (##values? _g51777_)
                                               (##values-length _g51777_)
                                               1)))
                                      (if (not (##fx= _g51778_ 2))
                                          (error "Context expects 2 values"
                                                 _g51778_)))
                                    (let ((_%$%target4798348014%_
                                           (##values-ref _g51777_ 0))
                                          (_%$%tl4798548017%_
                                           (##values-ref _g51777_ 1)))
                                      (if (gx#stx-null? _%$%tl4798548017%_)
                                          (letrec ((_%$%loop4798648020%_
                                                    (lambda (_%$%hd4798448024%_
                                                             _%$%e4799048027%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd4798448024%_)
                                                          (let ((_%$%e4798748029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd4798448024%_)))
                    (let ((_%$%lp-hd4798848033%_ (##car _%$%e4798748029%_))
                          (_%$%lp-tl4798948036%_ (##cdr _%$%e4798748029%_)))
                      (let ((__tmp51779
                             (cons _%$%lp-hd4798848033%_ _%$%e4799048027%_)))
                        (declare (not safe))
                        (_%$%loop4798648020%_
                         _%$%lp-tl4798948036%_
                         __tmp51779))))
                  (let ((_%$%e4799148039%_ (reverse _%$%e4799048027%_)))
                    (let _%lp48059%_ ((_%rest48062%_
                                       (foldr (lambda (_%$%g4857648579%_
                                                       _%$%g4857748582%_)
                                                (cons _%$%g4857648579%_
                                                      _%$%g4857748582%_))
                                              '()
                                              _%$%e4799148039%_))
                                      (_%body48064%_ '()))
                      (let* ((_%__stx5153551537%_ _%rest48062%_)
                             (_%$%g4806748079%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx5153551537%_))))
                        (let ((_%__kont5153851539%_
                               (lambda (_%$%g4806948107%_ _%$%g4807048109%_)
                                 (let* ((_%__stx5148351485%_ _%$%g4807048109%_)
                                        (_%$%g4812648159%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx5148351485%_))))
                                   (let ((_%__kont5148651487%_
                                          (lambda (_%$%g4812848546%_)
                                            (if (gx#stx-null?
                                                 _%$%g4806948107%_)
                                                (let ((__tmp51781
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%generate-thunk47972%_
                                                          _%body48064%_)))
                                                      (__tmp51780
                                                       (foldr (lambda (_%$%g4856048563%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g4856148566%_)
                        (cons _%$%g4856048563%_ _%$%g4856148566%_))
                      '()
                      _%$%g4812848546%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%generate-fini47974%_
                                                   __tmp51781
                                                   __tmp51780))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced finally clause"
                                                 _%stx47969%_))))
                                         (_%__kont5149051491%_
                                          (lambda (_%$%g4814148215%_)
                                            (let _%lp48232%_ ((_%rest48235%_
                                                               _%$%g4806948107%_)
                                                              (_%handlers48237%_
                                                               (cons (foldr (lambda (_%$%g4849248495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             _%$%g4849348498%_)
                                      (cons _%$%g4849248495%_
                                            _%$%g4849348498%_))
                                    '()
                                    _%$%g4814148215%_)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__stx5141751419%_
                                                      _%rest48235%_)
                                                     (_%$%g4824148281%_
                                                      (lambda ()
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx5141751419%_))))
                                                (let ((_%__kont5142051421%_
                                                       (lambda (_%$%g4824348462%_
                                                                _%$%g4824448464%_)
                                                         (let ((__tmp51782
                                                                (cons (foldr (lambda (_%$%g4848048483%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              _%$%g4848148486%_)
                                       (cons _%$%g4848048483%_
                                             _%$%g4848148486%_))
                                     '()
                                     _%$%g4824448464%_)
                              _%handlers48237%_)))
                   (declare (not safe))
                   (_%lp48232%_ _%$%g4824348462%_ __tmp51782))))
              (_%__kont5142451425%_
               (lambda (_%$%g4826048347%_)
                 (let* ((_%$%g4836848376%_
                         (lambda (_%$%g4836948372%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g4836948372%_)))
                        (_%$%g4836748403%_
                         (lambda (_%$%g4836948380%_)
                           (let ((__tmp51784
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons _%$%g4836948380%_ '()))))
                                 (__tmp51783
                                  (foldr (lambda (_%$%g4839448397%_
                                                  _%$%g4839548400%_)
                                           (cons _%$%g4839448397%_
                                                 _%$%g4839548400%_))
                                         '()
                                         _%$%g4826048347%_)))
                             (declare (not safe))
                             (_%generate-fini47974%_ __tmp51784 __tmp51783))))
                        (__tmp51785
                         (let ((__tmp51786
                                (let ()
                                  (declare (not safe))
                                  (_%generate-thunk47972%_ _%body48064%_))))
                           (declare (not safe))
                           (_%generate-catch47975%_
                            _%handlers48237%_
                            __tmp51786))))
                   (declare (not safe))
                   (_%$%g4836748403%_ __tmp51785))))
              (_%__kont5142851429%_
               (lambda ()
                 (let ((__tmp51787
                        (let ()
                          (declare (not safe))
                          (_%generate-thunk47972%_ _%body48064%_))))
                   (declare (not safe))
                   (_%generate-catch47975%_ _%handlers48237%_ __tmp51787)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%g4824048292%_
                                                          (lambda ()
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__stx5141751419%_)
                        (let () (declare (not safe)) (_%__kont5142851429%_))
                        (let () (declare (not safe)) (_%$%g4824148281%_)))))
                 (_%__match5147851479%_
                  (lambda (_%$%e4826148299%_
                           _%$%hd4826248303%_
                           _%$%tl4826348306%_
                           _%$%e4826448309%_
                           _%$%hd4826548313%_
                           _%$%tl4826648316%_
                           _%__splice5142651427%_
                           _%$%target4826748319%_
                           _%$%tl4826948322%_)
                    (letrec ((_%$%loop4827048325%_
                              (lambda (_%$%hd4826848329%_ _%$%fini4827448332%_)
                                (if (gx#stx-pair? _%$%hd4826848329%_)
                                    (let ((_%$%e4827148334%_
                                           (gx#syntax-e _%$%hd4826848329%_)))
                                      (let ((_%$%lp-tl4827348341%_
                                             (##cdr _%$%e4827148334%_))
                                            (_%$%lp-hd4827248338%_
                                             (##car _%$%e4827148334%_)))
                                        (let ((__tmp51788
                                               (cons _%$%lp-hd4827248338%_
                                                     _%$%fini4827448332%_)))
                                          (declare (not safe))
                                          (_%$%loop4827048325%_
                                           _%$%lp-tl4827348341%_
                                           __tmp51788))))
                                    (let ((_%$%fini4827548344%_
                                           (reverse _%$%fini4827448332%_)))
                                      (if (gx#stx-null? _%$%tl4826348306%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont5142451425%_
                                             _%$%fini4827548344%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4824148281%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4827048325%_ _%$%target4826748319%_ '())))))
                 (_%__match5146851469%_
                  (lambda (_%$%e4826148299%_
                           _%$%hd4826248303%_
                           _%$%tl4826348306%_
                           _%$%e4826448309%_
                           _%$%hd4826548313%_
                           _%$%tl4826648316%_)
                    (if (gx#free-identifier=?
                         |gerbil/core/more-sugar[1]#_g51789_|
                         _%$%hd4826548313%_)
                        (if (gx#stx-pair/null? _%$%tl4826648316%_)
                            (let ((_%__splice5142651427%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl4826648316%_
                                    '0)))
                              (let ((_%$%tl4826948322%_
                                     (##vector-ref _%__splice5142651427%_ '1))
                                    (_%$%target4826748319%_
                                     (##vector-ref _%__splice5142651427%_ '0)))
                                (if (gx#stx-null? _%$%tl4826948322%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5147851479%_
                                       _%$%e4826148299%_
                                       _%$%hd4826248303%_
                                       _%$%tl4826348306%_
                                       _%$%e4826448309%_
                                       _%$%hd4826548313%_
                                       _%$%tl4826648316%_
                                       _%__splice5142651427%_
                                       _%$%target4826748319%_
                                       _%$%tl4826948322%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g4824148281%_)))))
                            (let () (declare (not safe)) (_%$%g4824148281%_)))
                        (let () (declare (not safe)) (_%$%g4824148281%_)))))
                 (_%__match5145451455%_
                  (lambda (_%$%e4824548414%_
                           _%$%hd4824648418%_
                           _%$%tl4824748421%_
                           _%$%e4824848424%_
                           _%$%hd4824948428%_
                           _%$%tl4825048431%_
                           _%__splice5142251423%_
                           _%$%target4825148434%_
                           _%$%tl4825348437%_)
                    (letrec ((_%$%loop4825448440%_
                              (lambda (_%$%hd4825248444%_
                                       _%$%handler4825848447%_)
                                (if (gx#stx-pair? _%$%hd4825248444%_)
                                    (let ((_%$%e4825548449%_
                                           (gx#syntax-e _%$%hd4825248444%_)))
                                      (let ((_%$%lp-tl4825748456%_
                                             (##cdr _%$%e4825548449%_))
                                            (_%$%lp-hd4825648453%_
                                             (##car _%$%e4825548449%_)))
                                        (let ((__tmp51790
                                               (cons _%$%lp-hd4825648453%_
                                                     _%$%handler4825848447%_)))
                                          (declare (not safe))
                                          (_%$%loop4825448440%_
                                           _%$%lp-tl4825748456%_
                                           __tmp51790))))
                                    (let ((_%$%handler4825948459%_
                                           (reverse _%$%handler4825848447%_)))
                                      (declare (not safe))
                                      (_%__kont5142051421%_
                                       _%$%tl4824748421%_
                                       _%$%handler4825948459%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4825448440%_ _%$%target4825148434%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (gx#stx-pair?
                                                         _%__stx5141751419%_)
                                                        (let ((_%$%e4824548414%_
                                                               (gx#syntax-e
                                                                _%__stx5141751419%_)))
                                                          (let ((_%$%tl4824748421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e4824548414%_))
                        (_%$%hd4824648418%_ (##car _%$%e4824548414%_)))
                    (if (gx#stx-pair? _%$%hd4824648418%_)
                        (let ((_%$%e4824848424%_
                               (gx#syntax-e _%$%hd4824648418%_)))
                          (let ((_%$%tl4825048431%_ (##cdr _%$%e4824848424%_))
                                (_%$%hd4824948428%_ (##car _%$%e4824848424%_)))
                            (if (gx#identifier? _%$%hd4824948428%_)
                                (if (gx#free-identifier=?
                                     |gerbil/core/more-sugar[1]#_g51791_|
                                     _%$%hd4824948428%_)
                                    (if (gx#stx-pair/null? _%$%tl4825048431%_)
                                        (let ((_%__splice5142251423%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4825048431%_
                                                '0)))
                                          (let ((_%$%tl4825348437%_
                                                 (##vector-ref
                                                  _%__splice5142251423%_
                                                  '1))
                                                (_%$%target4825148434%_
                                                 (##vector-ref
                                                  _%__splice5142251423%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4825348437%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5145451455%_
                                                   _%$%e4824548414%_
                                                   _%$%hd4824648418%_
                                                   _%$%tl4824748421%_
                                                   _%$%e4824848424%_
                                                   _%$%hd4824948428%_
                                                   _%$%tl4825048431%_
                                                   _%__splice5142251423%_
                                                   _%$%target4825148434%_
                                                   _%$%tl4825348437%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4824148281%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4824148281%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5146851469%_
                                       _%$%e4824548414%_
                                       _%$%hd4824648418%_
                                       _%$%tl4824748421%_
                                       _%$%e4824848424%_
                                       _%$%hd4824948428%_
                                       _%$%tl4825048431%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4824148281%_)))))
                        (let () (declare (not safe)) (_%$%g4824148281%_)))))
                (let () (declare (not safe)) (_%$%g4824048292%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%__kont5149451495%_
                                          (lambda ()
                                            (let ((__tmp51792
                                                   (cons _%$%g4807048109%_
                                                         _%body48064%_)))
                                              (declare (not safe))
                                              (_%lp48059%_
                                               _%$%g4806948107%_
                                               __tmp51792)))))
                                     (let* ((_%__match5153251533%_
                                             (lambda (_%$%e4814248177%_
                                                      _%$%hd4814348181%_
                                                      _%$%tl4814448184%_
                                                      _%__splice5149251493%_
                                                      _%$%target4814548187%_
                                                      _%$%tl4814748190%_)
                                               (letrec ((_%$%loop4814848193%_
                                                         (lambda (_%$%hd4814648197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%handler4815248200%_)
                   (if (gx#stx-pair? _%$%hd4814648197%_)
                       (let ((_%$%e4814948202%_
                              (gx#syntax-e _%$%hd4814648197%_)))
                         (let ((_%$%lp-tl4815148209%_
                                (##cdr _%$%e4814948202%_))
                               (_%$%lp-hd4815048206%_
                                (##car _%$%e4814948202%_)))
                           (let ((__tmp51793
                                  (cons _%$%lp-hd4815048206%_
                                        _%$%handler4815248200%_)))
                             (declare (not safe))
                             (_%$%loop4814848193%_
                              _%$%lp-tl4815148209%_
                              __tmp51793))))
                       (let ((_%$%handler4815348212%_
                              (reverse _%$%handler4815248200%_)))
                         (declare (not safe))
                         (_%__kont5149051491%_ _%$%handler4815348212%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4814848193%_
                                                    _%$%target4814548187%_
                                                    '())))))
                                            (_%__match5152251523%_
                                             (lambda (_%$%e4814248177%_
                                                      _%$%hd4814348181%_
                                                      _%$%tl4814448184%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/more-sugar[1]#_g51794_|
                                                    _%$%hd4814348181%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%tl4814448184%_)
                                                       (let ((_%__splice5149251493%_
                                                              (gx#syntax-split-splice->vector
                                                               _%$%tl4814448184%_
                                                               '0)))
                                                         (let ((_%$%tl4814748190%_
                                                                (##vector-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__splice5149251493%_
                         '1))
                       (_%$%target4814548187%_
                        (##vector-ref _%__splice5149251493%_ '0)))
                   (if (gx#stx-null? _%$%tl4814748190%_)
                       (let ()
                         (declare (not safe))
                         (_%__match5153251533%_
                          _%$%e4814248177%_
                          _%$%hd4814348181%_
                          _%$%tl4814448184%_
                          _%__splice5149251493%_
                          _%$%target4814548187%_
                          _%$%tl4814748190%_))
                       (let () (declare (not safe)) (_%__kont5149451495%_)))))
               (let () (declare (not safe)) (_%__kont5149451495%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5149451495%_)))))
                                            (_%__match5151451515%_
                                             (lambda (_%$%e4812948508%_
                                                      _%$%hd4813048512%_
                                                      _%$%tl4813148515%_
                                                      _%__splice5148851489%_
                                                      _%$%target4813248518%_
                                                      _%$%tl4813448521%_)
                                               (letrec ((_%$%loop4813548524%_
                                                         (lambda (_%$%hd4813348528%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%fini4813948531%_)
                   (if (gx#stx-pair? _%$%hd4813348528%_)
                       (let ((_%$%e4813648533%_
                              (gx#syntax-e _%$%hd4813348528%_)))
                         (let ((_%$%lp-tl4813848540%_
                                (##cdr _%$%e4813648533%_))
                               (_%$%lp-hd4813748537%_
                                (##car _%$%e4813648533%_)))
                           (let ((__tmp51795
                                  (cons _%$%lp-hd4813748537%_
                                        _%$%fini4813948531%_)))
                             (declare (not safe))
                             (_%$%loop4813548524%_
                              _%$%lp-tl4813848540%_
                              __tmp51795))))
                       (let ((_%$%fini4814048543%_
                              (reverse _%$%fini4813948531%_)))
                         (declare (not safe))
                         (_%__kont5148651487%_ _%$%fini4814048543%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4813548524%_
                                                    _%$%target4813248518%_
                                                    '()))))))
                                       (if (gx#stx-pair? _%__stx5148351485%_)
                                           (let ((_%$%e4812948508%_
                                                  (gx#syntax-e
                                                   _%__stx5148351485%_)))
                                             (let ((_%$%tl4813148515%_
                                                    (##cdr _%$%e4812948508%_))
                                                   (_%$%hd4813048512%_
                                                    (##car _%$%e4812948508%_)))
                                               (if (gx#identifier?
                                                    _%$%hd4813048512%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/more-sugar[1]#_g51796_|
                                                        _%$%hd4813048512%_)
                                                       (if (gx#stx-pair/null?
                                                            _%$%tl4813148515%_)
                                                           (let ((_%__splice5148851489%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-split-splice->vector
                           _%$%tl4813148515%_
                           '0)))
                     (let ((_%$%tl4813448521%_
                            (##vector-ref _%__splice5148851489%_ '1))
                           (_%$%target4813248518%_
                            (##vector-ref _%__splice5148851489%_ '0)))
                       (if (gx#stx-null? _%$%tl4813448521%_)
                           (let ()
                             (declare (not safe))
                             (_%__match5151451515%_
                              _%$%e4812948508%_
                              _%$%hd4813048512%_
                              _%$%tl4813148515%_
                              _%__splice5148851489%_
                              _%$%target4813248518%_
                              _%$%tl4813448521%_))
                           (let ()
                             (declare (not safe))
                             (_%__kont5149451495%_)))))
                   (let () (declare (not safe)) (_%__kont5149451495%_)))
               (let ()
                 (declare (not safe))
                 (_%__match5152251523%_
                  _%$%e4812948508%_
                  _%$%hd4813048512%_
                  _%$%tl4813148515%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5149451495%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont5149451495%_))))))))
                              (_%__kont5154051541%_
                               (lambda ()
                                 (cons 'begin (reverse _%body48064%_)))))
                          (let ((_%$%g4806648090%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx5153551537%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont5154051541%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g4806748079%_))))))
                            (if (gx#stx-pair? _%__stx5153551537%_)
                                (let ((_%$%e4807148097%_
                                       (gx#syntax-e _%__stx5153551537%_)))
                                  (let ((_%$%tl4807348104%_
                                         (##cdr _%$%e4807148097%_))
                                        (_%$%hd4807248101%_
                                         (##car _%$%e4807148097%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont5153851539%_
                                       _%$%tl4807348104%_
                                       _%$%hd4807248101%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4806648090%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop4798648020%_
                                               _%$%target4798348014%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4797747997%_
                                             _%$%g4797848001%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4797747997%_ _%$%g4797848001%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4797747997%_ _%$%g4797848001%_))))))
            (declare (not safe))
            (_%$%g4797648585%_ _%stx47969%_)))))
    (define |gerbil/core/more-sugar[:0:]#spawn!|
      (lambda (_%$stx49385%_)
        (let* ((_%$%g4938949413%_
                (lambda (_%$%g4939049409%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4939049409%_)))
               (_%$%g4938849496%_
                (lambda (_%$%g4939049417%_)
                  (if (gx#stx-pair? _%$%g4939049417%_)
                      (let ((_%$%e4939349420%_
                             (gx#syntax-e _%$%g4939049417%_)))
                        (let ((_%$%hd4939449424%_ (##car _%$%e4939349420%_))
                              (_%$%tl4939549427%_ (##cdr _%$%e4939349420%_)))
                          (if (gx#stx-pair? _%$%tl4939549427%_)
                              (let ((_%$%e4939649430%_
                                     (gx#syntax-e _%$%tl4939549427%_)))
                                (let ((_%$%hd4939749434%_
                                       (##car _%$%e4939649430%_))
                                      (_%$%tl4939849437%_
                                       (##cdr _%$%e4939649430%_)))
                                  (if (gx#stx-pair/null? _%$%tl4939849437%_)
                                      (let ((_g51797_
                                             (gx#syntax-split-splice
                                              _%$%tl4939849437%_
                                              '0)))
                                        (begin
                                          (let ((_g51798_
                                                 (if (##values? _g51797_)
                                                     (##values-length _g51797_)
                                                     1)))
                                            (if (not (##fx= _g51798_ 2))
                                                (error "Context expects 2 values"
                                                       _g51798_)))
                                          (let ((_%$%target4939949440%_
                                                 (##values-ref _g51797_ 0))
                                                (_%$%tl4940149443%_
                                                 (##values-ref _g51797_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4940149443%_)
                                                (letrec ((_%$%loop4940249446%_
                                                          (lambda (_%$%hd4940049450%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rest4940649453%_)
                    (if (gx#stx-pair? _%$%hd4940049450%_)
                        (let ((_%$%e4940349455%_
                               (gx#syntax-e _%$%hd4940049450%_)))
                          (let ((_%$%lp-hd4940449459%_
                                 (##car _%$%e4940349455%_))
                                (_%$%lp-tl4940549462%_
                                 (##cdr _%$%e4940349455%_)))
                            (let ((__tmp51799
                                   (cons _%$%lp-hd4940449459%_
                                         _%$%rest4940649453%_)))
                              (declare (not safe))
                              (_%$%loop4940249446%_
                               _%$%lp-tl4940549462%_
                               __tmp51799))))
                        (let ((_%$%rest4940749465%_
                               (reverse _%$%rest4940649453%_)))
                          (cons (gx#datum->syntax '#f 'spawn)
                                (cons (cons (gx#datum->syntax '#f 'lambda)
                                            (cons '()
                                                  (cons _%$%hd4939749434%_
                                                        (foldr (lambda (_%$%g4948749490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g4948849493%_)
                         (cons _%$%g4948749490%_ _%$%g4948849493%_))
                       '()
                       _%$%rest4940749465%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4940249446%_
                                                     _%$%target4939949440%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4938949413%_
                                                   _%$%g4939049417%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4938949413%_
                                         _%$%g4939049417%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4938949413%_ _%$%g4939049417%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4938949413%_ _%$%g4939049417%_))))))
          (declare (not safe))
          (_%$%g4938849496%_ _%$stx49385%_))))
    (define |gerbil/core/more-sugar[:0:]#hash|
      (lambda (_%$stx49501%_)
        (let* ((_%$%g4950549534%_
                (lambda (_%$%g4950649530%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4950649530%_)))
               (_%$%g4950449630%_
                (lambda (_%$%g4950649538%_)
                  (if (gx#stx-pair? _%$%g4950649538%_)
                      (let ((_%$%e4950949541%_
                             (gx#syntax-e _%$%g4950649538%_)))
                        (let ((_%$%hd4951049545%_ (##car _%$%e4950949541%_))
                              (_%$%tl4951149548%_ (##cdr _%$%e4950949541%_)))
                          (if (gx#stx-pair/null? _%$%tl4951149548%_)
                              (let ((_g51800_
                                     (gx#syntax-split-splice
                                      _%$%tl4951149548%_
                                      '0)))
                                (begin
                                  (let ((_g51801_
                                         (if (##values? _g51800_)
                                             (##values-length _g51800_)
                                             1)))
                                    (if (not (##fx= _g51801_ 2))
                                        (error "Context expects 2 values"
                                               _g51801_)))
                                  (let ((_%$%target4951249551%_
                                         (##values-ref _g51800_ 0))
                                        (_%$%tl4951449554%_
                                         (##values-ref _g51800_ 1)))
                                    (if (gx#stx-null? _%$%tl4951449554%_)
                                        (letrec ((_%$%loop4951549557%_
                                                  (lambda (_%$%hd4951349561%_
                                                           _%$%val4951949564%_
                                                           _%$%key4952049565%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4951349561%_)
                                                        (let ((_%$%e4951649567%_
                                                               (gx#syntax-e
                                                                _%$%hd4951349561%_)))
                                                          (let ((_%$%lp-hd4951749571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4951649567%_))
                        (_%$%lp-tl4951849574%_ (##cdr _%$%e4951649567%_)))
                    (if (gx#stx-pair? _%$%lp-hd4951749571%_)
                        (let ((_%$%e4952349577%_
                               (gx#syntax-e _%$%lp-hd4951749571%_)))
                          (let ((_%$%hd4952449581%_ (##car _%$%e4952349577%_))
                                (_%$%tl4952549584%_ (##cdr _%$%e4952349577%_)))
                            (if (gx#stx-pair? _%$%tl4952549584%_)
                                (let ((_%$%e4952649587%_
                                       (gx#syntax-e _%$%tl4952549584%_)))
                                  (let ((_%$%hd4952749591%_
                                         (##car _%$%e4952649587%_))
                                        (_%$%tl4952849594%_
                                         (##cdr _%$%e4952649587%_)))
                                    (if (gx#stx-null? _%$%tl4952849594%_)
                                        (let ((__tmp51803
                                               (cons _%$%hd4952749591%_
                                                     _%$%val4951949564%_))
                                              (__tmp51802
                                               (cons _%$%hd4952449581%_
                                                     _%$%key4952049565%_)))
                                          (declare (not safe))
                                          (_%$%loop4951549557%_
                                           _%$%lp-tl4951849574%_
                                           __tmp51803
                                           __tmp51802))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4950549534%_
                                           _%$%g4950649538%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4950549534%_ _%$%g4950649538%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4950549534%_ _%$%g4950649538%_)))))
                (let ((_%$%val4952149597%_ (reverse _%$%val4951949564%_))
                      (_%$%key4952249599%_ (reverse _%$%key4952049565%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4952149597%_
                                 _%$%key4952249599%_)
                                (foldr (lambda (_%$%g4961849622%_
                                                _%$%g4961949625%_
                                                _%$%g4962049627%_)
                                         (cons (cons _%$%g4961949625%_
                                                     (cons _%$%g4961849622%_
                                                           '()))
                                               _%$%g4962049627%_))
                                       '()
                                       _%$%val4952149597%_
                                       _%$%key4952249599%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4951549557%_
                                             _%$%target4951249551%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4950549534%_
                                           _%$%g4950649538%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4950549534%_ _%$%g4950649538%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4950549534%_ _%$%g4950649538%_))))))
          (declare (not safe))
          (_%$%g4950449630%_ _%$stx49501%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eq|
      (lambda (_%$stx49635%_)
        (let* ((_%$%g4963949668%_
                (lambda (_%$%g4964049664%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4964049664%_)))
               (_%$%g4963849764%_
                (lambda (_%$%g4964049672%_)
                  (if (gx#stx-pair? _%$%g4964049672%_)
                      (let ((_%$%e4964349675%_
                             (gx#syntax-e _%$%g4964049672%_)))
                        (let ((_%$%hd4964449679%_ (##car _%$%e4964349675%_))
                              (_%$%tl4964549682%_ (##cdr _%$%e4964349675%_)))
                          (if (gx#stx-pair/null? _%$%tl4964549682%_)
                              (let ((_g51804_
                                     (gx#syntax-split-splice
                                      _%$%tl4964549682%_
                                      '0)))
                                (begin
                                  (let ((_g51805_
                                         (if (##values? _g51804_)
                                             (##values-length _g51804_)
                                             1)))
                                    (if (not (##fx= _g51805_ 2))
                                        (error "Context expects 2 values"
                                               _g51805_)))
                                  (let ((_%$%target4964649685%_
                                         (##values-ref _g51804_ 0))
                                        (_%$%tl4964849688%_
                                         (##values-ref _g51804_ 1)))
                                    (if (gx#stx-null? _%$%tl4964849688%_)
                                        (letrec ((_%$%loop4964949691%_
                                                  (lambda (_%$%hd4964749695%_
                                                           _%$%val4965349698%_
                                                           _%$%key4965449699%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4964749695%_)
                                                        (let ((_%$%e4965049701%_
                                                               (gx#syntax-e
                                                                _%$%hd4964749695%_)))
                                                          (let ((_%$%lp-hd4965149705%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4965049701%_))
                        (_%$%lp-tl4965249708%_ (##cdr _%$%e4965049701%_)))
                    (if (gx#stx-pair? _%$%lp-hd4965149705%_)
                        (let ((_%$%e4965749711%_
                               (gx#syntax-e _%$%lp-hd4965149705%_)))
                          (let ((_%$%hd4965849715%_ (##car _%$%e4965749711%_))
                                (_%$%tl4965949718%_ (##cdr _%$%e4965749711%_)))
                            (if (gx#stx-pair? _%$%tl4965949718%_)
                                (let ((_%$%e4966049721%_
                                       (gx#syntax-e _%$%tl4965949718%_)))
                                  (let ((_%$%hd4966149725%_
                                         (##car _%$%e4966049721%_))
                                        (_%$%tl4966249728%_
                                         (##cdr _%$%e4966049721%_)))
                                    (if (gx#stx-null? _%$%tl4966249728%_)
                                        (let ((__tmp51807
                                               (cons _%$%hd4966149725%_
                                                     _%$%val4965349698%_))
                                              (__tmp51806
                                               (cons _%$%hd4965849715%_
                                                     _%$%key4965449699%_)))
                                          (declare (not safe))
                                          (_%$%loop4964949691%_
                                           _%$%lp-tl4965249708%_
                                           __tmp51807
                                           __tmp51806))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4963949668%_
                                           _%$%g4964049672%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4963949668%_ _%$%g4964049672%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4963949668%_ _%$%g4964049672%_)))))
                (let ((_%$%val4965549731%_ (reverse _%$%val4965349698%_))
                      (_%$%key4965649733%_ (reverse _%$%key4965449699%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eq)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4965549731%_
                                 _%$%key4965649733%_)
                                (foldr (lambda (_%$%g4975249756%_
                                                _%$%g4975349759%_
                                                _%$%g4975449761%_)
                                         (cons (cons _%$%g4975349759%_
                                                     (cons _%$%g4975249756%_
                                                           '()))
                                               _%$%g4975449761%_))
                                       '()
                                       _%$%val4965549731%_
                                       _%$%key4965649733%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4964949691%_
                                             _%$%target4964649685%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4963949668%_
                                           _%$%g4964049672%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4963949668%_ _%$%g4964049672%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4963949668%_ _%$%g4964049672%_))))))
          (declare (not safe))
          (_%$%g4963849764%_ _%$stx49635%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eqv|
      (lambda (_%$stx49769%_)
        (let* ((_%$%g4977349802%_
                (lambda (_%$%g4977449798%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4977449798%_)))
               (_%$%g4977249898%_
                (lambda (_%$%g4977449806%_)
                  (if (gx#stx-pair? _%$%g4977449806%_)
                      (let ((_%$%e4977749809%_
                             (gx#syntax-e _%$%g4977449806%_)))
                        (let ((_%$%hd4977849813%_ (##car _%$%e4977749809%_))
                              (_%$%tl4977949816%_ (##cdr _%$%e4977749809%_)))
                          (if (gx#stx-pair/null? _%$%tl4977949816%_)
                              (let ((_g51808_
                                     (gx#syntax-split-splice
                                      _%$%tl4977949816%_
                                      '0)))
                                (begin
                                  (let ((_g51809_
                                         (if (##values? _g51808_)
                                             (##values-length _g51808_)
                                             1)))
                                    (if (not (##fx= _g51809_ 2))
                                        (error "Context expects 2 values"
                                               _g51809_)))
                                  (let ((_%$%target4978049819%_
                                         (##values-ref _g51808_ 0))
                                        (_%$%tl4978249822%_
                                         (##values-ref _g51808_ 1)))
                                    (if (gx#stx-null? _%$%tl4978249822%_)
                                        (letrec ((_%$%loop4978349825%_
                                                  (lambda (_%$%hd4978149829%_
                                                           _%$%val4978749832%_
                                                           _%$%key4978849833%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4978149829%_)
                                                        (let ((_%$%e4978449835%_
                                                               (gx#syntax-e
                                                                _%$%hd4978149829%_)))
                                                          (let ((_%$%lp-hd4978549839%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4978449835%_))
                        (_%$%lp-tl4978649842%_ (##cdr _%$%e4978449835%_)))
                    (if (gx#stx-pair? _%$%lp-hd4978549839%_)
                        (let ((_%$%e4979149845%_
                               (gx#syntax-e _%$%lp-hd4978549839%_)))
                          (let ((_%$%hd4979249849%_ (##car _%$%e4979149845%_))
                                (_%$%tl4979349852%_ (##cdr _%$%e4979149845%_)))
                            (if (gx#stx-pair? _%$%tl4979349852%_)
                                (let ((_%$%e4979449855%_
                                       (gx#syntax-e _%$%tl4979349852%_)))
                                  (let ((_%$%hd4979549859%_
                                         (##car _%$%e4979449855%_))
                                        (_%$%tl4979649862%_
                                         (##cdr _%$%e4979449855%_)))
                                    (if (gx#stx-null? _%$%tl4979649862%_)
                                        (let ((__tmp51811
                                               (cons _%$%hd4979549859%_
                                                     _%$%val4978749832%_))
                                              (__tmp51810
                                               (cons _%$%hd4979249849%_
                                                     _%$%key4978849833%_)))
                                          (declare (not safe))
                                          (_%$%loop4978349825%_
                                           _%$%lp-tl4978649842%_
                                           __tmp51811
                                           __tmp51810))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4977349802%_
                                           _%$%g4977449806%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4977349802%_ _%$%g4977449806%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4977349802%_ _%$%g4977449806%_)))))
                (let ((_%$%val4978949865%_ (reverse _%$%val4978749832%_))
                      (_%$%key4979049867%_ (reverse _%$%key4978849833%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eqv)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4978949865%_
                                 _%$%key4979049867%_)
                                (foldr (lambda (_%$%g4988649890%_
                                                _%$%g4988749893%_
                                                _%$%g4988849895%_)
                                         (cons (cons _%$%g4988749893%_
                                                     (cons _%$%g4988649890%_
                                                           '()))
                                               _%$%g4988849895%_))
                                       '()
                                       _%$%val4978949865%_
                                       _%$%key4979049867%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4978349825%_
                                             _%$%target4978049819%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4977349802%_
                                           _%$%g4977449806%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4977349802%_ _%$%g4977449806%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4977349802%_ _%$%g4977449806%_))))))
          (declare (not safe))
          (_%$%g4977249898%_ _%$stx49769%_))))
    (define |gerbil/core/more-sugar[:0:]#~hash-table|
      (lambda (_%stx49903%_)
        (let* ((_%$%g4990649930%_
                (lambda (_%$%g4990749926%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4990749926%_)))
               (_%$%g4990550171%_
                (lambda (_%$%g4990749934%_)
                  (if (gx#stx-pair? _%$%g4990749934%_)
                      (let ((_%$%e4991049937%_
                             (gx#syntax-e _%$%g4990749934%_)))
                        (let ((_%$%hd4991149941%_ (##car _%$%e4991049937%_))
                              (_%$%tl4991249944%_ (##cdr _%$%e4991049937%_)))
                          (if (gx#stx-pair? _%$%tl4991249944%_)
                              (let ((_%$%e4991349947%_
                                     (gx#syntax-e _%$%tl4991249944%_)))
                                (let ((_%$%hd4991449951%_
                                       (##car _%$%e4991349947%_))
                                      (_%$%tl4991549954%_
                                       (##cdr _%$%e4991349947%_)))
                                  (if (gx#stx-pair/null? _%$%tl4991549954%_)
                                      (let ((_g51812_
                                             (gx#syntax-split-splice
                                              _%$%tl4991549954%_
                                              '0)))
                                        (begin
                                          (let ((_g51813_
                                                 (if (##values? _g51812_)
                                                     (##values-length _g51812_)
                                                     1)))
                                            (if (not (##fx= _g51813_ 2))
                                                (error "Context expects 2 values"
                                                       _g51813_)))
                                          (let ((_%$%target4991649957%_
                                                 (##values-ref _g51812_ 0))
                                                (_%$%tl4991849960%_
                                                 (##values-ref _g51812_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4991849960%_)
                                                (letrec ((_%$%loop4991949963%_
                                                          (lambda (_%$%hd4991749967%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%entry4992349970%_)
                    (if (gx#stx-pair? _%$%hd4991749967%_)
                        (let ((_%$%e4992049972%_
                               (gx#syntax-e _%$%hd4991749967%_)))
                          (let ((_%$%lp-hd4992149976%_
                                 (##car _%$%e4992049972%_))
                                (_%$%lp-tl4992249979%_
                                 (##cdr _%$%e4992049972%_)))
                            (let ((__tmp51814
                                   (cons _%$%lp-hd4992149976%_
                                         _%$%entry4992349970%_)))
                              (declare (not safe))
                              (_%$%loop4991949963%_
                               _%$%lp-tl4992249979%_
                               __tmp51814))))
                        (let* ((_%$%entry4992449982%_
                                (reverse _%$%entry4992349970%_))
                               (_%$%g5000550013%_
                                (lambda (_%$%g5000650009%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g5000650009%_)))
                               (_%$%g5000450159%_
                                (lambda (_%$%g5000650017%_)
                                  (let* ((_%$%g5003250058%_
                                          (lambda (_%$%g5003350054%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g5003350054%_)))
                                         (_%$%g5003150147%_
                                          (lambda (_%$%g5003350062%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%g5003350062%_)
                                                (let ((_g51815_
                                                       (gx#syntax-split-splice
                                                        _%$%g5003350062%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51816_
                                                           (if (##values?
                                                                _g51815_)
                                                               (##values-length
                                                                _g51815_)
                                                               1)))
                                                      (if (not (##fx= _g51816_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51816_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target5003650065%_
                                                           (##values-ref
                                                            _g51815_
                                                            0))
                                                          (_%$%tl5003850068%_
                                                           (##values-ref
                                                            _g51815_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5003850068%_)
                                                          (letrec ((_%$%loop5003950071%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd5003750075%_
                                     _%$%val5004350078%_
                                     _%$%key5004450079%_)
                              (if (gx#stx-pair? _%$%hd5003750075%_)
                                  (let ((_%$%e5004050081%_
                                         (gx#syntax-e _%$%hd5003750075%_)))
                                    (let ((_%$%lp-hd5004150085%_
                                           (##car _%$%e5004050081%_))
                                          (_%$%lp-tl5004250088%_
                                           (##cdr _%$%e5004050081%_)))
                                      (if (gx#stx-pair? _%$%lp-hd5004150085%_)
                                          (let ((_%$%e5004750091%_
                                                 (gx#syntax-e
                                                  _%$%lp-hd5004150085%_)))
                                            (let ((_%$%hd5004850095%_
                                                   (##car _%$%e5004750091%_))
                                                  (_%$%tl5004950098%_
                                                   (##cdr _%$%e5004750091%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl5004950098%_)
                                                  (let ((_%$%e5005050101%_
                                                         (gx#syntax-e
                                                          _%$%tl5004950098%_)))
                                                    (let ((_%$%hd5005150105%_
                                                           (##car _%$%e5005050101%_))
                                                          (_%$%tl5005250108%_
                                                           (##cdr _%$%e5005050101%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5005250108%_)
                                                          (let ((__tmp51818
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%hd5005150105%_ _%$%val5004350078%_))
                        (__tmp51817
                         (cons _%$%hd5004850095%_ _%$%key5004450079%_)))
                    (declare (not safe))
                    (_%$%loop5003950071%_
                     _%$%lp-tl5004250088%_
                     __tmp51818
                     __tmp51817))
                  (let ()
                    (declare (not safe))
                    (_%$%g5003250058%_ _%$%g5003350062%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g5003250058%_
                                                     _%$%g5003350062%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5003250058%_
                                             _%$%g5003350062%_)))))
                                  (let ((_%$%val5004550111%_
                                         (reverse _%$%val5004350078%_))
                                        (_%$%key5004650113%_
                                         (reverse _%$%key5004450079%_)))
                                    (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'ht)
                                                      (cons (cons _%$%hd4991449951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons 'size: (cons _%$%g5000650017%_ '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%val5004550111%_
                                                   _%$%key5004650113%_)
                                                  (foldr (lambda (_%$%g5013550139%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g5013650142%_
                          _%$%g5013750144%_)
                   (cons (cons (gx#datum->syntax '#f 'hash-put!)
                               (cons (gx#datum->syntax '#f 'ht)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quasiquote)
                                                 (cons _%$%g5013650142%_ '()))
                                           (cons _%$%g5013550139%_ '()))))
                         _%$%g5013750144%_))
                 (cons (gx#datum->syntax '#f 'ht) '())
                 _%$%val5004550111%_
                 _%$%key5004650113%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ()
                      (declare (not safe))
                      (_%$%loop5003950071%_ _%$%target5003650065%_ '() '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g5003250058%_ _%$%g5003350062%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5003250058%_
                                                   _%$%g5003350062%_)))))
                                         (__tmp51819
                                          (foldr (lambda (_%$%g5015050153%_
                                                          _%$%g5015150156%_)
                                                   (cons _%$%g5015050153%_
                                                         _%$%g5015150156%_))
                                                 '()
                                                 _%$%entry4992449982%_)))
                                    (declare (not safe))
                                    (_%$%g5003150147%_ __tmp51819))))
                               (__tmp51820
                                (gx#stx-length
                                 (foldr (lambda (_%$%g5016250165%_
                                                 _%$%g5016350168%_)
                                          (cons _%$%g5016250165%_
                                                _%$%g5016350168%_))
                                        '()
                                        _%$%entry4992449982%_))))
                          (declare (not safe))
                          (_%$%g5000450159%_ __tmp51820))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4991949963%_
                                                     _%$%target4991649957%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4990649930%_
                                                   _%$%g4990749934%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4990649930%_
                                         _%$%g4990749934%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4990649930%_ _%$%g4990749934%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4990649930%_ _%$%g4990749934%_))))))
          (declare (not safe))
          (_%$%g4990550171%_ _%stx49903%_))))
    (define |gerbil/core/more-sugar[:0:]#@bytes|
      (lambda (_%stx50177%_)
        (let* ((_%$%g5018050194%_
                (lambda (_%$%g5018150190%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5018150190%_)))
               (_%$%g5017950266%_
                (lambda (_%$%g5018150198%_)
                  (if (gx#stx-pair? _%$%g5018150198%_)
                      (let ((_%$%e5018350201%_
                             (gx#syntax-e _%$%g5018150198%_)))
                        (let ((_%$%hd5018450205%_ (##car _%$%e5018350201%_))
                              (_%$%tl5018550208%_ (##cdr _%$%e5018350201%_)))
                          (if (gx#stx-pair? _%$%tl5018550208%_)
                              (let ((_%$%e5018650211%_
                                     (gx#syntax-e _%$%tl5018550208%_)))
                                (let ((_%$%hd5018750215%_
                                       (##car _%$%e5018650211%_))
                                      (_%$%tl5018850218%_
                                       (##cdr _%$%e5018650211%_)))
                                  (if (gx#stx-null? _%$%tl5018850218%_)
                                      (if (gx#stx-string? _%$%hd5018750215%_)
                                          (let* ((_%$%g5023550243%_
                                                  (lambda (_%$%g5023650239%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g5023650239%_)))
                                                 (_%$%g5023450262%_
                                                  (lambda (_%$%g5023650247%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g5023650247%_
                                                                '()))))
                                                 (__tmp51821
                                                  (string->bytes
                                                   (gx#stx-e
                                                    _%$%hd5018750215%_))))
                                            (declare (not safe))
                                            (_%$%g5023450262%_ __tmp51821))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5018050194%_
                                             _%$%g5018150198%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5018050194%_
                                         _%$%g5018150198%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5018050194%_ _%$%g5018150198%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5018050194%_ _%$%g5018150198%_))))))
          (declare (not safe))
          (_%$%g5017950266%_ _%stx50177%_))))
    (define |gerbil/core/more-sugar[:0:]#@eval|
      (lambda (_%stx50270%_)
        (let* ((_%$%g5027350287%_
                (lambda (_%$%g5027450283%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5027450283%_)))
               (_%$%g5027250359%_
                (lambda (_%$%g5027450291%_)
                  (if (gx#stx-pair? _%$%g5027450291%_)
                      (let ((_%$%e5027650294%_
                             (gx#syntax-e _%$%g5027450291%_)))
                        (let ((_%$%hd5027750298%_ (##car _%$%e5027650294%_))
                              (_%$%tl5027850301%_ (##cdr _%$%e5027650294%_)))
                          (if (gx#stx-pair? _%$%tl5027850301%_)
                              (let ((_%$%e5027950304%_
                                     (gx#syntax-e _%$%tl5027850301%_)))
                                (let ((_%$%hd5028050308%_
                                       (##car _%$%e5027950304%_))
                                      (_%$%tl5028150311%_
                                       (##cdr _%$%e5027950304%_)))
                                  (if (gx#stx-null? _%$%tl5028150311%_)
                                      (let* ((_%$%g5032850336%_
                                              (lambda (_%$%g5032950332%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g5032950332%_)))
                                             (_%$%g5032750355%_
                                              (lambda (_%$%g5032950340%_)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%g5032950340%_
                                                            '()))))
                                             (__tmp51822
                                              (gx#eval-syntax+1
                                               _%$%hd5028050308%_)))
                                        (declare (not safe))
                                        (_%$%g5032750355%_ __tmp51822))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5027350287%_
                                         _%$%g5027450291%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5027350287%_ _%$%g5027450291%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5027350287%_ _%$%g5027450291%_))))))
          (declare (not safe))
          (_%$%g5027250359%_ _%stx50270%_))))
    (define |gerbil/core/more-sugar[:0:]#include-js|
      (lambda (_%stx50363%_)
        (let* ((_%$%g5036650380%_
                (lambda (_%$%g5036750376%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5036750376%_)))
               (_%$%g5036550471%_
                (lambda (_%$%g5036750384%_)
                  (if (gx#stx-pair? _%$%g5036750384%_)
                      (let ((_%$%e5036950387%_
                             (gx#syntax-e _%$%g5036750384%_)))
                        (let ((_%$%hd5037050391%_ (##car _%$%e5036950387%_))
                              (_%$%tl5037150394%_ (##cdr _%$%e5036950387%_)))
                          (if (gx#stx-pair? _%$%tl5037150394%_)
                              (let ((_%$%e5037250397%_
                                     (gx#syntax-e _%$%tl5037150394%_)))
                                (let ((_%$%hd5037350401%_
                                       (##car _%$%e5037250397%_))
                                      (_%$%tl5037450404%_
                                       (##cdr _%$%e5037250397%_)))
                                  (if (gx#stx-null? _%$%tl5037450404%_)
                                      (if (gx#stx-string? _%$%hd5037350401%_)
                                          (if (eq? (gx#current-compilation-target)
                                                   'js)
                                              (let* ((_%file50421%_
                                                      (gx#core-resolve-path
                                                       _%$%hd5037350401%_
                                                       (gx#stx-source
                                                        _%stx50363%_)))
                                                     (_%text50424%_
                                                      (read-file-string
                                                       _%file50421%_))
                                                     (_%text50427%_
                                                      (string-join
                                                       (string-split
                                                        _%text50424%_
                                                        '#\@)
                                                       '"@@"))
                                                     (_%expr50430%_
                                                      (string-append
                                                       '"@host2foreign@(\n"
                                                       _%text50427%_
                                                       '"\n)"))
                                                     (_%$%g5043550443%_
                                                      (lambda (_%$%g5043650439%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g5043650439%_)))
                                                     (_%$%g5043450467%_
                                                      (lambda (_%$%g5043650447%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '##inline-host-expression)
                                                              (cons _%$%g5043650447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g5043450467%_
                                                 _%expr50430%_))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"include-js needs the js compilation target"
                                               _%stx50363%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5036650380%_
                                             _%$%g5036750384%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5036650380%_
                                         _%$%g5036750384%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5036650380%_ _%$%g5036750384%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5036650380%_ _%$%g5036750384%_))))))
          (declare (not safe))
          (_%$%g5036550471%_ _%stx50363%_))))
    (define |gerbil/core/more-sugar[:0:]#eval-when-compile|
      (lambda (_%stx50475%_)
        (let* ((_%$%g5047850492%_
                (lambda (_%$%g5047950488%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5047950488%_)))
               (_%$%g5047750533%_
                (lambda (_%$%g5047950496%_)
                  (if (gx#stx-pair? _%$%g5047950496%_)
                      (let ((_%$%e5048150499%_
                             (gx#syntax-e _%$%g5047950496%_)))
                        (let ((_%$%hd5048250503%_ (##car _%$%e5048150499%_))
                              (_%$%tl5048350506%_ (##cdr _%$%e5048150499%_)))
                          (if (gx#stx-pair? _%$%tl5048350506%_)
                              (let ((_%$%e5048450509%_
                                     (gx#syntax-e _%$%tl5048350506%_)))
                                (let ((_%$%hd5048550513%_
                                       (##car _%$%e5048450509%_))
                                      (_%$%tl5048650516%_
                                       (##cdr _%$%e5048450509%_)))
                                  (if (gx#stx-null? _%$%tl5048650516%_)
                                      (let ()
                                        (if (gx#current-expander-compiling?)
                                            (gx#eval-syntax _%$%hd5048550513%_)
                                            '#!void)
                                        (cons (gx#datum->syntax '#f 'void)
                                              '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5047850492%_
                                         _%$%g5047950496%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5047850492%_ _%$%g5047950496%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5047850492%_ _%$%g5047950496%_))))))
          (declare (not safe))
          (_%$%g5047750533%_ _%stx50475%_))))
    (define |gerbil/core/more-sugar[:0:]#with-id|
      (lambda (_%stx50537%_)
        (let* ((_%$%g5054050573%_
                (lambda (_%$%g5054150569%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5054150569%_)))
               (_%$%g5053951078%_
                (lambda (_%$%g5054150577%_)
                  (if (gx#stx-pair? _%$%g5054150577%_)
                      (let ((_%$%e5054450580%_
                             (gx#syntax-e _%$%g5054150577%_)))
                        (let ((_%$%hd5054550584%_ (##car _%$%e5054450580%_))
                              (_%$%tl5054650587%_ (##cdr _%$%e5054450580%_)))
                          (if (gx#stx-pair? _%$%tl5054650587%_)
                              (let ((_%$%e5054750590%_
                                     (gx#syntax-e _%$%tl5054650587%_)))
                                (let ((_%$%hd5054850594%_
                                       (##car _%$%e5054750590%_))
                                      (_%$%tl5054950597%_
                                       (##cdr _%$%e5054750590%_)))
                                  (if (gx#stx-pair/null? _%$%hd5054850594%_)
                                      (let ((_g51823_
                                             (gx#syntax-split-splice
                                              _%$%hd5054850594%_
                                              '0)))
                                        (begin
                                          (let ((_g51824_
                                                 (if (##values? _g51823_)
                                                     (##values-length _g51823_)
                                                     1)))
                                            (if (not (##fx= _g51824_ 2))
                                                (error "Context expects 2 values"
                                                       _g51824_)))
                                          (let ((_%$%target5055050600%_
                                                 (##values-ref _g51823_ 0))
                                                (_%$%tl5055250603%_
                                                 (##values-ref _g51823_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5055250603%_)
                                                (letrec ((_%$%loop5055350606%_
                                                          (lambda (_%$%hd5055150610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause5055750613%_)
                    (if (gx#stx-pair? _%$%hd5055150610%_)
                        (let ((_%$%e5055450615%_
                               (gx#syntax-e _%$%hd5055150610%_)))
                          (let ((_%$%lp-hd5055550619%_
                                 (##car _%$%e5055450615%_))
                                (_%$%lp-tl5055650622%_
                                 (##cdr _%$%e5055450615%_)))
                            (let ((__tmp51825
                                   (cons _%$%lp-hd5055550619%_
                                         _%$%clause5055750613%_)))
                              (declare (not safe))
                              (_%$%loop5055350606%_
                               _%$%lp-tl5055650622%_
                               __tmp51825))))
                        (let ((_%$%clause5055850625%_
                               (reverse _%$%clause5055750613%_)))
                          (if (gx#stx-pair/null? _%$%tl5054950597%_)
                              (let ((_g51826_
                                     (gx#syntax-split-splice
                                      _%$%tl5054950597%_
                                      '0)))
                                (begin
                                  (let ((_g51827_
                                         (if (##values? _g51826_)
                                             (##values-length _g51826_)
                                             1)))
                                    (if (not (##fx= _g51827_ 2))
                                        (error "Context expects 2 values"
                                               _g51827_)))
                                  (let ((_%$%target5055950628%_
                                         (##values-ref _g51826_ 0))
                                        (_%$%tl5056150631%_
                                         (##values-ref _g51826_ 1)))
                                    (if (gx#stx-null? _%$%tl5056150631%_)
                                        (letrec ((_%$%loop5056250634%_
                                                  (lambda (_%$%hd5056050638%_
                                                           _%$%body5056650641%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd5056050638%_)
                                                        (let ((_%$%e5056350643%_
                                                               (gx#syntax-e
                                                                _%$%hd5056050638%_)))
                                                          (let ((_%$%lp-hd5056450647%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5056350643%_))
                        (_%$%lp-tl5056550650%_ (##cdr _%$%e5056350643%_)))
                    (let ((__tmp51828
                           (cons _%$%lp-hd5056450647%_ _%$%body5056650641%_)))
                      (declare (not safe))
                      (_%$%loop5056250634%_
                       _%$%lp-tl5056550650%_
                       __tmp51828))))
                (let* ((_%$%body5056750653%_ (reverse _%$%body5056650641%_))
                       (_%subs51067%_
                        (map (lambda (_%clause50680%_)
                               (let* ((_%__stx5155351555%_ _%clause50680%_)
                                      (_%$%g5068650757%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx5155351555%_))))
                                 (let ((_%__kont5155651557%_
                                        (lambda (_%$%g5068851036%_
                                                 _%$%g5068951038%_)
                                          (cons _%$%g5068951038%_
                                                (gx#syntax-local-temp
                                                 (gx#stx-e
                                                  _%$%g5068851036%_)))))
                                       (_%__kont5155851559%_
                                        (lambda (_%$%g5070250970%_
                                                 _%$%g5070350972%_)
                                          (cons _%$%g5070350972%_
                                                (gx#genident 'local-id))))
                                       (_%__kont5156051561%_
                                        (lambda (_%$%g5071650904%_
                                                 _%$%g5071750906%_)
                                          (cons _%$%g5071750906%_
                                                (gx#syntax-local-introduce
                                                 _%$%g5071650904%_))))
                                       (_%__kont5156251563%_
                                        (lambda (_%$%g5073050822%_
                                                 _%$%g5073150824%_
                                                 _%$%g5073250825%_
                                                 _%$%g5073350826%_)
                                          (cons _%$%g5073350826%_
                                                (gx#stx-identifier
                                                 _%$%g5073250825%_
                                                 (cons _%$%g5073150824%_
                                                       (foldr (lambda (_%$%g5084850851%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g5084950854%_)
                        (cons _%$%g5084850851%_ _%$%g5084950854%_))
                      '()
                      _%$%g5073050822%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let* ((_%__match5168851689%_
                                           (lambda (_%$%e5073450764%_
                                                    _%$%hd5073550768%_
                                                    _%$%tl5073650771%_
                                                    _%$%e5073750774%_
                                                    _%$%hd5073850778%_
                                                    _%$%tl5073950781%_
                                                    _%$%e5074050784%_
                                                    _%$%hd5074150788%_
                                                    _%$%tl5074250791%_
                                                    _%__splice5156451565%_
                                                    _%$%target5074350794%_
                                                    _%$%tl5074550797%_)
                                             (letrec ((_%$%loop5074650800%_
                                                       (lambda (_%$%hd5074450804%_
                                                                _%$%components5075050807%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd5074450804%_)
                                                             (let ((_%$%e5074750809%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd5074450804%_)))
                       (let ((_%$%lp-tl5074950816%_ (##cdr _%$%e5074750809%_))
                             (_%$%lp-hd5074850813%_ (##car _%$%e5074750809%_)))
                         (let ((__tmp51829
                                (cons _%$%lp-hd5074850813%_
                                      _%$%components5075050807%_)))
                           (declare (not safe))
                           (_%$%loop5074650800%_
                            _%$%lp-tl5074950816%_
                            __tmp51829))))
                     (let ((_%$%components5075150819%_
                            (reverse _%$%components5075050807%_)))
                       (let ((_%$%g5073050822%_ _%$%components5075150819%_)
                             (_%$%g5073150824%_ _%$%hd5074150788%_)
                             (_%$%g5073250825%_ _%$%hd5073850778%_)
                             (_%$%g5073350826%_ _%$%hd5073550768%_))
                         (if (gx#identifier? _%$%g5073350826%_)
                             (let ()
                               (declare (not safe))
                               (_%__kont5156251563%_
                                _%$%g5073050822%_
                                _%$%g5073150824%_
                                _%$%g5073250825%_
                                _%$%g5073350826%_))
                             (let ()
                               (declare (not safe))
                               (_%$%g5068650757%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop5074650800%_
                                                  _%$%target5074350794%_
                                                  '())))))
                                          (_%__match5167451675%_
                                           (lambda (_%$%e5073450764%_
                                                    _%$%hd5073550768%_
                                                    _%$%tl5073650771%_
                                                    _%$%e5073750774%_
                                                    _%$%hd5073850778%_
                                                    _%$%tl5073950781%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl5073950781%_)
                                                 (let ((_%$%e5074050784%_
                                                        (gx#syntax-e
                                                         _%$%tl5073950781%_)))
                                                   (let ((_%$%tl5074250791%_
                                                          (##cdr _%$%e5074050784%_))
                                                         (_%$%hd5074150788%_
                                                          (##car _%$%e5074050784%_)))
                                                     (if (gx#stx-pair/null?
                                                          _%$%tl5074250791%_)
                                                         (let ((_%__splice5156451565%_
                                                                (gx#syntax-split-splice->vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl5074250791%_
                         '0)))
                   (let ((_%$%tl5074550797%_
                          (##vector-ref _%__splice5156451565%_ '1))
                         (_%$%target5074350794%_
                          (##vector-ref _%__splice5156451565%_ '0)))
                     (if (gx#stx-null? _%$%tl5074550797%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5168851689%_
                            _%$%e5073450764%_
                            _%$%hd5073550768%_
                            _%$%tl5073650771%_
                            _%$%e5073750774%_
                            _%$%hd5073850778%_
                            _%$%tl5073950781%_
                            _%$%e5074050784%_
                            _%$%hd5074150788%_
                            _%$%tl5074250791%_
                            _%__splice5156451565%_
                            _%$%target5074350794%_
                            _%$%tl5074550797%_))
                         (let () (declare (not safe)) (_%$%g5068650757%_)))))
                 (let () (declare (not safe)) (_%$%g5068650757%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5068650757%_)))))
                                          (_%__match5166251663%_
                                           (lambda (_%$%e5071850864%_
                                                    _%$%hd5071950868%_
                                                    _%$%tl5072050871%_
                                                    _%$%e5072150874%_
                                                    _%$%hd5072250878%_
                                                    _%$%tl5072350881%_
                                                    _%$%e5072450884%_
                                                    _%$%hd5072550888%_
                                                    _%$%tl5072650891%_
                                                    _%$%e5072750894%_
                                                    _%$%hd5072850898%_
                                                    _%$%tl5072950901%_)
                                             (let ((_%$%g5071650904%_
                                                    _%$%hd5072850898%_)
                                                   (_%$%g5071750906%_
                                                    _%$%hd5071950868%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5071750906%_)
                                                        (gx#identifier?
                                                         _%$%g5071650904%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5156051561%_
                                                      _%$%g5071650904%_
                                                      _%$%g5071750906%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5068650757%_))))))
                                          (_%__match5165051651%_
                                           (lambda (_%$%e5071850864%_
                                                    _%$%hd5071950868%_
                                                    _%$%tl5072050871%_
                                                    _%$%e5072150874%_
                                                    _%$%hd5072250878%_
                                                    _%$%tl5072350881%_
                                                    _%$%e5072450884%_
                                                    _%$%hd5072550888%_
                                                    _%$%tl5072650891%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51830_|
                                                  _%$%hd5072550888%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5072650891%_)
                                                     (let ((_%$%e5072750894%_
                                                            (gx#syntax-e
                                                             _%$%tl5072650891%_)))
                                                       (let ((_%$%tl5072950901%_
                                                              (##cdr _%$%e5072750894%_))
                                                             (_%$%hd5072850898%_
                                                              (##car _%$%e5072750894%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5072950901%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5072350881%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5166251663%_
                            _%$%e5071850864%_
                            _%$%hd5071950868%_
                            _%$%tl5072050871%_
                            _%$%e5072150874%_
                            _%$%hd5072250878%_
                            _%$%tl5072350881%_
                            _%$%e5072450884%_
                            _%$%hd5072550888%_
                            _%$%tl5072650891%_
                            _%$%e5072750894%_
                            _%$%hd5072850898%_
                            _%$%tl5072950901%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5167451675%_
                            _%$%e5071850864%_
                            _%$%hd5071950868%_
                            _%$%tl5072050871%_
                            _%$%e5072150874%_
                            _%$%hd5072250878%_
                            _%$%tl5072350881%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5167451675%_
                        _%$%e5071850864%_
                        _%$%hd5071950868%_
                        _%$%tl5072050871%_
                        _%$%e5072150874%_
                        _%$%hd5072250878%_
                        _%$%tl5072350881%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5167451675%_
                                                        _%$%e5071850864%_
                                                        _%$%hd5071950868%_
                                                        _%$%tl5072050871%_
                                                        _%$%e5072150874%_
                                                        _%$%hd5072250878%_
                                                        _%$%tl5072350881%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5167451675%_
                                                    _%$%e5071850864%_
                                                    _%$%hd5071950868%_
                                                    _%$%tl5072050871%_
                                                    _%$%e5072150874%_
                                                    _%$%hd5072250878%_
                                                    _%$%tl5072350881%_)))))
                                          (_%__match5163051631%_
                                           (lambda (_%$%e5070450930%_
                                                    _%$%hd5070550934%_
                                                    _%$%tl5070650937%_
                                                    _%$%e5070750940%_
                                                    _%$%hd5070850944%_
                                                    _%$%tl5070950947%_
                                                    _%$%e5071050950%_
                                                    _%$%hd5071150954%_
                                                    _%$%tl5071250957%_
                                                    _%$%e5071350960%_
                                                    _%$%hd5071450964%_
                                                    _%$%tl5071550967%_)
                                             (let ((_%$%g5070250970%_
                                                    _%$%hd5071450964%_)
                                                   (_%$%g5070350972%_
                                                    _%$%hd5070550934%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5070350972%_)
                                                        (gx#identifier?
                                                         _%$%g5070250970%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5155851559%_
                                                      _%$%g5070250970%_
                                                      _%$%g5070350972%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5068650757%_))))))
                                          (_%__match5161851619%_
                                           (lambda (_%$%e5070450930%_
                                                    _%$%hd5070550934%_
                                                    _%$%tl5070650937%_
                                                    _%$%e5070750940%_
                                                    _%$%hd5070850944%_
                                                    _%$%tl5070950947%_
                                                    _%$%e5071050950%_
                                                    _%$%hd5071150954%_
                                                    _%$%tl5071250957%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51831_|
                                                  _%$%hd5071150954%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5071250957%_)
                                                     (let ((_%$%e5071350960%_
                                                            (gx#syntax-e
                                                             _%$%tl5071250957%_)))
                                                       (let ((_%$%tl5071550967%_
                                                              (##cdr _%$%e5071350960%_))
                                                             (_%$%hd5071450964%_
                                                              (##car _%$%e5071350960%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5071550967%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5070950947%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5163051631%_
                            _%$%e5070450930%_
                            _%$%hd5070550934%_
                            _%$%tl5070650937%_
                            _%$%e5070750940%_
                            _%$%hd5070850944%_
                            _%$%tl5070950947%_
                            _%$%e5071050950%_
                            _%$%hd5071150954%_
                            _%$%tl5071250957%_
                            _%$%e5071350960%_
                            _%$%hd5071450964%_
                            _%$%tl5071550967%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5167451675%_
                            _%$%e5070450930%_
                            _%$%hd5070550934%_
                            _%$%tl5070650937%_
                            _%$%e5070750940%_
                            _%$%hd5070850944%_
                            _%$%tl5070950947%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5167451675%_
                        _%$%e5070450930%_
                        _%$%hd5070550934%_
                        _%$%tl5070650937%_
                        _%$%e5070750940%_
                        _%$%hd5070850944%_
                        _%$%tl5070950947%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5167451675%_
                                                        _%$%e5070450930%_
                                                        _%$%hd5070550934%_
                                                        _%$%tl5070650937%_
                                                        _%$%e5070750940%_
                                                        _%$%hd5070850944%_
                                                        _%$%tl5070950947%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5165051651%_
                                                    _%$%e5070450930%_
                                                    _%$%hd5070550934%_
                                                    _%$%tl5070650937%_
                                                    _%$%e5070750940%_
                                                    _%$%hd5070850944%_
                                                    _%$%tl5070950947%_
                                                    _%$%e5071050950%_
                                                    _%$%hd5071150954%_
                                                    _%$%tl5071250957%_)))))
                                          (_%__match5159851599%_
                                           (lambda (_%$%e5069050996%_
                                                    _%$%hd5069151000%_
                                                    _%$%tl5069251003%_
                                                    _%$%e5069351006%_
                                                    _%$%hd5069451010%_
                                                    _%$%tl5069551013%_
                                                    _%$%e5069651016%_
                                                    _%$%hd5069751020%_
                                                    _%$%tl5069851023%_
                                                    _%$%e5069951026%_
                                                    _%$%hd5070051030%_
                                                    _%$%tl5070151033%_)
                                             (let ((_%$%g5068851036%_
                                                    _%$%hd5070051030%_)
                                                   (_%$%g5068951038%_
                                                    _%$%hd5069151000%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5068951038%_)
                                                        (gx#identifier?
                                                         _%$%g5068851036%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5155651557%_
                                                      _%$%g5068851036%_
                                                      _%$%g5068951038%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5068650757%_)))))))
                                     (if (gx#stx-pair? _%__stx5155351555%_)
                                         (let ((_%$%e5069050996%_
                                                (gx#syntax-e
                                                 _%__stx5155351555%_)))
                                           (let ((_%$%tl5069251003%_
                                                  (##cdr _%$%e5069050996%_))
                                                 (_%$%hd5069151000%_
                                                  (##car _%$%e5069050996%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl5069251003%_)
                                                 (let ((_%$%e5069351006%_
                                                        (gx#syntax-e
                                                         _%$%tl5069251003%_)))
                                                   (let ((_%$%tl5069551013%_
                                                          (##cdr _%$%e5069351006%_))
                                                         (_%$%hd5069451010%_
                                                          (##car _%$%e5069351006%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%hd5069451010%_)
                                                         (let ((_%$%e5069651016%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd5069451010%_)))
                   (let ((_%$%tl5069851023%_ (##cdr _%$%e5069651016%_))
                         (_%$%hd5069751020%_ (##car _%$%e5069651016%_)))
                     (if (gx#identifier? _%$%hd5069751020%_)
                         (if (gx#free-identifier=?
                              |gerbil/core/more-sugar[1]#_g51832_|
                              _%$%hd5069751020%_)
                             (if (gx#stx-pair? _%$%tl5069851023%_)
                                 (let ((_%$%e5069951026%_
                                        (gx#syntax-e _%$%tl5069851023%_)))
                                   (let ((_%$%tl5070151033%_
                                          (##cdr _%$%e5069951026%_))
                                         (_%$%hd5070051030%_
                                          (##car _%$%e5069951026%_)))
                                     (if (gx#stx-null? _%$%tl5070151033%_)
                                         (if (gx#stx-null? _%$%tl5069551013%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5159851599%_
                                                _%$%e5069050996%_
                                                _%$%hd5069151000%_
                                                _%$%tl5069251003%_
                                                _%$%e5069351006%_
                                                _%$%hd5069451010%_
                                                _%$%tl5069551013%_
                                                _%$%e5069651016%_
                                                _%$%hd5069751020%_
                                                _%$%tl5069851023%_
                                                _%$%e5069951026%_
                                                _%$%hd5070051030%_
                                                _%$%tl5070151033%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5167451675%_
                                                _%$%e5069050996%_
                                                _%$%hd5069151000%_
                                                _%$%tl5069251003%_
                                                _%$%e5069351006%_
                                                _%$%hd5069451010%_
                                                _%$%tl5069551013%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%__match5167451675%_
                                            _%$%e5069050996%_
                                            _%$%hd5069151000%_
                                            _%$%tl5069251003%_
                                            _%$%e5069351006%_
                                            _%$%hd5069451010%_
                                            _%$%tl5069551013%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%__match5167451675%_
                                    _%$%e5069050996%_
                                    _%$%hd5069151000%_
                                    _%$%tl5069251003%_
                                    _%$%e5069351006%_
                                    _%$%hd5069451010%_
                                    _%$%tl5069551013%_)))
                             (let ()
                               (declare (not safe))
                               (_%__match5161851619%_
                                _%$%e5069050996%_
                                _%$%hd5069151000%_
                                _%$%tl5069251003%_
                                _%$%e5069351006%_
                                _%$%hd5069451010%_
                                _%$%tl5069551013%_
                                _%$%e5069651016%_
                                _%$%hd5069751020%_
                                _%$%tl5069851023%_)))
                         (let ()
                           (declare (not safe))
                           (_%__match5167451675%_
                            _%$%e5069050996%_
                            _%$%hd5069151000%_
                            _%$%tl5069251003%_
                            _%$%e5069351006%_
                            _%$%hd5069451010%_
                            _%$%tl5069551013%_)))))
                 (let ()
                   (declare (not safe))
                   (_%__match5167451675%_
                    _%$%e5069050996%_
                    _%$%hd5069151000%_
                    _%$%tl5069251003%_
                    _%$%e5069351006%_
                    _%$%hd5069451010%_
                    _%$%tl5069551013%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5068650757%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g5068650757%_)))))))
                             (gx#syntax->list
                              (foldr (lambda (_%$%g5105851061%_
                                              _%$%g5105951064%_)
                                       (cons _%$%g5105851061%_
                                             _%$%g5105951064%_))
                                     '()
                                     _%$%clause5055850625%_)))))
                  (|gerbil/core/more-sugar[1]#stx-substitute__0|
                   _%subs51067%_
                   (cons (gx#datum->syntax '#f 'begin)
                         (foldr (lambda (_%$%g5106951072%_ _%$%g5107051075%_)
                                  (cons _%$%g5106951072%_ _%$%g5107051075%_))
                                '()
                                _%$%body5056750653%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop5056250634%_
                                             _%$%target5055950628%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5054050573%_
                                           _%$%g5054150577%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5054050573%_ _%$%g5054150577%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5055350606%_
                                                     _%$%target5055050600%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5054050573%_
                                                   _%$%g5054150577%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5054050573%_
                                         _%$%g5054150577%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5054050573%_ _%$%g5054150577%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5054050573%_ _%$%g5054150577%_))))))
          (declare (not safe))
          (_%$%g5053951078%_ _%stx50537%_))))))
