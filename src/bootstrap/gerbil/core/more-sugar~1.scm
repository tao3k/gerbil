(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/more-sugar[1]#_g51549_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51563_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51565_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51568_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51570_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51601_|
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51602_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51603_|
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
      (lambda _%$args45923%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setq-macro::t|
               _%$args45923%_)))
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
      (lambda _%$args45919%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setf-macro::t|
               _%$args45919%_)))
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
      (lambda (_%stx45916%_)
        (if (gx#identifier? _%stx45916%_)
            (let ((__tmp51466 (gx#syntax-local-value _%stx45916%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setf-macro::t|
               __tmp51466))
            '#f)))
    (define |gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
      (lambda (_%stx45913%_)
        (if (gx#identifier? _%stx45913%_)
            (let ((__tmp51467 (gx#syntax-local-value _%stx45913%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setq-macro::t|
               __tmp51467))
            '#f)))
    (define |gerbil/core/more-sugar[1]#expand-set!|
      (lambda (_%stx45540%_)
        (let* ((_%__stx5085950861%_ _%stx45540%_)
               (_%$%g4554645609%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5085950861%_))))
          (let ((_%__kont5086250863%_
                 (lambda (_%$%g4554845890%_ _%$%g4554945892%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4554945892%_)
                    _%stx45540%_)))
                (_%__kont5086450865%_
                 (lambda (_%$%g4556245779%_
                          _%$%g4556345781%_
                          _%$%g4556445782%_)
                   (let* ((_%$%g4580445812%_
                           (lambda (_%$%g4580545808%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g4580545808%_)))
                          (_%$%g4580345839%_
                           (lambda (_%$%g4580545816%_)
                             (cons _%$%g4580545816%_
                                   (foldr (lambda (_%$%g4583045833%_
                                                   _%$%g4583145836%_)
                                            (cons _%$%g4583045833%_
                                                  _%$%g4583145836%_))
                                          (cons _%$%g4556245779%_ '())
                                          _%$%g4556345781%_))))
                          (__tmp51468
                           (gx#stx-identifier
                            _%$%g4556445782%_
                            _%$%g4556445782%_
                            '"-set!")))
                     (declare (not safe))
                     (_%$%g4580345839%_ __tmp51468))))
                (_%__kont5086850869%_
                 (lambda (_%$%g4558645691%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4558645691%_)
                    _%stx45540%_)))
                (_%__kont5087050871%_
                 (lambda (_%$%g4559345646%_ _%$%g4559445648%_)
                   (cons (gx#datum->syntax '#f '%#set!)
                         (cons _%$%g4559445648%_
                               (cons _%$%g4559345646%_ '()))))))
            (let* ((_%__match5095650957%_
                    (lambda (_%$%e4559545616%_
                             _%$%hd4559645620%_
                             _%$%tl4559745623%_
                             _%$%e4559845626%_
                             _%$%hd4559945630%_
                             _%$%tl4560045633%_
                             _%$%e4560145636%_
                             _%$%hd4560245640%_
                             _%$%tl4560345643%_)
                      (let ((_%$%g4559345646%_ _%$%hd4560245640%_)
                            (_%$%g4559445648%_ _%$%hd4559945630%_))
                        (if (gx#identifier? _%$%g4559445648%_)
                            (_%__kont5087050871%_
                             _%$%g4559345646%_
                             _%$%g4559445648%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g4554645609%_))))))
                   (_%__match5094850949%_
                    (lambda (_%$%e4559545616%_
                             _%$%hd4559645620%_
                             _%$%tl4559745623%_
                             _%$%e4559845626%_
                             _%$%hd4559945630%_
                             _%$%tl4560045633%_)
                      (if (gx#stx-pair? _%$%tl4560045633%_)
                          (let ((_%$%e4560145636%_
                                 (gx#syntax-e _%$%tl4560045633%_)))
                            (let ((_%$%tl4560345643%_
                                   (##cdr _%$%e4560145636%_))
                                  (_%$%hd4560245640%_
                                   (##car _%$%e4560145636%_)))
                              (if (gx#stx-null? _%$%tl4560345643%_)
                                  (_%__match5095650957%_
                                   _%$%e4559545616%_
                                   _%$%hd4559645620%_
                                   _%$%tl4559745623%_
                                   _%$%e4559845626%_
                                   _%$%hd4559945630%_
                                   _%$%tl4560045633%_
                                   _%$%e4560145636%_
                                   _%$%hd4560245640%_
                                   _%$%tl4560345643%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4554645609%_)))))
                          (let () (declare (not safe)) (_%$%g4554645609%_)))))
                   (_%__match5093650937%_
                    (lambda (_%$%e4558745671%_
                             _%$%hd4558845675%_
                             _%$%tl4558945678%_
                             _%$%e4559045681%_
                             _%$%hd4559145685%_
                             _%$%tl4559245688%_)
                      (let ((_%$%g4558645691%_ _%$%hd4559145685%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
                             _%$%g4558645691%_)
                            (_%__kont5086850869%_ _%$%g4558645691%_)
                            (_%__match5094850949%_
                             _%$%e4558745671%_
                             _%$%hd4558845675%_
                             _%$%tl4558945678%_
                             _%$%e4559045681%_
                             _%$%hd4559145685%_
                             _%$%tl4559245688%_)))))
                   (_%__match5092450925%_
                    (lambda (_%$%e4556545711%_
                             _%$%hd4556645715%_
                             _%$%tl4556745718%_
                             _%$%e4556845721%_
                             _%$%hd4556945725%_
                             _%$%tl4557045728%_
                             _%$%e4557145731%_
                             _%$%hd4557245735%_
                             _%$%tl4557345738%_
                             _%__splice5086650867%_
                             _%$%target4557445741%_
                             _%$%tl4557645744%_)
                      (letrec ((_%$%loop4557745747%_
                                (lambda (_%$%hd4557545751%_
                                         _%$%arg4558145754%_)
                                  (if (gx#stx-pair? _%$%hd4557545751%_)
                                      (let ((_%$%e4557845756%_
                                             (gx#syntax-e _%$%hd4557545751%_)))
                                        (let ((_%$%lp-tl4558045763%_
                                               (##cdr _%$%e4557845756%_))
                                              (_%$%lp-hd4557945760%_
                                               (##car _%$%e4557845756%_)))
                                          (let ((__tmp51469
                                                 (cons _%$%lp-hd4557945760%_
                                                       _%$%arg4558145754%_)))
                                            (declare (not safe))
                                            (_%$%loop4557745747%_
                                             _%$%lp-tl4558045763%_
                                             __tmp51469))))
                                      (let ((_%$%arg4558245766%_
                                             (reverse _%$%arg4558145754%_)))
                                        (if (gx#stx-pair? _%$%tl4557045728%_)
                                            (let ((_%$%e4558345769%_
                                                   (gx#syntax-e
                                                    _%$%tl4557045728%_)))
                                              (let ((_%$%tl4558545776%_
                                                     (##cdr _%$%e4558345769%_))
                                                    (_%$%hd4558445773%_
                                                     (##car _%$%e4558345769%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4558545776%_)
                                                    (let ((_%$%g4556245779%_
                                                           _%$%hd4558445773%_)
                                                          (_%$%g4556345781%_
                                                           _%$%arg4558245766%_)
                                                          (_%$%g4556445782%_
                                                           _%$%hd4557245735%_))
                                                      (if (gx#identifier?
                                                           _%$%g4556445782%_)
                                                          (_%__kont5086450865%_
                                                           _%$%g4556245779%_
                                                           _%$%g4556345781%_
                                                           _%$%g4556445782%_)
                                                          (_%__match5093650937%_
                                                           _%$%e4556545711%_
                                                           _%$%hd4556645715%_
                                                           _%$%tl4556745718%_
                                                           _%$%e4556845721%_
                                                           _%$%hd4556945725%_
                                                           _%$%tl4557045728%_)))
                                                    (_%__match5093650937%_
                                                     _%$%e4556545711%_
                                                     _%$%hd4556645715%_
                                                     _%$%tl4556745718%_
                                                     _%$%e4556845721%_
                                                     _%$%hd4556945725%_
                                                     _%$%tl4557045728%_))))
                                            (_%__match5093650937%_
                                             _%$%e4556545711%_
                                             _%$%hd4556645715%_
                                             _%$%tl4556745718%_
                                             _%$%e4556845721%_
                                             _%$%hd4556945725%_
                                             _%$%tl4557045728%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4557745747%_ _%$%target4557445741%_ '())))))
                   (_%__match5091650917%_
                    (lambda (_%$%e4556545711%_
                             _%$%hd4556645715%_
                             _%$%tl4556745718%_
                             _%$%e4556845721%_
                             _%$%hd4556945725%_
                             _%$%tl4557045728%_
                             _%$%e4557145731%_
                             _%$%hd4557245735%_
                             _%$%tl4557345738%_)
                      (if (gx#stx-pair/null? _%$%tl4557345738%_)
                          (let ((_%__splice5086650867%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4557345738%_
                                  '0)))
                            (let ((_%$%tl4557645744%_
                                   (##vector-ref _%__splice5086650867%_ '1))
                                  (_%$%target4557445741%_
                                   (##vector-ref _%__splice5086650867%_ '0)))
                              (if (gx#stx-null? _%$%tl4557645744%_)
                                  (_%__match5092450925%_
                                   _%$%e4556545711%_
                                   _%$%hd4556645715%_
                                   _%$%tl4556745718%_
                                   _%$%e4556845721%_
                                   _%$%hd4556945725%_
                                   _%$%tl4557045728%_
                                   _%$%e4557145731%_
                                   _%$%hd4557245735%_
                                   _%$%tl4557345738%_
                                   _%__splice5086650867%_
                                   _%$%target4557445741%_
                                   _%$%tl4557645744%_)
                                  (_%__match5093650937%_
                                   _%$%e4556545711%_
                                   _%$%hd4556645715%_
                                   _%$%tl4556745718%_
                                   _%$%e4556845721%_
                                   _%$%hd4556945725%_
                                   _%$%tl4557045728%_))))
                          (_%__match5093650937%_
                           _%$%e4556545711%_
                           _%$%hd4556645715%_
                           _%$%tl4556745718%_
                           _%$%e4556845721%_
                           _%$%hd4556945725%_
                           _%$%tl4557045728%_))))
                   (_%__match5089850899%_
                    (lambda (_%$%e4555045850%_
                             _%$%hd4555145854%_
                             _%$%tl4555245857%_
                             _%$%e4555345860%_
                             _%$%hd4555445864%_
                             _%$%tl4555545867%_
                             _%$%e4555645870%_
                             _%$%hd4555745874%_
                             _%$%tl4555845877%_
                             _%$%e4555945880%_
                             _%$%hd4556045884%_
                             _%$%tl4556145887%_)
                      (let ((_%$%g4554845890%_ _%$%hd4556045884%_)
                            (_%$%g4554945892%_ _%$%hd4555745874%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
                             _%$%g4554945892%_)
                            (_%__kont5086250863%_
                             _%$%g4554845890%_
                             _%$%g4554945892%_)
                            (_%__match5091650917%_
                             _%$%e4555045850%_
                             _%$%hd4555145854%_
                             _%$%tl4555245857%_
                             _%$%e4555345860%_
                             _%$%hd4555445864%_
                             _%$%tl4555545867%_
                             _%$%e4555645870%_
                             _%$%hd4555745874%_
                             _%$%tl4555845877%_))))))
              (if (gx#stx-pair? _%__stx5085950861%_)
                  (let ((_%$%e4555045850%_ (gx#syntax-e _%__stx5085950861%_)))
                    (let ((_%$%tl4555245857%_ (##cdr _%$%e4555045850%_))
                          (_%$%hd4555145854%_ (##car _%$%e4555045850%_)))
                      (if (gx#stx-pair? _%$%tl4555245857%_)
                          (let ((_%$%e4555345860%_
                                 (gx#syntax-e _%$%tl4555245857%_)))
                            (let ((_%$%tl4555545867%_
                                   (##cdr _%$%e4555345860%_))
                                  (_%$%hd4555445864%_
                                   (##car _%$%e4555345860%_)))
                              (if (gx#stx-pair? _%$%hd4555445864%_)
                                  (let ((_%$%e4555645870%_
                                         (gx#syntax-e _%$%hd4555445864%_)))
                                    (let ((_%$%tl4555845877%_
                                           (##cdr _%$%e4555645870%_))
                                          (_%$%hd4555745874%_
                                           (##car _%$%e4555645870%_)))
                                      (if (gx#stx-pair? _%$%tl4555545867%_)
                                          (let ((_%$%e4555945880%_
                                                 (gx#syntax-e
                                                  _%$%tl4555545867%_)))
                                            (let ((_%$%tl4556145887%_
                                                   (##cdr _%$%e4555945880%_))
                                                  (_%$%hd4556045884%_
                                                   (##car _%$%e4555945880%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4556145887%_)
                                                  (_%__match5089850899%_
                                                   _%$%e4555045850%_
                                                   _%$%hd4555145854%_
                                                   _%$%tl4555245857%_
                                                   _%$%e4555345860%_
                                                   _%$%hd4555445864%_
                                                   _%$%tl4555545867%_
                                                   _%$%e4555645870%_
                                                   _%$%hd4555745874%_
                                                   _%$%tl4555845877%_
                                                   _%$%e4555945880%_
                                                   _%$%hd4556045884%_
                                                   _%$%tl4556145887%_)
                                                  (_%__match5091650917%_
                                                   _%$%e4555045850%_
                                                   _%$%hd4555145854%_
                                                   _%$%tl4555245857%_
                                                   _%$%e4555345860%_
                                                   _%$%hd4555445864%_
                                                   _%$%tl4555545867%_
                                                   _%$%e4555645870%_
                                                   _%$%hd4555745874%_
                                                   _%$%tl4555845877%_))))
                                          (_%__match5091650917%_
                                           _%$%e4555045850%_
                                           _%$%hd4555145854%_
                                           _%$%tl4555245857%_
                                           _%$%e4555345860%_
                                           _%$%hd4555445864%_
                                           _%$%tl4555545867%_
                                           _%$%e4555645870%_
                                           _%$%hd4555745874%_
                                           _%$%tl4555845877%_))))
                                  (_%__match5093650937%_
                                   _%$%e4555045850%_
                                   _%$%hd4555145854%_
                                   _%$%tl4555245857%_
                                   _%$%e4555345860%_
                                   _%$%hd4555445864%_
                                   _%$%tl4555545867%_))))
                          (let () (declare (not safe)) (_%$%g4554645609%_)))))
                  (let () (declare (not safe)) (_%$%g4554645609%_))))))))
    (define |gerbil/core/more-sugar[1]#stx-re-source|
      (lambda (_%stx45536%_ _%src45538%_)
        (if (gx#identifier? _%stx45536%_)
            _%stx45536%_
            (gx#stx-wrap-source
             (gx#syntax-e _%stx45536%_)
             (gx#stx-source _%src45538%_)))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__%|
      (lambda (_%subs45493%_ _%stx45495%_ _%id=?45496%_)
        (let _%recur45498%_ ((_%stx45501%_ _%stx45495%_))
          (if (gx#identifier? _%stx45501%_)
              (let ((_%$e45506%_
                     (assoc _%stx45501%_ _%subs45493%_ _%id=?45496%_)))
                (if _%$e45506%_ (##cdr _%$e45506%_) _%stx45501%_))
              (if (gx#stx-pair? _%stx45501%_)
                  (|gerbil/core/more-sugar[1]#stx-re-source|
                   (cons (let ((__tmp51470 (gx#stx-car _%stx45501%_)))
                           (declare (not safe))
                           (_%recur45498%_ __tmp51470))
                         (let ((__tmp51471 (gx#stx-cdr _%stx45501%_)))
                           (declare (not safe))
                           (_%recur45498%_ __tmp51471)))
                   _%stx45501%_)
                  (if (gx#stx-vector? _%stx45501%_)
                      (|gerbil/core/more-sugar[1]#stx-re-source|
                       (vector-map _%recur45498%_ (gx#syntax-e _%stx45501%_))
                       _%stx45501%_)
                      (if (gx#stx-box? _%stx45501%_)
                          (|gerbil/core/more-sugar[1]#stx-re-source|
                           (box (let ((__tmp51472
                                       (unbox (gx#syntax-e _%stx45501%_))))
                                  (declare (not safe))
                                  (_%recur45498%_ __tmp51472)))
                           _%stx45501%_)
                          _%stx45501%_)))))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__0|
      (lambda (_%subs45524%_ _%stx45526%_)
        (let ((_%id=?45528%_ gx#bound-identifier=?))
          (|gerbil/core/more-sugar[1]#stx-substitute__%|
           _%subs45524%_
           _%stx45526%_
           _%id=?45528%_))))
    (define |gerbil/core/more-sugar[1]#stx-substitute|
      (lambda (_g51473_ _g51474_ #!optional (_g51475_ '#!missing-argument))
        (cond ((##eq? _g51475_ '#!missing-argument)
               (|gerbil/core/more-sugar[1]#stx-substitute__0|
                _g51473_
                _g51474_))
              (else
               (|gerbil/core/more-sugar[1]#stx-substitute__%|
                _g51473_
                _g51474_
                _g51475_)))))
    (define |gerbil/core/more-sugar[:0:]#set!|
      (lambda (_%stx45930%_)
        (|gerbil/core/more-sugar[1]#expand-set!| _%stx45930%_)))
    (define |gerbil/core/more-sugar[:0:]#values-set!|
      (lambda (_%stx45933%_)
        (let* ((_%$%g4593645960%_
                (lambda (_%$%g4593745956%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4593745956%_)))
               (_%$%g4593546134%_
                (lambda (_%$%g4593745964%_)
                  (if (gx#stx-pair? _%$%g4593745964%_)
                      (let ((_%$%e4594045967%_
                             (gx#syntax-e _%$%g4593745964%_)))
                        (let ((_%$%hd4594145971%_ (##car _%$%e4594045967%_))
                              (_%$%tl4594245974%_ (##cdr _%$%e4594045967%_)))
                          (if (gx#stx-pair/null? _%$%tl4594245974%_)
                              (if (fx>= (gx#stx-length _%$%tl4594245974%_) '1)
                                  (let ((_g51476_
                                         (gx#syntax-split-splice
                                          _%$%tl4594245974%_
                                          '1)))
                                    (begin
                                      (let ((_g51477_
                                             (if (##values? _g51476_)
                                                 (##values-length _g51476_)
                                                 1)))
                                        (if (not (##fx= _g51477_ 2))
                                            (error "Context expects 2 values"
                                                   _g51477_)))
                                      (let ((_%$%target4594345977%_
                                             (##values-ref _g51476_ 0))
                                            (_%$%tl4594545980%_
                                             (##values-ref _g51476_ 1)))
                                        (if (gx#stx-pair? _%$%tl4594545980%_)
                                            (let ((_%$%e4595245983%_
                                                   (gx#syntax-e
                                                    _%$%tl4594545980%_)))
                                              (let ((_%$%hd4595345987%_
                                                     (##car _%$%e4595245983%_))
                                                    (_%$%tl4595445990%_
                                                     (##cdr _%$%e4595245983%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4595445990%_)
                                                    (letrec ((_%$%loop4594645993%_
                                                              (lambda (_%$%hd4594445997%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tgt4595046000%_)
                        (if (gx#stx-pair? _%$%hd4594445997%_)
                            (let ((_%$%e4594746002%_
                                   (gx#syntax-e _%$%hd4594445997%_)))
                              (let ((_%$%lp-hd4594846006%_
                                     (##car _%$%e4594746002%_))
                                    (_%$%lp-tl4594946009%_
                                     (##cdr _%$%e4594746002%_)))
                                (let ((__tmp51478
                                       (cons _%$%lp-hd4594846006%_
                                             _%$%tgt4595046000%_)))
                                  (declare (not safe))
                                  (_%$%loop4594645993%_
                                   _%$%lp-tl4594946009%_
                                   __tmp51478))))
                            (let* ((_%$%tgt4595146012%_
                                    (reverse _%$%tgt4595046000%_))
                                   (_%$%g4603546052%_
                                    (lambda (_%$%g4603646048%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g4603646048%_)))
                                   (_%$%g4603446122%_
                                    (lambda (_%$%g4603646056%_)
                                      (if (gx#stx-pair/null? _%$%g4603646056%_)
                                          (let ((_g51479_
                                                 (gx#syntax-split-splice
                                                  _%$%g4603646056%_
                                                  '0)))
                                            (begin
                                              (let ((_g51480_
                                                     (if (##values? _g51479_)
                                                         (##values-length
                                                          _g51479_)
                                                         1)))
                                                (if (not (##fx= _g51480_ 2))
                                                    (error "Context expects 2 values"
                                                           _g51480_)))
                                              (let ((_%$%target4603846059%_
                                                     (##values-ref _g51479_ 0))
                                                    (_%$%tl4604046062%_
                                                     (##values-ref
                                                      _g51479_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl4604046062%_)
                                                    (letrec ((_%$%loop4604146065%_
                                                              (lambda (_%$%hd4603946069%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%$e4604546072%_)
                        (if (gx#stx-pair? _%$%hd4603946069%_)
                            (let ((_%$%e4604246074%_
                                   (gx#syntax-e _%$%hd4603946069%_)))
                              (let ((_%$%lp-hd4604346078%_
                                     (##car _%$%e4604246074%_))
                                    (_%$%lp-tl4604446081%_
                                     (##cdr _%$%e4604246074%_)))
                                (let ((__tmp51481
                                       (cons _%$%lp-hd4604346078%_
                                             _%$%$e4604546072%_)))
                                  (declare (not safe))
                                  (_%$%loop4604146065%_
                                   _%$%lp-tl4604446081%_
                                   __tmp51481))))
                            (let ((_%$%$e4604646084%_
                                   (reverse _%$%$e4604546072%_)))
                              (cons (gx#datum->syntax '#f 'let-values)
                                    (cons (cons (cons (foldr (lambda (_%$%g4610246108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4610346111%_)
                       (cons _%$%g4610246108%_ _%$%g4610346111%_))
                     '()
                     _%$%$e4604646084%_)
              (cons _%$%hd4595345987%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%$e4604646084%_
                                             _%$%tgt4595146012%_)
                                            (foldr (lambda (_%$%g4610446114%_
                                                            _%$%g4610546117%_
                                                            _%$%g4610646119%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'set!)
                         (cons _%$%g4610546117%_ (cons _%$%g4610446114%_ '())))
                   _%$%g4610646119%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%$e4604646084%_
                                                   _%$%tgt4595146012%_)))))))))
              (let ()
                (declare (not safe))
                (_%$%loop4604146065%_ _%$%target4603846059%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4603546052%_
                                                       _%$%g4603646056%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4603546052%_
                                             _%$%g4603646056%_)))))
                                   (__tmp51482
                                    (gx#gentemps
                                     (foldr (lambda (_%$%g4612546128%_
                                                     _%$%g4612646131%_)
                                              (cons _%$%g4612546128%_
                                                    _%$%g4612646131%_))
                                            '()
                                            _%$%tgt4595146012%_))))
                              (declare (not safe))
                              (_%$%g4603446122%_ __tmp51482))))))
              (let ()
                (declare (not safe))
                (_%$%loop4594645993%_ _%$%target4594345977%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4593645960%_
                                                       _%$%g4593745964%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4593645960%_
                                               _%$%g4593745964%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4593645960%_ _%$%g4593745964%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g4593645960%_ _%$%g4593745964%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4593645960%_ _%$%g4593745964%_))))))
          (declare (not safe))
          (_%$%g4593546134%_ _%stx45933%_))))
    (define |gerbil/core/more-sugar[:0:]#parameterize|
      (lambda (_%$stx46140%_)
        (let* ((_%__stx5095950961%_ _%$stx46140%_)
               (_%$%g4614646234%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5095950961%_))))
          (let ((_%__kont5096250963%_
                 (lambda (_%$%g4614846574%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g4659046593%_
                                               _%$%g4659146596%_)
                                        (cons _%$%g4659046593%_
                                              _%$%g4659146596%_))
                                      '()
                                      _%$%g4614846574%_)))))
                (_%__kont5096650967%_
                 (lambda (_%$%g4616446484%_
                          _%$%g4616546486%_
                          _%$%g4616646487%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (foldr (lambda (_%$%g4651046513%_
                                                           _%$%g4651146516%_)
                                                    (cons _%$%g4651046513%_
                                                          _%$%g4651146516%_))
                                                  '()
                                                  _%$%g4616446484%_)))
                               (cons _%$%g4616646487%_
                                     (cons _%$%g4616546486%_ '()))))))
                (_%__kont5097050971%_
                 (lambda (_%$%g4619146347%_
                          _%$%g4619246349%_
                          _%$%g4619346350%_
                          _%$%g4619446351%_
                          _%$%g4619546352%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (cons (cons _%$%g4619546352%_
                                                       (cons (foldr (lambda (_%$%g4638246387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g4638346390%_)
                              (cons _%$%g4638246387%_ _%$%g4638346390%_))
                            '()
                            _%$%g4619246349%_)
                     (foldr (lambda (_%$%g4638446393%_ _%$%g4638546396%_)
                              (cons _%$%g4638446393%_ _%$%g4638546396%_))
                            '()
                            _%$%g4619146347%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons _%$%g4619446351%_
                                     (cons _%$%g4619346350%_ '())))))))
            (let* ((_%__match5108051081%_
                    (lambda (_%$%e4619646241%_
                             _%$%hd4619746245%_
                             _%$%tl4619846248%_
                             _%$%e4619946251%_
                             _%$%hd4620046255%_
                             _%$%tl4620146258%_
                             _%$%e4620246261%_
                             _%$%hd4620346265%_
                             _%$%tl4620446268%_
                             _%$%e4620546271%_
                             _%$%hd4620646275%_
                             _%$%tl4620746278%_
                             _%$%e4620846281%_
                             _%$%hd4620946285%_
                             _%$%tl4621046288%_
                             _%__splice5097250973%_
                             _%$%target4621146291%_
                             _%$%tl4621346294%_)
                      (letrec ((_%$%loop4621446297%_
                                (lambda (_%$%hd4621246301%_
                                         _%$%rest4621846304%_)
                                  (if (gx#stx-pair? _%$%hd4621246301%_)
                                      (let ((_%$%e4621546306%_
                                             (gx#syntax-e _%$%hd4621246301%_)))
                                        (let ((_%$%lp-tl4621746313%_
                                               (##cdr _%$%e4621546306%_))
                                              (_%$%lp-hd4621646310%_
                                               (##car _%$%e4621546306%_)))
                                          (let ((__tmp51483
                                                 (cons _%$%lp-hd4621646310%_
                                                       _%$%rest4621846304%_)))
                                            (declare (not safe))
                                            (_%$%loop4621446297%_
                                             _%$%lp-tl4621746313%_
                                             __tmp51483))))
                                      (let ((_%$%rest4621946316%_
                                             (reverse _%$%rest4621846304%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl4620146258%_)
                                            (let ((_%__splice5097450975%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl4620146258%_
                                                    '0)))
                                              (let ((_%$%tl4622246322%_
                                                     (##vector-ref
                                                      _%__splice5097450975%_
                                                      '1))
                                                    (_%$%target4622046319%_
                                                     (##vector-ref
                                                      _%__splice5097450975%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl4622246322%_)
                                                    (letrec ((_%$%loop4622346325%_
                                                              (lambda (_%$%hd4622146329%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body4622746332%_)
                        (if (gx#stx-pair? _%$%hd4622146329%_)
                            (let ((_%$%e4622446334%_
                                   (gx#syntax-e _%$%hd4622146329%_)))
                              (let ((_%$%lp-tl4622646341%_
                                     (##cdr _%$%e4622446334%_))
                                    (_%$%lp-hd4622546338%_
                                     (##car _%$%e4622446334%_)))
                                (let ((__tmp51484
                                       (cons _%$%lp-hd4622546338%_
                                             _%$%body4622746332%_)))
                                  (declare (not safe))
                                  (_%$%loop4622346325%_
                                   _%$%lp-tl4622646341%_
                                   __tmp51484))))
                            (let ((_%$%body4622846344%_
                                   (reverse _%$%body4622746332%_)))
                              (_%__kont5097050971%_
                               _%$%body4622846344%_
                               _%$%rest4621946316%_
                               _%$%hd4620946285%_
                               _%$%hd4620646275%_
                               _%$%hd4619746245%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop4622346325%_ _%$%target4622046319%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4614646234%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4614646234%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4621446297%_ _%$%target4621146291%_ '())))))
                   (_%__match5107251073%_
                    (lambda (_%$%e4619646241%_
                             _%$%hd4619746245%_
                             _%$%tl4619846248%_
                             _%$%e4619946251%_
                             _%$%hd4620046255%_
                             _%$%tl4620146258%_
                             _%$%e4620246261%_
                             _%$%hd4620346265%_
                             _%$%tl4620446268%_
                             _%$%e4620546271%_
                             _%$%hd4620646275%_
                             _%$%tl4620746278%_
                             _%$%e4620846281%_
                             _%$%hd4620946285%_
                             _%$%tl4621046288%_)
                      (if (gx#stx-pair/null? _%$%tl4620446268%_)
                          (let ((_%__splice5097250973%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4620446268%_
                                  '0)))
                            (let ((_%$%tl4621346294%_
                                   (##vector-ref _%__splice5097250973%_ '1))
                                  (_%$%target4621146291%_
                                   (##vector-ref _%__splice5097250973%_ '0)))
                              (if (gx#stx-null? _%$%tl4621346294%_)
                                  (_%__match5108051081%_
                                   _%$%e4619646241%_
                                   _%$%hd4619746245%_
                                   _%$%tl4619846248%_
                                   _%$%e4619946251%_
                                   _%$%hd4620046255%_
                                   _%$%tl4620146258%_
                                   _%$%e4620246261%_
                                   _%$%hd4620346265%_
                                   _%$%tl4620446268%_
                                   _%$%e4620546271%_
                                   _%$%hd4620646275%_
                                   _%$%tl4620746278%_
                                   _%$%e4620846281%_
                                   _%$%hd4620946285%_
                                   _%$%tl4621046288%_
                                   _%__splice5097250973%_
                                   _%$%target4621146291%_
                                   _%$%tl4621346294%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4614646234%_)))))
                          (let () (declare (not safe)) (_%$%g4614646234%_)))))
                   (_%__match5104051041%_
                    (lambda (_%$%e4616746406%_
                             _%$%hd4616846410%_
                             _%$%tl4616946413%_
                             _%$%e4617046416%_
                             _%$%hd4617146420%_
                             _%$%tl4617246423%_
                             _%$%e4617346426%_
                             _%$%hd4617446430%_
                             _%$%tl4617546433%_
                             _%$%e4617646436%_
                             _%$%hd4617746440%_
                             _%$%tl4617846443%_
                             _%$%e4617946446%_
                             _%$%hd4618046450%_
                             _%$%tl4618146453%_
                             _%__splice5096850969%_
                             _%$%target4618246456%_
                             _%$%tl4618446459%_)
                      (letrec ((_%$%loop4618546462%_
                                (lambda (_%$%hd4618346466%_
                                         _%$%body4618946469%_)
                                  (if (gx#stx-pair? _%$%hd4618346466%_)
                                      (let ((_%$%e4618646471%_
                                             (gx#syntax-e _%$%hd4618346466%_)))
                                        (let ((_%$%lp-tl4618846478%_
                                               (##cdr _%$%e4618646471%_))
                                              (_%$%lp-hd4618746475%_
                                               (##car _%$%e4618646471%_)))
                                          (let ((__tmp51485
                                                 (cons _%$%lp-hd4618746475%_
                                                       _%$%body4618946469%_)))
                                            (declare (not safe))
                                            (_%$%loop4618546462%_
                                             _%$%lp-tl4618846478%_
                                             __tmp51485))))
                                      (let ((_%$%body4619046481%_
                                             (reverse _%$%body4618946469%_)))
                                        (_%__kont5096650967%_
                                         _%$%body4619046481%_
                                         _%$%hd4618046450%_
                                         _%$%hd4617746440%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4618546462%_ _%$%target4618246456%_ '())))))
                   (_%__match5101051011%_
                    (lambda (_%$%e4616746406%_
                             _%$%hd4616846410%_
                             _%$%tl4616946413%_
                             _%$%e4617046416%_
                             _%$%hd4617146420%_
                             _%$%tl4617246423%_)
                      (if (gx#stx-pair? _%$%hd4617146420%_)
                          (let ((_%$%e4617346426%_
                                 (gx#syntax-e _%$%hd4617146420%_)))
                            (let ((_%$%tl4617546433%_
                                   (##cdr _%$%e4617346426%_))
                                  (_%$%hd4617446430%_
                                   (##car _%$%e4617346426%_)))
                              (if (gx#stx-pair? _%$%hd4617446430%_)
                                  (let ((_%$%e4617646436%_
                                         (gx#syntax-e _%$%hd4617446430%_)))
                                    (let ((_%$%tl4617846443%_
                                           (##cdr _%$%e4617646436%_))
                                          (_%$%hd4617746440%_
                                           (##car _%$%e4617646436%_)))
                                      (if (gx#stx-pair? _%$%tl4617846443%_)
                                          (let ((_%$%e4617946446%_
                                                 (gx#syntax-e
                                                  _%$%tl4617846443%_)))
                                            (let ((_%$%tl4618146453%_
                                                   (##cdr _%$%e4617946446%_))
                                                  (_%$%hd4618046450%_
                                                   (##car _%$%e4617946446%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4618146453%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl4617546433%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl4617246423%_)
                                                          (let ((_%__splice5096850969%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl4617246423%_
                          '0)))
                    (let ((_%$%tl4618446459%_
                           (##vector-ref _%__splice5096850969%_ '1))
                          (_%$%target4618246456%_
                           (##vector-ref _%__splice5096850969%_ '0)))
                      (if (gx#stx-null? _%$%tl4618446459%_)
                          (_%__match5104051041%_
                           _%$%e4616746406%_
                           _%$%hd4616846410%_
                           _%$%tl4616946413%_
                           _%$%e4617046416%_
                           _%$%hd4617146420%_
                           _%$%tl4617246423%_
                           _%$%e4617346426%_
                           _%$%hd4617446430%_
                           _%$%tl4617546433%_
                           _%$%e4617646436%_
                           _%$%hd4617746440%_
                           _%$%tl4617846443%_
                           _%$%e4617946446%_
                           _%$%hd4618046450%_
                           _%$%tl4618146453%_
                           _%__splice5096850969%_
                           _%$%target4618246456%_
                           _%$%tl4618446459%_)
                          (_%__match5107251073%_
                           _%$%e4616746406%_
                           _%$%hd4616846410%_
                           _%$%tl4616946413%_
                           _%$%e4617046416%_
                           _%$%hd4617146420%_
                           _%$%tl4617246423%_
                           _%$%e4617346426%_
                           _%$%hd4617446430%_
                           _%$%tl4617546433%_
                           _%$%e4617646436%_
                           _%$%hd4617746440%_
                           _%$%tl4617846443%_
                           _%$%e4617946446%_
                           _%$%hd4618046450%_
                           _%$%tl4618146453%_))))
                  (_%__match5107251073%_
                   _%$%e4616746406%_
                   _%$%hd4616846410%_
                   _%$%tl4616946413%_
                   _%$%e4617046416%_
                   _%$%hd4617146420%_
                   _%$%tl4617246423%_
                   _%$%e4617346426%_
                   _%$%hd4617446430%_
                   _%$%tl4617546433%_
                   _%$%e4617646436%_
                   _%$%hd4617746440%_
                   _%$%tl4617846443%_
                   _%$%e4617946446%_
                   _%$%hd4618046450%_
                   _%$%tl4618146453%_))
              (_%__match5107251073%_
               _%$%e4616746406%_
               _%$%hd4616846410%_
               _%$%tl4616946413%_
               _%$%e4617046416%_
               _%$%hd4617146420%_
               _%$%tl4617246423%_
               _%$%e4617346426%_
               _%$%hd4617446430%_
               _%$%tl4617546433%_
               _%$%e4617646436%_
               _%$%hd4617746440%_
               _%$%tl4617846443%_
               _%$%e4617946446%_
               _%$%hd4618046450%_
               _%$%tl4618146453%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4614646234%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4614646234%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4614646234%_)))))
                          (let () (declare (not safe)) (_%$%g4614646234%_)))))
                   (_%__match5099850999%_
                    (lambda (_%$%e4614946526%_
                             _%$%hd4615046530%_
                             _%$%tl4615146533%_
                             _%$%e4615246536%_
                             _%$%hd4615346540%_
                             _%$%tl4615446543%_
                             _%__splice5096450965%_
                             _%$%target4615546546%_
                             _%$%tl4615746549%_)
                      (letrec ((_%$%loop4615846552%_
                                (lambda (_%$%hd4615646556%_
                                         _%$%body4616246559%_)
                                  (if (gx#stx-pair? _%$%hd4615646556%_)
                                      (let ((_%$%e4615946561%_
                                             (gx#syntax-e _%$%hd4615646556%_)))
                                        (let ((_%$%lp-tl4616146568%_
                                               (##cdr _%$%e4615946561%_))
                                              (_%$%lp-hd4616046565%_
                                               (##car _%$%e4615946561%_)))
                                          (let ((__tmp51486
                                                 (cons _%$%lp-hd4616046565%_
                                                       _%$%body4616246559%_)))
                                            (declare (not safe))
                                            (_%$%loop4615846552%_
                                             _%$%lp-tl4616146568%_
                                             __tmp51486))))
                                      (let ((_%$%body4616346571%_
                                             (reverse _%$%body4616246559%_)))
                                        (_%__kont5096250963%_
                                         _%$%body4616346571%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4615846552%_
                           _%$%target4615546546%_
                           '()))))))
              (if (gx#stx-pair? _%__stx5095950961%_)
                  (let ((_%$%e4614946526%_ (gx#syntax-e _%__stx5095950961%_)))
                    (let ((_%$%tl4615146533%_ (##cdr _%$%e4614946526%_))
                          (_%$%hd4615046530%_ (##car _%$%e4614946526%_)))
                      (if (gx#stx-pair? _%$%tl4615146533%_)
                          (let ((_%$%e4615246536%_
                                 (gx#syntax-e _%$%tl4615146533%_)))
                            (let ((_%$%tl4615446543%_
                                   (##cdr _%$%e4615246536%_))
                                  (_%$%hd4615346540%_
                                   (##car _%$%e4615246536%_)))
                              (if (gx#stx-null? _%$%hd4615346540%_)
                                  (if (gx#stx-pair/null? _%$%tl4615446543%_)
                                      (let ((_%__splice5096450965%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl4615446543%_
                                              '0)))
                                        (let ((_%$%tl4615746549%_
                                               (##vector-ref
                                                _%__splice5096450965%_
                                                '1))
                                              (_%$%target4615546546%_
                                               (##vector-ref
                                                _%__splice5096450965%_
                                                '0)))
                                          (if (gx#stx-null? _%$%tl4615746549%_)
                                              (_%__match5099850999%_
                                               _%$%e4614946526%_
                                               _%$%hd4615046530%_
                                               _%$%tl4615146533%_
                                               _%$%e4615246536%_
                                               _%$%hd4615346540%_
                                               _%$%tl4615446543%_
                                               _%__splice5096450965%_
                                               _%$%target4615546546%_
                                               _%$%tl4615746549%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4614646234%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4614646234%_)))
                                  (_%__match5101051011%_
                                   _%$%e4614946526%_
                                   _%$%hd4615046530%_
                                   _%$%tl4615146533%_
                                   _%$%e4615246536%_
                                   _%$%hd4615346540%_
                                   _%$%tl4615446543%_))))
                          (let () (declare (not safe)) (_%$%g4614646234%_)))))
                  (let () (declare (not safe)) (_%$%g4614646234%_))))))))
    (define |gerbil/core/more-sugar[:0:]#let/cc|
      (lambda (_%$stx46607%_)
        (let* ((_%$%g4661146635%_
                (lambda (_%$%g4661246631%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4661246631%_)))
               (_%$%g4661046718%_
                (lambda (_%$%g4661246639%_)
                  (if (gx#stx-pair? _%$%g4661246639%_)
                      (let ((_%$%e4661546642%_
                             (gx#syntax-e _%$%g4661246639%_)))
                        (let ((_%$%hd4661646646%_ (##car _%$%e4661546642%_))
                              (_%$%tl4661746649%_ (##cdr _%$%e4661546642%_)))
                          (if (gx#stx-pair? _%$%tl4661746649%_)
                              (let ((_%$%e4661846652%_
                                     (gx#syntax-e _%$%tl4661746649%_)))
                                (let ((_%$%hd4661946656%_
                                       (##car _%$%e4661846652%_))
                                      (_%$%tl4662046659%_
                                       (##cdr _%$%e4661846652%_)))
                                  (if (gx#stx-pair/null? _%$%tl4662046659%_)
                                      (let ((_g51487_
                                             (gx#syntax-split-splice
                                              _%$%tl4662046659%_
                                              '0)))
                                        (begin
                                          (let ((_g51488_
                                                 (if (##values? _g51487_)
                                                     (##values-length _g51487_)
                                                     1)))
                                            (if (not (##fx= _g51488_ 2))
                                                (error "Context expects 2 values"
                                                       _g51488_)))
                                          (let ((_%$%target4662146662%_
                                                 (##values-ref _g51487_ 0))
                                                (_%$%tl4662346665%_
                                                 (##values-ref _g51487_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4662346665%_)
                                                (letrec ((_%$%loop4662446668%_
                                                          (lambda (_%$%hd4662246672%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4662846675%_)
                    (if (gx#stx-pair? _%$%hd4662246672%_)
                        (let ((_%$%e4662546677%_
                               (gx#syntax-e _%$%hd4662246672%_)))
                          (let ((_%$%lp-hd4662646681%_
                                 (##car _%$%e4662546677%_))
                                (_%$%lp-tl4662746684%_
                                 (##cdr _%$%e4662546677%_)))
                            (let ((__tmp51489
                                   (cons _%$%lp-hd4662646681%_
                                         _%$%body4662846675%_)))
                              (declare (not safe))
                              (_%$%loop4662446668%_
                               _%$%lp-tl4662746684%_
                               __tmp51489))))
                        (let ((_%$%body4662946687%_
                               (reverse _%$%body4662846675%_)))
                          (if (gx#identifier? _%$%hd4661946656%_)
                              (cons (gx#datum->syntax '#f 'call/cc)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons _%$%hd4661946656%_
                                                            '())
                                                      (foldr (lambda (_%$%g4670946712%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4671046715%_)
                       (cons _%$%g4670946712%_ _%$%g4671046715%_))
                     '()
                     _%$%body4662946687%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (let ()
                                (declare (not safe))
                                (_%$%g4661146635%_ _%$%g4661246639%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4662446668%_
                                                     _%$%target4662146662%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4661146635%_
                                                   _%$%g4661246639%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4661146635%_
                                         _%$%g4661246639%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4661146635%_ _%$%g4661246639%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4661146635%_ _%$%g4661246639%_))))))
          (declare (not safe))
          (_%$%g4661046718%_ _%$stx46607%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect|
      (lambda (_%$stx46723%_)
        (let* ((_%$%g4672746755%_
                (lambda (_%$%g4672846751%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4672846751%_)))
               (_%$%g4672646852%_
                (lambda (_%$%g4672846759%_)
                  (if (gx#stx-pair? _%$%g4672846759%_)
                      (let ((_%$%e4673246762%_
                             (gx#syntax-e _%$%g4672846759%_)))
                        (let ((_%$%hd4673346766%_ (##car _%$%e4673246762%_))
                              (_%$%tl4673446769%_ (##cdr _%$%e4673246762%_)))
                          (if (gx#stx-pair? _%$%tl4673446769%_)
                              (let ((_%$%e4673546772%_
                                     (gx#syntax-e _%$%tl4673446769%_)))
                                (let ((_%$%hd4673646776%_
                                       (##car _%$%e4673546772%_))
                                      (_%$%tl4673746779%_
                                       (##cdr _%$%e4673546772%_)))
                                  (if (gx#stx-pair? _%$%tl4673746779%_)
                                      (let ((_%$%e4673846782%_
                                             (gx#syntax-e _%$%tl4673746779%_)))
                                        (let ((_%$%hd4673946786%_
                                               (##car _%$%e4673846782%_))
                                              (_%$%tl4674046789%_
                                               (##cdr _%$%e4673846782%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4674046789%_)
                                              (let ((_g51490_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4674046789%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51491_
                                                         (if (##values?
                                                              _g51490_)
                                                             (##values-length
                                                              _g51490_)
                                                             1)))
                                                    (if (not (##fx= _g51491_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51491_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4674146792%_
                                                         (##values-ref
                                                          _g51490_
                                                          0))
                                                        (_%$%tl4674346795%_
                                                         (##values-ref
                                                          _g51490_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4674346795%_)
                                                        (letrec ((_%$%loop4674446798%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4674246802%_ _%$%rest4674846805%_)
                            (if (gx#stx-pair? _%$%hd4674246802%_)
                                (let ((_%$%e4674546807%_
                                       (gx#syntax-e _%$%hd4674246802%_)))
                                  (let ((_%$%lp-hd4674646811%_
                                         (##car _%$%e4674546807%_))
                                        (_%$%lp-tl4674746814%_
                                         (##cdr _%$%e4674546807%_)))
                                    (let ((__tmp51492
                                           (cons _%$%lp-hd4674646811%_
                                                 _%$%rest4674846805%_)))
                                      (declare (not safe))
                                      (_%$%loop4674446798%_
                                       _%$%lp-tl4674746814%_
                                       __tmp51492))))
                                (let ((_%$%rest4674946817%_
                                       (reverse _%$%rest4674846805%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4673646776%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4673946786%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4684346846%_
                                              _%$%g4684446849%_)
                                       (cons _%$%g4684346846%_
                                             _%$%g4684446849%_))
                                     '()
                                     _%$%rest4674946817%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4674446798%_ _%$%target4674146792%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4672746755%_ _%$%g4672846759%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4672746755%_
                                                 _%$%g4672846759%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4672746755%_
                                         _%$%g4672846759%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4672746755%_ _%$%g4672846759%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4672746755%_ _%$%g4672846759%_))))))
          (declare (not safe))
          (_%$%g4672646852%_ _%$stx46723%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect!|
      (lambda (_%$stx46857%_)
        (let* ((_%$%g4686146889%_
                (lambda (_%$%g4686246885%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4686246885%_)))
               (_%$%g4686046986%_
                (lambda (_%$%g4686246893%_)
                  (if (gx#stx-pair? _%$%g4686246893%_)
                      (let ((_%$%e4686646896%_
                             (gx#syntax-e _%$%g4686246893%_)))
                        (let ((_%$%hd4686746900%_ (##car _%$%e4686646896%_))
                              (_%$%tl4686846903%_ (##cdr _%$%e4686646896%_)))
                          (if (gx#stx-pair? _%$%tl4686846903%_)
                              (let ((_%$%e4686946906%_
                                     (gx#syntax-e _%$%tl4686846903%_)))
                                (let ((_%$%hd4687046910%_
                                       (##car _%$%e4686946906%_))
                                      (_%$%tl4687146913%_
                                       (##cdr _%$%e4686946906%_)))
                                  (if (gx#stx-pair? _%$%tl4687146913%_)
                                      (let ((_%$%e4687246916%_
                                             (gx#syntax-e _%$%tl4687146913%_)))
                                        (let ((_%$%hd4687346920%_
                                               (##car _%$%e4687246916%_))
                                              (_%$%tl4687446923%_
                                               (##cdr _%$%e4687246916%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4687446923%_)
                                              (let ((_g51493_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4687446923%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51494_
                                                         (if (##values?
                                                              _g51493_)
                                                             (##values-length
                                                              _g51493_)
                                                             1)))
                                                    (if (not (##fx= _g51494_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51494_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4687546926%_
                                                         (##values-ref
                                                          _g51493_
                                                          0))
                                                        (_%$%tl4687746929%_
                                                         (##values-ref
                                                          _g51493_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4687746929%_)
                                                        (letrec ((_%$%loop4687846932%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4687646936%_ _%$%rest4688246939%_)
                            (if (gx#stx-pair? _%$%hd4687646936%_)
                                (let ((_%$%e4687946941%_
                                       (gx#syntax-e _%$%hd4687646936%_)))
                                  (let ((_%$%lp-hd4688046945%_
                                         (##car _%$%e4687946941%_))
                                        (_%$%lp-tl4688146948%_
                                         (##cdr _%$%e4687946941%_)))
                                    (let ((__tmp51495
                                           (cons _%$%lp-hd4688046945%_
                                                 _%$%rest4688246939%_)))
                                      (declare (not safe))
                                      (_%$%loop4687846932%_
                                       _%$%lp-tl4688146948%_
                                       __tmp51495))))
                                (let ((_%$%rest4688346951%_
                                       (reverse _%$%rest4688246939%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect!)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4687046910%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4687346920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4697746980%_
                                              _%$%g4697846983%_)
                                       (cons _%$%g4697746980%_
                                             _%$%g4697846983%_))
                                     '()
                                     _%$%rest4688346951%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4687846932%_ _%$%target4687546926%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4686146889%_ _%$%g4686246893%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4686146889%_
                                                 _%$%g4686246893%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4686146889%_
                                         _%$%g4686246893%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4686146889%_ _%$%g4686246893%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4686146889%_ _%$%g4686246893%_))))))
          (declare (not safe))
          (_%$%g4686046986%_ _%$stx46857%_))))
    (define |gerbil/core/more-sugar[:0:]#do|
      (lambda (_%$stx46991%_)
        (let* ((_%$%g4699547066%_
                (lambda (_%$%g4699647062%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4699647062%_)))
               (_%$%g4699447343%_
                (lambda (_%$%g4699647070%_)
                  (if (gx#stx-pair? _%$%g4699647070%_)
                      (let ((_%$%e4700347073%_
                             (gx#syntax-e _%$%g4699647070%_)))
                        (let ((_%$%hd4700447077%_ (##car _%$%e4700347073%_))
                              (_%$%tl4700547080%_ (##cdr _%$%e4700347073%_)))
                          (if (gx#stx-pair? _%$%tl4700547080%_)
                              (let ((_%$%e4700647083%_
                                     (gx#syntax-e _%$%tl4700547080%_)))
                                (let ((_%$%hd4700747087%_
                                       (##car _%$%e4700647083%_))
                                      (_%$%tl4700847090%_
                                       (##cdr _%$%e4700647083%_)))
                                  (if (gx#stx-pair/null? _%$%hd4700747087%_)
                                      (let ((_g51496_
                                             (gx#syntax-split-splice
                                              _%$%hd4700747087%_
                                              '0)))
                                        (begin
                                          (let ((_g51497_
                                                 (if (##values? _g51496_)
                                                     (##values-length _g51496_)
                                                     1)))
                                            (if (not (##fx= _g51497_ 2))
                                                (error "Context expects 2 values"
                                                       _g51497_)))
                                          (let ((_%$%target4700947093%_
                                                 (##values-ref _g51496_ 0))
                                                (_%$%tl4701147096%_
                                                 (##values-ref _g51496_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4701147096%_)
                                                (letrec ((_%$%loop4701247099%_
                                                          (lambda (_%$%hd4701047103%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4701647106%_
                           _%$%init4701747107%_
                           _%$%var4701847108%_)
                    (if (gx#stx-pair? _%$%hd4701047103%_)
                        (let ((_%$%e4701347110%_
                               (gx#syntax-e _%$%hd4701047103%_)))
                          (let ((_%$%lp-hd4701447114%_
                                 (##car _%$%e4701347110%_))
                                (_%$%lp-tl4701547117%_
                                 (##cdr _%$%e4701347110%_)))
                            (if (gx#stx-pair? _%$%lp-hd4701447114%_)
                                (let ((_%$%e4702247120%_
                                       (gx#syntax-e _%$%lp-hd4701447114%_)))
                                  (let ((_%$%hd4702347124%_
                                         (##car _%$%e4702247120%_))
                                        (_%$%tl4702447127%_
                                         (##cdr _%$%e4702247120%_)))
                                    (if (gx#stx-pair? _%$%tl4702447127%_)
                                        (let ((_%$%e4702547130%_
                                               (gx#syntax-e
                                                _%$%tl4702447127%_)))
                                          (let ((_%$%hd4702647134%_
                                                 (##car _%$%e4702547130%_))
                                                (_%$%tl4702747137%_
                                                 (##cdr _%$%e4702547130%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4702747137%_)
                                                (let ((_g51498_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4702747137%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51499_
                                                           (if (##values?
                                                                _g51498_)
                                                               (##values-length
                                                                _g51498_)
                                                               1)))
                                                      (if (not (##fx= _g51499_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51499_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4702847140%_
                                                           (##values-ref
                                                            _g51498_
                                                            0))
                                                          (_%$%tl4703047143%_
                                                           (##values-ref
                                                            _g51498_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4703047143%_)
                                                          (letrec ((_%$%loop4703147146%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4702947150%_ _%$%step4703547153%_)
                              (if (gx#stx-pair? _%$%hd4702947150%_)
                                  (let ((_%$%e4703247155%_
                                         (gx#syntax-e _%$%hd4702947150%_)))
                                    (let ((_%$%lp-hd4703347159%_
                                           (##car _%$%e4703247155%_))
                                          (_%$%lp-tl4703447162%_
                                           (##cdr _%$%e4703247155%_)))
                                      (let ((__tmp51500
                                             (cons _%$%lp-hd4703347159%_
                                                   _%$%step4703547153%_)))
                                        (declare (not safe))
                                        (_%$%loop4703147146%_
                                         _%$%lp-tl4703447162%_
                                         __tmp51500))))
                                  (let ((_%$%step4703647165%_
                                         (reverse _%$%step4703547153%_)))
                                    (let ((__tmp51503
                                           (cons _%$%step4703647165%_
                                                 _%$%step4701647106%_))
                                          (__tmp51502
                                           (cons _%$%hd4702647134%_
                                                 _%$%init4701747107%_))
                                          (__tmp51501
                                           (cons _%$%hd4702347124%_
                                                 _%$%var4701847108%_)))
                                      (declare (not safe))
                                      (_%$%loop4701247099%_
                                       _%$%lp-tl4701547117%_
                                       __tmp51503
                                       __tmp51502
                                       __tmp51501)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4703147146%_ _%$%target4702847140%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4699547066%_ _%$%g4699647070%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699547066%_
                                                   _%$%g4699647070%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4699547066%_
                                           _%$%g4699647070%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4699547066%_ _%$%g4699647070%_)))))
                        (let ((_%$%step4701947168%_
                               (reverse _%$%step4701647106%_))
                              (_%$%init4702047170%_
                               (reverse _%$%init4701747107%_))
                              (_%$%var4702147171%_
                               (reverse _%$%var4701847108%_)))
                          (if (gx#stx-pair? _%$%tl4700847090%_)
                              (let ((_%$%e4703747173%_
                                     (gx#syntax-e _%$%tl4700847090%_)))
                                (let ((_%$%hd4703847177%_
                                       (##car _%$%e4703747173%_))
                                      (_%$%tl4703947180%_
                                       (##cdr _%$%e4703747173%_)))
                                  (if (gx#stx-pair? _%$%hd4703847177%_)
                                      (let ((_%$%e4704047183%_
                                             (gx#syntax-e _%$%hd4703847177%_)))
                                        (let ((_%$%hd4704147187%_
                                               (##car _%$%e4704047183%_))
                                              (_%$%tl4704247190%_
                                               (##cdr _%$%e4704047183%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4704247190%_)
                                              (let ((_g51504_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4704247190%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51505_
                                                         (if (##values?
                                                              _g51504_)
                                                             (##values-length
                                                              _g51504_)
                                                             1)))
                                                    (if (not (##fx= _g51505_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51505_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4704347193%_
                                                         (##values-ref
                                                          _g51504_
                                                          0))
                                                        (_%$%tl4704547196%_
                                                         (##values-ref
                                                          _g51504_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4704547196%_)
                                                        (letrec ((_%$%loop4704647199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4704447203%_ _%$%fini4705047206%_)
                            (if (gx#stx-pair? _%$%hd4704447203%_)
                                (let ((_%$%e4704747208%_
                                       (gx#syntax-e _%$%hd4704447203%_)))
                                  (let ((_%$%lp-hd4704847212%_
                                         (##car _%$%e4704747208%_))
                                        (_%$%lp-tl4704947215%_
                                         (##cdr _%$%e4704747208%_)))
                                    (let ((__tmp51506
                                           (cons _%$%lp-hd4704847212%_
                                                 _%$%fini4705047206%_)))
                                      (declare (not safe))
                                      (_%$%loop4704647199%_
                                       _%$%lp-tl4704947215%_
                                       __tmp51506))))
                                (let ((_%$%fini4705147218%_
                                       (reverse _%$%fini4705047206%_)))
                                  (if (gx#stx-pair/null? _%$%tl4703947180%_)
                                      (let ((_g51507_
                                             (gx#syntax-split-splice
                                              _%$%tl4703947180%_
                                              '0)))
                                        (begin
                                          (let ((_g51508_
                                                 (if (##values? _g51507_)
                                                     (##values-length _g51507_)
                                                     1)))
                                            (if (not (##fx= _g51508_ 2))
                                                (error "Context expects 2 values"
                                                       _g51508_)))
                                          (let ((_%$%target4705247221%_
                                                 (##values-ref _g51507_ 0))
                                                (_%$%tl4705447224%_
                                                 (##values-ref _g51507_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4705447224%_)
                                                (letrec ((_%$%loop4705547227%_
                                                          (lambda (_%$%hd4705347231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4705947234%_)
                    (if (gx#stx-pair? _%$%hd4705347231%_)
                        (let ((_%$%e4705647236%_
                               (gx#syntax-e _%$%hd4705347231%_)))
                          (let ((_%$%lp-hd4705747240%_
                                 (##car _%$%e4705647236%_))
                                (_%$%lp-tl4705847243%_
                                 (##cdr _%$%e4705647236%_)))
                            (let ((__tmp51509
                                   (cons _%$%lp-hd4705747240%_
                                         _%$%body4705947234%_)))
                              (declare (not safe))
                              (_%$%loop4705547227%_
                               _%$%lp-tl4705847243%_
                               __tmp51509))))
                        (let ((_%$%body4706047246%_
                               (reverse _%$%body4705947234%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4728847291%_
                                               _%$%g4728947294%_)
                                        (cons _%$%g4728847291%_
                                              _%$%g4728947294%_))
                                      '()
                                      _%$%var4702147171%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4702047170%_
                                                   _%$%var4702147171%_)
                                                  (foldr (lambda (_%$%g4729647309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4729747312%_
                          _%$%g4729847314%_)
                   (cons (cons _%$%g4729747312%_ (cons _%$%g4729647309%_ '()))
                         _%$%g4729847314%_))
                 '()
                 _%$%init4702047170%_
                 _%$%var4702147171%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons _%$%hd4704147187%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'begin)
                                      (cons '#!void
                                            (foldr (lambda (_%$%g4729947317%_
                                                            _%$%g4730047320%_)
                                                     (cons _%$%g4729947317%_
                                                           _%$%g4730047320%_))
                                                   '()
                                                   _%$%fini4705147218%_)))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons '()
                                                  (foldr (lambda (_%$%g4730147323%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4730247326%_)
                   (cons _%$%g4730147323%_ _%$%g4730247326%_))
                 (cons (cons (gx#datum->syntax '#f '$loop)
                             (begin
                               (gx#syntax-check-splice-targets
                                _%$%step4701947168%_
                                _%$%var4702147171%_)
                               (foldr (lambda (_%$%g4730347329%_
                                               _%$%g4730447332%_
                                               _%$%g4730547334%_)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    (cons _%$%g4730447332%_
                                                          (foldr (lambda (_%$%g4730647337%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g4730747340%_)
                           (cons _%$%g4730647337%_ _%$%g4730747340%_))
                         '()
                         _%$%g4730347329%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%$%g4730547334%_))
                                      '()
                                      _%$%step4701947168%_
                                      _%$%var4702147171%_)))
                       '())
                 _%$%body4706047246%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4699547066%_ _%$%g4699647070%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4705547227%_
                                                     _%$%target4705247221%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699547066%_
                                                   _%$%g4699647070%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699547066%_
                                         _%$%g4699647070%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4704647199%_ _%$%target4704347193%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4699547066%_ _%$%g4699647070%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4699547066%_
                                                 _%$%g4699647070%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699547066%_
                                         _%$%g4699647070%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4699547066%_ _%$%g4699647070%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4701247099%_
                                                     _%$%target4700947093%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4699547066%_
                                                   _%$%g4699647070%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4699547066%_
                                         _%$%g4699647070%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4699547066%_ _%$%g4699647070%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4699547066%_ _%$%g4699647070%_))))))
          (declare (not safe))
          (_%$%g4699447343%_ _%$stx46991%_))))
    (define |gerbil/core/more-sugar[:0:]#do-while|
      (lambda (_%$stx47351%_)
        (let* ((_%$%g4735547426%_
                (lambda (_%$%g4735647422%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4735647422%_)))
               (_%$%g4735447703%_
                (lambda (_%$%g4735647430%_)
                  (if (gx#stx-pair? _%$%g4735647430%_)
                      (let ((_%$%e4736347433%_
                             (gx#syntax-e _%$%g4735647430%_)))
                        (let ((_%$%hd4736447437%_ (##car _%$%e4736347433%_))
                              (_%$%tl4736547440%_ (##cdr _%$%e4736347433%_)))
                          (if (gx#stx-pair? _%$%tl4736547440%_)
                              (let ((_%$%e4736647443%_
                                     (gx#syntax-e _%$%tl4736547440%_)))
                                (let ((_%$%hd4736747447%_
                                       (##car _%$%e4736647443%_))
                                      (_%$%tl4736847450%_
                                       (##cdr _%$%e4736647443%_)))
                                  (if (gx#stx-pair/null? _%$%hd4736747447%_)
                                      (let ((_g51510_
                                             (gx#syntax-split-splice
                                              _%$%hd4736747447%_
                                              '0)))
                                        (begin
                                          (let ((_g51511_
                                                 (if (##values? _g51510_)
                                                     (##values-length _g51510_)
                                                     1)))
                                            (if (not (##fx= _g51511_ 2))
                                                (error "Context expects 2 values"
                                                       _g51511_)))
                                          (let ((_%$%target4736947453%_
                                                 (##values-ref _g51510_ 0))
                                                (_%$%tl4737147456%_
                                                 (##values-ref _g51510_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4737147456%_)
                                                (letrec ((_%$%loop4737247459%_
                                                          (lambda (_%$%hd4737047463%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4737647466%_
                           _%$%init4737747467%_
                           _%$%var4737847468%_)
                    (if (gx#stx-pair? _%$%hd4737047463%_)
                        (let ((_%$%e4737347470%_
                               (gx#syntax-e _%$%hd4737047463%_)))
                          (let ((_%$%lp-hd4737447474%_
                                 (##car _%$%e4737347470%_))
                                (_%$%lp-tl4737547477%_
                                 (##cdr _%$%e4737347470%_)))
                            (if (gx#stx-pair? _%$%lp-hd4737447474%_)
                                (let ((_%$%e4738247480%_
                                       (gx#syntax-e _%$%lp-hd4737447474%_)))
                                  (let ((_%$%hd4738347484%_
                                         (##car _%$%e4738247480%_))
                                        (_%$%tl4738447487%_
                                         (##cdr _%$%e4738247480%_)))
                                    (if (gx#stx-pair? _%$%tl4738447487%_)
                                        (let ((_%$%e4738547490%_
                                               (gx#syntax-e
                                                _%$%tl4738447487%_)))
                                          (let ((_%$%hd4738647494%_
                                                 (##car _%$%e4738547490%_))
                                                (_%$%tl4738747497%_
                                                 (##cdr _%$%e4738547490%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4738747497%_)
                                                (let ((_g51512_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4738747497%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51513_
                                                           (if (##values?
                                                                _g51512_)
                                                               (##values-length
                                                                _g51512_)
                                                               1)))
                                                      (if (not (##fx= _g51513_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51513_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4738847500%_
                                                           (##values-ref
                                                            _g51512_
                                                            0))
                                                          (_%$%tl4739047503%_
                                                           (##values-ref
                                                            _g51512_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4739047503%_)
                                                          (letrec ((_%$%loop4739147506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4738947510%_ _%$%step4739547513%_)
                              (if (gx#stx-pair? _%$%hd4738947510%_)
                                  (let ((_%$%e4739247515%_
                                         (gx#syntax-e _%$%hd4738947510%_)))
                                    (let ((_%$%lp-hd4739347519%_
                                           (##car _%$%e4739247515%_))
                                          (_%$%lp-tl4739447522%_
                                           (##cdr _%$%e4739247515%_)))
                                      (let ((__tmp51514
                                             (cons _%$%lp-hd4739347519%_
                                                   _%$%step4739547513%_)))
                                        (declare (not safe))
                                        (_%$%loop4739147506%_
                                         _%$%lp-tl4739447522%_
                                         __tmp51514))))
                                  (let ((_%$%step4739647525%_
                                         (reverse _%$%step4739547513%_)))
                                    (let ((__tmp51517
                                           (cons _%$%step4739647525%_
                                                 _%$%step4737647466%_))
                                          (__tmp51516
                                           (cons _%$%hd4738647494%_
                                                 _%$%init4737747467%_))
                                          (__tmp51515
                                           (cons _%$%hd4738347484%_
                                                 _%$%var4737847468%_)))
                                      (declare (not safe))
                                      (_%$%loop4737247459%_
                                       _%$%lp-tl4737547477%_
                                       __tmp51517
                                       __tmp51516
                                       __tmp51515)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4739147506%_ _%$%target4738847500%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4735547426%_ _%$%g4735647430%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735547426%_
                                                   _%$%g4735647430%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4735547426%_
                                           _%$%g4735647430%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4735547426%_ _%$%g4735647430%_)))))
                        (let ((_%$%step4737947528%_
                               (reverse _%$%step4737647466%_))
                              (_%$%init4738047530%_
                               (reverse _%$%init4737747467%_))
                              (_%$%var4738147531%_
                               (reverse _%$%var4737847468%_)))
                          (if (gx#stx-pair? _%$%tl4736847450%_)
                              (let ((_%$%e4739747533%_
                                     (gx#syntax-e _%$%tl4736847450%_)))
                                (let ((_%$%hd4739847537%_
                                       (##car _%$%e4739747533%_))
                                      (_%$%tl4739947540%_
                                       (##cdr _%$%e4739747533%_)))
                                  (if (gx#stx-pair? _%$%hd4739847537%_)
                                      (let ((_%$%e4740047543%_
                                             (gx#syntax-e _%$%hd4739847537%_)))
                                        (let ((_%$%hd4740147547%_
                                               (##car _%$%e4740047543%_))
                                              (_%$%tl4740247550%_
                                               (##cdr _%$%e4740047543%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4740247550%_)
                                              (let ((_g51518_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4740247550%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51519_
                                                         (if (##values?
                                                              _g51518_)
                                                             (##values-length
                                                              _g51518_)
                                                             1)))
                                                    (if (not (##fx= _g51519_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51519_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4740347553%_
                                                         (##values-ref
                                                          _g51518_
                                                          0))
                                                        (_%$%tl4740547556%_
                                                         (##values-ref
                                                          _g51518_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4740547556%_)
                                                        (letrec ((_%$%loop4740647559%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4740447563%_ _%$%fini4741047566%_)
                            (if (gx#stx-pair? _%$%hd4740447563%_)
                                (let ((_%$%e4740747568%_
                                       (gx#syntax-e _%$%hd4740447563%_)))
                                  (let ((_%$%lp-hd4740847572%_
                                         (##car _%$%e4740747568%_))
                                        (_%$%lp-tl4740947575%_
                                         (##cdr _%$%e4740747568%_)))
                                    (let ((__tmp51520
                                           (cons _%$%lp-hd4740847572%_
                                                 _%$%fini4741047566%_)))
                                      (declare (not safe))
                                      (_%$%loop4740647559%_
                                       _%$%lp-tl4740947575%_
                                       __tmp51520))))
                                (let ((_%$%fini4741147578%_
                                       (reverse _%$%fini4741047566%_)))
                                  (if (gx#stx-pair/null? _%$%tl4739947540%_)
                                      (let ((_g51521_
                                             (gx#syntax-split-splice
                                              _%$%tl4739947540%_
                                              '0)))
                                        (begin
                                          (let ((_g51522_
                                                 (if (##values? _g51521_)
                                                     (##values-length _g51521_)
                                                     1)))
                                            (if (not (##fx= _g51522_ 2))
                                                (error "Context expects 2 values"
                                                       _g51522_)))
                                          (let ((_%$%target4741247581%_
                                                 (##values-ref _g51521_ 0))
                                                (_%$%tl4741447584%_
                                                 (##values-ref _g51521_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4741447584%_)
                                                (letrec ((_%$%loop4741547587%_
                                                          (lambda (_%$%hd4741347591%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4741947594%_)
                    (if (gx#stx-pair? _%$%hd4741347591%_)
                        (let ((_%$%e4741647596%_
                               (gx#syntax-e _%$%hd4741347591%_)))
                          (let ((_%$%lp-hd4741747600%_
                                 (##car _%$%e4741647596%_))
                                (_%$%lp-tl4741847603%_
                                 (##cdr _%$%e4741647596%_)))
                            (let ((__tmp51523
                                   (cons _%$%lp-hd4741747600%_
                                         _%$%body4741947594%_)))
                              (declare (not safe))
                              (_%$%loop4741547587%_
                               _%$%lp-tl4741847603%_
                               __tmp51523))))
                        (let ((_%$%body4742047606%_
                               (reverse _%$%body4741947594%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4764847651%_
                                               _%$%g4764947654%_)
                                        (cons _%$%g4764847651%_
                                              _%$%g4764947654%_))
                                      '()
                                      _%$%var4738147531%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4738047530%_
                                                   _%$%var4738147531%_)
                                                  (foldr (lambda (_%$%g4765647669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4765747672%_
                          _%$%g4765847674%_)
                   (cons (cons _%$%g4765747672%_ (cons _%$%g4765647669%_ '()))
                         _%$%g4765847674%_))
                 '()
                 _%$%init4738047530%_
                 _%$%var4738147531%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (foldr (lambda (_%$%g4765947677%_
                                                                _%$%g4766047680%_)
                                                         (cons _%$%g4765947677%_
                                                               _%$%g4766047680%_))
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'if)
                           (cons _%$%hd4740147547%_
                                 (cons (cons (gx#datum->syntax '#f '$loop)
                                             (begin
                                               (gx#syntax-check-splice-targets
                                                _%$%step4737947528%_
                                                _%$%var4738147531%_)
                                               (foldr (lambda (_%$%g4766147683%_
                                                               _%$%g4766247686%_
                                                               _%$%g4766347688%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin)
                            (cons _%$%g4766247686%_
                                  (foldr (lambda (_%$%g4766447691%_
                                                  _%$%g4766547694%_)
                                           (cons _%$%g4766447691%_
                                                 _%$%g4766547694%_))
                                         '()
                                         _%$%g4766147683%_)))
                      _%$%g4766347688%_))
              '()
              _%$%step4737947528%_
              _%$%var4738147531%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons '#!void
                                                         (foldr (lambda (_%$%g4766647697%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g4766747700%_)
                          (cons _%$%g4766647697%_ _%$%g4766747700%_))
                        '()
                        _%$%fini4741147578%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))))
                     '())
               _%$%body4742047606%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4735547426%_ _%$%g4735647430%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4741547587%_
                                                     _%$%target4741247581%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735547426%_
                                                   _%$%g4735647430%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735547426%_
                                         _%$%g4735647430%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4740647559%_ _%$%target4740347553%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4735547426%_ _%$%g4735647430%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4735547426%_
                                                 _%$%g4735647430%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735547426%_
                                         _%$%g4735647430%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4735547426%_ _%$%g4735647430%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4737247459%_
                                                     _%$%target4736947453%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4735547426%_
                                                   _%$%g4735647430%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4735547426%_
                                         _%$%g4735647430%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4735547426%_ _%$%g4735647430%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4735547426%_ _%$%g4735647430%_))))))
          (declare (not safe))
          (_%$%g4735447703%_ _%$stx47351%_))))
    (define |gerbil/core/more-sugar[:0:]#while|
      (lambda (_%$stx47711%_)
        (let* ((_%$%g4771547739%_
                (lambda (_%$%g4771647735%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4771647735%_)))
               (_%$%g4771447822%_
                (lambda (_%$%g4771647743%_)
                  (if (gx#stx-pair? _%$%g4771647743%_)
                      (let ((_%$%e4771947746%_
                             (gx#syntax-e _%$%g4771647743%_)))
                        (let ((_%$%hd4772047750%_ (##car _%$%e4771947746%_))
                              (_%$%tl4772147753%_ (##cdr _%$%e4771947746%_)))
                          (if (gx#stx-pair? _%$%tl4772147753%_)
                              (let ((_%$%e4772247756%_
                                     (gx#syntax-e _%$%tl4772147753%_)))
                                (let ((_%$%hd4772347760%_
                                       (##car _%$%e4772247756%_))
                                      (_%$%tl4772447763%_
                                       (##cdr _%$%e4772247756%_)))
                                  (if (gx#stx-pair/null? _%$%tl4772447763%_)
                                      (let ((_g51524_
                                             (gx#syntax-split-splice
                                              _%$%tl4772447763%_
                                              '0)))
                                        (begin
                                          (let ((_g51525_
                                                 (if (##values? _g51524_)
                                                     (##values-length _g51524_)
                                                     1)))
                                            (if (not (##fx= _g51525_ 2))
                                                (error "Context expects 2 values"
                                                       _g51525_)))
                                          (let ((_%$%target4772547766%_
                                                 (##values-ref _g51524_ 0))
                                                (_%$%tl4772747769%_
                                                 (##values-ref _g51524_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4772747769%_)
                                                (letrec ((_%$%loop4772847772%_
                                                          (lambda (_%$%hd4772647776%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4773247779%_)
                    (if (gx#stx-pair? _%$%hd4772647776%_)
                        (let ((_%$%e4772947781%_
                               (gx#syntax-e _%$%hd4772647776%_)))
                          (let ((_%$%lp-hd4773047785%_
                                 (##car _%$%e4772947781%_))
                                (_%$%lp-tl4773147788%_
                                 (##cdr _%$%e4772947781%_)))
                            (let ((__tmp51526
                                   (cons _%$%lp-hd4773047785%_
                                         _%$%body4773247779%_)))
                              (declare (not safe))
                              (_%$%loop4772847772%_
                               _%$%lp-tl4773147788%_
                               __tmp51526))))
                        (let ((_%$%body4773347791%_
                               (reverse _%$%body4773247779%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'when)
                                                        (cons _%$%hd4772347760%_
                                                              (foldr (lambda (_%$%g4781347816%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4781447819%_)
                               (cons _%$%g4781347816%_ _%$%g4781447819%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4773347791%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4772847772%_
                                                     _%$%target4772547766%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4771547739%_
                                                   _%$%g4771647743%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4771547739%_
                                         _%$%g4771647743%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4771547739%_ _%$%g4771647743%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4771547739%_ _%$%g4771647743%_))))))
          (declare (not safe))
          (_%$%g4771447822%_ _%$stx47711%_))))
    (define |gerbil/core/more-sugar[:0:]#until|
      (lambda (_%$stx47827%_)
        (let* ((_%$%g4783147855%_
                (lambda (_%$%g4783247851%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4783247851%_)))
               (_%$%g4783047938%_
                (lambda (_%$%g4783247859%_)
                  (if (gx#stx-pair? _%$%g4783247859%_)
                      (let ((_%$%e4783547862%_
                             (gx#syntax-e _%$%g4783247859%_)))
                        (let ((_%$%hd4783647866%_ (##car _%$%e4783547862%_))
                              (_%$%tl4783747869%_ (##cdr _%$%e4783547862%_)))
                          (if (gx#stx-pair? _%$%tl4783747869%_)
                              (let ((_%$%e4783847872%_
                                     (gx#syntax-e _%$%tl4783747869%_)))
                                (let ((_%$%hd4783947876%_
                                       (##car _%$%e4783847872%_))
                                      (_%$%tl4784047879%_
                                       (##cdr _%$%e4783847872%_)))
                                  (if (gx#stx-pair/null? _%$%tl4784047879%_)
                                      (let ((_g51527_
                                             (gx#syntax-split-splice
                                              _%$%tl4784047879%_
                                              '0)))
                                        (begin
                                          (let ((_g51528_
                                                 (if (##values? _g51527_)
                                                     (##values-length _g51527_)
                                                     1)))
                                            (if (not (##fx= _g51528_ 2))
                                                (error "Context expects 2 values"
                                                       _g51528_)))
                                          (let ((_%$%target4784147882%_
                                                 (##values-ref _g51527_ 0))
                                                (_%$%tl4784347885%_
                                                 (##values-ref _g51527_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4784347885%_)
                                                (letrec ((_%$%loop4784447888%_
                                                          (lambda (_%$%hd4784247892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4784847895%_)
                    (if (gx#stx-pair? _%$%hd4784247892%_)
                        (let ((_%$%e4784547897%_
                               (gx#syntax-e _%$%hd4784247892%_)))
                          (let ((_%$%lp-hd4784647901%_
                                 (##car _%$%e4784547897%_))
                                (_%$%lp-tl4784747904%_
                                 (##cdr _%$%e4784547897%_)))
                            (let ((__tmp51529
                                   (cons _%$%lp-hd4784647901%_
                                         _%$%body4784847895%_)))
                              (declare (not safe))
                              (_%$%loop4784447888%_
                               _%$%lp-tl4784747904%_
                               __tmp51529))))
                        (let ((_%$%body4784947907%_
                               (reverse _%$%body4784847895%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'unless)
                                                        (cons _%$%hd4783947876%_
                                                              (foldr (lambda (_%$%g4792947932%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4793047935%_)
                               (cons _%$%g4792947932%_ _%$%g4793047935%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4784947907%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4784447888%_
                                                     _%$%target4784147882%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4783147855%_
                                                   _%$%g4783247859%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4783147855%_
                                         _%$%g4783247859%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4783147855%_ _%$%g4783247859%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4783147855%_ _%$%g4783247859%_))))))
          (declare (not safe))
          (_%$%g4783047938%_ _%$stx47827%_))))
    (define |gerbil/core/more-sugar[:0:]#catch|
      (lambda (_%$stx47943%_)
        (let ((_%$%g4794647953%_
               (lambda (_%$%g4794747949%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4794747949%_))))
          (declare (not safe))
          (_%$%g4794647953%_ _%$stx47943%_))))
    (define |gerbil/core/more-sugar[:0:]#finally|
      (lambda (_%$stx47957%_)
        (let ((_%$%g4796047967%_
               (lambda (_%$%g4796147963%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4796147963%_))))
          (declare (not safe))
          (_%$%g4796047967%_ _%$stx47957%_))))
    (define |gerbil/core/more-sugar[:0:]#try|
      (lambda (_%stx47971%_)
        (letrec ((_%generate-thunk47974%_
                  (lambda (_%body49293%_)
                    (if (null? _%body49293%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; missing body"
                         _%stx47971%_)
                        (let* ((_%$%g4929649313%_
                                (lambda (_%$%g4929749309%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g4929749309%_)))
                               (_%$%g4929549372%_
                                (lambda (_%$%g4929749317%_)
                                  (if (gx#stx-pair/null? _%$%g4929749317%_)
                                      (let ((_g51530_
                                             (gx#syntax-split-splice
                                              _%$%g4929749317%_
                                              '0)))
                                        (begin
                                          (let ((_g51531_
                                                 (if (##values? _g51530_)
                                                     (##values-length _g51530_)
                                                     1)))
                                            (if (not (##fx= _g51531_ 2))
                                                (error "Context expects 2 values"
                                                       _g51531_)))
                                          (let ((_%$%target4929949320%_
                                                 (##values-ref _g51530_ 0))
                                                (_%$%tl4930149323%_
                                                 (##values-ref _g51530_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4930149323%_)
                                                (letrec ((_%$%loop4930249326%_
                                                          (lambda (_%$%hd4930049330%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%e4930649333%_)
                    (if (gx#stx-pair? _%$%hd4930049330%_)
                        (let ((_%$%e4930349335%_
                               (gx#syntax-e _%$%hd4930049330%_)))
                          (let ((_%$%lp-hd4930449339%_
                                 (##car _%$%e4930349335%_))
                                (_%$%lp-tl4930549342%_
                                 (##cdr _%$%e4930349335%_)))
                            (let ((__tmp51532
                                   (cons _%$%lp-hd4930449339%_
                                         _%$%e4930649333%_)))
                              (declare (not safe))
                              (_%$%loop4930249326%_
                               _%$%lp-tl4930549342%_
                               __tmp51532))))
                        (let ((_%$%e4930749345%_ (reverse _%$%e4930649333%_)))
                          (cons (gx#datum->syntax '#f 'lambda)
                                (cons '()
                                      (foldr (lambda (_%$%g4936349366%_
                                                      _%$%g4936449369%_)
                                               (cons _%$%g4936349366%_
                                                     _%$%g4936449369%_))
                                             '()
                                             _%$%e4930749345%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4930249326%_
                                                     _%$%target4929949320%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4929649313%_
                                                   _%$%g4929749317%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4929649313%_
                                         _%$%g4929749317%_)))))
                               (__tmp51533 (reverse _%body49293%_)))
                          (declare (not safe))
                          (_%$%g4929549372%_ __tmp51533)))))
                 (_%generate-fini47976%_
                  (lambda (_%thunk49176%_ _%fini49178%_)
                    (let* ((_%$%g4918049204%_
                            (lambda (_%$%g4918149200%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4918149200%_)))
                           (_%$%g4917949289%_
                            (lambda (_%$%g4918149208%_)
                              (if (gx#stx-pair? _%$%g4918149208%_)
                                  (let ((_%$%e4918449211%_
                                         (gx#syntax-e _%$%g4918149208%_)))
                                    (let ((_%$%hd4918549215%_
                                           (##car _%$%e4918449211%_))
                                          (_%$%tl4918649218%_
                                           (##cdr _%$%e4918449211%_)))
                                      (if (gx#stx-pair? _%$%tl4918649218%_)
                                          (let ((_%$%e4918749221%_
                                                 (gx#syntax-e
                                                  _%$%tl4918649218%_)))
                                            (let ((_%$%hd4918849225%_
                                                   (##car _%$%e4918749221%_))
                                                  (_%$%tl4918949228%_
                                                   (##cdr _%$%e4918749221%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd4918849225%_)
                                                  (let ((_g51534_
                                                         (gx#syntax-split-splice
                                                          _%$%hd4918849225%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g51535_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g51534_)
                         (##values-length _g51534_)
                         1)))
                (if (not (##fx= _g51535_ 2))
                    (error "Context expects 2 values" _g51535_)))
              (let ((_%$%target4919049231%_ (##values-ref _g51534_ 0))
                    (_%$%tl4919249234%_ (##values-ref _g51534_ 1)))
                (if (gx#stx-null? _%$%tl4919249234%_)
                    (letrec ((_%$%loop4919349237%_
                              (lambda (_%$%hd4919149241%_ _%$%e4919749244%_)
                                (if (gx#stx-pair? _%$%hd4919149241%_)
                                    (let ((_%$%e4919449246%_
                                           (gx#syntax-e _%$%hd4919149241%_)))
                                      (let ((_%$%lp-hd4919549250%_
                                             (##car _%$%e4919449246%_))
                                            (_%$%lp-tl4919649253%_
                                             (##cdr _%$%e4919449246%_)))
                                        (let ((__tmp51536
                                               (cons _%$%lp-hd4919549250%_
                                                     _%$%e4919749244%_)))
                                          (declare (not safe))
                                          (_%$%loop4919349237%_
                                           _%$%lp-tl4919649253%_
                                           __tmp51536))))
                                    (let ((_%$%e4919849256%_
                                           (reverse _%$%e4919749244%_)))
                                      (if (gx#stx-null? _%$%tl4918949228%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'with-unwind-protect)
                                                (cons _%$%hd4918549215%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons '()
                                (foldr (lambda (_%$%g4928049283%_
                                                _%$%g4928149286%_)
                                         (cons _%$%g4928049283%_
                                               _%$%g4928149286%_))
                                       '()
                                       _%$%e4919849256%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4918049204%_
                                             _%$%g4918149208%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4919349237%_ _%$%target4919049231%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g4918049204%_ _%$%g4918149208%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4918049204%_
                                                     _%$%g4918149208%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4918049204%_
                                             _%$%g4918149208%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4918049204%_ _%$%g4918149208%_)))))
                           (__tmp51537 (list _%thunk49176%_ _%fini49178%_)))
                      (declare (not safe))
                      (_%$%g4917949289%_ __tmp51537))))
                 (_%generate-catch47977%_
                  (lambda (_%handlers48591%_ _%thunk48593%_)
                    (let* ((_%$%g4859548603%_
                            (lambda (_%$%g4859648599%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4859648599%_)))
                           (_%$%g4859449172%_
                            (lambda (_%$%g4859648607%_)
                              (let _%lp48622%_ ((_%rest48625%_
                                                 _%handlers48591%_)
                                                (_%clauses48627%_ '()))
                                (let* ((_%$%rest4862848636%_ _%rest48625%_)
                                       (_%$%else4863048767%_
                                        (lambda ()
                                          (let* ((_%$%g4864848672%_
                                                  (lambda (_%$%g4864948668%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g4864948668%_)))
                                                 (_%$%g4864748763%_
                                                  (lambda (_%$%g4864948676%_)
                                                    (if (gx#stx-pair?
                                                         _%$%g4864948676%_)
                                                        (let ((_%$%e4865248679%_
                                                               (gx#syntax-e
                                                                _%$%g4864948676%_)))
                                                          (let ((_%$%hd4865348683%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4865248679%_))
                        (_%$%tl4865448686%_ (##cdr _%$%e4865248679%_)))
                    (if (gx#stx-pair/null? _%$%hd4865348683%_)
                        (let ((_g51538_
                               (gx#syntax-split-splice _%$%hd4865348683%_ '0)))
                          (begin
                            (let ((_g51539_
                                   (if (##values? _g51538_)
                                       (##values-length _g51538_)
                                       1)))
                              (if (not (##fx= _g51539_ 2))
                                  (error "Context expects 2 values" _g51539_)))
                            (let ((_%$%target4865548689%_
                                   (##values-ref _g51538_ 0))
                                  (_%$%tl4865748692%_
                                   (##values-ref _g51538_ 1)))
                              (if (gx#stx-null? _%$%tl4865748692%_)
                                  (letrec ((_%$%loop4865848695%_
                                            (lambda (_%$%hd4865648699%_
                                                     _%$%clause4866248702%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd4865648699%_)
                                                  (let ((_%$%e4865948704%_
                                                         (gx#syntax-e
                                                          _%$%hd4865648699%_)))
                                                    (let ((_%$%lp-hd4866048708%_
                                                           (##car _%$%e4865948704%_))
                                                          (_%$%lp-tl4866148711%_
                                                           (##cdr _%$%e4865948704%_)))
                                                      (let ((__tmp51540
                                                             (cons _%$%lp-hd4866048708%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause4866248702%_)))
                (declare (not safe))
                (_%$%loop4865848695%_ _%$%lp-tl4866148711%_ __tmp51540))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause4866348714%_
                                                         (reverse _%$%clause4866248702%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl4865448686%_)
                                                        (let ((_%$%e4866448717%_
                                                               (gx#syntax-e
                                                                _%$%tl4865448686%_)))
                                                          (let ((_%$%hd4866548721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4866448717%_))
                        (_%$%tl4866648724%_ (##cdr _%$%e4866448717%_)))
                    (if (gx#stx-null? _%$%tl4866648724%_)
                        (cons (gx#datum->syntax '#f 'with-catch)
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons _%$%g4859648607%_ '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'cond)
                                                            (foldr (lambda (_%$%g4875448757%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g4875548760%_)
                             (cons _%$%g4875448757%_ _%$%g4875548760%_))
                           (cons (cons (gx#datum->syntax '#f 'else)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'raise)
                                                   (cons _%$%g4859648607%_
                                                         '()))
                                             '()))
                                 '())
                           _%$%clause4866348714%_))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (cons _%$%hd4866548721%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g4864848672%_ _%$%g4864948676%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4864848672%_ _%$%g4864948676%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop4865848695%_
                                       _%$%target4865548689%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4864848672%_ _%$%g4864948676%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4864848672%_ _%$%g4864948676%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4864848672%_ _%$%g4864948676%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp51541
                                                  (list _%clauses48627%_
                                                        _%thunk48593%_)))
                                            (declare (not safe))
                                            (_%$%g4864748763%_ __tmp51541))))
                                       (_%$%K4863249156%_
                                        (lambda (_%rest48771%_ _%hd48773%_)
                                          (let* ((_%__stx5108351085%_
                                                  _%hd48773%_)
                                                 (_%$%g4877848848%_
                                                  (lambda ()
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx5108351085%_))))
                                            (let ((_%__kont5108651087%_
                                                   (lambda (_%$%g4878049135%_
                                                            _%$%g4878149137%_)
                                                     (let ((__tmp51542
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4878149137%_ '()))
                                      (cons _%$%g4859648607%_ '()))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons _%$%g4878049135%_ '())))
                          _%clauses48627%_)))
               (declare (not safe))
               (_%lp48622%_ _%rest48771%_ __tmp51542))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5108851089%_
                                                   (lambda (_%$%g4879149067%_
                                                            _%$%g4879249069%_
                                                            _%$%g4879349070%_)
                                                     (let ((__tmp51543
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4879349070%_ '()))
                                      (cons _%$%g4859648607%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4879249069%_
                                                              (cons _%$%g4859648607%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4908949092%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4909049095%_)
                   (cons _%$%g4908949092%_ _%$%g4909049095%_))
                 '()
                 _%$%g4879149067%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48627%_)))
               (declare (not safe))
               (_%lp48622%_ _%rest48771%_ __tmp51543))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5109251093%_
                                                   (lambda (_%$%g4881248975%_
                                                            _%$%g4881348977%_)
                                                     (let ((__tmp51544
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4881348977%_
                                                              (cons _%$%g4859648607%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4899348996%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4899448999%_)
                   (cons _%$%g4899348996%_ _%$%g4899448999%_))
                 '()
                 _%$%g4881248975%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48627%_)))
               (declare (not safe))
               (_%lp48622%_ _%rest48771%_ __tmp51544))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5109651097%_
                                                   (lambda (_%$%g4882948893%_
                                                            _%$%g4883048895%_)
                                                     (let ((__tmp51545
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'begin)
                                            (foldr (lambda (_%$%g4891148914%_
                                                            _%$%g4891248917%_)
                                                     (cons _%$%g4891148914%_
                                                           _%$%g4891248917%_))
                                                   '()
                                                   _%$%g4882948893%_))
                                      '()))
                          _%clauses48627%_)))
               (declare (not safe))
               (_%lp48622%_ _%rest48771%_ __tmp51545)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__match5118851189%_
                                                      (lambda (_%$%e4883148855%_
                                                               _%$%hd4883248859%_
                                                               _%$%tl4883348862%_
                                                               _%__splice5109851099%_
                                                               _%$%target4883448865%_
                                                               _%$%tl4883648868%_)
                                                        (letrec ((_%$%loop4883748871%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4883548875%_ _%$%body4884148878%_)
                            (if (gx#stx-pair? _%$%hd4883548875%_)
                                (let ((_%$%e4883848880%_
                                       (gx#syntax-e _%$%hd4883548875%_)))
                                  (let ((_%$%lp-tl4884048887%_
                                         (##cdr _%$%e4883848880%_))
                                        (_%$%lp-hd4883948884%_
                                         (##car _%$%e4883848880%_)))
                                    (let ((__tmp51546
                                           (cons _%$%lp-hd4883948884%_
                                                 _%$%body4884148878%_)))
                                      (declare (not safe))
                                      (_%$%loop4883748871%_
                                       _%$%lp-tl4884048887%_
                                       __tmp51546))))
                                (let ((_%$%body4884248890%_
                                       (reverse _%$%body4884148878%_)))
                                  (let ((_%$%g4882948893%_
                                         _%$%body4884248890%_)
                                        (_%$%g4883048895%_ _%$%hd4883248859%_))
                                    (if (gx#underscore? _%$%g4883048895%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5109651097%_
                                           _%$%g4882948893%_
                                           _%$%g4883048895%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4877848848%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4883748871%_ _%$%target4883448865%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5118051181%_
                                                      (lambda (_%$%e4883148855%_
                                                               _%$%hd4883248859%_
                                                               _%$%tl4883348862%_)
                                                        (if (gx#stx-pair/null?
                                                             _%$%tl4883348862%_)
                                                            (let ((_%__splice5109851099%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-split-splice->vector
                            _%$%tl4883348862%_
                            '0)))
                      (let ((_%$%tl4883648868%_
                             (##vector-ref _%__splice5109851099%_ '1))
                            (_%$%target4883448865%_
                             (##vector-ref _%__splice5109851099%_ '0)))
                        (if (gx#stx-null? _%$%tl4883648868%_)
                            (let ()
                              (declare (not safe))
                              (_%__match5118851189%_
                               _%$%e4883148855%_
                               _%$%hd4883248859%_
                               _%$%tl4883348862%_
                               _%__splice5109851099%_
                               _%$%target4883448865%_
                               _%$%tl4883648868%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g4877848848%_)))))
                    (let () (declare (not safe)) (_%$%g4877848848%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5117451175%_
                                                      (lambda (_%$%e4881448927%_
                                                               _%$%hd4881548931%_
                                                               _%$%tl4881648934%_
                                                               _%$%e4881748937%_
                                                               _%$%hd4881848941%_
                                                               _%$%tl4881948944%_
                                                               _%__splice5109451095%_
                                                               _%$%target4882048947%_
                                                               _%$%tl4882248950%_)
                                                        (letrec ((_%$%loop4882348953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4882148957%_ _%$%body4882748960%_)
                            (if (gx#stx-pair? _%$%hd4882148957%_)
                                (let ((_%$%e4882448962%_
                                       (gx#syntax-e _%$%hd4882148957%_)))
                                  (let ((_%$%lp-tl4882648969%_
                                         (##cdr _%$%e4882448962%_))
                                        (_%$%lp-hd4882548966%_
                                         (##car _%$%e4882448962%_)))
                                    (let ((__tmp51547
                                           (cons _%$%lp-hd4882548966%_
                                                 _%$%body4882748960%_)))
                                      (declare (not safe))
                                      (_%$%loop4882348953%_
                                       _%$%lp-tl4882648969%_
                                       __tmp51547))))
                                (let ((_%$%body4882848972%_
                                       (reverse _%$%body4882748960%_)))
                                  (let ((_%$%g4881248975%_
                                         _%$%body4882848972%_)
                                        (_%$%g4881348977%_ _%$%hd4881848941%_))
                                    (if (gx#identifier? _%$%g4881348977%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5109251093%_
                                           _%$%g4881248975%_
                                           _%$%g4881348977%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5118851189%_
                                           _%$%e4881448927%_
                                           _%$%hd4881548931%_
                                           _%$%tl4881648934%_
                                           _%__splice5109451095%_
                                           _%$%target4882048947%_
                                           _%$%tl4882248950%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4882348953%_ _%$%target4882048947%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5116451165%_
                                                      (lambda (_%$%e4881448927%_
                                                               _%$%hd4881548931%_
                                                               _%$%tl4881648934%_
                                                               _%$%e4881748937%_
                                                               _%$%hd4881848941%_
                                                               _%$%tl4881948944%_)
                                                        (if (gx#stx-null?
                                                             _%$%tl4881948944%_)
                                                            (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl4881648934%_)
                        (let ((_%__splice5109451095%_
                               (gx#syntax-split-splice->vector
                                _%$%tl4881648934%_
                                '0)))
                          (let ((_%$%tl4882248950%_
                                 (##vector-ref _%__splice5109451095%_ '1))
                                (_%$%target4882048947%_
                                 (##vector-ref _%__splice5109451095%_ '0)))
                            (if (gx#stx-null? _%$%tl4882248950%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match5117451175%_
                                   _%$%e4881448927%_
                                   _%$%hd4881548931%_
                                   _%$%tl4881648934%_
                                   _%$%e4881748937%_
                                   _%$%hd4881848941%_
                                   _%$%tl4881948944%_
                                   _%__splice5109451095%_
                                   _%$%target4882048947%_
                                   _%$%tl4882248950%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4877848848%_)))))
                        (let () (declare (not safe)) (_%$%g4877848848%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match5118051181%_
                       _%$%e4881448927%_
                       _%$%hd4881548931%_
                       _%$%tl4881648934%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5115251153%_
                                                      (lambda (_%$%e4879449009%_
                                                               _%$%hd4879549013%_
                                                               _%$%tl4879649016%_
                                                               _%$%e4879749019%_
                                                               _%$%hd4879849023%_
                                                               _%$%tl4879949026%_
                                                               _%$%e4880049029%_
                                                               _%$%hd4880149033%_
                                                               _%$%tl4880249036%_
                                                               _%__splice5109051091%_
                                                               _%$%target4880349039%_
                                                               _%$%tl4880549042%_)
                                                        (letrec ((_%$%loop4880649045%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4880449049%_ _%$%body4881049052%_)
                            (if (gx#stx-pair? _%$%hd4880449049%_)
                                (let ((_%$%e4880749054%_
                                       (gx#syntax-e _%$%hd4880449049%_)))
                                  (let ((_%$%lp-tl4880949061%_
                                         (##cdr _%$%e4880749054%_))
                                        (_%$%lp-hd4880849058%_
                                         (##car _%$%e4880749054%_)))
                                    (let ((__tmp51548
                                           (cons _%$%lp-hd4880849058%_
                                                 _%$%body4881049052%_)))
                                      (declare (not safe))
                                      (_%$%loop4880649045%_
                                       _%$%lp-tl4880949061%_
                                       __tmp51548))))
                                (let ((_%$%body4881149064%_
                                       (reverse _%$%body4881049052%_)))
                                  (let ((_%$%g4879149067%_
                                         _%$%body4881149064%_)
                                        (_%$%g4879249069%_ _%$%hd4880149033%_)
                                        (_%$%g4879349070%_ _%$%hd4879849023%_))
                                    (if (gx#identifier? _%$%g4879249069%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5108851089%_
                                           _%$%g4879149067%_
                                           _%$%g4879249069%_
                                           _%$%g4879349070%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5118851189%_
                                           _%$%e4879449009%_
                                           _%$%hd4879549013%_
                                           _%$%tl4879649016%_
                                           _%__splice5109051091%_
                                           _%$%target4880349039%_
                                           _%$%tl4880549042%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4880649045%_ _%$%target4880349039%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5113051131%_
                                                      (lambda (_%$%e4879449009%_
                                                               _%$%hd4879549013%_
                                                               _%$%tl4879649016%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd4879549013%_)
                                                            (let ((_%$%e4879749019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd4879549013%_)))
                      (let ((_%$%tl4879949026%_ (##cdr _%$%e4879749019%_))
                            (_%$%hd4879849023%_ (##car _%$%e4879749019%_)))
                        (if (gx#stx-pair? _%$%tl4879949026%_)
                            (let ((_%$%e4880049029%_
                                   (gx#syntax-e _%$%tl4879949026%_)))
                              (let ((_%$%tl4880249036%_
                                     (##cdr _%$%e4880049029%_))
                                    (_%$%hd4880149033%_
                                     (##car _%$%e4880049029%_)))
                                (if (gx#stx-null? _%$%tl4880249036%_)
                                    (if (gx#stx-pair/null? _%$%tl4879649016%_)
                                        (let ((_%__splice5109051091%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4879649016%_
                                                '0)))
                                          (let ((_%$%tl4880549042%_
                                                 (##vector-ref
                                                  _%__splice5109051091%_
                                                  '1))
                                                (_%$%target4880349039%_
                                                 (##vector-ref
                                                  _%__splice5109051091%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4880549042%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5115251153%_
                                                   _%$%e4879449009%_
                                                   _%$%hd4879549013%_
                                                   _%$%tl4879649016%_
                                                   _%$%e4879749019%_
                                                   _%$%hd4879849023%_
                                                   _%$%tl4879949026%_
                                                   _%$%e4880049029%_
                                                   _%$%hd4880149033%_
                                                   _%$%tl4880249036%_
                                                   _%__splice5109051091%_
                                                   _%$%target4880349039%_
                                                   _%$%tl4880549042%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4877848848%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4877848848%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5118051181%_
                                       _%$%e4879449009%_
                                       _%$%hd4879549013%_
                                       _%$%tl4879649016%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__match5116451165%_
                               _%$%e4879449009%_
                               _%$%hd4879549013%_
                               _%$%tl4879649016%_
                               _%$%e4879749019%_
                               _%$%hd4879849023%_
                               _%$%tl4879949026%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5118051181%_
                       _%$%e4879449009%_
                       _%$%hd4879549013%_
                       _%$%tl4879649016%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx5108351085%_)
                                                    (let ((_%$%e4878249105%_
                                                           (gx#syntax-e
                                                            _%__stx5108351085%_)))
                                                      (let ((_%$%tl4878449112%_
                                                             (##cdr _%$%e4878249105%_))
                                                            (_%$%hd4878349109%_
                                                             (##car _%$%e4878249105%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl4878449112%_)
                                                            (let ((_%$%e4878549115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl4878449112%_)))
                      (let ((_%$%tl4878749122%_ (##cdr _%$%e4878549115%_))
                            (_%$%hd4878649119%_ (##car _%$%e4878549115%_)))
                        (if (gx#identifier? _%$%hd4878649119%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/more-sugar[1]#_g51549_|
                                 _%$%hd4878649119%_)
                                (if (gx#stx-pair? _%$%tl4878749122%_)
                                    (let ((_%$%e4878849125%_
                                           (gx#syntax-e _%$%tl4878749122%_)))
                                      (let ((_%$%tl4879049132%_
                                             (##cdr _%$%e4878849125%_))
                                            (_%$%hd4878949129%_
                                             (##car _%$%e4878849125%_)))
                                        (if (gx#stx-null? _%$%tl4879049132%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont5108651087%_
                                               _%$%hd4878949129%_
                                               _%$%hd4878349109%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%__match5113051131%_
                                               _%$%e4878249105%_
                                               _%$%hd4878349109%_
                                               _%$%tl4878449112%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5113051131%_
                                       _%$%e4878249105%_
                                       _%$%hd4878349109%_
                                       _%$%tl4878449112%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%__match5113051131%_
                                   _%$%e4878249105%_
                                   _%$%hd4878349109%_
                                   _%$%tl4878449112%_)))
                            (let ()
                              (declare (not safe))
                              (_%__match5113051131%_
                               _%$%e4878249105%_
                               _%$%hd4878349109%_
                               _%$%tl4878449112%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5113051131%_
                       _%$%e4878249105%_
                       _%$%hd4878349109%_
                       _%$%tl4878449112%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4877848848%_)))))))))
                                  (if (pair? _%$%rest4862848636%_)
                                      (let ((_%$%hd4863349160%_
                                             (##car _%$%rest4862848636%_))
                                            (_%$%tl4863449163%_
                                             (##cdr _%$%rest4862848636%_)))
                                        (let* ((_%hd49166%_ _%$%hd4863349160%_)
                                               (_%rest49169%_
                                                _%$%tl4863449163%_))
                                          (declare (not safe))
                                          (_%$%K4863249156%_
                                           _%rest49169%_
                                           _%hd49166%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else4863048767%_)))))))
                           (__tmp51550 (gx#genident)))
                      (declare (not safe))
                      (_%$%g4859449172%_ __tmp51550)))))
          (let* ((_%$%g4797947999%_
                  (lambda (_%$%g4798047995%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g4798047995%_)))
                 (_%$%g4797848587%_
                  (lambda (_%$%g4798048003%_)
                    (if (gx#stx-pair? _%$%g4798048003%_)
                        (let ((_%$%e4798248006%_
                               (gx#syntax-e _%$%g4798048003%_)))
                          (let ((_%$%hd4798348010%_ (##car _%$%e4798248006%_))
                                (_%$%tl4798448013%_ (##cdr _%$%e4798248006%_)))
                            (if (gx#stx-pair/null? _%$%tl4798448013%_)
                                (let ((_g51551_
                                       (gx#syntax-split-splice
                                        _%$%tl4798448013%_
                                        '0)))
                                  (begin
                                    (let ((_g51552_
                                           (if (##values? _g51551_)
                                               (##values-length _g51551_)
                                               1)))
                                      (if (not (##fx= _g51552_ 2))
                                          (error "Context expects 2 values"
                                                 _g51552_)))
                                    (let ((_%$%target4798548016%_
                                           (##values-ref _g51551_ 0))
                                          (_%$%tl4798748019%_
                                           (##values-ref _g51551_ 1)))
                                      (if (gx#stx-null? _%$%tl4798748019%_)
                                          (letrec ((_%$%loop4798848022%_
                                                    (lambda (_%$%hd4798648026%_
                                                             _%$%e4799248029%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd4798648026%_)
                                                          (let ((_%$%e4798948031%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd4798648026%_)))
                    (let ((_%$%lp-hd4799048035%_ (##car _%$%e4798948031%_))
                          (_%$%lp-tl4799148038%_ (##cdr _%$%e4798948031%_)))
                      (let ((__tmp51553
                             (cons _%$%lp-hd4799048035%_ _%$%e4799248029%_)))
                        (declare (not safe))
                        (_%$%loop4798848022%_
                         _%$%lp-tl4799148038%_
                         __tmp51553))))
                  (let ((_%$%e4799348041%_ (reverse _%$%e4799248029%_)))
                    (let _%lp48061%_ ((_%rest48064%_
                                       (foldr (lambda (_%$%g4857848581%_
                                                       _%$%g4857948584%_)
                                                (cons _%$%g4857848581%_
                                                      _%$%g4857948584%_))
                                              '()
                                              _%$%e4799348041%_))
                                      (_%body48066%_ '()))
                      (let* ((_%__stx5130951311%_ _%rest48064%_)
                             (_%$%g4806948081%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx5130951311%_))))
                        (let ((_%__kont5131251313%_
                               (lambda (_%$%g4807148109%_ _%$%g4807248111%_)
                                 (let* ((_%__stx5125751259%_ _%$%g4807248111%_)
                                        (_%$%g4812848161%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx5125751259%_))))
                                   (let ((_%__kont5126051261%_
                                          (lambda (_%$%g4813048548%_)
                                            (if (gx#stx-null?
                                                 _%$%g4807148109%_)
                                                (let ((__tmp51555
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%generate-thunk47974%_
                                                          _%body48066%_)))
                                                      (__tmp51554
                                                       (foldr (lambda (_%$%g4856248565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g4856348568%_)
                        (cons _%$%g4856248565%_ _%$%g4856348568%_))
                      '()
                      _%$%g4813048548%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%generate-fini47976%_
                                                   __tmp51555
                                                   __tmp51554))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced finally clause"
                                                 _%stx47971%_))))
                                         (_%__kont5126451265%_
                                          (lambda (_%$%g4814348217%_)
                                            (let _%lp48234%_ ((_%rest48237%_
                                                               _%$%g4807148109%_)
                                                              (_%handlers48239%_
                                                               (cons (foldr (lambda (_%$%g4849448497%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             _%$%g4849548500%_)
                                      (cons _%$%g4849448497%_
                                            _%$%g4849548500%_))
                                    '()
                                    _%$%g4814348217%_)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__stx5119151193%_
                                                      _%rest48237%_)
                                                     (_%$%g4824348283%_
                                                      (lambda ()
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx5119151193%_))))
                                                (let ((_%__kont5119451195%_
                                                       (lambda (_%$%g4824548464%_
                                                                _%$%g4824648466%_)
                                                         (let ((__tmp51556
                                                                (cons (foldr (lambda (_%$%g4848248485%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              _%$%g4848348488%_)
                                       (cons _%$%g4848248485%_
                                             _%$%g4848348488%_))
                                     '()
                                     _%$%g4824648466%_)
                              _%handlers48239%_)))
                   (declare (not safe))
                   (_%lp48234%_ _%$%g4824548464%_ __tmp51556))))
              (_%__kont5119851199%_
               (lambda (_%$%g4826248349%_)
                 (let* ((_%$%g4837048378%_
                         (lambda (_%$%g4837148374%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g4837148374%_)))
                        (_%$%g4836948405%_
                         (lambda (_%$%g4837148382%_)
                           (let ((__tmp51558
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons _%$%g4837148382%_ '()))))
                                 (__tmp51557
                                  (foldr (lambda (_%$%g4839648399%_
                                                  _%$%g4839748402%_)
                                           (cons _%$%g4839648399%_
                                                 _%$%g4839748402%_))
                                         '()
                                         _%$%g4826248349%_)))
                             (declare (not safe))
                             (_%generate-fini47976%_ __tmp51558 __tmp51557))))
                        (__tmp51559
                         (let ((__tmp51560
                                (let ()
                                  (declare (not safe))
                                  (_%generate-thunk47974%_ _%body48066%_))))
                           (declare (not safe))
                           (_%generate-catch47977%_
                            _%handlers48239%_
                            __tmp51560))))
                   (declare (not safe))
                   (_%$%g4836948405%_ __tmp51559))))
              (_%__kont5120251203%_
               (lambda ()
                 (let ((__tmp51561
                        (let ()
                          (declare (not safe))
                          (_%generate-thunk47974%_ _%body48066%_))))
                   (declare (not safe))
                   (_%generate-catch47977%_ _%handlers48239%_ __tmp51561)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%g4824248294%_
                                                          (lambda ()
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__stx5119151193%_)
                        (let () (declare (not safe)) (_%__kont5120251203%_))
                        (let () (declare (not safe)) (_%$%g4824348283%_)))))
                 (_%__match5125251253%_
                  (lambda (_%$%e4826348301%_
                           _%$%hd4826448305%_
                           _%$%tl4826548308%_
                           _%$%e4826648311%_
                           _%$%hd4826748315%_
                           _%$%tl4826848318%_
                           _%__splice5120051201%_
                           _%$%target4826948321%_
                           _%$%tl4827148324%_)
                    (letrec ((_%$%loop4827248327%_
                              (lambda (_%$%hd4827048331%_ _%$%fini4827648334%_)
                                (if (gx#stx-pair? _%$%hd4827048331%_)
                                    (let ((_%$%e4827348336%_
                                           (gx#syntax-e _%$%hd4827048331%_)))
                                      (let ((_%$%lp-tl4827548343%_
                                             (##cdr _%$%e4827348336%_))
                                            (_%$%lp-hd4827448340%_
                                             (##car _%$%e4827348336%_)))
                                        (let ((__tmp51562
                                               (cons _%$%lp-hd4827448340%_
                                                     _%$%fini4827648334%_)))
                                          (declare (not safe))
                                          (_%$%loop4827248327%_
                                           _%$%lp-tl4827548343%_
                                           __tmp51562))))
                                    (let ((_%$%fini4827748346%_
                                           (reverse _%$%fini4827648334%_)))
                                      (if (gx#stx-null? _%$%tl4826548308%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont5119851199%_
                                             _%$%fini4827748346%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4824348283%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4827248327%_ _%$%target4826948321%_ '())))))
                 (_%__match5124251243%_
                  (lambda (_%$%e4826348301%_
                           _%$%hd4826448305%_
                           _%$%tl4826548308%_
                           _%$%e4826648311%_
                           _%$%hd4826748315%_
                           _%$%tl4826848318%_)
                    (if (gx#free-identifier=?
                         |gerbil/core/more-sugar[1]#_g51563_|
                         _%$%hd4826748315%_)
                        (if (gx#stx-pair/null? _%$%tl4826848318%_)
                            (let ((_%__splice5120051201%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl4826848318%_
                                    '0)))
                              (let ((_%$%tl4827148324%_
                                     (##vector-ref _%__splice5120051201%_ '1))
                                    (_%$%target4826948321%_
                                     (##vector-ref _%__splice5120051201%_ '0)))
                                (if (gx#stx-null? _%$%tl4827148324%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5125251253%_
                                       _%$%e4826348301%_
                                       _%$%hd4826448305%_
                                       _%$%tl4826548308%_
                                       _%$%e4826648311%_
                                       _%$%hd4826748315%_
                                       _%$%tl4826848318%_
                                       _%__splice5120051201%_
                                       _%$%target4826948321%_
                                       _%$%tl4827148324%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g4824348283%_)))))
                            (let () (declare (not safe)) (_%$%g4824348283%_)))
                        (let () (declare (not safe)) (_%$%g4824348283%_)))))
                 (_%__match5122851229%_
                  (lambda (_%$%e4824748416%_
                           _%$%hd4824848420%_
                           _%$%tl4824948423%_
                           _%$%e4825048426%_
                           _%$%hd4825148430%_
                           _%$%tl4825248433%_
                           _%__splice5119651197%_
                           _%$%target4825348436%_
                           _%$%tl4825548439%_)
                    (letrec ((_%$%loop4825648442%_
                              (lambda (_%$%hd4825448446%_
                                       _%$%handler4826048449%_)
                                (if (gx#stx-pair? _%$%hd4825448446%_)
                                    (let ((_%$%e4825748451%_
                                           (gx#syntax-e _%$%hd4825448446%_)))
                                      (let ((_%$%lp-tl4825948458%_
                                             (##cdr _%$%e4825748451%_))
                                            (_%$%lp-hd4825848455%_
                                             (##car _%$%e4825748451%_)))
                                        (let ((__tmp51564
                                               (cons _%$%lp-hd4825848455%_
                                                     _%$%handler4826048449%_)))
                                          (declare (not safe))
                                          (_%$%loop4825648442%_
                                           _%$%lp-tl4825948458%_
                                           __tmp51564))))
                                    (let ((_%$%handler4826148461%_
                                           (reverse _%$%handler4826048449%_)))
                                      (declare (not safe))
                                      (_%__kont5119451195%_
                                       _%$%tl4824948423%_
                                       _%$%handler4826148461%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4825648442%_ _%$%target4825348436%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (gx#stx-pair?
                                                         _%__stx5119151193%_)
                                                        (let ((_%$%e4824748416%_
                                                               (gx#syntax-e
                                                                _%__stx5119151193%_)))
                                                          (let ((_%$%tl4824948423%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e4824748416%_))
                        (_%$%hd4824848420%_ (##car _%$%e4824748416%_)))
                    (if (gx#stx-pair? _%$%hd4824848420%_)
                        (let ((_%$%e4825048426%_
                               (gx#syntax-e _%$%hd4824848420%_)))
                          (let ((_%$%tl4825248433%_ (##cdr _%$%e4825048426%_))
                                (_%$%hd4825148430%_ (##car _%$%e4825048426%_)))
                            (if (gx#identifier? _%$%hd4825148430%_)
                                (if (gx#free-identifier=?
                                     |gerbil/core/more-sugar[1]#_g51565_|
                                     _%$%hd4825148430%_)
                                    (if (gx#stx-pair/null? _%$%tl4825248433%_)
                                        (let ((_%__splice5119651197%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4825248433%_
                                                '0)))
                                          (let ((_%$%tl4825548439%_
                                                 (##vector-ref
                                                  _%__splice5119651197%_
                                                  '1))
                                                (_%$%target4825348436%_
                                                 (##vector-ref
                                                  _%__splice5119651197%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4825548439%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5122851229%_
                                                   _%$%e4824748416%_
                                                   _%$%hd4824848420%_
                                                   _%$%tl4824948423%_
                                                   _%$%e4825048426%_
                                                   _%$%hd4825148430%_
                                                   _%$%tl4825248433%_
                                                   _%__splice5119651197%_
                                                   _%$%target4825348436%_
                                                   _%$%tl4825548439%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4824348283%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4824348283%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5124251243%_
                                       _%$%e4824748416%_
                                       _%$%hd4824848420%_
                                       _%$%tl4824948423%_
                                       _%$%e4825048426%_
                                       _%$%hd4825148430%_
                                       _%$%tl4825248433%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4824348283%_)))))
                        (let () (declare (not safe)) (_%$%g4824348283%_)))))
                (let () (declare (not safe)) (_%$%g4824248294%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%__kont5126851269%_
                                          (lambda ()
                                            (let ((__tmp51566
                                                   (cons _%$%g4807248111%_
                                                         _%body48066%_)))
                                              (declare (not safe))
                                              (_%lp48061%_
                                               _%$%g4807148109%_
                                               __tmp51566)))))
                                     (let* ((_%__match5130651307%_
                                             (lambda (_%$%e4814448179%_
                                                      _%$%hd4814548183%_
                                                      _%$%tl4814648186%_
                                                      _%__splice5126651267%_
                                                      _%$%target4814748189%_
                                                      _%$%tl4814948192%_)
                                               (letrec ((_%$%loop4815048195%_
                                                         (lambda (_%$%hd4814848199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%handler4815448202%_)
                   (if (gx#stx-pair? _%$%hd4814848199%_)
                       (let ((_%$%e4815148204%_
                              (gx#syntax-e _%$%hd4814848199%_)))
                         (let ((_%$%lp-tl4815348211%_
                                (##cdr _%$%e4815148204%_))
                               (_%$%lp-hd4815248208%_
                                (##car _%$%e4815148204%_)))
                           (let ((__tmp51567
                                  (cons _%$%lp-hd4815248208%_
                                        _%$%handler4815448202%_)))
                             (declare (not safe))
                             (_%$%loop4815048195%_
                              _%$%lp-tl4815348211%_
                              __tmp51567))))
                       (let ((_%$%handler4815548214%_
                              (reverse _%$%handler4815448202%_)))
                         (declare (not safe))
                         (_%__kont5126451265%_ _%$%handler4815548214%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4815048195%_
                                                    _%$%target4814748189%_
                                                    '())))))
                                            (_%__match5129651297%_
                                             (lambda (_%$%e4814448179%_
                                                      _%$%hd4814548183%_
                                                      _%$%tl4814648186%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/more-sugar[1]#_g51568_|
                                                    _%$%hd4814548183%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%tl4814648186%_)
                                                       (let ((_%__splice5126651267%_
                                                              (gx#syntax-split-splice->vector
                                                               _%$%tl4814648186%_
                                                               '0)))
                                                         (let ((_%$%tl4814948192%_
                                                                (##vector-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__splice5126651267%_
                         '1))
                       (_%$%target4814748189%_
                        (##vector-ref _%__splice5126651267%_ '0)))
                   (if (gx#stx-null? _%$%tl4814948192%_)
                       (let ()
                         (declare (not safe))
                         (_%__match5130651307%_
                          _%$%e4814448179%_
                          _%$%hd4814548183%_
                          _%$%tl4814648186%_
                          _%__splice5126651267%_
                          _%$%target4814748189%_
                          _%$%tl4814948192%_))
                       (let () (declare (not safe)) (_%__kont5126851269%_)))))
               (let () (declare (not safe)) (_%__kont5126851269%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5126851269%_)))))
                                            (_%__match5128851289%_
                                             (lambda (_%$%e4813148510%_
                                                      _%$%hd4813248514%_
                                                      _%$%tl4813348517%_
                                                      _%__splice5126251263%_
                                                      _%$%target4813448520%_
                                                      _%$%tl4813648523%_)
                                               (letrec ((_%$%loop4813748526%_
                                                         (lambda (_%$%hd4813548530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%fini4814148533%_)
                   (if (gx#stx-pair? _%$%hd4813548530%_)
                       (let ((_%$%e4813848535%_
                              (gx#syntax-e _%$%hd4813548530%_)))
                         (let ((_%$%lp-tl4814048542%_
                                (##cdr _%$%e4813848535%_))
                               (_%$%lp-hd4813948539%_
                                (##car _%$%e4813848535%_)))
                           (let ((__tmp51569
                                  (cons _%$%lp-hd4813948539%_
                                        _%$%fini4814148533%_)))
                             (declare (not safe))
                             (_%$%loop4813748526%_
                              _%$%lp-tl4814048542%_
                              __tmp51569))))
                       (let ((_%$%fini4814248545%_
                              (reverse _%$%fini4814148533%_)))
                         (declare (not safe))
                         (_%__kont5126051261%_ _%$%fini4814248545%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4813748526%_
                                                    _%$%target4813448520%_
                                                    '()))))))
                                       (if (gx#stx-pair? _%__stx5125751259%_)
                                           (let ((_%$%e4813148510%_
                                                  (gx#syntax-e
                                                   _%__stx5125751259%_)))
                                             (let ((_%$%tl4813348517%_
                                                    (##cdr _%$%e4813148510%_))
                                                   (_%$%hd4813248514%_
                                                    (##car _%$%e4813148510%_)))
                                               (if (gx#identifier?
                                                    _%$%hd4813248514%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/more-sugar[1]#_g51570_|
                                                        _%$%hd4813248514%_)
                                                       (if (gx#stx-pair/null?
                                                            _%$%tl4813348517%_)
                                                           (let ((_%__splice5126251263%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-split-splice->vector
                           _%$%tl4813348517%_
                           '0)))
                     (let ((_%$%tl4813648523%_
                            (##vector-ref _%__splice5126251263%_ '1))
                           (_%$%target4813448520%_
                            (##vector-ref _%__splice5126251263%_ '0)))
                       (if (gx#stx-null? _%$%tl4813648523%_)
                           (let ()
                             (declare (not safe))
                             (_%__match5128851289%_
                              _%$%e4813148510%_
                              _%$%hd4813248514%_
                              _%$%tl4813348517%_
                              _%__splice5126251263%_
                              _%$%target4813448520%_
                              _%$%tl4813648523%_))
                           (let ()
                             (declare (not safe))
                             (_%__kont5126851269%_)))))
                   (let () (declare (not safe)) (_%__kont5126851269%_)))
               (let ()
                 (declare (not safe))
                 (_%__match5129651297%_
                  _%$%e4813148510%_
                  _%$%hd4813248514%_
                  _%$%tl4813348517%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5126851269%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont5126851269%_))))))))
                              (_%__kont5131451315%_
                               (lambda ()
                                 (cons 'begin (reverse _%body48066%_)))))
                          (let ((_%$%g4806848092%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx5130951311%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont5131451315%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g4806948081%_))))))
                            (if (gx#stx-pair? _%__stx5130951311%_)
                                (let ((_%$%e4807348099%_
                                       (gx#syntax-e _%__stx5130951311%_)))
                                  (let ((_%$%tl4807548106%_
                                         (##cdr _%$%e4807348099%_))
                                        (_%$%hd4807448103%_
                                         (##car _%$%e4807348099%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont5131251313%_
                                       _%$%tl4807548106%_
                                       _%$%hd4807448103%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4806848092%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop4798848022%_
                                               _%$%target4798548016%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4797947999%_
                                             _%$%g4798048003%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4797947999%_ _%$%g4798048003%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4797947999%_ _%$%g4798048003%_))))))
            (declare (not safe))
            (_%$%g4797848587%_ _%stx47971%_)))))
    (define |gerbil/core/more-sugar[:0:]#hash|
      (lambda (_%$stx49387%_)
        (let* ((_%$%g4939149420%_
                (lambda (_%$%g4939249416%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4939249416%_)))
               (_%$%g4939049516%_
                (lambda (_%$%g4939249424%_)
                  (if (gx#stx-pair? _%$%g4939249424%_)
                      (let ((_%$%e4939549427%_
                             (gx#syntax-e _%$%g4939249424%_)))
                        (let ((_%$%hd4939649431%_ (##car _%$%e4939549427%_))
                              (_%$%tl4939749434%_ (##cdr _%$%e4939549427%_)))
                          (if (gx#stx-pair/null? _%$%tl4939749434%_)
                              (let ((_g51571_
                                     (gx#syntax-split-splice
                                      _%$%tl4939749434%_
                                      '0)))
                                (begin
                                  (let ((_g51572_
                                         (if (##values? _g51571_)
                                             (##values-length _g51571_)
                                             1)))
                                    (if (not (##fx= _g51572_ 2))
                                        (error "Context expects 2 values"
                                               _g51572_)))
                                  (let ((_%$%target4939849437%_
                                         (##values-ref _g51571_ 0))
                                        (_%$%tl4940049440%_
                                         (##values-ref _g51571_ 1)))
                                    (if (gx#stx-null? _%$%tl4940049440%_)
                                        (letrec ((_%$%loop4940149443%_
                                                  (lambda (_%$%hd4939949447%_
                                                           _%$%val4940549450%_
                                                           _%$%key4940649451%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4939949447%_)
                                                        (let ((_%$%e4940249453%_
                                                               (gx#syntax-e
                                                                _%$%hd4939949447%_)))
                                                          (let ((_%$%lp-hd4940349457%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4940249453%_))
                        (_%$%lp-tl4940449460%_ (##cdr _%$%e4940249453%_)))
                    (if (gx#stx-pair? _%$%lp-hd4940349457%_)
                        (let ((_%$%e4940949463%_
                               (gx#syntax-e _%$%lp-hd4940349457%_)))
                          (let ((_%$%hd4941049467%_ (##car _%$%e4940949463%_))
                                (_%$%tl4941149470%_ (##cdr _%$%e4940949463%_)))
                            (if (gx#stx-pair? _%$%tl4941149470%_)
                                (let ((_%$%e4941249473%_
                                       (gx#syntax-e _%$%tl4941149470%_)))
                                  (let ((_%$%hd4941349477%_
                                         (##car _%$%e4941249473%_))
                                        (_%$%tl4941449480%_
                                         (##cdr _%$%e4941249473%_)))
                                    (if (gx#stx-null? _%$%tl4941449480%_)
                                        (let ((__tmp51574
                                               (cons _%$%hd4941349477%_
                                                     _%$%val4940549450%_))
                                              (__tmp51573
                                               (cons _%$%hd4941049467%_
                                                     _%$%key4940649451%_)))
                                          (declare (not safe))
                                          (_%$%loop4940149443%_
                                           _%$%lp-tl4940449460%_
                                           __tmp51574
                                           __tmp51573))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4939149420%_
                                           _%$%g4939249424%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4939149420%_ _%$%g4939249424%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4939149420%_ _%$%g4939249424%_)))))
                (let ((_%$%val4940749483%_ (reverse _%$%val4940549450%_))
                      (_%$%key4940849485%_ (reverse _%$%key4940649451%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4940749483%_
                                 _%$%key4940849485%_)
                                (foldr (lambda (_%$%g4950449508%_
                                                _%$%g4950549511%_
                                                _%$%g4950649513%_)
                                         (cons (cons _%$%g4950549511%_
                                                     (cons _%$%g4950449508%_
                                                           '()))
                                               _%$%g4950649513%_))
                                       '()
                                       _%$%val4940749483%_
                                       _%$%key4940849485%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4940149443%_
                                             _%$%target4939849437%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4939149420%_
                                           _%$%g4939249424%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4939149420%_ _%$%g4939249424%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4939149420%_ _%$%g4939249424%_))))))
          (declare (not safe))
          (_%$%g4939049516%_ _%$stx49387%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eq|
      (lambda (_%$stx49521%_)
        (let* ((_%$%g4952549554%_
                (lambda (_%$%g4952649550%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4952649550%_)))
               (_%$%g4952449650%_
                (lambda (_%$%g4952649558%_)
                  (if (gx#stx-pair? _%$%g4952649558%_)
                      (let ((_%$%e4952949561%_
                             (gx#syntax-e _%$%g4952649558%_)))
                        (let ((_%$%hd4953049565%_ (##car _%$%e4952949561%_))
                              (_%$%tl4953149568%_ (##cdr _%$%e4952949561%_)))
                          (if (gx#stx-pair/null? _%$%tl4953149568%_)
                              (let ((_g51575_
                                     (gx#syntax-split-splice
                                      _%$%tl4953149568%_
                                      '0)))
                                (begin
                                  (let ((_g51576_
                                         (if (##values? _g51575_)
                                             (##values-length _g51575_)
                                             1)))
                                    (if (not (##fx= _g51576_ 2))
                                        (error "Context expects 2 values"
                                               _g51576_)))
                                  (let ((_%$%target4953249571%_
                                         (##values-ref _g51575_ 0))
                                        (_%$%tl4953449574%_
                                         (##values-ref _g51575_ 1)))
                                    (if (gx#stx-null? _%$%tl4953449574%_)
                                        (letrec ((_%$%loop4953549577%_
                                                  (lambda (_%$%hd4953349581%_
                                                           _%$%val4953949584%_
                                                           _%$%key4954049585%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4953349581%_)
                                                        (let ((_%$%e4953649587%_
                                                               (gx#syntax-e
                                                                _%$%hd4953349581%_)))
                                                          (let ((_%$%lp-hd4953749591%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4953649587%_))
                        (_%$%lp-tl4953849594%_ (##cdr _%$%e4953649587%_)))
                    (if (gx#stx-pair? _%$%lp-hd4953749591%_)
                        (let ((_%$%e4954349597%_
                               (gx#syntax-e _%$%lp-hd4953749591%_)))
                          (let ((_%$%hd4954449601%_ (##car _%$%e4954349597%_))
                                (_%$%tl4954549604%_ (##cdr _%$%e4954349597%_)))
                            (if (gx#stx-pair? _%$%tl4954549604%_)
                                (let ((_%$%e4954649607%_
                                       (gx#syntax-e _%$%tl4954549604%_)))
                                  (let ((_%$%hd4954749611%_
                                         (##car _%$%e4954649607%_))
                                        (_%$%tl4954849614%_
                                         (##cdr _%$%e4954649607%_)))
                                    (if (gx#stx-null? _%$%tl4954849614%_)
                                        (let ((__tmp51578
                                               (cons _%$%hd4954749611%_
                                                     _%$%val4953949584%_))
                                              (__tmp51577
                                               (cons _%$%hd4954449601%_
                                                     _%$%key4954049585%_)))
                                          (declare (not safe))
                                          (_%$%loop4953549577%_
                                           _%$%lp-tl4953849594%_
                                           __tmp51578
                                           __tmp51577))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4952549554%_
                                           _%$%g4952649558%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4952549554%_ _%$%g4952649558%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4952549554%_ _%$%g4952649558%_)))))
                (let ((_%$%val4954149617%_ (reverse _%$%val4953949584%_))
                      (_%$%key4954249619%_ (reverse _%$%key4954049585%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eq)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4954149617%_
                                 _%$%key4954249619%_)
                                (foldr (lambda (_%$%g4963849642%_
                                                _%$%g4963949645%_
                                                _%$%g4964049647%_)
                                         (cons (cons _%$%g4963949645%_
                                                     (cons _%$%g4963849642%_
                                                           '()))
                                               _%$%g4964049647%_))
                                       '()
                                       _%$%val4954149617%_
                                       _%$%key4954249619%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4953549577%_
                                             _%$%target4953249571%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4952549554%_
                                           _%$%g4952649558%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4952549554%_ _%$%g4952649558%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4952549554%_ _%$%g4952649558%_))))))
          (declare (not safe))
          (_%$%g4952449650%_ _%$stx49521%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eqv|
      (lambda (_%$stx49655%_)
        (let* ((_%$%g4965949688%_
                (lambda (_%$%g4966049684%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4966049684%_)))
               (_%$%g4965849784%_
                (lambda (_%$%g4966049692%_)
                  (if (gx#stx-pair? _%$%g4966049692%_)
                      (let ((_%$%e4966349695%_
                             (gx#syntax-e _%$%g4966049692%_)))
                        (let ((_%$%hd4966449699%_ (##car _%$%e4966349695%_))
                              (_%$%tl4966549702%_ (##cdr _%$%e4966349695%_)))
                          (if (gx#stx-pair/null? _%$%tl4966549702%_)
                              (let ((_g51579_
                                     (gx#syntax-split-splice
                                      _%$%tl4966549702%_
                                      '0)))
                                (begin
                                  (let ((_g51580_
                                         (if (##values? _g51579_)
                                             (##values-length _g51579_)
                                             1)))
                                    (if (not (##fx= _g51580_ 2))
                                        (error "Context expects 2 values"
                                               _g51580_)))
                                  (let ((_%$%target4966649705%_
                                         (##values-ref _g51579_ 0))
                                        (_%$%tl4966849708%_
                                         (##values-ref _g51579_ 1)))
                                    (if (gx#stx-null? _%$%tl4966849708%_)
                                        (letrec ((_%$%loop4966949711%_
                                                  (lambda (_%$%hd4966749715%_
                                                           _%$%val4967349718%_
                                                           _%$%key4967449719%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4966749715%_)
                                                        (let ((_%$%e4967049721%_
                                                               (gx#syntax-e
                                                                _%$%hd4966749715%_)))
                                                          (let ((_%$%lp-hd4967149725%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4967049721%_))
                        (_%$%lp-tl4967249728%_ (##cdr _%$%e4967049721%_)))
                    (if (gx#stx-pair? _%$%lp-hd4967149725%_)
                        (let ((_%$%e4967749731%_
                               (gx#syntax-e _%$%lp-hd4967149725%_)))
                          (let ((_%$%hd4967849735%_ (##car _%$%e4967749731%_))
                                (_%$%tl4967949738%_ (##cdr _%$%e4967749731%_)))
                            (if (gx#stx-pair? _%$%tl4967949738%_)
                                (let ((_%$%e4968049741%_
                                       (gx#syntax-e _%$%tl4967949738%_)))
                                  (let ((_%$%hd4968149745%_
                                         (##car _%$%e4968049741%_))
                                        (_%$%tl4968249748%_
                                         (##cdr _%$%e4968049741%_)))
                                    (if (gx#stx-null? _%$%tl4968249748%_)
                                        (let ((__tmp51582
                                               (cons _%$%hd4968149745%_
                                                     _%$%val4967349718%_))
                                              (__tmp51581
                                               (cons _%$%hd4967849735%_
                                                     _%$%key4967449719%_)))
                                          (declare (not safe))
                                          (_%$%loop4966949711%_
                                           _%$%lp-tl4967249728%_
                                           __tmp51582
                                           __tmp51581))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4965949688%_
                                           _%$%g4966049692%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4965949688%_ _%$%g4966049692%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4965949688%_ _%$%g4966049692%_)))))
                (let ((_%$%val4967549751%_ (reverse _%$%val4967349718%_))
                      (_%$%key4967649753%_ (reverse _%$%key4967449719%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eqv)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4967549751%_
                                 _%$%key4967649753%_)
                                (foldr (lambda (_%$%g4977249776%_
                                                _%$%g4977349779%_
                                                _%$%g4977449781%_)
                                         (cons (cons _%$%g4977349779%_
                                                     (cons _%$%g4977249776%_
                                                           '()))
                                               _%$%g4977449781%_))
                                       '()
                                       _%$%val4967549751%_
                                       _%$%key4967649753%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4966949711%_
                                             _%$%target4966649705%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4965949688%_
                                           _%$%g4966049692%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4965949688%_ _%$%g4966049692%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4965949688%_ _%$%g4966049692%_))))))
          (declare (not safe))
          (_%$%g4965849784%_ _%$stx49655%_))))
    (define |gerbil/core/more-sugar[:0:]#~hash-table|
      (lambda (_%stx49789%_)
        (let* ((_%$%g4979249816%_
                (lambda (_%$%g4979349812%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4979349812%_)))
               (_%$%g4979150057%_
                (lambda (_%$%g4979349820%_)
                  (if (gx#stx-pair? _%$%g4979349820%_)
                      (let ((_%$%e4979649823%_
                             (gx#syntax-e _%$%g4979349820%_)))
                        (let ((_%$%hd4979749827%_ (##car _%$%e4979649823%_))
                              (_%$%tl4979849830%_ (##cdr _%$%e4979649823%_)))
                          (if (gx#stx-pair? _%$%tl4979849830%_)
                              (let ((_%$%e4979949833%_
                                     (gx#syntax-e _%$%tl4979849830%_)))
                                (let ((_%$%hd4980049837%_
                                       (##car _%$%e4979949833%_))
                                      (_%$%tl4980149840%_
                                       (##cdr _%$%e4979949833%_)))
                                  (if (gx#stx-pair/null? _%$%tl4980149840%_)
                                      (let ((_g51583_
                                             (gx#syntax-split-splice
                                              _%$%tl4980149840%_
                                              '0)))
                                        (begin
                                          (let ((_g51584_
                                                 (if (##values? _g51583_)
                                                     (##values-length _g51583_)
                                                     1)))
                                            (if (not (##fx= _g51584_ 2))
                                                (error "Context expects 2 values"
                                                       _g51584_)))
                                          (let ((_%$%target4980249843%_
                                                 (##values-ref _g51583_ 0))
                                                (_%$%tl4980449846%_
                                                 (##values-ref _g51583_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4980449846%_)
                                                (letrec ((_%$%loop4980549849%_
                                                          (lambda (_%$%hd4980349853%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%entry4980949856%_)
                    (if (gx#stx-pair? _%$%hd4980349853%_)
                        (let ((_%$%e4980649858%_
                               (gx#syntax-e _%$%hd4980349853%_)))
                          (let ((_%$%lp-hd4980749862%_
                                 (##car _%$%e4980649858%_))
                                (_%$%lp-tl4980849865%_
                                 (##cdr _%$%e4980649858%_)))
                            (let ((__tmp51585
                                   (cons _%$%lp-hd4980749862%_
                                         _%$%entry4980949856%_)))
                              (declare (not safe))
                              (_%$%loop4980549849%_
                               _%$%lp-tl4980849865%_
                               __tmp51585))))
                        (let* ((_%$%entry4981049868%_
                                (reverse _%$%entry4980949856%_))
                               (_%$%g4989149899%_
                                (lambda (_%$%g4989249895%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g4989249895%_)))
                               (_%$%g4989050045%_
                                (lambda (_%$%g4989249903%_)
                                  (let* ((_%$%g4991849944%_
                                          (lambda (_%$%g4991949940%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g4991949940%_)))
                                         (_%$%g4991750033%_
                                          (lambda (_%$%g4991949948%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%g4991949948%_)
                                                (let ((_g51586_
                                                       (gx#syntax-split-splice
                                                        _%$%g4991949948%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51587_
                                                           (if (##values?
                                                                _g51586_)
                                                               (##values-length
                                                                _g51586_)
                                                               1)))
                                                      (if (not (##fx= _g51587_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51587_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4992249951%_
                                                           (##values-ref
                                                            _g51586_
                                                            0))
                                                          (_%$%tl4992449954%_
                                                           (##values-ref
                                                            _g51586_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4992449954%_)
                                                          (letrec ((_%$%loop4992549957%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4992349961%_
                                     _%$%val4992949964%_
                                     _%$%key4993049965%_)
                              (if (gx#stx-pair? _%$%hd4992349961%_)
                                  (let ((_%$%e4992649967%_
                                         (gx#syntax-e _%$%hd4992349961%_)))
                                    (let ((_%$%lp-hd4992749971%_
                                           (##car _%$%e4992649967%_))
                                          (_%$%lp-tl4992849974%_
                                           (##cdr _%$%e4992649967%_)))
                                      (if (gx#stx-pair? _%$%lp-hd4992749971%_)
                                          (let ((_%$%e4993349977%_
                                                 (gx#syntax-e
                                                  _%$%lp-hd4992749971%_)))
                                            (let ((_%$%hd4993449981%_
                                                   (##car _%$%e4993349977%_))
                                                  (_%$%tl4993549984%_
                                                   (##cdr _%$%e4993349977%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl4993549984%_)
                                                  (let ((_%$%e4993649987%_
                                                         (gx#syntax-e
                                                          _%$%tl4993549984%_)))
                                                    (let ((_%$%hd4993749991%_
                                                           (##car _%$%e4993649987%_))
                                                          (_%$%tl4993849994%_
                                                           (##cdr _%$%e4993649987%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4993849994%_)
                                                          (let ((__tmp51589
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%hd4993749991%_ _%$%val4992949964%_))
                        (__tmp51588
                         (cons _%$%hd4993449981%_ _%$%key4993049965%_)))
                    (declare (not safe))
                    (_%$%loop4992549957%_
                     _%$%lp-tl4992849974%_
                     __tmp51589
                     __tmp51588))
                  (let ()
                    (declare (not safe))
                    (_%$%g4991849944%_ _%$%g4991949948%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4991849944%_
                                                     _%$%g4991949948%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4991849944%_
                                             _%$%g4991949948%_)))))
                                  (let ((_%$%val4993149997%_
                                         (reverse _%$%val4992949964%_))
                                        (_%$%key4993249999%_
                                         (reverse _%$%key4993049965%_)))
                                    (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'ht)
                                                      (cons (cons _%$%hd4980049837%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons 'size: (cons _%$%g4989249903%_ '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%val4993149997%_
                                                   _%$%key4993249999%_)
                                                  (foldr (lambda (_%$%g5002150025%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g5002250028%_
                          _%$%g5002350030%_)
                   (cons (cons (gx#datum->syntax '#f 'hash-put!)
                               (cons (gx#datum->syntax '#f 'ht)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quasiquote)
                                                 (cons _%$%g5002250028%_ '()))
                                           (cons _%$%g5002150025%_ '()))))
                         _%$%g5002350030%_))
                 (cons (gx#datum->syntax '#f 'ht) '())
                 _%$%val4993149997%_
                 _%$%key4993249999%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ()
                      (declare (not safe))
                      (_%$%loop4992549957%_ _%$%target4992249951%_ '() '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4991849944%_ _%$%g4991949948%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4991849944%_
                                                   _%$%g4991949948%_)))))
                                         (__tmp51590
                                          (foldr (lambda (_%$%g5003650039%_
                                                          _%$%g5003750042%_)
                                                   (cons _%$%g5003650039%_
                                                         _%$%g5003750042%_))
                                                 '()
                                                 _%$%entry4981049868%_)))
                                    (declare (not safe))
                                    (_%$%g4991750033%_ __tmp51590))))
                               (__tmp51591
                                (gx#stx-length
                                 (foldr (lambda (_%$%g5004850051%_
                                                 _%$%g5004950054%_)
                                          (cons _%$%g5004850051%_
                                                _%$%g5004950054%_))
                                        '()
                                        _%$%entry4981049868%_))))
                          (declare (not safe))
                          (_%$%g4989050045%_ __tmp51591))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4980549849%_
                                                     _%$%target4980249843%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4979249816%_
                                                   _%$%g4979349820%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4979249816%_
                                         _%$%g4979349820%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4979249816%_ _%$%g4979349820%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4979249816%_ _%$%g4979349820%_))))))
          (declare (not safe))
          (_%$%g4979150057%_ _%stx49789%_))))
    (define |gerbil/core/more-sugar[:0:]#@bytes|
      (lambda (_%stx50063%_)
        (let* ((_%$%g5006650080%_
                (lambda (_%$%g5006750076%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5006750076%_)))
               (_%$%g5006550152%_
                (lambda (_%$%g5006750084%_)
                  (if (gx#stx-pair? _%$%g5006750084%_)
                      (let ((_%$%e5006950087%_
                             (gx#syntax-e _%$%g5006750084%_)))
                        (let ((_%$%hd5007050091%_ (##car _%$%e5006950087%_))
                              (_%$%tl5007150094%_ (##cdr _%$%e5006950087%_)))
                          (if (gx#stx-pair? _%$%tl5007150094%_)
                              (let ((_%$%e5007250097%_
                                     (gx#syntax-e _%$%tl5007150094%_)))
                                (let ((_%$%hd5007350101%_
                                       (##car _%$%e5007250097%_))
                                      (_%$%tl5007450104%_
                                       (##cdr _%$%e5007250097%_)))
                                  (if (gx#stx-null? _%$%tl5007450104%_)
                                      (if (gx#stx-string? _%$%hd5007350101%_)
                                          (let* ((_%$%g5012150129%_
                                                  (lambda (_%$%g5012250125%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g5012250125%_)))
                                                 (_%$%g5012050148%_
                                                  (lambda (_%$%g5012250133%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g5012250133%_
                                                                '()))))
                                                 (__tmp51592
                                                  (string->bytes
                                                   (gx#stx-e
                                                    _%$%hd5007350101%_))))
                                            (declare (not safe))
                                            (_%$%g5012050148%_ __tmp51592))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5006650080%_
                                             _%$%g5006750084%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5006650080%_
                                         _%$%g5006750084%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5006650080%_ _%$%g5006750084%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5006650080%_ _%$%g5006750084%_))))))
          (declare (not safe))
          (_%$%g5006550152%_ _%stx50063%_))))
    (define |gerbil/core/more-sugar[:0:]#@eval|
      (lambda (_%stx50156%_)
        (let* ((_%$%g5015950173%_
                (lambda (_%$%g5016050169%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5016050169%_)))
               (_%$%g5015850245%_
                (lambda (_%$%g5016050177%_)
                  (if (gx#stx-pair? _%$%g5016050177%_)
                      (let ((_%$%e5016250180%_
                             (gx#syntax-e _%$%g5016050177%_)))
                        (let ((_%$%hd5016350184%_ (##car _%$%e5016250180%_))
                              (_%$%tl5016450187%_ (##cdr _%$%e5016250180%_)))
                          (if (gx#stx-pair? _%$%tl5016450187%_)
                              (let ((_%$%e5016550190%_
                                     (gx#syntax-e _%$%tl5016450187%_)))
                                (let ((_%$%hd5016650194%_
                                       (##car _%$%e5016550190%_))
                                      (_%$%tl5016750197%_
                                       (##cdr _%$%e5016550190%_)))
                                  (if (gx#stx-null? _%$%tl5016750197%_)
                                      (let* ((_%$%g5021450222%_
                                              (lambda (_%$%g5021550218%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g5021550218%_)))
                                             (_%$%g5021350241%_
                                              (lambda (_%$%g5021550226%_)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%g5021550226%_
                                                            '()))))
                                             (__tmp51593
                                              (gx#eval-syntax+1
                                               _%$%hd5016650194%_)))
                                        (declare (not safe))
                                        (_%$%g5021350241%_ __tmp51593))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5015950173%_
                                         _%$%g5016050177%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5015950173%_ _%$%g5016050177%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5015950173%_ _%$%g5016050177%_))))))
          (declare (not safe))
          (_%$%g5015850245%_ _%stx50156%_))))
    (define |gerbil/core/more-sugar[:0:]#eval-when-compile|
      (lambda (_%stx50249%_)
        (let* ((_%$%g5025250266%_
                (lambda (_%$%g5025350262%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5025350262%_)))
               (_%$%g5025150307%_
                (lambda (_%$%g5025350270%_)
                  (if (gx#stx-pair? _%$%g5025350270%_)
                      (let ((_%$%e5025550273%_
                             (gx#syntax-e _%$%g5025350270%_)))
                        (let ((_%$%hd5025650277%_ (##car _%$%e5025550273%_))
                              (_%$%tl5025750280%_ (##cdr _%$%e5025550273%_)))
                          (if (gx#stx-pair? _%$%tl5025750280%_)
                              (let ((_%$%e5025850283%_
                                     (gx#syntax-e _%$%tl5025750280%_)))
                                (let ((_%$%hd5025950287%_
                                       (##car _%$%e5025850283%_))
                                      (_%$%tl5026050290%_
                                       (##cdr _%$%e5025850283%_)))
                                  (if (gx#stx-null? _%$%tl5026050290%_)
                                      (let ()
                                        (if (gx#current-expander-compiling?)
                                            (gx#eval-syntax _%$%hd5025950287%_)
                                            '#!void)
                                        (cons (gx#datum->syntax '#f 'void)
                                              '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5025250266%_
                                         _%$%g5025350270%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5025250266%_ _%$%g5025350270%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5025250266%_ _%$%g5025350270%_))))))
          (declare (not safe))
          (_%$%g5025150307%_ _%stx50249%_))))
    (define |gerbil/core/more-sugar[:0:]#with-id|
      (lambda (_%stx50311%_)
        (let* ((_%$%g5031450347%_
                (lambda (_%$%g5031550343%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5031550343%_)))
               (_%$%g5031350852%_
                (lambda (_%$%g5031550351%_)
                  (if (gx#stx-pair? _%$%g5031550351%_)
                      (let ((_%$%e5031850354%_
                             (gx#syntax-e _%$%g5031550351%_)))
                        (let ((_%$%hd5031950358%_ (##car _%$%e5031850354%_))
                              (_%$%tl5032050361%_ (##cdr _%$%e5031850354%_)))
                          (if (gx#stx-pair? _%$%tl5032050361%_)
                              (let ((_%$%e5032150364%_
                                     (gx#syntax-e _%$%tl5032050361%_)))
                                (let ((_%$%hd5032250368%_
                                       (##car _%$%e5032150364%_))
                                      (_%$%tl5032350371%_
                                       (##cdr _%$%e5032150364%_)))
                                  (if (gx#stx-pair/null? _%$%hd5032250368%_)
                                      (let ((_g51594_
                                             (gx#syntax-split-splice
                                              _%$%hd5032250368%_
                                              '0)))
                                        (begin
                                          (let ((_g51595_
                                                 (if (##values? _g51594_)
                                                     (##values-length _g51594_)
                                                     1)))
                                            (if (not (##fx= _g51595_ 2))
                                                (error "Context expects 2 values"
                                                       _g51595_)))
                                          (let ((_%$%target5032450374%_
                                                 (##values-ref _g51594_ 0))
                                                (_%$%tl5032650377%_
                                                 (##values-ref _g51594_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5032650377%_)
                                                (letrec ((_%$%loop5032750380%_
                                                          (lambda (_%$%hd5032550384%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause5033150387%_)
                    (if (gx#stx-pair? _%$%hd5032550384%_)
                        (let ((_%$%e5032850389%_
                               (gx#syntax-e _%$%hd5032550384%_)))
                          (let ((_%$%lp-hd5032950393%_
                                 (##car _%$%e5032850389%_))
                                (_%$%lp-tl5033050396%_
                                 (##cdr _%$%e5032850389%_)))
                            (let ((__tmp51596
                                   (cons _%$%lp-hd5032950393%_
                                         _%$%clause5033150387%_)))
                              (declare (not safe))
                              (_%$%loop5032750380%_
                               _%$%lp-tl5033050396%_
                               __tmp51596))))
                        (let ((_%$%clause5033250399%_
                               (reverse _%$%clause5033150387%_)))
                          (if (gx#stx-pair/null? _%$%tl5032350371%_)
                              (let ((_g51597_
                                     (gx#syntax-split-splice
                                      _%$%tl5032350371%_
                                      '0)))
                                (begin
                                  (let ((_g51598_
                                         (if (##values? _g51597_)
                                             (##values-length _g51597_)
                                             1)))
                                    (if (not (##fx= _g51598_ 2))
                                        (error "Context expects 2 values"
                                               _g51598_)))
                                  (let ((_%$%target5033350402%_
                                         (##values-ref _g51597_ 0))
                                        (_%$%tl5033550405%_
                                         (##values-ref _g51597_ 1)))
                                    (if (gx#stx-null? _%$%tl5033550405%_)
                                        (letrec ((_%$%loop5033650408%_
                                                  (lambda (_%$%hd5033450412%_
                                                           _%$%body5034050415%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd5033450412%_)
                                                        (let ((_%$%e5033750417%_
                                                               (gx#syntax-e
                                                                _%$%hd5033450412%_)))
                                                          (let ((_%$%lp-hd5033850421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5033750417%_))
                        (_%$%lp-tl5033950424%_ (##cdr _%$%e5033750417%_)))
                    (let ((__tmp51599
                           (cons _%$%lp-hd5033850421%_ _%$%body5034050415%_)))
                      (declare (not safe))
                      (_%$%loop5033650408%_
                       _%$%lp-tl5033950424%_
                       __tmp51599))))
                (let* ((_%$%body5034150427%_ (reverse _%$%body5034050415%_))
                       (_%subs50841%_
                        (map (lambda (_%clause50454%_)
                               (let* ((_%__stx5132751329%_ _%clause50454%_)
                                      (_%$%g5046050531%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx5132751329%_))))
                                 (let ((_%__kont5133051331%_
                                        (lambda (_%$%g5046250810%_
                                                 _%$%g5046350812%_)
                                          (cons _%$%g5046350812%_
                                                (gx#syntax-local-temp
                                                 (gx#stx-e
                                                  _%$%g5046250810%_)))))
                                       (_%__kont5133251333%_
                                        (lambda (_%$%g5047650744%_
                                                 _%$%g5047750746%_)
                                          (cons _%$%g5047750746%_
                                                (gx#genident 'local-id))))
                                       (_%__kont5133451335%_
                                        (lambda (_%$%g5049050678%_
                                                 _%$%g5049150680%_)
                                          (cons _%$%g5049150680%_
                                                (gx#syntax-local-introduce
                                                 _%$%g5049050678%_))))
                                       (_%__kont5133651337%_
                                        (lambda (_%$%g5050450596%_
                                                 _%$%g5050550598%_
                                                 _%$%g5050650599%_
                                                 _%$%g5050750600%_)
                                          (cons _%$%g5050750600%_
                                                (gx#stx-identifier
                                                 _%$%g5050650599%_
                                                 (cons _%$%g5050550598%_
                                                       (foldr (lambda (_%$%g5062250625%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g5062350628%_)
                        (cons _%$%g5062250625%_ _%$%g5062350628%_))
                      '()
                      _%$%g5050450596%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let* ((_%__match5146251463%_
                                           (lambda (_%$%e5050850538%_
                                                    _%$%hd5050950542%_
                                                    _%$%tl5051050545%_
                                                    _%$%e5051150548%_
                                                    _%$%hd5051250552%_
                                                    _%$%tl5051350555%_
                                                    _%$%e5051450558%_
                                                    _%$%hd5051550562%_
                                                    _%$%tl5051650565%_
                                                    _%__splice5133851339%_
                                                    _%$%target5051750568%_
                                                    _%$%tl5051950571%_)
                                             (letrec ((_%$%loop5052050574%_
                                                       (lambda (_%$%hd5051850578%_
                                                                _%$%components5052450581%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd5051850578%_)
                                                             (let ((_%$%e5052150583%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd5051850578%_)))
                       (let ((_%$%lp-tl5052350590%_ (##cdr _%$%e5052150583%_))
                             (_%$%lp-hd5052250587%_ (##car _%$%e5052150583%_)))
                         (let ((__tmp51600
                                (cons _%$%lp-hd5052250587%_
                                      _%$%components5052450581%_)))
                           (declare (not safe))
                           (_%$%loop5052050574%_
                            _%$%lp-tl5052350590%_
                            __tmp51600))))
                     (let ((_%$%components5052550593%_
                            (reverse _%$%components5052450581%_)))
                       (let ((_%$%g5050450596%_ _%$%components5052550593%_)
                             (_%$%g5050550598%_ _%$%hd5051550562%_)
                             (_%$%g5050650599%_ _%$%hd5051250552%_)
                             (_%$%g5050750600%_ _%$%hd5050950542%_))
                         (if (gx#identifier? _%$%g5050750600%_)
                             (let ()
                               (declare (not safe))
                               (_%__kont5133651337%_
                                _%$%g5050450596%_
                                _%$%g5050550598%_
                                _%$%g5050650599%_
                                _%$%g5050750600%_))
                             (let ()
                               (declare (not safe))
                               (_%$%g5046050531%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop5052050574%_
                                                  _%$%target5051750568%_
                                                  '())))))
                                          (_%__match5144851449%_
                                           (lambda (_%$%e5050850538%_
                                                    _%$%hd5050950542%_
                                                    _%$%tl5051050545%_
                                                    _%$%e5051150548%_
                                                    _%$%hd5051250552%_
                                                    _%$%tl5051350555%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl5051350555%_)
                                                 (let ((_%$%e5051450558%_
                                                        (gx#syntax-e
                                                         _%$%tl5051350555%_)))
                                                   (let ((_%$%tl5051650565%_
                                                          (##cdr _%$%e5051450558%_))
                                                         (_%$%hd5051550562%_
                                                          (##car _%$%e5051450558%_)))
                                                     (if (gx#stx-pair/null?
                                                          _%$%tl5051650565%_)
                                                         (let ((_%__splice5133851339%_
                                                                (gx#syntax-split-splice->vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl5051650565%_
                         '0)))
                   (let ((_%$%tl5051950571%_
                          (##vector-ref _%__splice5133851339%_ '1))
                         (_%$%target5051750568%_
                          (##vector-ref _%__splice5133851339%_ '0)))
                     (if (gx#stx-null? _%$%tl5051950571%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5146251463%_
                            _%$%e5050850538%_
                            _%$%hd5050950542%_
                            _%$%tl5051050545%_
                            _%$%e5051150548%_
                            _%$%hd5051250552%_
                            _%$%tl5051350555%_
                            _%$%e5051450558%_
                            _%$%hd5051550562%_
                            _%$%tl5051650565%_
                            _%__splice5133851339%_
                            _%$%target5051750568%_
                            _%$%tl5051950571%_))
                         (let () (declare (not safe)) (_%$%g5046050531%_)))))
                 (let () (declare (not safe)) (_%$%g5046050531%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5046050531%_)))))
                                          (_%__match5143651437%_
                                           (lambda (_%$%e5049250638%_
                                                    _%$%hd5049350642%_
                                                    _%$%tl5049450645%_
                                                    _%$%e5049550648%_
                                                    _%$%hd5049650652%_
                                                    _%$%tl5049750655%_
                                                    _%$%e5049850658%_
                                                    _%$%hd5049950662%_
                                                    _%$%tl5050050665%_
                                                    _%$%e5050150668%_
                                                    _%$%hd5050250672%_
                                                    _%$%tl5050350675%_)
                                             (let ((_%$%g5049050678%_
                                                    _%$%hd5050250672%_)
                                                   (_%$%g5049150680%_
                                                    _%$%hd5049350642%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5049150680%_)
                                                        (gx#identifier?
                                                         _%$%g5049050678%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5133451335%_
                                                      _%$%g5049050678%_
                                                      _%$%g5049150680%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5046050531%_))))))
                                          (_%__match5142451425%_
                                           (lambda (_%$%e5049250638%_
                                                    _%$%hd5049350642%_
                                                    _%$%tl5049450645%_
                                                    _%$%e5049550648%_
                                                    _%$%hd5049650652%_
                                                    _%$%tl5049750655%_
                                                    _%$%e5049850658%_
                                                    _%$%hd5049950662%_
                                                    _%$%tl5050050665%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51601_|
                                                  _%$%hd5049950662%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5050050665%_)
                                                     (let ((_%$%e5050150668%_
                                                            (gx#syntax-e
                                                             _%$%tl5050050665%_)))
                                                       (let ((_%$%tl5050350675%_
                                                              (##cdr _%$%e5050150668%_))
                                                             (_%$%hd5050250672%_
                                                              (##car _%$%e5050150668%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5050350675%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5049750655%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5143651437%_
                            _%$%e5049250638%_
                            _%$%hd5049350642%_
                            _%$%tl5049450645%_
                            _%$%e5049550648%_
                            _%$%hd5049650652%_
                            _%$%tl5049750655%_
                            _%$%e5049850658%_
                            _%$%hd5049950662%_
                            _%$%tl5050050665%_
                            _%$%e5050150668%_
                            _%$%hd5050250672%_
                            _%$%tl5050350675%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5144851449%_
                            _%$%e5049250638%_
                            _%$%hd5049350642%_
                            _%$%tl5049450645%_
                            _%$%e5049550648%_
                            _%$%hd5049650652%_
                            _%$%tl5049750655%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5144851449%_
                        _%$%e5049250638%_
                        _%$%hd5049350642%_
                        _%$%tl5049450645%_
                        _%$%e5049550648%_
                        _%$%hd5049650652%_
                        _%$%tl5049750655%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5144851449%_
                                                        _%$%e5049250638%_
                                                        _%$%hd5049350642%_
                                                        _%$%tl5049450645%_
                                                        _%$%e5049550648%_
                                                        _%$%hd5049650652%_
                                                        _%$%tl5049750655%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5144851449%_
                                                    _%$%e5049250638%_
                                                    _%$%hd5049350642%_
                                                    _%$%tl5049450645%_
                                                    _%$%e5049550648%_
                                                    _%$%hd5049650652%_
                                                    _%$%tl5049750655%_)))))
                                          (_%__match5140451405%_
                                           (lambda (_%$%e5047850704%_
                                                    _%$%hd5047950708%_
                                                    _%$%tl5048050711%_
                                                    _%$%e5048150714%_
                                                    _%$%hd5048250718%_
                                                    _%$%tl5048350721%_
                                                    _%$%e5048450724%_
                                                    _%$%hd5048550728%_
                                                    _%$%tl5048650731%_
                                                    _%$%e5048750734%_
                                                    _%$%hd5048850738%_
                                                    _%$%tl5048950741%_)
                                             (let ((_%$%g5047650744%_
                                                    _%$%hd5048850738%_)
                                                   (_%$%g5047750746%_
                                                    _%$%hd5047950708%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5047750746%_)
                                                        (gx#identifier?
                                                         _%$%g5047650744%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5133251333%_
                                                      _%$%g5047650744%_
                                                      _%$%g5047750746%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5046050531%_))))))
                                          (_%__match5139251393%_
                                           (lambda (_%$%e5047850704%_
                                                    _%$%hd5047950708%_
                                                    _%$%tl5048050711%_
                                                    _%$%e5048150714%_
                                                    _%$%hd5048250718%_
                                                    _%$%tl5048350721%_
                                                    _%$%e5048450724%_
                                                    _%$%hd5048550728%_
                                                    _%$%tl5048650731%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51602_|
                                                  _%$%hd5048550728%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5048650731%_)
                                                     (let ((_%$%e5048750734%_
                                                            (gx#syntax-e
                                                             _%$%tl5048650731%_)))
                                                       (let ((_%$%tl5048950741%_
                                                              (##cdr _%$%e5048750734%_))
                                                             (_%$%hd5048850738%_
                                                              (##car _%$%e5048750734%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5048950741%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5048350721%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5140451405%_
                            _%$%e5047850704%_
                            _%$%hd5047950708%_
                            _%$%tl5048050711%_
                            _%$%e5048150714%_
                            _%$%hd5048250718%_
                            _%$%tl5048350721%_
                            _%$%e5048450724%_
                            _%$%hd5048550728%_
                            _%$%tl5048650731%_
                            _%$%e5048750734%_
                            _%$%hd5048850738%_
                            _%$%tl5048950741%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5144851449%_
                            _%$%e5047850704%_
                            _%$%hd5047950708%_
                            _%$%tl5048050711%_
                            _%$%e5048150714%_
                            _%$%hd5048250718%_
                            _%$%tl5048350721%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5144851449%_
                        _%$%e5047850704%_
                        _%$%hd5047950708%_
                        _%$%tl5048050711%_
                        _%$%e5048150714%_
                        _%$%hd5048250718%_
                        _%$%tl5048350721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5144851449%_
                                                        _%$%e5047850704%_
                                                        _%$%hd5047950708%_
                                                        _%$%tl5048050711%_
                                                        _%$%e5048150714%_
                                                        _%$%hd5048250718%_
                                                        _%$%tl5048350721%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5142451425%_
                                                    _%$%e5047850704%_
                                                    _%$%hd5047950708%_
                                                    _%$%tl5048050711%_
                                                    _%$%e5048150714%_
                                                    _%$%hd5048250718%_
                                                    _%$%tl5048350721%_
                                                    _%$%e5048450724%_
                                                    _%$%hd5048550728%_
                                                    _%$%tl5048650731%_)))))
                                          (_%__match5137251373%_
                                           (lambda (_%$%e5046450770%_
                                                    _%$%hd5046550774%_
                                                    _%$%tl5046650777%_
                                                    _%$%e5046750780%_
                                                    _%$%hd5046850784%_
                                                    _%$%tl5046950787%_
                                                    _%$%e5047050790%_
                                                    _%$%hd5047150794%_
                                                    _%$%tl5047250797%_
                                                    _%$%e5047350800%_
                                                    _%$%hd5047450804%_
                                                    _%$%tl5047550807%_)
                                             (let ((_%$%g5046250810%_
                                                    _%$%hd5047450804%_)
                                                   (_%$%g5046350812%_
                                                    _%$%hd5046550774%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5046350812%_)
                                                        (gx#identifier?
                                                         _%$%g5046250810%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5133051331%_
                                                      _%$%g5046250810%_
                                                      _%$%g5046350812%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5046050531%_)))))))
                                     (if (gx#stx-pair? _%__stx5132751329%_)
                                         (let ((_%$%e5046450770%_
                                                (gx#syntax-e
                                                 _%__stx5132751329%_)))
                                           (let ((_%$%tl5046650777%_
                                                  (##cdr _%$%e5046450770%_))
                                                 (_%$%hd5046550774%_
                                                  (##car _%$%e5046450770%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl5046650777%_)
                                                 (let ((_%$%e5046750780%_
                                                        (gx#syntax-e
                                                         _%$%tl5046650777%_)))
                                                   (let ((_%$%tl5046950787%_
                                                          (##cdr _%$%e5046750780%_))
                                                         (_%$%hd5046850784%_
                                                          (##car _%$%e5046750780%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%hd5046850784%_)
                                                         (let ((_%$%e5047050790%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd5046850784%_)))
                   (let ((_%$%tl5047250797%_ (##cdr _%$%e5047050790%_))
                         (_%$%hd5047150794%_ (##car _%$%e5047050790%_)))
                     (if (gx#identifier? _%$%hd5047150794%_)
                         (if (gx#free-identifier=?
                              |gerbil/core/more-sugar[1]#_g51603_|
                              _%$%hd5047150794%_)
                             (if (gx#stx-pair? _%$%tl5047250797%_)
                                 (let ((_%$%e5047350800%_
                                        (gx#syntax-e _%$%tl5047250797%_)))
                                   (let ((_%$%tl5047550807%_
                                          (##cdr _%$%e5047350800%_))
                                         (_%$%hd5047450804%_
                                          (##car _%$%e5047350800%_)))
                                     (if (gx#stx-null? _%$%tl5047550807%_)
                                         (if (gx#stx-null? _%$%tl5046950787%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5137251373%_
                                                _%$%e5046450770%_
                                                _%$%hd5046550774%_
                                                _%$%tl5046650777%_
                                                _%$%e5046750780%_
                                                _%$%hd5046850784%_
                                                _%$%tl5046950787%_
                                                _%$%e5047050790%_
                                                _%$%hd5047150794%_
                                                _%$%tl5047250797%_
                                                _%$%e5047350800%_
                                                _%$%hd5047450804%_
                                                _%$%tl5047550807%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5144851449%_
                                                _%$%e5046450770%_
                                                _%$%hd5046550774%_
                                                _%$%tl5046650777%_
                                                _%$%e5046750780%_
                                                _%$%hd5046850784%_
                                                _%$%tl5046950787%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%__match5144851449%_
                                            _%$%e5046450770%_
                                            _%$%hd5046550774%_
                                            _%$%tl5046650777%_
                                            _%$%e5046750780%_
                                            _%$%hd5046850784%_
                                            _%$%tl5046950787%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%__match5144851449%_
                                    _%$%e5046450770%_
                                    _%$%hd5046550774%_
                                    _%$%tl5046650777%_
                                    _%$%e5046750780%_
                                    _%$%hd5046850784%_
                                    _%$%tl5046950787%_)))
                             (let ()
                               (declare (not safe))
                               (_%__match5139251393%_
                                _%$%e5046450770%_
                                _%$%hd5046550774%_
                                _%$%tl5046650777%_
                                _%$%e5046750780%_
                                _%$%hd5046850784%_
                                _%$%tl5046950787%_
                                _%$%e5047050790%_
                                _%$%hd5047150794%_
                                _%$%tl5047250797%_)))
                         (let ()
                           (declare (not safe))
                           (_%__match5144851449%_
                            _%$%e5046450770%_
                            _%$%hd5046550774%_
                            _%$%tl5046650777%_
                            _%$%e5046750780%_
                            _%$%hd5046850784%_
                            _%$%tl5046950787%_)))))
                 (let ()
                   (declare (not safe))
                   (_%__match5144851449%_
                    _%$%e5046450770%_
                    _%$%hd5046550774%_
                    _%$%tl5046650777%_
                    _%$%e5046750780%_
                    _%$%hd5046850784%_
                    _%$%tl5046950787%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5046050531%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g5046050531%_)))))))
                             (gx#syntax->list
                              (foldr (lambda (_%$%g5083250835%_
                                              _%$%g5083350838%_)
                                       (cons _%$%g5083250835%_
                                             _%$%g5083350838%_))
                                     '()
                                     _%$%clause5033250399%_)))))
                  (|gerbil/core/more-sugar[1]#stx-substitute__0|
                   _%subs50841%_
                   (cons (gx#datum->syntax '#f 'begin)
                         (foldr (lambda (_%$%g5084350846%_ _%$%g5084450849%_)
                                  (cons _%$%g5084350846%_ _%$%g5084450849%_))
                                '()
                                _%$%body5034150427%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop5033650408%_
                                             _%$%target5033350402%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5031450347%_
                                           _%$%g5031550351%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5031450347%_ _%$%g5031550351%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5032750380%_
                                                     _%$%target5032450374%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5031450347%_
                                                   _%$%g5031550351%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5031450347%_
                                         _%$%g5031550351%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5031450347%_ _%$%g5031550351%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5031450347%_ _%$%g5031550351%_))))))
          (declare (not safe))
          (_%$%g5031350852%_ _%stx50311%_))))))
